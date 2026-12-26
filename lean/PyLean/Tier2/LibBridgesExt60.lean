import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave10a
import PyLean.Bytecode.Wave10b
import PyLean.Bytecode.Wave10c
import PyLean.Bytecode.Wave10d
import PyLean.Bytecode.Wave10e

/-!
PyLean.Tier2.LibBridgesExt60 — Auto-generated ConcreteBridgeExt2 Shards (Shard 60, 58 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt60

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Barrier___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Barrier___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Barrier__exit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_count" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Barrier__exit_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Event___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "collections" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "deque" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_waiters" (call5)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_value" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt6 rt7 rt8 g1 a4 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Event___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 g1 a4 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Semaphore___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_locks_py_Semaphore___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (rt17 : Rt) (rt18 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (a20 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__close_self_pipe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_self_reading_future" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssock" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "close" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_ssock" (.none)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_csock" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "close" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_csock" (.none)) →
    (ConcreteAttrRead2 (rt18) (arg0) "_internal_fds" (a20)) →
    (ConcreteBinOp2 (rt18) 23 (a20) (Val.int 1) (res21)) →
    (ConcreteAttrWrite (rt18) (rt23) (arg0) "_internal_fds" (res21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt9 rt10 rt17 rt18 rt23 arg0 a2 a4 m6 call8 a12 m14 call16 a20 res21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hsa_9 hga_10 hgm_11 hcall_1 hp_15 hsa_16 hga_17 hbo_18 hsa_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt10
  let rt13 := rt11
  let rt19 := rt18
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__close_self_pipe_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt11 rt13 rt17 rt18 rt19 rt22 rt23 arg0 a2 a4 m6 .null call8 a12 m14 .null call16 a20 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__make_self_pipe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "socket" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__make_self_pipe_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__set_extra_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_extra" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (.str "pipe") (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt3 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hsi_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__set_extra_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_3)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (a12 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport__make_empty_waiter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_empty_waiter" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_loop" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "create_future" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_empty_waiter" (call8)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_write_fut" (a12)) →
    (a12 ≠ .none) →
    (ConcreteAttrRead2 (rt10) (arg0) "_empty_waiter" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (a14) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt9 rt10 arg0 a2 a4 m6 call8 a12 a14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hsa_9 hga_10 hp_11 hga_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport__make_empty_waiter_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt11 rt13 arg0 a2 a4 m6 .null call8 a12 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport__data_received_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_paused" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10a.w10a_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport__data_received_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (fmt7 : Val) (m10 : Val) (call12 : Val) (fmt14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_queues_py_Queue___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (call3) "__name__" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    (ConcreteMethodRead (rt8) (arg0) "_format" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (∀ sv, (call12) ≠ .str sv) →
    (ConcreteExtFormat ext (call12) (.null) (rt13) (rt15) (fmt14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.str (String.join (([Val.str "<", fmt7, Val.str " ", fmt14, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 rt8 rt13 rt15 g1 arg0 call3 a6 fmt7 m10 call12 fmt14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hp_7 hfm_8 hgm_9 hcall_1 hp_13 hp_14 hfm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_queues_py_Queue___str___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt13 rt15 g1 arg0 call3 a6 fmt7 m10 .null call12 fmt14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_15)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_runners_py_Runner___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CREATED" (a4)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_state" (a4)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_debug" (arg1)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_loop_factory" (arg2)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_loop" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_context" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_interrupt_count" (Val.int 0)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_set_event_loop" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt5 rt6 rt7 rt8 rt9 rt10 rt11 g1 a4 arg0 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_runners_py_Runner___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt6 rt7 rt8 rt9 rt10 rt11 g1 a4 arg0 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_runners_py_Runner__on_sigint_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_interrupt_count" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_runners_py_Runner__on_sigint_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt19 : Rt) (rt20 : Rt) (rt27 : Rt) (rt28 : Rt) (rt33 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (call9 : Val) (call11 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (a30 : Val) (res31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__close_self_pipe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_remove_reader" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssock" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "fileno" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "_ssock" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "close" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "_ssock" (.none)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_csock" (a22)) →
    (ConcreteMethodRead (rt20) (a22) "close" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "_csock" (.none)) →
    (ConcreteAttrRead2 (rt28) (arg0) "_internal_fds" (a30)) →
    (ConcreteBinOp2 (rt28) 23 (a30) (Val.int 1) (res31)) →
    (ConcreteAttrWrite (rt28) (rt33) (arg0) "_internal_fds" (res31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt10 rt12 rt19 rt20 rt27 rt28 rt33 arg0 m2 a5 m7 call9 call11 a14 m16 call18 a22 m24 call26 a30 res31 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hga_12 hgm_13 hcall_2 hp_17 hsa_18 hga_19 hgm_20 hcall_3 hp_24 hsa_25 hga_26 hbo_27 hsa_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt13 := rt12
  let rt15 := rt13
  let rt21 := rt20
  let rt23 := rt21
  let rt29 := rt28
  let rt32 := rt29
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__close_self_pipe_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt10 rt12 rt13 rt15 rt19 rt20 rt21 rt23 rt27 rt28 rt29 rt32 rt33 arg0 m2 .null a5 m7 .null call9 call11 a14 m16 .null call18 a22 m24 .null call26 a30 res31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_self_pipe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "socket" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_self_pipe_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py__SelectorSocketTransport__adjust_leftover_buffer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_buffer_size" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a2) (arg1) (res3)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_buffer_size" (res3)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_buffer" (a7)) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt5) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt5 arg0 a2 arg1 res3 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hbo_3 hsa_4 hga_5 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py__SelectorSocketTransport__adjust_leftover_buffer_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt6 rt9 arg0 a2 arg1 res3 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_7)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (a12 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py__SelectorSocketTransport__make_empty_waiter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_empty_waiter" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_loop" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "create_future" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_empty_waiter" (call8)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_buffer" (a12)) →
    (ConcreteTruthy (rt10) (a12) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_empty_waiter" (a16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (a16) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 rt10 arg0 a2 a4 m6 call8 a12 a16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hsa_9 hga_10 htr_11 hga_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_selector_events_py__SelectorSocketTransport__make_empty_waiter_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt11 rt14 rt15 arg0 a2 a4 m6 .null call8 a12 a16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (arg1 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_sslproto_py_add_flowcontrol_defaults_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg0 = .none) →
    (arg1 = .none) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 5 (arg2) (.int (1024)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 12 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg0 arg1 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hboe_5
  have hw := (PyLean.Bytecode.Wave10b.w10b_Lib_asyncio_sslproto_py_add_flowcontrol_defaults_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 arg1 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_5)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__check_handshake_timeout_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__check_handshake_timeout_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__check_shutdown_timeout_code)) →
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
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt arg0 a2 g3 a6 g7 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hct_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a6, a10] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__check_shutdown_timeout_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt12 arg0 a2 g3 a6 g7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__control_app_writing_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_get_write_buffer_size" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__control_app_writing_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__control_ssl_reading_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_get_read_buffer_size" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__control_ssl_reading_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__do_read__buffered_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_app_protocol_get_buffer" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__do_read__buffered_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_3)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__do_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "WRAPPED" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLProtocolState" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "FLUSHING" (a10)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt arg0 a2 g3 a6 g7 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hct_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a6, a10] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__do_read_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt12 arg0 a2 g3 a6 g7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__get_extra_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_extra" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_extra" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (arg1) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt arg1 arg0 a2 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hga_4 hbo_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__get_extra_info_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 arg1 arg0 a2 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__set_state_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "SSLProtocolState" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__set_state_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt19 : Rt) (rt30 : Rt) (rt31 : Rt) (rt36 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m12 : Val) (g14 : Val) (a17 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (a26 : Val) (a28 : Val) (call29 : Val) (m33 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__start_handshake_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_loop" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get_debug" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_handshake_start_time" (.none)) →
    (ConcreteMethodRead (rt10) (arg0) "_set_state" (m12)) →
    (ConcreteGlobalRead (rt10) f "SSLProtocolState" (g14)) →
    (ConcreteAttrRead2 (rt10) (g14) "DO_HANDSHAKE" (a17)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a17])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "_loop" (a21)) →
    (ConcreteMethodRead (rt19) (a21) "call_later" (m23)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_ssl_handshake_timeout" (a26)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_check_handshake_timeout" (a28)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [a26, a28])) ([]) (rt19) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_handshake_timeout_handle" (call29)) →
    (ConcreteMethodRead (rt31) (arg0) "_do_handshake" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt7 rt10 rt19 rt30 rt31 rt36 arg0 a2 m4 call6 m12 g14 a17 call18 a21 m23 a26 a28 call29 m33 call35 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 htr_7 hsa_8 hgm_9 hlg_10 hga_11 hcall_1 hp_15 hga_16 hgm_17 hga_18 hga_19 hcall_2 hp_23 hsa_24 hgm_25 hcall_3 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt10
  let rt15 := rt11
  let rt16 := rt15
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt22
  let rt27 := rt25
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__start_handshake_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt11 rt15 rt16 rt19 rt20 rt22 rt25 rt27 rt30 rt31 rt32 rt36 arg0 a2 m4 .null call6 m12 .null g14 a17 call18 a21 m23 .null a26 a28 call29 m33 .null call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (g11 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__start_shutdown_code)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt arg0 a2 g3 a6 g7 a10 g11 a14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hga_7 hct_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := { rt13 with heap := (rt13).heap.push (.tuple ([a6, a10, a14] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__start_shutdown_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 arg0 a2 g3 a6 g7 a10 g11 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__write_appdata_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol__write_appdata_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_buffer_updated_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_incoming" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_buffer_updated_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_connection_lost_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_write_backlog" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_connection_lost_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_get_buffer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcme_2
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_get_buffer_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_pause_writing_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_writing_paused" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_ssl_writing_paused" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt5 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_pause_writing_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_resume_writing_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_writing_paused" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_ssl_writing_paused" (.bool false)) →
    (ConcreteMethodRead (rt5) (arg0) "_process_outgoing" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt5 rt10 arg0 a2 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py_SSLProtocol_resume_writing_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt6 rt10 arg0 a2 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py__SSLProtocolTransport_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_ssl_protocol" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt5 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_sslproto_py__SSLProtocolTransport_close_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (a7 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_streams_py_FlowControlMixin_pause_writing_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_paused" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_paused" (.bool true)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_loop" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "get_debug" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt5 rt12 arg0 a2 a7 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3 hga_4 hgm_5 hcall_0 hp_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt8 := rt6
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_streams_py_FlowControlMixin_pause_writing_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt6 rt8 rt12 rt14 arg0 a2 a7 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt18 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (m12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (cv7 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_streams_py_StreamWriter___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_transport" (a6)) →
    (ConcreteExtRepr ext (a6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (.str cv7)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt8 with heap := (rt8).heap.push (.list [a4, .str (String.join (([Val.str "transport=", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))].toArray) }) (arg0) "_reader" (a10)) →
    (a10 = .none) →
    (ConcreteMethodRead ({ rt8 with heap := (rt8).heap.push (.list [a4, .str (String.join (([Val.str "transport=", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))].toArray) }) (.str "<{}>") "format" (m12)) →
    (ConcreteMethodRead ({ rt8 with heap := (rt8).heap.push (.list [a4, .str (String.join (([Val.str "transport=", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))].toArray) }) (.str " ") "join" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.ref (rt8).heap.size])) ([]) ({ rt8 with heap := (rt8).heap.push (.list [a4, .str (String.join (([Val.str "transport=", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))].toArray) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt8 rt18 rt20 arg0 a2 a4 a6 a10 m12 m15 call17 call19 cv7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3 hrp_4 hp_5 hga_6 hp_7 hgm_8 hgm_9 hcall_0 hp_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := { rt8 with heap := (rt8).heap.push (.list [a4, .str (String.join (([Val.str "transport=", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))].toArray) }
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave10c.w10c_Lib_asyncio_streams_py_StreamWriter___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt11 rt14 rt18 rt20 arg0 a2 a4 a6 a10 m12 .null m15 .null call17 call19 cv7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader__replace_transport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_transport" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_transport" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt3 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hsa_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader__replace_transport_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader_set_transport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_transport" (a2)) →
    (a2 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_transport" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt3 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hsa_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_streams_py_StreamReader_set_transport_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (fmt5 : Val) (a8 : Val) (fmt9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_subprocess_py_Process___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (∀ sv, (a4) ≠ .str sv) →
    (ConcreteExtFormat ext (a4) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (fmt5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "pid" (a8)) →
    (∀ sv, (a8) ≠ .str sv) →
    (ConcreteExtFormat ext (a8) (.null) (rt6) (rt10) (fmt9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([Val.str "<", fmt5, Val.str " ", fmt9, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt10 arg0 a2 a4 fmt5 a8 fmt9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hfm_4 hga_5 hp_6 hfm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_subprocess_py_Process___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 arg0 a2 a4 fmt5 a8 fmt9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_7)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_subprocess_py_SubprocessStreamProtocol__maybe_close_transport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_subprocess_py_SubprocessStreamProtocol__maybe_close_transport_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CREATED" (a4)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_state" (a4)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_timeout_handler" (.none)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_task" (.none)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_when" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt5 rt6 rt7 rt8 g1 a4 arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hsa_4 hsa_5 hsa_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt6 rt7 rt8 g1 a4 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (g14 : Val) (a17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout__on_timeout_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "ENTERED" (a6)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_task" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "cancel" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteGlobalRead (rt13) f "_State" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "EXPIRING" (a17)) →
    (ConcreteAttrWrite (rt13) (rt18) (arg0) "_state" (a17)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_timeout_handler" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt13 rt18 rt19 arg0 a2 g3 a6 a8 m10 call12 g14 a17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hp_4 hga_5 hgm_6 hcall_0 hp_10 hlg_11 hga_12 hsa_13 hsa_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout__on_timeout_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt13 rt15 rt16 rt18 rt19 arg0 a2 g3 a6 a8 m10 .null call12 g14 a17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout_expired_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout_expired_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (arg1 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout_reschedule_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "ENTERED" (a6)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (a6) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_when" (arg1)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_timeout_handler" (a9)) →
    (a9 = .none) →
    (arg1 = .none) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_timeout_handler" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt7 rt10 arg0 a2 g3 a6 arg1 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hp_5 hsa_6 hga_7 hp_8 hp_9 hsa_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_timeouts_py_Timeout_reschedule_wp.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt8 rt10 arg0 a2 g3 a6 arg1 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) hp_8 hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_transports_py__FlowControlMixin__maybe_pause_protocol_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_write_buffer_size" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_transports_py__FlowControlMixin__maybe_pause_protocol_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_trsock_py_TransportSocket___getstate___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TypeError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_trsock_py_TransportSocket___getstate___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_trsock_py_TransportSocket___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "fileno" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10d.w10d_Lib_asyncio_trsock_py_TransportSocket___repr___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__ThreadedChildWatcher__do_waitpid_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 148 (arg2) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__ThreadedChildWatcher__do_waitpid_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt18 : Rt) (rt20 : Rt) (rt23 : Rt) (rt26 : Rt) (rt31 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (arg0 : Val) (a12 : Val) (g13 : Val) (a16 : Val) (call17 : Val) (fmt19 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw22 : Val) (a25 : Val) (m28 : Val) (call30 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__ThreadedChildWatcher_add_child_handler_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get_running_loop" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "threading" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "Thread" (a10)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_do_waitpid" (a12)) →
    (ConcreteGlobalRead (rt6) f "next" (g13)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_pid_counter" (a16)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [a16])) ([]) (rt6) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (∀ sv, (call17) ≠ .str sv) →
    (ConcreteExtFormat ext (call17) (.null) (rt18) (rt20) (fmt19)) →
    (kwNames (k_1) ({ rt20 with heap := (rt20).heap.push (.tuple ([call5, arg1, arg2, arg3] : List Val).toArray) }) = .ok kw21 ({ rt20 with heap := (rt20).heap.push (.tuple ([call5, arg1, arg2, arg3] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [a12, .str (String.join (([Val.str "asyncio-waitpid-", fmt19] : List Val).map fun | Val.str sv => sv | _ => "")), .ref (rt20).heap.size, .bool true])) (kw21) ({ rt20 with heap := (rt20).heap.push (.tuple ([call5, arg1, arg2, arg3] : List Val).toArray) }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt23) (arg0) "_threads" (a25)) →
    (ConcreteSetItem (rt23) (rt26) (a25) (arg1) (callkw22)) →
    (ConcreteMethodRead (rt26) (callkw22) "start" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt6 rt18 rt20 rt23 rt26 rt31 k_1 g1 a4 call5 g7 a10 arg0 a12 g13 a16 call17 fmt19 arg1 arg2 arg3 callkw22 a25 m28 call30 kw21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hga_13 hlg_14 hga_15 hcall_1 hp_19 hp_20 hfm_21 hp_22 hcall_2 hp_26 hp_27 hga_28 hsi_29 hgm_30 hcall_3 hp_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt15 := rt14
  let rt24 := rt23
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__ThreadedChildWatcher_add_child_handler_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt18 rt20 rt23 rt24 rt26 rt27 rt31 k_1 g1 a4 call5 g7 a10 arg0 a12 g13 a16 call17 fmt19 arg1 arg2 arg3 callkw22 a25 m28 .null call30 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_21) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixSelectorEventLoop_remove_signal_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixSelectorEventLoop_remove_signal_handler_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixSubprocessTransport__start_code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (8 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "subprocess" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 k_9 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixSubprocessTransport__start_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_9 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixWritePipeTransport__write_ready_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_buffer" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_asyncio_unix_events_py__UnixWritePipeTransport__write_ready_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py_Bdb___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py_Bdb___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (g1 : Val) (a4 : Val) (a6 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "monitoring" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "DEBUGGER_ID" (a6)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_tool_id" (a6)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_name" (.str "bdbtracer")) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_tracefunc" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_disable_current_event" (.bool false)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_tracing_thread" (.none)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_enabled" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt7 rt8 rt9 rt10 rt11 rt12 g1 a4 a6 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 rt8 rt9 rt10 rt11 rt12 g1 a4 a6 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg4 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_jump_callback_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 148 (arg4) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 arg4 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcme_2
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_jump_callback_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg4 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_2)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_restart_events_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_restart_events_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_update_local_events_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10e.w10e_Lib_bdb_py__MonitoringTracer_update_local_events_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec)))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, b_57_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard60_bridge_count : Nat := 58
def shard60_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard60_bridge_thm : shard60_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-60"
    pyFile := "Lib/asyncio/locks.py"
    pyFns := ["libBridgesExt_shard_60"]
    statement := "ConcreteBridgeExt2 bridges for 58 real Lib functions (27 ok, 31 err; 45 pure, 13 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt60.lean"
    status := .proven
    prop := ``shard60_bridge_spec
    thm := some ``shard60_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt60
