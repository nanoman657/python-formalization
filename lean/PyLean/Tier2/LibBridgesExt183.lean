import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22g
import PyLean.Bytecode.Wave22h
import PyLean.Bytecode.Wave22i

/-!
PyLean.Tier2.LibBridgesExt183 — Auto-generated ConcreteBridgeExt2 Shards (Shard 183, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt183

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_resume_writing_L319_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proc" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_protocol" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "resume_writing" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_resume_writing_L319_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a10 : Val) (a12 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_get_stack_L34_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "hasattr" (g1)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_coro" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, .str "cr_frame"])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg0) "_coro" (a10)) →
    (ConcreteAttrRead2 (rt6) (a10) "cr_frame" (a12)) →
    (3 < f.fast.size) →
    ((a12 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt6) (arg0) "_exception" (a14)) →
    ((a14 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 a10 a12 a14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 htr_8 hga_9 hga_10 hp_11 hp_12 hga_13 hp_14
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_get_stack_L34_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt11 rt13 g1 arg0 a4 call5 a10 a12 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_2 : Val) (k_6 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_print_stack_L69_code k_0 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_0 k_2 k_6 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_print_stack_L69_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_2 k_6 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt15 : Rt) (rt17 : Rt) (m2 : Val) (g4 : Val) (arg0 : Val) (call6 : Val) (call8 : Val) (a11 : Val) (a13 : Val) (fmt14 : Val) (fmt16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_repr_L29_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str " ") "join" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_task_repr_info" (g4)) →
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
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt7 rt9 rt15 rt17 m2 g4 arg0 call6 call8 a11 a13 fmt14 fmt16 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hga_12 hga_13 hp_14 hfm_15 hp_16 hfm_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_tasks_py__task_repr_L29_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt15 rt17 m2 .null g4 arg0 call6 call8 a11 a13 fmt14 fmt16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_15) hp_16 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_17)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (rt24 : Rt) (rt28 : Rt) (k_0 : Val) (k_1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (fn7 : Val) (fn9 : Val) (g11 : Val) (call13 : Val) (a18 : Val) (a22 : Val) (call23 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_coroutines_py__format_coroutine_L57_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "iscoroutine" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt4) = .ok fn7 rt8) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt8) = .ok fn9 rt10) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "hasattr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, .str "cr_code"])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteAttrRead2 (rt14) (arg0) "cr_code" (a18)) →
    (ConcreteTruthy (rt14) (a18) true) →
    (ConcreteAttrRead2 (rt14) (arg0) "cr_code" (a22)) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (fn7) ((withSelf (.null) [arg0])) ([]) (rt14) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt24) (a22) false) →
    (ConcreteExtCall2 ext (fn9) ((withSelf (.null) [arg0])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteTruthy (rt28) (call27) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (call23) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt8 rt10 rt14 rt24 rt28 k_0 k_1 g1 arg0 call3 fn7 fn9 g11 call13 a18 a22 call23 call27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6 hp_7 hp_8 hp_9 hp_10 hp_11 hlg_12 hcall_1 hp_16 htr_17 hga_18 htr_19 hga_20 hp_21 hcall_2 hp_25 hp_26 htr_27 hcall_3 hp_31 htr_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt26 := rt24
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_coroutines_py__format_coroutine_L57_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt21 rt24 rt26 rt28 rt30 k_0 k_1 g1 arg0 call3 fn7 fn9 g11 call13 a18 a22 call23 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 hp_8 hp_9 hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle___init___L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle___init___L118_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (g13 : Val) (dv15 : Val) (sup17 : Val) (sa19 : Val) (call21 : Val) (call23 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle_cancel_L122_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a4)) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "super" (g13)) →
    (cellGet (cf2) (rt12) = .ok dv15 rt16) →
    ((dv15 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g13) ((if (9 &&& 2 != 0) || (g13 == .cls "super") then [dv15, arg0] else [])) ([]) (rt16) (rt18) (sup17)) →
    (ConcreteAttrRead2 (rt18) (sup17) "cancel" (sa19)) →
    (ConcreteExtCall2 ext (sa19) ((withSelf (.null) [])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt7 rt10 rt12 rt16 rt18 rt22 rt24 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 g13 dv15 sup17 sa19 call21 call23 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hls_5 hls_6 hcall_0 hp_10 hlg_11 hp_12 hp_13 hcall_1 hga_15 hcall_2 hp_19 hcall_3 hp_23
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt14 := rt12
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle_cancel_L122_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 g13 dv15 sup17 sa19 call21 call23 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 hp_13 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (g13 : Val) (dv15 : Val) (sup17 : Val) (sa19 : Val) (call21 : Val) (call23 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle_cancelled_L126_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a4)) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "super" (g13)) →
    (cellGet (cf2) (rt12) = .ok dv15 rt16) →
    ((dv15 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g13) ((if (9 &&& 2 != 0) || (g13 == .cls "super") then [dv15, arg0] else [])) ([]) (rt16) (rt18) (sup17)) →
    (ConcreteAttrRead2 (rt18) (sup17) "cancelled" (sa19)) →
    (ConcreteExtCall2 ext (sa19) ((withSelf (.null) [])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 rt10 rt12 rt16 rt18 rt22 rt24 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 g13 dv15 sup17 sa19 call21 call23 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hls_5 hls_6 hcall_0 hp_10 hlg_11 hp_12 hp_13 hcall_1 hga_15 hcall_2 hp_19 hcall_3 hp_23
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt14 := rt12
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_events_py__ThreadSafeHandle_cancelled_L126_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 g13 dv15 sup17 sa19 call21 call23 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 hp_13 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (rt28 : Rt) (k_0 : Val) (k_1 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw14 : Val) (arg4 : Val) (res16 : Val) (g18 : Val) (a21 : Val) (a23 : Val) (a25 : Val) (callkw27 : Val) (kw13 : List String) (kw26 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_format_helpers_py__format_callback_L51_code k_0 k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "functools" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "partial" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "_format_args_and_kwargs" (g11)) →
    (kwNames (k_0) (rt8) = .ok kw13 (rt8)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1, arg2, arg3])) (kw13) (rt8) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp2 (rt15) 0 (callkw14) (arg4) (res16)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "_format_callback" (g18)) →
    (ConcreteAttrRead2 (rt15) (arg0) "func" (a21)) →
    (ConcreteAttrRead2 (rt15) (arg0) "args" (a23)) →
    (ConcreteAttrRead2 (rt15) (arg0) "keywords" (a25)) →
    (kwNames (k_1) (rt15) = .ok kw26 (rt15)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [a21, a23, a25, arg3, res16])) (kw26) (rt15) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (callkw27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt8 rt15 rt28 k_0 k_1 g1 arg0 g3 a6 call7 g11 arg1 arg2 arg3 callkw14 arg4 res16 g18 a21 a23 a25 callkw27 kw13 kw26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11 htr_12 hlg_13 hp_14 hcall_1 hp_18 hbo_19 hp_20 hlg_21 hga_22 hga_23 hga_24 hp_25 hcall_2 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt17 := rt15
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_format_helpers_py__format_callback_L51_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt15 rt17 rt19 rt20 rt22 rt24 rt28 k_0 k_1 g1 arg0 g3 a6 call7 g11 arg1 arg2 arg3 callkw14 arg4 res16 g18 a21 a23 a25 callkw27 kw13 kw26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val) (g4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py_Future_cancel_L156_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_Future__log_traceback" (.bool false)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_state" (a3)) →
    (ConcreteGlobalRead (rt1) f "_PENDING" (g4)) →
    (ConcreteCompare 119 (a3) (g4) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.bool false) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt1 arg0 a3 g4 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hlg_3 hcm_4
  let rt2 := rt1
  let rt5 := rt2
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py_Future_cancel_L156_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 rt6 arg0 a3 g4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a8 : Val) (g9 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py_Future_exception_L215_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CANCELLED" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_FINISHED" (g9)) →
    (ConcreteCompare 119 (a8) (g9) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (arg0) "_Future__log_traceback" (.bool false)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_exception" (a15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (a15) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt13 arg0 a2 g3 a8 g9 a15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hga_4 hlg_5 hcm_6 hsa_7 hga_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py_Future_exception_L215_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt14 arg0 a2 g3 a8 g9 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt17 : Rt) (rt19 : Rt) (rt25 : Rt) (rt27 : Rt) (rt30 : Rt) (rt34 : Rt) (rt36 : Rt) (rt39 : Rt) (rt41 : Rt) (rt42 : Rt) (rt44 : Rt) (rt45 : Rt) (rt47 : Rt) (rt48 : Rt) (rt50 : Rt) (rt55 : Rt) (rt57 : Rt) (rt62 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (g6 : Val) (dv8 : Val) (call10 : Val) (g14 : Val) (dv16 : Val) (call18 : Val) (g22 : Val) (dv24 : Val) (call26 : Val) (g31 : Val) (dv33 : Val) (call35 : Val) (fn40 : Val) (fn43 : Val) (fn46 : Val) (dv49 : Val) (m52 : Val) (call54 : Val) (dv56 : Val) (m59 : Val) (call61 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py__chain_future_L372_code k_3 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg5)) } = rt4) →
    (5 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg6)) } = rt5) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "isfuture" (g6)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [dv8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteGlobalRead (rt11) f "isfuture" (g14)) →
    (cellGet (Val.ref (rt1).heap.size) (rt11) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [dv16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteTruthy (rt19) (call18) true) →
    (ConcreteGlobalRead (rt19) f "isfuture" (g22)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt19) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [dv24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) false) →
    (cellSet (Val.ref (rt4).heap.size) (.none) (rt27) = .ok () rt30) →
    (ConcreteGlobalRead (rt30) f "isfuture" (g31)) →
    (cellGet (Val.ref (rt1).heap.size) (rt30) = .ok dv33 rt34) →
    ((dv33 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [dv33])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteTruthy (rt36) (call35) false) →
    (cellSet (Val.ref (rt3).heap.size) (.none) (rt36) = .ok () rt39) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt39) = .ok fn40 rt41) →
    (cellSet (Val.ref (rt2).heap.size) (fn40) (rt41) = .ok () rt42) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) ({ rt42 with heap := (rt42).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt4).heap.size] : List Val).toArray) }) = .ok fn43 rt44) →
    ((setFuncAttrBody 8 (.ref (rt42).heap.size) (fn43) : RM Unit) (rt44) = .ok () rt45) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_5) : RM Val) ({ rt45 with heap := (rt45).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref (rt3).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn46 rt47) →
    ((setFuncAttrBody 8 (.ref (rt45).heap.size) (fn46) : RM Unit) (rt47) = .ok () rt48) →
    (3 < f.fast.size) →
    (cellGet (Val.ref (rt1).heap.size) (rt48) = .ok dv49 rt50) →
    ((dv49 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt50) (dv49) "add_done_callback" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [fn43])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt55) = .ok dv56 rt57) →
    ((dv56 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt57) (dv56) "add_done_callback" (m59)) →
    (ConcreteExtCall2 ext (m59) ((withSelf (.null) [fn46])) ([]) (rt57) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (.none) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt9 rt11 rt17 rt19 rt25 rt27 rt30 rt34 rt36 rt39 rt41 rt42 rt44 rt45 rt47 rt48 rt50 rt55 rt57 rt62 k_3 k_4 k_5 arg0 arg1 arg4 arg5 arg6 g6 dv8 call10 g14 dv16 call18 g22 dv24 call26 g31 dv33 call35 fn40 fn43 fn46 dv49 m52 call54 dv56 m59 call61 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlg_15 hp_16 hp_17 hcall_0 hp_21 htr_22 hlg_23 hp_24 hp_25 hcall_1 hp_29 htr_30 hlg_31 hp_32 hp_33 hcall_2 hp_37 htr_38 hp_39 hlg_40 hp_41 hp_42 hcall_3 hp_46 htr_47 hp_48 hp_49 hp_50 hp_51 hp_52 hp_53 hp_54 hp_55 hp_56 hp_57 hp_58 hgm_59 hcall_4 hp_63 hp_64 hp_65 hgm_66 hcall_5 hp_70
  let rt7 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt21 := rt19
  let rt23 := rt21
  let rt29 := rt27
  let rt32 := rt30
  let rt38 := rt36
  let rt51 := rt50
  let rt58 := rt57
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_futures_py__chain_future_L372_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt34 rt36 rt38 rt39 rt41 rt42 rt44 rt45 rt47 rt48 rt50 rt51 rt55 rt57 rt58 rt62 k_3 k_4 k_5 arg0 arg1 arg4 arg5 arg6 g6 dv8 call10 g14 dv16 call18 g22 dv24 call26 g31 dv33 call35 fn40 fn43 fn46 dv49 m52 .null call54 dv56 m59 .null call61
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 hp_17 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 hp_25 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) hp_32 hp_33 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_37 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) hp_41 hp_42 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_46 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_47) hp_48 hp_49 hp_50 hp_51 hp_52 hp_53 hp_54 hp_55 hp_56 hp_57 hp_58 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_59) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_63 hp_64 hp_65 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_66) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_70

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt25 : Rt) (rt31 : Rt) (rt35 : Rt) (rt37 : Rt) (k_4 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (call13 : Val) (a18 : Val) (arg1 : Val) (m22 : Val) (call24 : Val) (g26 : Val) (g28 : Val) (call30 : Val) (g32 : Val) (call34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_graph_py__build_graph_for_future_L40_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "futures" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "Future" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "getattr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, .str "get_coro", .none])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt14) (call13) false) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_asyncio_awaited_by" (a18)) →
    (ConcreteTruthy ({ { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (a18) false) →
    ((arg1 : Val) = Val.none) →
    (ConcreteMethodRead ({ { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (.ref (rt14).heap.size) "reverse" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) ({ { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteGlobalRead (rt25) f "FutureCallGraph" (g26)) →
    (ConcreteGlobalRead (rt25) f "tuple" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [.ref (rt14).heap.size])) ([]) (rt25) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteGlobalRead (rt31) f "tuple" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [.ref ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.size])) ([]) (rt31) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [arg0, call30, call34])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt8 rt14 rt25 rt31 rt35 rt37 k_4 g1 arg0 g3 a6 call7 g11 call13 a18 arg1 m22 call24 g26 g28 call30 g32 call34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 htr_9 hp_10 hlg_11 hcall_1 hp_15 hp_16 htr_17 hp_18 hp_19 hga_20 htr_21 hp_22 hgm_23 hcall_2 hp_27 hlg_28 hlg_29 hcall_3 hp_33 hlg_34 hcall_4 hp_38 hcall_5 hp_42
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := { { rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }
  let rt20 := rt17
  let rt21 := rt20
  let rt27 := rt25
  let rt29 := rt27
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_graph_py__build_graph_for_future_L40_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt21 rt25 rt27 rt29 rt31 rt33 rt35 rt37 k_4 g1 arg0 g3 a6 call7 g11 call13 a18 arg1 m22 .null call24 g26 g28 call30 g32 call34 call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt13 : Rt) (rt14 : Rt) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (g9 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier___init___L485_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Condition" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_cond" (call5)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_parties" (arg1)) →
    (ConcreteGlobalRead (rt8) f "_BarrierState" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "FILLING" (a12)) →
    (ConcreteAttrWrite (rt8) (rt13) (arg0) "_state" (a12)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_count" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt6 rt7 rt8 rt13 rt14 arg1 g3 call5 arg0 g9 a12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcall_0 hp_7 hsa_8 hsa_9 hlg_10 hga_11 hsa_12 hsa_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier___init___L485_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt8 rt10 rt11 rt13 rt14 arg1 g3 call5 arg0 g9 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier___repr___L496_code)) →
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
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier___repr___L496_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier__exit_L569_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Barrier__exit_L569_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Semaphore___init___L367_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_waiters" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_value" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt3 rt4 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hsa_3 hsa_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_locks_py_Semaphore___init___L367_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport__data_received_L253_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_paused" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_data_length" (a6)) →
    (ConcreteCompare 88 (a6) (.int (-1)) (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_pending_data_length" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt9 arg0 a2 a6 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hcm_5 hsa_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport__data_received_L253_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 arg0 a2 a6 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (call7 : Val) (a12 : Val) (a16 : Val) (a20 : Val) (a24 : Val) (cv3 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_queues_py_Queue__format_L87_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_maxsize" (a2)) →
    (ConcreteExtRepr ext (a2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "getattr" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, .str "_queue", .none])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_getters" (a12)) →
    (ConcreteTruthy (rt8) (a12) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_putters" (a16)) →
    (ConcreteTruthy (rt8) (a16) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_unfinished_tasks" (a20)) →
    (ConcreteTruthy (rt8) (a20) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_is_shutdown" (a24)) →
    (ConcreteTruthy (rt8) (a24) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.str (String.join (([Val.str "maxsize=", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt4 rt8 arg0 a2 g5 call7 a12 a16 a20 a24 cv3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hrp_2 hp_3 hlg_4 hcall_0 hp_8 htr_9 hga_10 htr_11 hga_12 htr_13 hga_14 htr_15 hga_16 htr_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt26 := rt23
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_queues_py_Queue__format_L87_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt14 rt15 rt18 rt19 rt22 rt23 rt26 arg0 a2 g5 call7 a12 a16 a20 a24 cv3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt30 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (res3 : Val) (a7 : Val) (arg3 : Val) (m11 : Val) (call13 : Val) (m18 : Val) (call20 : Val) (a23 : Val) (m25 : Val) (fn27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_runners_py_Runner__on_sigint_L160_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_interrupt_count" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (a2) (Val.int 1) (res3)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_interrupt_count" (res3)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_interrupt_count" (a7)) →
    (ConcreteCompare 88 (a7) (Val.int 1) (.bool true)) →
    (ConcreteMethodRead (rt5) (arg3) "done" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteMethodRead (rt14) (arg3) "cancel" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrRead2 (rt21) (arg0) "_loop" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "call_soon_threadsafe" (m25)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt21) = .ok fn27 rt28) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [fn27])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt5 rt14 rt21 rt28 rt30 k_1 arg0 a2 res3 a7 arg3 m11 call13 m18 call20 a23 m25 fn27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hbo_3 hsa_4 hga_5 hcm_6 hgm_7 hcall_0 hp_11 htr_12 hgm_13 hcall_1 hp_17 hga_18 hgm_19 hp_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_runners_py_Runner__on_sigint_L160_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt6 rt8 rt10 rt14 rt16 rt17 rt21 rt22 rt24 rt28 rt30 k_1 arg0 a2 res3 a7 arg3 m11 .null call13 m18 .null call20 a23 m25 .null fn27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt17 : Rt) (rt27 : Rt) (rt33 : Rt) (rt39 : Rt) (rt40 : Rt) (rt47 : Rt) (k_2 : Val) (k_4 : Val) (k_5 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (m8 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (arg1 : Val) (call16 : Val) (arg2 : Val) (a21 : Val) (m23 : Val) (callkw26 : Val) (g28 : Val) (a31 : Val) (call32 : Val) (g34 : Val) (a37 : Val) (call38 : Val) (a42 : Val) (m44 : Val) (call46 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_runners_py_Runner_run_L88_code k_2 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_get_running_loop" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ((call5 : Val) = Val.none) →
    (ConcreteMethodRead (rt6) (arg0) "_lazy_init" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "coroutines" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "iscoroutine" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [arg1])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt17) (arg0) "_loop" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "create_task" (m23)) →
    (kwNames (k_4) (rt17) = .ok kw25 (rt17)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg1, arg2])) (kw25) (rt17) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "threading" (g28)) →
    (ConcreteAttrRead2 (rt27) (g28) "current_thread" (a31)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteGlobalRead (rt33) f "threading" (g34)) →
    (ConcreteAttrRead2 (rt33) (g34) "main_thread" (a37)) →
    (ConcreteExtCall2 ext (a37) ((withSelf (.null) [])) ([]) (rt33) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (((((if pyIs (rt39) (call32) (call38) then 1 else 0) ^^^ 0) != 0)) = false) →
    (5 < f.fast.size) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "_interrupt_count" (Val.int 0)) →
    (ConcreteAttrRead2 (rt40) (arg0) "_loop" (a42)) →
    (ConcreteMethodRead (rt40) (a42) "run_until_complete" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [callkw26])) ([]) (rt40) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (call46) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt6 rt11 rt17 rt27 rt33 rt39 rt40 rt47 k_2 k_4 k_5 g1 a4 call5 arg0 m8 call10 g12 a15 arg1 call16 arg2 a21 m23 callkw26 g28 a31 call32 g34 a37 call38 a42 m44 call46 kw25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 hgm_10 hcall_1 hp_14 hlg_15 hga_16 hcall_2 hp_20 htr_21 hp_22 hga_23 hgm_24 hp_25 hcall_3 hp_29 hp_30 hlg_31 hga_32 hcall_4 hp_36 hlg_37 hga_38 hcall_5 hp_42 hp_43 hp_44 hsa_45 hga_46 hgm_47 hcall_6 hp_51
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt29 := rt27
  let rt30 := rt29
  let rt35 := rt33
  let rt36 := rt35
  let rt41 := rt40
  let rt43 := rt41
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_runners_py_Runner_run_L88_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt19 rt20 rt22 rt27 rt29 rt30 rt33 rt35 rt36 rt39 rt40 rt41 rt43 rt47 k_2 k_4 k_5 g1 a4 call5 arg0 m8 .null call10 g12 a15 arg1 call16 arg2 a21 m23 .null callkw26 g28 a31 call32 g34 a37 call38 a42 m44 .null call46 kw25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 hp_44 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt19 : Rt) (rt24 : Rt) (rt35 : Rt) (k_0 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (callkw11 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (arg1 : Val) (call23 : Val) (a26 : Val) (m28 : Val) (g30 : Val) (a33 : Val) (call34 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__add_reader_L281_code k_0)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "events" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "Handle" (a9)) →
    (kwNames (k_0) (rt5) = .ok kw10 (rt5)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [arg2, arg4, arg0, arg3])) (kw10) (rt5) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "_selector" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "get_map" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call18) "get" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    ((call23 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt24) (arg0) "_selector" (a26)) →
    (ConcreteMethodRead (rt24) (a26) "register" (m28)) →
    (ConcreteGlobalRead (rt24) f "selectors" (g30)) →
    (ConcreteAttrRead2 (rt24) (g30) "EVENT_READ" (a33)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [arg1, a33, .ref (rt24).heap.size])) ([]) ({ rt24 with heap := (rt24).heap.push (.tuple ([callkw11, .none] : List Val).toArray) }) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (callkw11) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt5 rt12 rt19 rt24 rt35 k_0 arg0 m2 call4 g6 a9 arg2 arg4 arg3 callkw11 a14 m16 call18 m21 arg1 call23 a26 m28 g30 a33 call34 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hlg_10 hga_11 hp_12 hcall_1 hp_16 hp_17 hga_18 hgm_19 hcall_2 hp_23 hgm_24 hcall_3 hp_28 hp_29 hp_30 hga_31 hgm_32 hlg_33 hga_34 hcall_4 hp_38
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt12
  let rt15 := rt13
  let rt20 := rt19
  let rt25 := rt24
  let rt27 := rt25
  let rt31 := rt27
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__add_reader_L281_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt13 rt15 rt19 rt20 rt24 rt25 rt27 rt31 rt32 rt35 k_0 arg0 m2 .null call4 g6 a9 arg2 arg4 arg3 callkw11 a14 m16 .null call18 m21 .null arg1 call23 a26 m28 .null g30 a33 call34 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt19 : Rt) (rt24 : Rt) (rt35 : Rt) (k_0 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (callkw11 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (arg1 : Val) (call23 : Val) (a26 : Val) (m28 : Val) (g30 : Val) (a33 : Val) (call34 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__add_writer_L315_code k_0)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "events" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "Handle" (a9)) →
    (kwNames (k_0) (rt5) = .ok kw10 (rt5)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [arg2, arg4, arg0, arg3])) (kw10) (rt5) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "_selector" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "get_map" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call18) "get" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    ((call23 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt24) (arg0) "_selector" (a26)) →
    (ConcreteMethodRead (rt24) (a26) "register" (m28)) →
    (ConcreteGlobalRead (rt24) f "selectors" (g30)) →
    (ConcreteAttrRead2 (rt24) (g30) "EVENT_WRITE" (a33)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [arg1, a33, .ref (rt24).heap.size])) ([]) ({ rt24 with heap := (rt24).heap.push (.tuple ([.none, callkw11] : List Val).toArray) }) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (callkw11) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt5 rt12 rt19 rt24 rt35 k_0 arg0 m2 call4 g6 a9 arg2 arg4 arg3 callkw11 a14 m16 call18 m21 arg1 call23 a26 m28 g30 a33 call34 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hlg_10 hga_11 hp_12 hcall_1 hp_16 hp_17 hga_18 hgm_19 hcall_2 hp_23 hgm_24 hcall_3 hp_28 hp_29 hp_30 hga_31 hgm_32 hlg_33 hga_34 hcall_4 hp_38
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt12
  let rt15 := rt13
  let rt20 := rt19
  let rt25 := rt24
  let rt27 := rt25
  let rt31 := rt27
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__add_writer_L315_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt13 rt15 rt19 rt20 rt24 rt25 rt27 rt31 rt32 rt35 k_0 arg0 m2 .null call4 g6 a9 arg2 arg4 arg3 callkw11 a14 m16 .null call18 m21 .null arg1 call23 a26 m28 .null g30 a33 call34 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (m5 : Val) (call7 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__stop_serving_L763_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_remove_reader" (m2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "fileno" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg1) "close" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt8 rt10 rt15 arg0 m2 arg1 m5 call7 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__stop_serving_L763_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt10 rt11 rt15 arg0 m2 .null arg1 m5 .null call7 call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt33 : Rt) (rt35 : Rt) (rt41 : Rt) (rt48 : Rt) (rt53 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (arg0 : Val) (a14 : Val) (a18 : Val) (a22 : Val) (a26 : Val) (m28 : Val) (g30 : Val) (call32 : Val) (arg2 : Val) (call34 : Val) (a37 : Val) (g38 : Val) (call40 : Val) (a43 : Val) (res44 : Val) (res46 : Val) (m50 : Val) (call52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorDatagramTransport_sendto_L1282_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_address" (a14)) →
    (ConcreteTruthy (rt10) (a14) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "_conn_lost" (a18)) →
    (ConcreteTruthy (rt10) (a18) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "_buffer" (a22)) →
    (ConcreteTruthy (rt10) (a22) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_buffer" (a26)) →
    (ConcreteMethodRead (rt10) (a26) "append" (m28)) →
    (ConcreteGlobalRead (rt10) f "bytes" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [arg1])) ([]) (rt10) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [.ref (rt33).heap.size])) ([]) ({ rt33 with heap := (rt33).heap.push (.tuple ([call32, arg2] : List Val).toArray) }) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (arg0) "_buffer_size" (a37)) →
    (ConcreteGlobalRead (rt35) f "len" (g38)) →
    (ConcreteExtCall2 ext (g38) ((withSelf (.null) [arg1])) ([]) (rt35) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteAttrRead2 (rt41) (arg0) "_header_size" (a43)) →
    (ConcreteBinOp2 (rt41) 0 (call40) (a43) (res44)) →
    (ConcreteBinOp2 (rt41) 13 (a37) (res44) (res46)) →
    (ConcreteAttrWrite (rt41) (rt48) (arg0) "_buffer_size" (res46)) →
    (ConcreteMethodRead (rt48) (arg0) "_maybe_pause_protocol" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [])) ([]) (rt48) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt10 rt33 rt35 rt41 rt48 rt53 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 m28 g30 call32 arg2 call34 a37 g38 call40 a43 res44 res46 m50 call52 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hga_12 htr_13 hga_14 htr_15 hga_16 htr_17 hga_18 hgm_19 hlg_20 hcall_1 hp_24 hcall_2 hp_28 hga_29 hlg_30 hcall_3 hp_34 hga_35 hbo_36 hbo_37 hsa_38 hgm_39 hcall_4 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt24 := rt21
  let rt25 := rt24
  let rt27 := rt25
  let rt31 := rt27
  let rt36 := rt35
  let rt39 := rt36
  let rt42 := rt41
  let rt45 := rt42
  let rt47 := rt45
  let rt49 := rt48
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorDatagramTransport_sendto_L1282_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt31 rt33 rt35 rt36 rt39 rt41 rt42 rt45 rt47 rt48 rt49 rt53 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 m28 .null g30 call32 arg2 call34 a37 g38 call40 a43 res44 res46 m50 .null call52
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (arg0 : Val) (a14 : Val) (a18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorSocketTransport_write_L1060_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_eof" (a14)) →
    (ConcreteTruthy (rt10) (a14) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "_empty_waiter" (a18)) →
    ((a18 : Val) = Val.none) →
    (ConcreteTruthy (rt10) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt10 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hga_11 htr_12 hga_13 hp_14 htr_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorSocketTransport_write_L1060_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 g1 arg1 g3 g5 g7 call9 arg0 a14 a18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt19 : Rt) (rt29 : Rt) (rt31 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (m12 : Val) (a15 : Val) (fmt16 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (m26 : Val) (call28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorTransport___repr___L807_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_sock" (a6)) →
    ((a6 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_closing" (a8)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (a8) false) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m12)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_sock_fd" (a15)) →
    (∀ sv, (a15 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a15) (.null) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (rt17) (fmt16)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str (String.join (([Val.str "fd=", fmt16] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "_loop" (a21)) →
    ((a21 : Val) = Val.none) →
    (ConcreteMethodRead (rt19) (.str "<{}>") "format" (m23)) →
    (ConcreteMethodRead (rt19) (.str " ") "join" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt19) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [call28])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt17 rt19 rt29 rt31 arg0 a2 a4 a6 a8 m12 a15 fmt16 call18 a21 m23 m26 call28 call30 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hp_5 hga_6 htr_7 hgm_8 hga_9 hp_10 hfm_11 hcall_0 hp_15 hga_16 hp_17 hgm_18 hgm_19 hcall_1 hp_23 hcall_2 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := { rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt22
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_selector_events_py__SelectorTransport___repr___L807_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt14 rt17 rt19 rt20 rt22 rt25 rt29 rt31 arg0 a2 a4 a6 a8 m12 .null a15 fmt16 call18 a21 m23 .null m26 .null call28 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__call_eof_received_L816_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_app_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "AppProtocolState" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "STATE_CON_MADE" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt arg0 a2 g3 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__call_eof_received_L816_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 g3 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__check_handshake_timeout_L552_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "DO_HANDSHAKE" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt arg0 a2 g3 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__check_handshake_timeout_L552_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 g3 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__control_app_writing_L831_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_write_buffer_size" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_outgoing_high_water" (a7)) →
    (ConcreteCompare 188 (call4) (a7) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_outgoing_low_water" (a11)) →
    (ConcreteCompare 58 (call4) (a11) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 a11 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hcm_8 hga_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__control_app_writing_L831_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt12 arg0 m2 .null call4 a7 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__control_ssl_reading_L889_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_read_buffer_size" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_incoming_high_water" (a7)) →
    (ConcreteCompare 188 (call4) (a7) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_incoming_low_water" (a11)) →
    (ConcreteCompare 58 (call4) (a11) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 a11 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hcm_8 hga_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__control_ssl_reading_L889_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt12 arg0 m2 .null call4 a7 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt19 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_flush_L643_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_do_read" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_set_state" (m7)) →
    (ConcreteGlobalRead (rt5) f "SSLProtocolState" (g9)) →
    (ConcreteAttrRead2 (rt5) (g9) "SHUTDOWN" (a12)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [a12])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteMethodRead (rt14) (arg0) "_do_shutdown" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt5 rt14 rt19 arg0 m2 call4 m7 g9 a12 call13 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hlg_7 hga_8 hcall_1 hp_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt10 := rt6
  let rt11 := rt10
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_flush_L643_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt15 rt19 arg0 m2 .null call4 m7 .null g9 a12 call13 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_handshake_L561_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sslobj" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "SSLAgainErrors" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteMethodRead (rt7) (arg0) "_process_outgoing" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt2 rt5 rt7 rt12 arg0 ev1 g3 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4 hgm_5 hcall_0 hp_9
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_handshake_L561_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt12 arg0 ev1 g3 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (rt21 : Rt) (arg0 : Val) (m2 : Val) (m5 : Val) (call7 : Val) (call9 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_read__buffered_L757_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_app_protocol_get_buffer" (m2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_read_buffer_size" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call9])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "_sslobj" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "read" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call13, call9])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (call20) (Val.int 0) (.bool false)) →
    (ConcreteCompare 148 (Val.int 0) (Val.int 0) (.bool false)) →
    (ConcreteTruthy (rt21) (call20) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt8 rt10 rt14 rt21 arg0 m2 m5 call7 call9 g11 call13 a16 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hgm_4 hcall_0 hp_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hga_20 hgm_21 hcall_3 hp_25 hp_26 hcm_27 hcm_28 htr_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt12 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt22 := rt21
  let rt24 := rt22
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_read__buffered_L757_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt10 rt12 rt14 rt15 rt17 rt21 rt22 rt24 rt27 arg0 m2 .null m5 .null call7 call9 g11 call13 a16 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 hp_26 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_read__copied_L786_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sslobj" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))) f "SSLAgainErrors" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4 hlg_5 hp_6 hp_7
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_read__copied_L786_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_shutdown_L648_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_eof_received" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "SSLAgainErrors" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteMethodRead (rt7) (arg0) "_process_outgoing" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt5 rt7 rt12 arg0 ev1 g3 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4 hgm_5 hcall_0 hp_9
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__do_shutdown_L648_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt12 arg0 ev1 g3 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__set_state_L496_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "UNWRAPPED" (a4)) →
    (ConcreteCompare 88 (arg1) (a4) (.bool true)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.bool true) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_state" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt9 arg1 g1 a4 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcm_5 hp_6 htr_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__set_state_L496_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 rt9 arg1 g1 a4 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (a18 : Val) (g19 : Val) (a22 : Val) (a26 : Val) (res27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__write_appdata_L686_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "FLUSHING" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "SHUTDOWN" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "UNWRAPPED" (a14)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (a2) true) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) (arg0) "_conn_lost" (a18)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) f "constants" (g19)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) (g19) "LOG_THRESHOLD_FOR_CONNLOST_WRITES" (a22)) →
    (ConcreteCompare 188 (a18) (a22) (.bool false)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) (arg0) "_conn_lost" (a26)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) 13 (a26) (Val.int 1) (res27)) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }) (rt29) (arg0) "_conn_lost" (res27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt29 arg0 a2 g3 a6 g7 a10 g11 a14 a18 g19 a22 a26 res27 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hga_7 hct_8 hga_9 hlg_10 hga_11 hcm_12 hga_13 hbo_14 hsa_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := { rt13 with heap := (rt13).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt23 := rt21
  let rt25 := rt23
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol__write_appdata_L686_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt25 rt28 rt29 arg0 a2 g3 a6 g7 a10 g11 a14 a18 g19 a22 a26 res27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_15)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt24 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (sl8 : Val) (call10 : Val) (a13 : Val) (g14 : Val) (a17 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_buffer_updated_L438_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_incoming" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "write" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_buffer_view" (a7)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.none) (arg1) .none) }) (a7) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl8)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [sl8])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.none) (arg1) .none) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "_state" (a13)) →
    (ConcreteGlobalRead (rt11) f "SSLProtocolState" (g14)) →
    (ConcreteAttrRead2 (rt11) (g14) "DO_HANDSHAKE" (a17)) →
    (ConcreteCompare 88 (a13) (a17) (.bool true)) →
    (ConcreteMethodRead (rt11) (arg0) "_do_handshake" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt11) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt11 rt24 arg0 a2 m4 a7 arg1 sl8 call10 a13 g14 a17 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgi_5 hcall_0 hp_9 hga_10 hlg_11 hga_12 hcm_13 hgm_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := { rt6 with heap := (rt6).heap.push (.slice (.none) (arg1) .none) }
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_buffer_updated_L438_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt11 rt12 rt15 rt16 rt18 rt20 rt24 arg0 a2 m4 .null a7 arg1 sl8 call10 a13 g14 a17 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt19 : Rt) (rt38 : Rt) (rt39 : Rt) (rt40 : Rt) (rt41 : Rt) (rt46 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (res17 : Val) (a21 : Val) (a23 : Val) (g24 : Val) (a27 : Val) (m31 : Val) (g33 : Val) (a36 : Val) (call37 : Val) (m43 : Val) (arg1 : Val) (call45 : Val) (a48 : Val) (a52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_connection_lost_L393_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_backlog" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "clear" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "_outgoing" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "read" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "_conn_lost" (a16)) →
    (ConcreteBinOp2 (rt14) 13 (a16) (Val.int 1) (res17)) →
    (ConcreteAttrWrite (rt14) (rt19) (arg0) "_conn_lost" (res17)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_app_transport" (a21)) →
    ((a21 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt19) (arg0) "_state" (a23)) →
    (ConcreteGlobalRead (rt19) f "SSLProtocolState" (g24)) →
    (ConcreteAttrRead2 (rt19) (g24) "DO_HANDSHAKE" (a27)) →
    (ConcreteCompare 119 (a23) (a27) (.bool false)) →
    (ConcreteMethodRead (rt19) (arg0) "_set_state" (m31)) →
    (ConcreteGlobalRead (rt19) f "SSLProtocolState" (g33)) →
    (ConcreteAttrRead2 (rt19) (g33) "UNWRAPPED" (a36)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [a36])) ([]) (rt19) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrWrite (rt38) (rt39) (arg0) "_transport" (.none)) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "_app_transport" (.none)) →
    (ConcreteAttrWrite (rt40) (rt41) (arg0) "_app_protocol" (.none)) →
    (ConcreteMethodRead (rt41) (arg0) "_wakeup_waiter" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [arg1])) ([]) (rt41) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteAttrRead2 (rt46) (arg0) "_shutdown_timeout_handle" (a48)) →
    (ConcreteTruthy (rt46) (a48) false) →
    (ConcreteAttrRead2 (rt46) (arg0) "_handshake_timeout_handle" (a52)) →
    (ConcreteTruthy (rt46) (a52) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt7 rt14 rt19 rt38 rt39 rt40 rt41 rt46 arg0 a2 m4 call6 a9 m11 call13 a16 res17 a21 a23 g24 a27 m31 g33 a36 call37 m43 arg1 call45 a48 a52 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 hga_14 hbo_15 hsa_16 hga_17 hp_18 hga_19 hlg_20 hga_21 hcm_22 hgm_23 hlg_24 hga_25 hcall_2 hp_29 hsa_30 hsa_31 hsa_32 hgm_33 hcall_3 hp_37 hga_38 htr_39 hga_40 htr_41
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt22
  let rt26 := rt25
  let rt28 := rt26
  let rt30 := rt28
  let rt34 := rt30
  let rt35 := rt34
  let rt42 := rt41
  let rt47 := rt46
  let rt50 := rt47
  let rt51 := rt50
  let rt54 := rt51
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_connection_lost_L393_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt18 rt19 rt20 rt22 rt25 rt26 rt28 rt30 rt34 rt35 rt38 rt39 rt40 rt41 rt42 rt46 rt47 rt50 rt51 rt54 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 res17 a21 a23 g24 a27 m31 .null g33 a36 call37 m43 .null arg1 call45 a48 a52
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_41)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (rt25 : Rt) (arg0 : Val) (a3 : Val) (m5 : Val) (call7 : Val) (a12 : Val) (g13 : Val) (a16 : Val) (m20 : Val) (g22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_eof_received_L453_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_eof_received" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_loop" (a3)) →
    (ConcreteMethodRead (rt1) (a3) "get_debug" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_state" (a12)) →
    (ConcreteGlobalRead (rt8) f "SSLProtocolState" (g13)) →
    (ConcreteAttrRead2 (rt8) (g13) "DO_HANDSHAKE" (a16)) →
    (ConcreteCompare 88 (a12) (a16) (.bool true)) →
    (ConcreteMethodRead (rt8) (arg0) "_on_handshake_complete" (m20)) →
    (ConcreteGlobalRead (rt8) f "ConnectionResetError" (g22)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [g22])) ([]) (rt8) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt1 rt8 rt25 arg0 a3 m5 call7 a12 g13 a16 m20 g22 call24 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hgm_3 hcall_0 hp_7 htr_8 hga_9 hlg_10 hga_11 hcm_12 hgm_13 hlg_14 hcall_1 hp_18
  let rt2 := rt1
  let rt4 := rt2
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt19
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_eof_received_L453_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt8 rt10 rt11 rt14 rt15 rt17 rt19 rt23 rt25 arg0 a3 m5 .null call7 a12 g13 a16 m20 .null g22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_get_buffer_L429_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "max_size" (a4)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_buffer" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 18 (call9) (a4) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_ssl_buffer_view" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (a14) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt10 arg1 arg0 a4 g5 a8 call9 a14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hga_4 hp_5 hlg_6 hga_7 hcall_0 hp_11 hcm_12 hga_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_SSLProtocol_get_buffer_L429_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 arg1 arg0 a4 g5 a8 call9 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt17 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (a11 : Val) (a13 : Val) (g14 : Val) (call16 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py__SSLProtocolTransport__test__append_write_backlog_L257_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_protocol" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_write_backlog" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "append" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "_ssl_protocol" (a11)) →
    (ConcreteAttrRead2 (rt9) (a11) "_write_buffer_size" (a13)) →
    (ConcreteGlobalRead (rt9) f "len" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg1])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 13 (a13) (call16) (res18)) →
    (ConcreteAttrWrite (rt17) (rt20) (a11) "_write_buffer_size" (res18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt9 rt17 rt20 arg0 a2 a4 m6 arg1 call8 a11 a13 g14 call16 res18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hgm_4 hcall_0 hp_8 hga_9 hga_10 hlg_11 hcall_1 hp_15 hbo_16 hsa_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py__SSLProtocolTransport__test__append_write_backlog_L257_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt12 rt15 rt17 rt19 rt20 arg0 a2 a4 m6 .null arg1 call8 a11 a13 g14 call16 res18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py__SSLProtocolTransport_is_closing_L103_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py__SSLProtocolTransport_is_closing_L103_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_add_flowcontrol_defaults_L61_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg0 : Val) ≠ Val.none) →
    (3 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (4 < f.fast.size) →
    (ConcreteCompare 188 (arg0) (arg1) (.bool true)) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hcm_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_sslproto_py_add_flowcontrol_defaults_L61_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_streams_py_StreamReaderProtocol___init___L191_code k_0)) →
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
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22h.w22h_Lib_asyncio_streams_py_StreamReaderProtocol___init___L191_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_7 : Val) (arg0 : Val) (arg1 : Val) (dv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReaderProtocol_connection_made_L223_code k_7)) →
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
    (ConcreteAttrErr (rt4) (rt6) (dv3) "_reject_connection" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 5 } (ev5) (rt6))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt1 rt2 rt4 rt6 k_7 arg0 arg1 dv3 ev5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgae_8
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReaderProtocol_connection_made_L223_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 k_7 arg0 arg1 dv3 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_8)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt21 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g5 : Val) (call7 : Val) (a16 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReader___init___L427_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 58 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_limit" (arg1)) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_loop" (arg2)) →
    (ConcreteGlobalRead (rt4) f "bytearray" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_buffer" (call7)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_eof" (.bool false)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_waiter" (.none)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_exception" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_transport" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_paused" (.bool false)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_loop" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "get_debug" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt3 rt4 rt8 rt9 rt10 rt11 rt12 rt13 rt14 rt21 arg1 arg0 arg2 g5 call7 a16 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hsa_4 hp_5 hsa_6 hlg_7 hcall_0 hp_11 hsa_12 hsa_13 hsa_14 hsa_15 hsa_16 hsa_17 hga_18 hgm_19 hcall_1 hp_23 htr_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt15 := rt14
  let rt17 := rt15
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReader___init___L427_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt17 rt21 rt23 arg1 arg0 arg2 g5 call7 a16 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt38 : Rt) (rt40 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (g11 : Val) (a16 : Val) (a20 : Val) (a24 : Val) (a28 : Val) (m32 : Val) (m35 : Val) (call37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReader___repr___L449_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_buffer" (a2)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a2) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_eof" (a6)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a6) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_limit" (a10)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) f "_DEFAULT_LIMIT" (g11)) →
    (ConcreteCompare 119 (a10) (g11) (.bool false)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_waiter" (a16)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a16) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_exception" (a20)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a20) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_transport" (a24)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a24) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (arg0) "_paused" (a28)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (a28) false) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (.str "<{}>") "format" (m32)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (.str " ") "join" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [call37])) ([]) (rt38) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt38 rt40 arg0 a2 a6 a10 g11 a16 a20 a24 a28 m32 m35 call37 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 htr_5 hga_6 hlg_7 hcm_8 hga_9 htr_10 hga_11 htr_12 hga_13 htr_14 hga_15 htr_16 hgm_17 hgm_18 hcall_0 hp_22 hcall_1 hp_26
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  let rt34 := rt31
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_streams_py_StreamReader___repr___L449_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt26 rt27 rt30 rt31 rt34 rt38 rt40 arg0 a2 a6 a10 g11 a16 a20 a24 a28 m32 .null m35 .null call37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_22 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol___init___L21_code k_0)) →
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
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol___init___L21_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol__maybe_close_transport_L108_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pipe_fds" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (call5) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol__maybe_close_transport_L108_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt11 : Rt) (rt16 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (arg0 : Val) (m3 : Val) (call5 : Val) (m8 : Val) (call10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_connection_made_L40_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_transport" (arg1)) →
    (ConcreteMethodRead (rt1) (arg1) "get_pipe_transport" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [Val.int 1])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call5 : Val) = Val.none) →
    (ConcreteMethodRead (rt6) (arg1) "get_pipe_transport" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [Val.int 2])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call10 : Val) = Val.none) →
    (ConcreteMethodRead (rt11) (arg1) "get_pipe_transport" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [Val.int 0])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call15 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt1 rt6 rt11 rt16 k_1 k_2 arg1 arg0 m3 call5 m8 call10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hgm_10 hcall_1 hp_14 hp_15 hp_16 hgm_17 hcall_2 hp_21 hp_22 hp_23
  let rt2 := rt1
  let rt7 := rt6
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_connection_made_L40_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt11 rt12 rt16 k_1 k_2 arg1 arg0 m3 .null call5 m8 .null call10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 hp_23

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg1 : Val) (arg0 : Val) (a8 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_pipe_connection_lost_L74_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteCompare 88 (arg1) (Val.int 1) (.bool false)) →
    (ConcreteCompare 88 (arg1) (Val.int 2) (.bool false)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pipe_fds" (a8)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_maybe_close_transport" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt15 arg1 arg0 a8 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3 hcm_4 hp_5 hga_6 hct_7 hgm_8 hcall_0 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_pipe_connection_lost_L74_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt15 arg1 arg0 a8 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_pipe_data_received_L64_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (Val.int 1) (.bool false)) →
    (ConcreteCompare 88 (arg1) (Val.int 2) (.bool false)) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hcm_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_pipe_data_received_L64_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) hp_3

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup__is_base_error_L244_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BaseException" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "SystemExit" (g11)) →
    (ConcreteGlobalRead (rt6) f "KeyboardInterrupt" (g13)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, .ref (rt6).heap.size])) ([]) ({ rt6 with heap := (rt6).heap.push (.tuple ([g11, g13] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt6 rt16 g1 arg1 g3 call5 g9 g11 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hlg_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup__is_base_error_L244_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 g1 arg1 g3 call5 g9 g11 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt15 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (a13 : Val) (call14 : Val) (a17 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup__on_task_done_L255_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_tasks" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "discard" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "futures" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "future_discard_from_awaited_by" (a11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_parent_task" (a13)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [arg1, a13])) ([]) (rt7) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "_on_completed_fut" (a17)) →
    ((a17 : Val) = Val.none) →
    (ConcreteMethodRead (rt15) (arg1) "cancelled" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt7 rt15 rt22 arg0 a2 m4 arg1 call6 g8 a11 a13 call14 a17 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hlg_8 hga_9 hga_10 hcall_1 hp_14 hga_15 hp_16 hgm_17 hcall_2 hp_21 htr_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt16 := rt15
  let rt18 := rt16
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup__on_task_done_L255_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt15 rt16 rt18 rt22 rt24 arg0 a2 m4 .null arg1 call6 g8 a11 a13 call14 a17 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup_create_task_L206_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_entered" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_taskgroups_py_TaskGroup_create_task_L206_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (rt20 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g11 : Val) (dv13 : Val) (sup15 : Val) (sa17 : Val) (call19 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___del___L124_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "futures" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "_PENDING" (a8)) →
    (ConcreteCompare 88 (a4) (a8) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g11)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv13 rt14) →
    ((dv13 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g11) ((if (33 &&& 2 != 0) || (g11 == .cls "super") then [dv13, arg0] else [])) ([]) (rt14) (rt16) (sup15)) →
    (ConcreteAttrRead2 (rt16) (sup15) "__del__" (sa17)) →
    (ConcreteExtCall2 ext (sa17) ((withSelf (.null) [])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt14 rt16 rt20 cf2 arg0 a4 g5 a8 g11 dv13 sup15 sa17 call19 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hlg_5 hga_6 hcm_7 hlg_8 hp_9 hp_10 hcall_0 hga_12 hcall_1 hp_16
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___del___L124_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt7 rt9 rt12 rt14 rt16 rt18 rt20 cf2 arg0 a4 g5 a8 g11 dv13 sup15 sa17 call19 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 hp_10 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt19 : Rt) (rt23 : Rt) (rt29 : Rt) (rt34 : Rt) (rt37 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (a17 : Val) (call18 : Val) (g20 : Val) (call22 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___eager_start_L256_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_py_swap_current_task" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_loop" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_py_register_eager_task" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_context" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "run" (m14)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_Task__step_run_and_handle_result" (a17)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [a17, .none])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteGlobalRead (rt19) f "_py_unregister_eager_task" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg0])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "_py_swap_current_task" (g24)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_loop" (a27)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [a27, call5])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (2 < f.fast.size) →
    (((((if pyIs (rt29) (call28) (arg0) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteMethodRead (rt29) (arg0) "done" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteTruthy (rt34) (call33) true) →
    (ConcreteAttrWrite (rt34) (rt37) (arg0) "_coro" (.none)) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt6 rt10 rt19 rt23 rt29 rt34 rt37 g1 arg0 a4 call5 g7 call9 a12 m14 a17 call18 g20 call22 g24 a27 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hga_13 hgm_14 hga_15 hcall_2 hp_19 hlg_20 hcall_3 hp_24 hlg_25 hga_26 hcall_4 hp_30 hp_31 hp_32 hgm_33 hcall_5 hp_37 htr_38 hsa_39 hp_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt21 := rt19
  let rt25 := rt23
  let rt26 := rt25
  let rt30 := rt29
  let rt36 := rt34
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___eager_start_L256_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt16 rt19 rt21 rt23 rt25 rt26 rt29 rt30 rt34 rt36 rt37 g1 arg0 a4 call5 g7 call9 a12 m14 .null a17 call18 g20 call22 g24 a27 call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 hp_31 hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) hp_40

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (k_4 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___init___L84_code k_0 k_4)) →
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
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt4 k_0 k_4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___init___L84_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 k_4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (arg0 : Val) (call5 : Val) (m8 : Val) (call10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___wakeup_L368_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "futures" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "future_discard_from_awaited_by" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg1) "result" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteMethodRead (rt11) (arg0) "_Task__step" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 rt11 rt16 g1 a4 arg1 arg0 call5 m8 call10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hgm_13 hcall_2 hp_17 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_Task___wakeup_L368_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 rt12 rt16 g1 a4 arg1 arg0 call5 m8 .null call10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 hp_18

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__AsCompletedIterator___init___L574_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "queues" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__AsCompletedIterator___init___L574_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt19 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (res11 : Val) (m15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__AsCompletedIterator___next___L604_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_todo_left" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_todo_left" (a6)) →
    (ConcreteCompare 148 (a6) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_todo_left" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a10) (Val.int 1) (res11)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (arg0) "_todo_left" (res11)) →
    (ConcreteMethodRead (rt13) (arg0) "_wait_for_one" (m15)) →
    (kwNames (k_1) (rt13) = .ok kw17 (rt13)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.bool true])) (kw17) (rt13) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt13 rt19 k_1 arg0 a2 a6 a10 res11 m15 callkw18 kw17 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hcm_4 hga_5 hbo_6 hsa_7 hgm_8 hp_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__AsCompletedIterator___next___L604_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 rt14 rt19 k_1 arg0 a2 a6 a10 res11 m15 .null callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__GatheringFuture___init___L770_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 9 } (ev3) (rt4))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt4 k_1 cf2 arg2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlge_5
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py__GatheringFuture___init___L770_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_all_tasks_L44_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((arg0 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "events" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_all_tasks_L44_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (rt21 : Rt) (rt26 : Rt) (rt28 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg9 : Val) (arg10 : Val) (arg11 : Val) (arg12 : Val) (arg1 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (dv20 : Val) (m23 : Val) (call25 : Val) (dv27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_gather_L796_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg9)) } = rt2) →
    (9 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg10)) } = rt3) →
    (10 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg11)) } = rt4) →
    (11 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg12)) } = rt5) →
    (12 < f.fast.size) →
    (ConcreteTruthy (rt5) (arg1) false) →
    (ConcreteGlobalRead (rt5) f "events" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "get_event_loop" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (call12) "create_future" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (cellSet (Val.ref (rt4).heap.size) (call17) (rt18) = .ok () rt19) →
    (cellGet (Val.ref (rt4).heap.size) (rt19) = .ok dv20 rt21) →
    ((dv20 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt21) (dv20) "set_result" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.ref (rt21).heap.size])) ([]) ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (cellGet (Val.ref (rt4).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (dv27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt13 rt18 rt19 rt21 rt26 rt28 k_1 k_2 arg0 arg9 arg10 arg11 arg12 arg1 g8 a11 call12 m15 call17 dv20 m23 call25 dv27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 htr_16 hlg_17 hga_18 hcall_0 hp_22 hp_23 hgm_24 hcall_1 hp_28 hp_29 hp_30 hp_31 hgm_32 hcall_2 hp_36 hp_37 hp_38
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt13
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_gather_L796_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt10 rt13 rt14 rt18 rt19 rt21 rt22 rt26 rt28 k_1 k_2 arg0 arg9 arg10 arg11 arg12 arg1 g8 a11 call12 m15 .null call17 dv20 m23 .null call25 dv27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 hp_29 hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_36 hp_37 hp_38

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt11 : Rt) (rt22 : Rt) (rt23 : Rt) (rt25 : Rt) (rt26 : Rt) (rt28 : Rt) (rt33 : Rt) (rt35 : Rt) (k_2 : Val) (arg0 : Val) (arg1 : Val) (arg3 : Val) (g4 : Val) (a7 : Val) (dv8 : Val) (call10 : Val) (g14 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (fn24 : Val) (dv27 : Val) (m30 : Val) (call32 : Val) (dv34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_run_coroutine_threadsafe_L1019_code k_2)) →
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
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "coroutines" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "iscoroutine" (a7)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [dv8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteGlobalRead (rt11) f "concurrent" (g14)) →
    (ConcreteAttrRead2 (rt11) (g14) "futures" (a17)) →
    (ConcreteMethodRead (rt11) (a17) "Future" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt11) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call21) (rt22) = .ok () rt23) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt23 with heap := (rt23).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt2).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn24 rt25) →
    ((setFuncAttrBody 8 (.ref (rt23).heap.size) (fn24) : RM Unit) (rt25) = .ok () rt26) →
    (2 < f.fast.size) →
    (cellGet (Val.ref (rt1).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt28) (dv27) "call_soon_threadsafe" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [fn24])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (cellGet (Val.ref (rt2).heap.size) (rt33) = .ok dv34 rt35) →
    ((dv34 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (dv34) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt11 rt22 rt23 rt25 rt26 rt28 rt33 rt35 k_2 arg0 arg1 arg3 g4 a7 dv8 call10 g14 a17 m19 call21 fn24 dv27 m30 call32 dv34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hga_10 hp_11 hp_12 hcall_0 hp_16 htr_17 hlg_18 hga_19 hgm_20 hcall_1 hp_24 hp_25 hp_26 hp_27 hp_28 hp_29 hp_30 hgm_31 hcall_2 hp_35 hp_36 hp_37
  let rt5 := rt3
  let rt6 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_run_coroutine_threadsafe_L1019_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt26 rt28 rt29 rt33 rt35 k_2 arg0 arg1 arg3 g4 a7 dv8 call10 g14 a17 m19 .null call21 fn24 dv27 m30 .null call32 dv34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 hp_25 hp_26 hp_27 hp_28 hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 hp_36 hp_37

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (rt21 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (g6 : Val) (arg0 : Val) (call8 : Val) (dv11 : Val) (m14 : Val) (call16 : Val) (dv20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_shield_L942_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg5)) } = rt3) →
    (5 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg6)) } = rt4) →
    (6 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg7)) } = rt5) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "ensure_future" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg0])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (cellSet (Val.ref (rt3).heap.size) (call8) (rt9) = .ok () rt10) →
    (cellGet (Val.ref (rt3).heap.size) (rt10) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt12) (dv11) "done" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    (cellGet (Val.ref (rt3).heap.size) (rt17) = .ok dv20 rt21) →
    ((dv20 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (dv20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt9 rt10 rt12 rt17 rt21 k_1 k_2 k_3 arg3 arg4 arg5 arg6 arg7 g6 arg0 call8 dv11 m14 call16 dv20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hlg_16 hcall_0 hp_20 hp_21 hp_22 hp_23 hgm_24 hcall_1 hp_28 htr_29 hp_30 hp_31
  let rt7 := rt5
  let rt13 := rt12
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tasks_py_shield_L942_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt10 rt12 rt13 rt17 rt19 rt21 k_1 k_2 k_3 arg3 arg4 arg5 arg6 arg7 g6 arg0 call8 dv11 m14 .null call16 dv20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) hp_30 hp_31

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt17 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (a15 : Val) (fmt16 : Val) (fmt18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_timeouts_py_Timeout___repr___L76_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) f "_State" (g3)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (g3) "ENTERED" (a6)) →
    (((((if pyIs ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (.str " ") "join" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_state" (a13)) →
    (ConcreteAttrRead2 (rt11) (a13) "value" (a15)) →
    (∀ sv, (a15 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a15) (.null) (rt11) (rt17) (fmt16)) →
    (∀ sv, (call10 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call10) (.null) (rt17) (rt19) (fmt18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.str (String.join (([Val.str "<Timeout [", fmt16, Val.str "]", fmt18, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt11 rt17 rt19 arg0 a2 g3 a6 m8 call10 a13 a15 fmt16 fmt18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hga_12 hga_13 hp_14 hfm_15 hp_16 hfm_17
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_timeouts_py_Timeout___repr___L76_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt14 rt17 rt19 arg0 a2 g3 a6 m8 .null call10 a13 a15 fmt16 fmt18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_15) hp_16 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_17)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (arg15 : Val) (arg16 : Val) (arg17 : Val) (arg18 : Val) (arg0 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__build_tree_L66_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[15]? = some arg15) →
    (f.fast[16]? = some arg16) →
    (f.fast[17]? = some arg17) →
    (f.fast[18]? = some arg18) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg15)) } = rt1) →
    (15 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg16)) } = rt2) →
    (16 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg17)) } = rt3) →
    (17 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg18)) } = rt4) →
    (18 < f.fast.size) →
    (ConcreteMethodErr (rt4) (rt6) (arg0) "items" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 7 } (ev5) (rt6))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt6 k_1 arg15 arg16 arg17 arg18 arg0 ev5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hgme_13
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__build_tree_L66_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt6 k_1 arg15 arg16 arg17 arg18 arg0 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_13)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt13 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (ev12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__find_cycles_L117_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg4)) } = rt4) →
    (4 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg5)) } = rt5) →
    (5 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg6)) } = rt6) →
    (6 < f.fast.size) →
    ({ (rt6) with heap := (rt6).heap.push (.cell (arg7)) } = rt7) →
    (7 < f.fast.size) →
    ({ (rt7) with heap := (rt7).heap.push (.cell (arg8)) } = rt8) →
    (8 < f.fast.size) →
    (cellSet (Val.ref (rt3).heap.size) (Val.int 0) (rt8) = .ok () rt9) →
    (cellSet (Val.ref (rt2).heap.size) (Val.int 1) (rt9) = .ok () rt10) →
    (cellSet (Val.ref (rt1).heap.size) (Val.int 2) (rt10) = .ok () rt11) →
    (ConcreteGlobalMiss (rt11) (rt13) f "defaultdict" (ev12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .error (.exc (ev12)) (excFinalRt P { f with instrPtr := 17 } (ev12) (rt13))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt13 k_1 k_2 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 ev12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 hlge_27
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__find_cycles_L117_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt13 k_1 k_2 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 ev12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_27)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__roots_L104_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "values" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py__roots_L104_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg1 : Val) (arg2 : Val) (arg9 : Val) (arg10 : Val) (arg11 : Val) (arg12 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py_build_async_tree_L152_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg9)) } = rt3) →
    (9 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg10)) } = rt4) →
    (10 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg11)) } = rt5) →
    (11 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg12)) } = rt6) →
    (12 < f.fast.size) →
    (ConcreteGlobalMiss (rt6) (rt8) f "_index" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 8 } (ev7) (rt8))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_1 k_2 k_3 arg1 arg2 arg9 arg10 arg11 arg12 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hlge_18
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py_build_async_tree_L152_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_1 k_2 k_3 arg1 arg2 arg9 arg10 arg11 arg12 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_18)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py_build_task_table_L183_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_index" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_tools_py_build_task_table_L183_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_transports_py__FlowControlMixin__maybe_pause_protocol_L279_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_write_buffer_size" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_high_water" (a7)) →
    (ConcreteCompare 58 (call4) (a7) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22i.w22i_Lib_asyncio_transports_py__FlowControlMixin__maybe_pause_protocol_L279_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 arg0 m2 .null call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard183_bridge_count : Nat := 75
def shard183_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard183_bridge_thm : shard183_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-183"
    pyFile := "Lib/asyncio/base_subprocess.py"
    pyFns := ["libBridgesExt_shard_183"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (58 ok, 17 err; 29 pure, 46 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt183.lean"
    status := .proven
    prop := ``shard183_bridge_spec
    thm := some ``shard183_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt183
