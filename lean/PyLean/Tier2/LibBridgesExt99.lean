import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17q
import PyLean.Bytecode.Wave17r
import PyLean.Bytecode.Wave17s
import PyLean.Bytecode.Wave17t
import PyLean.Bytecode.Wave17u

/-!
PyLean.Tier2.LibBridgesExt99 — Auto-generated ConcreteBridgeExt2 Shards (Shard 99, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt99

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_loop" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_ssl_protocol" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_closed" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hsa_5
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__pause_reading_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_app_reading_paused" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__pause_reading_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__set_app_protocol_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_app_protocol" (arg1)) →
    (ConcreteGlobalRead (rt1) f "hasattr" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, .str "get_buffer"])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "_app_protocol_is_buffer" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt1 rt5 rt8 arg1 arg0 g2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hcall_0 hp_7 htr_8 hsa_9
  let rt3 := rt1
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__set_app_protocol_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 arg1 arg0 g2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol_eof_received_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_eof_received" (.bool true) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol_eof_received_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py__SSLProtocolTransport__force_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_closed" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_ssl_protocol" (a3)) →
    (a3 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hp_3
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py__SSLProtocolTransport__force_close_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_loop" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_paused" (.bool false)) →
    (ConcreteGlobalRead (rt2) f "collections" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "deque" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_drain_waiters" (call7)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_connection_lost" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt1 rt2 rt8 rt9 rt10 arg1 arg0 g3 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hlg_5 hga_6 hcall_0 hp_10 hsa_11 hsa_12
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt9 rt10 arg1 arg0 g3 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin_connection_lost_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_connection_lost" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_paused" (a3)) →
    (ConcreteTruthy (rt1) (a3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 htr_3
  let rt2 := rt1
  let rt5 := rt2
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin_connection_lost_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin_resume_writing_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_paused" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_FlowControlMixin_resume_writing_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (m3 : Val) (call5 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol__replace_transport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_transport" (arg1)) →
    (ConcreteMethodRead (rt1) (arg1) "get_extra_info" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [.str "sslcontext"])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_over_ssl" (.bool (((if pyIs (rt6) (call5) (.none) then 1 else 0) ^^^ 1) != 0))) →
    (ConcreteAttrRead2 (rt7) (arg0) "_stream_reader" (a9)) →
    (2 < f.fast.size) →
    (a9 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt1 rt6 rt7 arg1 arg0 m3 call5 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hsa_8 hga_9 hp_10 hp_11
  let rt2 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol__replace_transport_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt8 arg1 arg0 m3 .null call5 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 hp_11

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (g14 : Val) (dv16 : Val) (sup18 : Val) (sa20 : Val) (arg1 : Val) (call22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol_connection_lost_code)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stream_reader" (a4)) →
    (2 < f.fast.size) →
    (a4 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "done" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteGlobalRead (rt11) f "super" (g14)) →
    (cellGet (cf2) (rt11) = .ok dv16 rt17) →
    (dv16 ≠ .null) →
    (ConcreteExtCall2 ext (g14) ((if (29 &&& 2 != 0) || (g14 == .cls "super") then [dv16, arg0] else [])) ([]) (rt17) (rt19) (sup18)) →
    (ConcreteAttrRead2 (rt19) (sup18) "connection_lost" (sa20)) →
    (ConcreteExtCall2 ext (sa20) ((withSelf (.null) [arg1])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_stream_reader_wr" (.none)) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_task" (.none)) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "_transport" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt11 rt17 rt19 rt23 rt24 rt25 rt26 cf2 arg0 a4 a6 m8 call10 g14 dv16 sup18 sa20 arg1 call22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hp_6 hp_7 hga_8 hgm_9 hcall_0 hp_13 htr_14 hlg_15 hp_16 hp_17 hcall_1 hga_19 hcall_2 hp_23 hsa_24 hsa_25 hsa_26
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt7 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol_connection_lost_wp.2.1) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt25 rt26 cf2 arg0 a4 a6 m8 .null call10 g14 dv16 sup18 sa20 arg1 call22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 hp_17 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "StreamReader"] : List Val).toArray) }) (rt2) (arg0) "_buffer" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader___repr___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (arg0 : Val) (m3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader_feed_eof_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_eof" (.bool true)) →
    (ConcreteMethodRead (rt1) (arg0) "_wakeup_waiter" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt1 rt6 arg0 m3 call5 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hgm_2 hcall_0 hp_6
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader_feed_eof_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 arg0 m3 .null call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader_set_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_exception" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_waiter" (a3)) →
    (2 < f.fast.size) →
    (a3 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt1 arg1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hp_4 hp_5
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReader_set_exception_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 hp_5

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt11 : Rt) (rt12 : Rt) (rt19 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a14 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamWriter___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_transport" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_protocol" (arg2)) →
    (arg3 = .none) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_reader" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_loop" (arg4)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_loop" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "create_future" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_complete_fut" (call10)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_complete_fut" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "set_result" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.none])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt11 rt12 rt19 arg1 arg0 arg2 arg3 arg4 a6 m8 call10 a14 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hp_7 hsa_8 hsa_9 hga_10 hgm_11 hcall_0 hp_15 hsa_16 hga_17 hgm_18 hcall_1 hp_22
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamWriter___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt11 rt12 rt13 rt15 rt19 arg1 arg0 arg2 arg3 arg4 a6 m8 .null call10 a14 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt18 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (m12 : Val) (m15 : Val) (call17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_subprocess_py_SubprocessStreamProtocol___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "stdin" (a6)) →
    (a6 = .none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "stdout" (a8)) →
    (a8 = .none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "stderr" (a10)) →
    (a10 = .none) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (.str "<{}>") "format" (m12)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (.str " ") "join" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt18 rt20 arg0 a2 a4 a6 a8 a10 m12 m15 call17 call19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hp_5 hga_6 hp_7 hga_8 hp_9 hgm_10 hgm_11 hcall_0 hp_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := { rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_subprocess_py_SubprocessStreamProtocol___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt14 rt18 rt20 arg0 a2 a4 a6 a8 a10 m12 .null m15 .null call17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (arg0 : Val) (m3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_process_exited_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_process_exited" (.bool true)) →
    (ConcreteMethodRead (rt1) (arg0) "_maybe_close_transport" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt1 rt6 arg0 m3 call5 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hgm_2 hcall_0 hp_6
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_subprocess_py_SubprocessStreamProtocol_process_exited_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 arg0 m3 .null call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (arg0 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_entered" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_exiting" (.bool false)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_aborting" (.bool false)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_loop" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_parent_task" (.none)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_parent_cancel_requested" (.bool false)) →
    (ConcreteGlobalRead (rt6) f "set" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_tasks" (call9)) →
    (ConcreteAttrWrite ({ rt11 with heap := (rt11).heap.push (.list ([] : List Val).toArray) }) (rt12) (arg0) "_errors" (.ref (rt11).heap.size)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_base_error" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_on_completed_fut" (.none)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_cancel_on_enter" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt10 rt11 rt12 rt13 rt14 rt15 arg0 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hlg_7 hcall_0 hp_11 hsa_12 hsa_13 hsa_14 hsa_15 hsa_16
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 rt10 rt11 rt12 rt13 rt14 rt15 arg0 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt21 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (a14 : Val) (m18 : Val) (call20 : Val) (fmt22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "_tasks" (a2)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a2) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "_errors" (a6)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a6) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "_aborting" (a10)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a10) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "_entered" (a14)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a14) false) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (.str " ") "join" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ sv, (call20) ≠ .str sv) →
    (ConcreteExtFormat ext (call20) (.null) (rt21) (rt23) (fmt22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.str (String.join (([Val.str "<TaskGroup", fmt22, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt21 rt23 arg0 a2 a6 a10 a14 m18 call20 fmt22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 htr_5 hga_6 htr_7 hga_8 htr_9 hgm_10 hcall_0 hp_14 hp_15 hp_16 hfm_17
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup___repr___wp.2.2.2.2.2.2.2.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt21 rt23 arg0 a2 a6 a10 a14 m18 .null call20 fmt22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_17)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup__abort_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_aborting" (.bool true) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_taskgroups_py_TaskGroup__abort_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tasks_py__AsCompletedIterator___next___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_todo_left" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tasks_py__AsCompletedIterator___next___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py__get_awaited_by_tasks_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py__get_awaited_by_tasks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py_display_awaited_by_tasks_table_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_get_awaited_by_tasks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py_display_awaited_by_tasks_table_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py_display_awaited_by_tasks_tree_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_get_awaited_by_tasks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py_display_awaited_by_tasks_tree_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_transports_py_BaseTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_extra" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_transports_py_BaseTransport___init___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_transports_py__FlowControlMixin___init___code)) →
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
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_transports_py__FlowControlMixin___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_transports_py__FlowControlMixin__set_write_buffer_limits_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg1 = .none) →
    (arg2 ≠ .none) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 5 (Val.int 4) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 15 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg1 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hboe_4
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_transports_py__FlowControlMixin__set_write_buffer_limits_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_4)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (mp8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__ThreadedChildWatcher___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "itertools" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "count" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_pid_counter" (call5)) →
    (mkDict (rt7) = .ok mp8 rt9) →
    (ConcreteAttrWrite (rt9) (rt11) (arg0) "_threads" (mp8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 rt7 rt9 rt11 g1 a4 call5 arg0 mp8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7 hp_8 hsa_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__ThreadedChildWatcher___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt11 g1 a4 call5 arg0 mp8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) hp_8 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt13 : Rt) (ev1 : Val) (g3 : Val) (arg2 : Val) (g8 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__ThreadedChildWatcher__reap_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ChildProcessError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (3 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "logger" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "warning" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [.str "Unknown child process pid %d, will report returncode 255", arg2])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.ref (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt13)).heap.size) { { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt13) with heap := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt13)).heap.push (.tuple ([arg2, Val.int 255] : List Val).toArray) } with pyRecursionRemaining := ({ setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt13) with heap := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt13)).heap.push (.tuple ([arg2, Val.int 255] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt2 rt5 rt7 rt13 ev1 g3 arg2 g8 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hga_8 hcall_0 hp_12
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := rt7
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__ThreadedChildWatcher__reap_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt13 ev1 g3 arg2 g8 a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt10 : Rt) (rt19 : Rt) (arg0 : Val) (a3 : Val) (m5 : Val) (a8 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (a17 : Val) (arg1 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport__close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_closing" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_loop" (a3)) →
    (ConcreteMethodRead (rt1) (a3) "_remove_reader" (m5)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_fileno" (a8)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [a8])) ([]) (rt1) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_loop" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "call_soon" (m14)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_call_connection_lost" (a17)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [a17, arg1])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt1 rt10 rt19 arg0 a3 m5 a8 call9 a12 m14 a17 arg1 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hga_10 hgm_11 hga_12 hcall_1 hp_16
  let rt2 := rt1
  let rt4 := rt2
  let rt7 := rt4
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport__close_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt7 rt10 rt11 rt13 rt16 rt19 arg0 a3 m5 .null a8 call9 a12 m14 .null a17 arg1 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport__fatal_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport__fatal_error_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop___init___code)) →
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
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__check_signal_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "signal" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "valid_signals" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteContains (rt14) (call13) (arg1) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt6 rt14 g1 arg1 g3 call5 g9 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hga_9 hcall_1 hp_13 hct_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__check_signal_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 g1 arg1 g3 call5 g9 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_14)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (dv9 : Val) (sup11 : Val) (sa13 : Val) (call15 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__stop_serving_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unix_server_sockets" (a4)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) (arg1) false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g7)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (ConcreteExtCall2 ext (g7) ((if (13 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else [])) ([]) (rt10) (rt12) (sup11)) →
    (ConcreteAttrRead2 (rt12) (sup11) "_stop_serving" (sa13)) →
    (ConcreteExtCall2 ext (sa13) ((withSelf (.null) [arg1])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt10 rt12 rt16 cf2 arg1 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hct_6 hp_7 hlg_8 hp_9 hp_10 hcall_0 hga_12 hcall_1 hp_16
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt8 := rt6
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__stop_serving_wp.2.1) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt10 rt12 rt14 rt16 cf2 arg1 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 hp_10 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt21 : Rt) (rt26 : Rt) (rt37 : Rt) (rt39 : Rt) (rt45 : Rt) (rt48 : Rt) (rt56 : Rt) (rt62 : Rt) (g1 : Val) (a4 : Val) (arg2 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (arg0 : Val) (m18 : Val) (arg1 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (g27 : Val) (a30 : Val) (a32 : Val) (m34 : Val) (call36 : Val) (call38 : Val) (g40 : Val) (a43 : Val) (arg3 : Val) (call44 : Val) (a47 : Val) (g49 : Val) (a52 : Val) (g53 : Val) (call55 : Val) (g57 : Val) (a60 : Val) (call61 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop_add_signal_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "coroutines" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "iscoroutine" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "coroutines" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "_iscoroutinefunction" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [arg2])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteMethodRead (rt14) (arg0) "_check_signal" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg1])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (arg0) "_check_closed" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "signal" (g27)) →
    (ConcreteAttrRead2 (rt26) (g27) "set_wakeup_fd" (a30)) →
    (ConcreteAttrRead2 (rt26) (arg0) "_csock" (a32)) →
    (ConcreteMethodRead (rt26) (a32) "fileno" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt26) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (a30) ((withSelf (.null) [call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteGlobalRead (rt39) f "events" (g40)) →
    (ConcreteAttrRead2 (rt39) (g40) "Handle" (a43)) →
    (ConcreteExtCall2 ext (a43) ((withSelf (.null) [arg2, arg3, arg0, .none])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt45) (arg0) "_signal_handlers" (a47)) →
    (ConcreteSetItem (rt45) (rt48) (a47) (arg1) (call44)) →
    (ConcreteGlobalRead (rt48) f "signal" (g49)) →
    (ConcreteAttrRead2 (rt48) (g49) "signal" (a52)) →
    (ConcreteGlobalRead (rt48) f "_sighandler_noop" (g53)) →
    (ConcreteExtCall2 ext (a52) ((withSelf (.null) [arg1, g53])) ([]) (rt48) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteGlobalRead (rt56) f "signal" (g57)) →
    (ConcreteAttrRead2 (rt56) (g57) "siginterrupt" (a60)) →
    (ConcreteExtCall2 ext (a60) ((withSelf (.null) [arg1, .bool false])) ([]) (rt56) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 65) f none rt = .ok (.none) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt14 rt21 rt26 rt37 rt39 rt45 rt48 rt56 rt62 g1 a4 arg2 call5 g9 a12 call13 arg0 m18 arg1 call20 m23 call25 g27 a30 a32 m34 call36 call38 g40 a43 arg3 call44 a47 g49 a52 g53 call55 g57 a60 call61 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 htr_10 hlg_11 hga_12 hcall_1 hp_16 htr_17 hgm_18 hcall_2 hp_22 hgm_23 hcall_3 hp_27 hlg_28 hga_29 hga_30 hgm_31 hcall_4 hp_35 hcall_5 hp_39 hlg_40 hga_41 hcall_6 hp_45 hp_46 hga_47 hsi_48 hlg_49 hga_50 hlg_51 hcall_7 hp_55 hlg_56 hga_57 hcall_8 hp_61
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt22 := rt21
  let rt28 := rt26
  let rt29 := rt28
  let rt31 := rt29
  let rt33 := rt31
  let rt41 := rt39
  let rt42 := rt41
  let rt46 := rt45
  let rt50 := rt48
  let rt51 := rt50
  let rt54 := rt51
  let rt58 := rt56
  let rt59 := rt58
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixSelectorEventLoop_add_signal_handler_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 rt17 rt21 rt22 rt26 rt28 rt29 rt31 rt33 rt37 rt39 rt41 rt42 rt45 rt46 rt48 rt50 rt51 rt54 rt56 rt58 rt59 rt62 g1 a4 arg2 call5 g9 a12 call13 arg0 m18 .null arg1 call20 m23 .null call25 g27 a30 a32 m34 .null call36 call38 g40 a43 arg3 call44 a47 g49 a52 g53 call55 g57 a60 call61
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45 hp_46 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_48) (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 (concrete_loadGlobal_of_read _ _ _ _ hlg_56) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_61

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt12 : Rt) (rt21 : Rt) (rt30 : Rt) (arg0 : Val) (a3 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (call20 : Val) (a23 : Val) (m25 : Val) (a28 : Val) (arg1 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport__close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_closing" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_buffer" (a3)) →
    (ConcreteTruthy (rt1) (a3) false) →
    (ConcreteAttrRead2 (rt1) (arg0) "_buffer" (a7)) →
    (ConcreteMethodRead (rt1) (a7) "clear" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt1) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "_loop" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "_remove_reader" (m16)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_fileno" (a19)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [a19])) ([]) (rt12) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrRead2 (rt21) (arg0) "_loop" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "call_soon" (m25)) →
    (ConcreteAttrRead2 (rt21) (arg0) "_call_connection_lost" (a28)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [a28, arg1])) ([]) (rt21) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt1 rt12 rt21 rt30 arg0 a3 a7 m9 call11 a14 m16 a19 call20 a23 m25 a28 arg1 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 htr_4 hga_5 hgm_6 hcall_0 hp_10 hga_11 hgm_12 hga_13 hcall_1 hp_17 hga_18 hgm_19 hga_20 hcall_2 hp_24
  let rt2 := rt1
  let rt5 := rt2
  let rt6 := rt5
  let rt8 := rt6
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt22 := rt21
  let rt24 := rt22
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport__close_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt6 rt8 rt12 rt13 rt15 rt18 rt21 rt22 rt24 rt27 rt30 arg0 a3 a7 m9 .null call11 a14 m16 .null a19 call20 a23 m25 .null a28 arg1 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a8 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb__prune_breaks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) f "Breakpoint" (g1)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (g1) "bplist" (a4)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (a4) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) true) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "breaks" (a8)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) 26 (a8) (arg1) (res9)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (res9) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt arg1 arg2 g1 a4 arg0 a8 res9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hct_5 hga_6 hbo_7 htr_8
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb__prune_breaks_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt7 rt10 rt12 arg1 arg2 g1 a4 arg0 a8 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt11 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (arg6 : Val) (m8 : Val) (arg4 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb__set_stopinfo_code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "stopframe" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "returnframe" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "quitting" (.bool false)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "stoplineno" (arg3)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "cmdframe" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "cmdlineno" (arg6)) →
    (ConcreteMethodRead (rt6) (arg0) "_set_trace_opcodes" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg4])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt11 arg1 arg0 arg2 arg3 arg5 arg6 m8 arg4 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hgm_13 hcall_0 hp_17
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb__set_stopinfo_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt11 arg1 arg0 arg2 arg3 arg5 arg6 m8 .null arg4 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (a7 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_break_anywhere_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canonic" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "f_code" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "co_filename" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "breaks" (a11)) →
    (ConcreteContains (rt9) (a11) (call8) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.bool false) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 a7 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hga_4 hcall_0 hp_8 hp_9 hga_10 hct_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_break_anywhere_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt10 rt13 arg0 m2 .null arg1 a5 a7 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_3 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val) (res10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_clear_break_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canonic" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "breaks" (a7)) →
    (ConcreteContains (rt5) (a7) (call4) false) →
    (ConcreteBinOp2 (rt5) 6 (.str "There are no breakpoints in %s") (call4) (res10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (res10) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt5 k_3 arg0 m2 arg1 call4 a7 res10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hct_9 hbo_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_clear_break_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 k_3 arg0 m2 .null arg1 call4 a7 res10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (mod1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer__get_lineno_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "dis" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt4) (mod1) "findlinestarts" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 9 } (ev3) (rt4))
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt2 rt4 mod1 ev3 h0 hc hip hst hown hrec hexc him_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer__get_lineno_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 mod1 ev3
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_3)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_disable_current_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_disable_current_event" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_disable_current_event_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_start_trace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_tracefunc" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_start_trace_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_stop_trace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_enabled" (.bool false) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_stop_trace_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt35 : Rt) (arg5 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (g10 : Val) (a13 : Val) (g15 : Val) (a18 : Val) (res19 : Val) (a23 : Val) (m25 : Val) (call27 : Val) (a30 : Val) (a34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "funcname" (arg5)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "func_first_executable_line" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "file" (arg1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "line" (arg2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "temporary" (arg3)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "cond" (arg4)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "enabled" (.bool true)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "ignore" (Val.int 0)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "hits" (Val.int 0)) →
    (ConcreteGlobalRead (rt9) f "Breakpoint" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "next" (a13)) →
    (ConcreteAttrWrite (rt9) (rt14) (arg0) "number" (a13)) →
    (ConcreteGlobalRead (rt14) f "Breakpoint" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "next" (a18)) →
    (ConcreteBinOp2 (rt14) 13 (a18) (Val.int 1) (res19)) →
    (ConcreteAttrWrite (rt14) (rt21) (g15) "next" (res19)) →
    (ConcreteAttrRead2 (rt21) (arg0) "bpbynumber" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "append" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [arg0])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead2 ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "bplist" (a30)) →
    (ConcreteContains ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (a30) (.ref (rt28).heap.size) false) →
    (ConcreteAttrRead2 ({ { rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with heap := ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).heap.push (.list ([arg0] : List Val).toArray) }) (arg0) "bplist" (a34)) →
    (ConcreteSetItem ({ { { rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with heap := ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).heap.push (.list ([arg0] : List Val).toArray) } with heap := ({ { rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with heap := ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).heap.push (.list ([arg0] : List Val).toArray) }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt35) (a34) (.ref ({ { rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with heap := ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).heap.push (.list ([arg0] : List Val).toArray) }).heap.size) (.ref ({ rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt14 rt21 rt28 rt35 arg5 arg0 arg1 arg2 arg3 arg4 g10 a13 g15 a18 res19 a23 m25 call27 a30 a34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13 hsa_14 hlg_15 hga_16 hsa_17 hlg_18 hga_19 hbo_20 hsa_21 hga_22 hgm_23 hcall_0 hp_27 hga_28 hct_29 hga_30 hsi_31
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt22 := rt21
  let rt24 := rt22
  let rt29 := { rt28 with heap := (rt28).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt32 := rt29
  let rt33 := { rt32 with heap := (rt32).heap.push (.list ([arg0] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 rt22 rt24 rt28 rt29 rt32 rt33 rt35 arg5 arg0 arg1 arg2 arg3 arg4 g10 a13 g15 a18 res19 a23 m25 .null call27 a30 a34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_31)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt5 : Rt) (rt9 : Rt) (rt12 : Rt) (g1 : Val) (mp4 : Val) (g7 : Val) (g10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Breakpoint" (g1)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (g1) "next" (Val.int 1)) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (ConcreteGlobalRead (rt5) f "Breakpoint" (g7)) →
    (ConcreteAttrWrite (rt5) (rt9) (g7) "bplist" (mp4)) →
    (ConcreteGlobalRead ({ rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }) f "Breakpoint" (g10)) →
    (ConcreteAttrWrite ({ rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }) (rt12) (g10) "bpbynumber" (.ref (rt9).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt3 rt5 rt9 rt12 g1 mp4 g7 g10 h0 hc hip hst hown hrec hexc hlg_0 hsa_1 hp_2 hlg_4 hsa_5 hlg_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := { rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_clearBreakpoints_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt6 rt8 rt9 rt11 rt12 g1 mp4 g7 g10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) hp_2 (fun e => concrete_dictFromItems_nil e _ _) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (a11 : Val) (res12 : Val) (m15 : Val) (call17 : Val) (a20 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_deleteMe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "line" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, a4] : List Val).toArray) }) (arg0) "bpbynumber" (a6)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, a4] : List Val).toArray) }) (arg0) "number" (a8)) →
    (ConcreteSetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, a4] : List Val).toArray) }) (rt9) (a6) (a8) (.none)) →
    (ConcreteAttrRead2 (rt9) (arg0) "bplist" (a11)) →
    (ConcreteBinOp2 (rt9) 26 (a11) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res12)) →
    (ConcreteMethodRead (rt9) (res12) "remove" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg0])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (arg0) "bplist" (a20)) →
    (ConcreteBinOp2 (rt18) 26 (a20) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res21)) →
    (ConcreteTruthy (rt18) (res21) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt9 rt18 arg0 a2 a4 a6 a8 a11 res12 m15 call17 a20 res21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hga_5 hsi_6 hga_7 hbo_8 hgm_9 hcall_0 hp_13 hga_14 hbo_15 htr_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := { rt3 with heap := (rt3).heap.push (.tuple ([a2, a4] : List Val).toArray) }
  let rt7 := rt5
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_deleteMe_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt13 rt14 rt18 rt19 rt22 rt24 arg0 a2 a4 a6 a8 a11 res12 m15 .null call17 a20 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_disable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "enabled" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_disable_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_enable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "enabled" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_enable_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_effective_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Breakpoint" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_effective_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg2 : Val) (arg0 : Val) (arg3 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_cmd_py_Cmd___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "stdin" (arg2)) →
    (arg3 ≠ .none) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "stdout" (arg3)) →
    (ConcreteAttrWrite ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "cmdqueue" (.ref (rt2).heap.size)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "completekey" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg2 arg0 arg3 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hp_6 hsa_7 hsa_8 hsa_9
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_cmd_py_Cmd___init___wp.2.2.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg2 arg0 arg3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveConsole_interact_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveConsole_interact_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveInterpreter___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "locals" (arg1)) →
    (ConcreteGlobalRead (rt1) f "CommandCompiler" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "compile" (call4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt1 rt5 rt6 arg1 arg0 g2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hlg_4 hcall_0 hp_8 hsa_9
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveInterpreter___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 arg1 arg0 g2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_Quitter___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "name" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_Quitter___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt11 : Rt) (k_1 : Val) (g1 : Val) (arg2 : Val) (arg4 : Val) (callkw4 : Val) (arg1 : Val) (m8 : Val) (arg0 : Val) (arg3 : Val) (call10 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_interact_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "InteractiveConsole" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, arg4])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite (rt5) (rt6) (callkw4) "raw_input" (arg1)) →
    (ConcreteMethodRead (rt6) (callkw4) "interact" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg3])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt5 rt6 rt11 k_1 g1 arg2 arg4 callkw4 arg1 m8 arg0 arg3 call10 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hcall_0 hp_10 hp_11 hp_12 hsa_13 hgm_14 hcall_1 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_interact_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt6 rt7 rt11 k_1 g1 arg2 arg4 callkw4 arg1 m8 .null arg0 arg3 call10 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_12 : Val) (arg2 : Val) (arg8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_compileall_py_compile_dir_code k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[8]? = some arg8) →
    (14 < f.fast.size) →
    (arg2 = .none) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg8) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 39 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg8 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcme_4
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_compileall_py_compile_dir_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 k_5 k_8 k_9 k_10 k_11 k_12 arg2 arg8 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_4)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_compileall_py_compile_path_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_compileall_py_compile_path_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_done_callbacks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future__invoke_callbacks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt22 : Rt) (rt24 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (call21 : Val) (arg1 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_condition" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_state" (a12)) →
    (ConcreteGlobalRead (rt10) f "CANCELLED" (g13)) →
    (ConcreteGlobalRead (rt10) f "CANCELLED_AND_NOTIFIED" (g15)) →
    (ConcreteGlobalRead (rt10) f "FINISHED" (g17)) →
    (ConcreteContains ({ rt10 with heap := (rt10).heap.push (.tuple ([g13, g15, g17] : List Val).toArray) }) (.ref (rt10).heap.size) (a12) true) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) ({ rt10 with heap := (rt10).heap.push (.tuple ([g13, g15, g17] : List Val).toArray) }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg1) ((withSelf (.null) [arg0])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt5 rt8 rt10 rt22 rt24 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 g17 call21 arg1 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hlg_10 hlg_11 hlg_12 hct_13 hcall_1 hp_17 hcall_2 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := { rt18 with heap := (rt18).heap.push (.tuple ([g13, g15, g17] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future_add_done_callback_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 g17 call21 arg1 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future_cancel_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_condition" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_state" (a12)) →
    (ConcreteGlobalRead (rt10) f "RUNNING" (g13)) →
    (ConcreteGlobalRead (rt10) f "FINISHED" (g15)) →
    (ConcreteContains ({ rt10 with heap := (rt10).heap.push (.tuple ([g13, g15] : List Val).toArray) }) (.ref (rt10).heap.size) (a12) true) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) ({ rt10 with heap := (rt10).heap.push (.tuple ([g13, g15] : List Val).toArray) }) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.bool false) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt5 rt8 rt10 rt20 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 call19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 hlg_9 hlg_10 hct_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := { rt16 with heap := (rt16).heap.push (.tuple ([g13, g15] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py_Future_cancel_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 g15 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg2) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt4 cf2 arg2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htre_4
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_interpreter_py_InterpreterPoolExecutor___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interp" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "results" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "results" (.none)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "interp" (.none)) →
    (a4 = .none) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt5 rt6 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hsa_5 hsa_6 hp_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_interpreter_py_WorkerContext_finalize_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt6 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) hp_7 hp_8

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt30 : Rt) (k_2 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (a6 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (call16 : Val) (mp18 : Val) (a22 : Val) (m26 : Val) (callkw29 : Val) (kw28 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SHUTDOWN_CALLBACK_OPERATION" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shutdown_lock" (a6)) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_force_shutting_down" (.bool true)) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt19) (arg0) "_processes" (a22)) →
    (ConcreteTruthy (rt19) (a22) false) →
    (ConcreteMethodRead (rt19) (arg0) "shutdown" (m26)) →
    (kwNames (k_2) (rt19) = .ok kw28 (rt19)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.bool false, .bool true])) (kw28) (rt19) (rt30) (callkw29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (mp18) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt9 rt12 rt14 rt15 rt17 rt19 rt30 k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 m26 callkw29 kw28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hct_3 hga_4 hls_5 hls_6 hcall_0 hp_10 hsa_11 hcall_1 hp_15 hp_16 hp_18 hga_19 htr_20 hgm_21 hp_22 hcall_2 hp_26 htr_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt20 := rt19
  let rt21 := rt20
  let rt24 := rt21
  let rt25 := rt24
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__force_shutdown_wp.2.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt19 rt20 rt21 rt24 rt25 rt30 rt32 k_2 arg1 g1 arg0 a6 sm7 sself8 sm10 sself11 call13 call16 mp18 a22 m26 .null callkw29 kw28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun e => concrete_dictFromItems_nil e _ _) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt16 : Rt) (rt19 : Rt) (rt20 : Rt) (rt23 : Rt) (rt24 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg2 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shutdown_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_cancel_pending_futures" (arg2)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_shutdown_thread" (.bool true)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_executor_manager_thread_wakeup" (a14)) →
    (a14 = .none) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead2 (rt16) (arg0) "_executor_manager_thread" (a18)) →
    (a18 = .none) →
    (ConcreteAttrWrite (rt16) (rt19) (arg0) "_executor_manager_thread" (.none)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "_call_queue" (.none)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_result_queue" (a22)) →
    (a22 = .none) →
    (ConcreteAttrWrite (rt20) (rt23) (arg0) "_result_queue" (.none)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_processes" (.none)) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_executor_manager_thread_wakeup" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt8 rt10 rt11 rt12 rt16 rt19 rt20 rt23 rt24 rt25 arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 a22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hls_3 hls_4 hcall_0 hp_8 hsa_9 hsa_10 hga_11 hp_12 hcall_1 hp_16 hga_17 hp_18 hsa_19 hsa_20 hga_21 hp_22 hsa_23 hsa_24 hsa_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt12
  let rt17 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor_shutdown_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt12 rt13 rt16 rt17 rt19 rt20 rt21 rt23 rt24 rt25 arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a14 call15 a18 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__ExecutorManagerThread__join_executor_internals_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_closed" (.bool false) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__ThreadWakeup___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg2 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (call21 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_futures_thread_py_ThreadPoolExecutor_shutdown_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shutdown_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_shutdown" (.bool true)) →
    (ConcreteTruthy (rt11) (arg2) false) →
    (ConcreteAttrRead2 (rt11) (arg0) "_work_queue" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "put" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.none])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 rt8 rt10 rt11 rt20 rt22 arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a15 m17 call19 call21 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hls_4 hls_5 hcall_0 hp_9 hsa_10 htr_11 hga_12 hgm_13 hcall_1 hp_17 hcall_2 hp_21 htr_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_futures_thread_py_ThreadPoolExecutor_shutdown_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt13 rt14 rt16 rt20 rt22 rt24 arg0 a2 sm3 sself4 sm6 sself7 call9 arg2 a15 m17 .null call19 call21 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_ExecutionFailed___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) "formatted" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt4 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_ExecutionFailed___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_Interpreter__call_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_interpreters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_Interpreter__call_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_list_all_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "_interpreters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_list_all_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_create_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_serialize_unbound" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_create_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg1 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py__check_size_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "struct" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "calcsize" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (ConcreteGlobalMiss (rt4) (rt6) f "sizeof" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 24 } (ev5) (rt6))
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 arg1 ev5 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py__check_size_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 mod1 impv3 arg1 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (ev3 : Val) (g5 : Val) (g10 : Val) (arg0 : Val) (call12 : Val) (a15 : Val) (res16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_py_object___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4))) f "ValueError" (g5)) →
    (checkExceptTypeValid (g5) (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4))) = .ok () rt7) →
    (givenMatches (ev3) 8 (g5) (rt7) = .ok true rt9) →
    (ConcreteGlobalRead (rt9) f "type" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (call12) "__name__" (a15)) →
    (ConcreteBinOp2 (rt13) 6 (.str "%s(<NULL>)") (a15) (res16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (res16) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt13) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt13)).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt4 rt7 rt9 rt13 cf2 ev3 g5 g10 arg0 call12 a15 res16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4 hlg_5 hp_6 hp_7 hlg_8 hcall_0 hp_12 hga_13 hbo_14
  let rt6 := setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4))
  let rt11 := rt9
  let rt14 := rt13
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_py_object___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt4 rt6 rt7 rt9 rt11 rt13 rt14 rt17 cf2 ev3 g5 g10 arg0 call12 a15 res16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_find_library_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "get_libpaths" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_find_library_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_get_ld_header_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "stdout" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_get_ld_header_info_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_get_ld_header_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stdout" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__aix_py_get_ld_header_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard99_bridge_count : Nat := 75
def shard99_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard99_bridge_thm : shard99_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-99"
    pyFile := "Lib/asyncio/sslproto.py"
    pyFns := ["libBridgesExt_shard_99"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (43 ok, 32 err; 43 pure, 32 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt99.lean"
    status := .proven
    prop := ``shard99_bridge_spec
    thm := some ``shard99_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt99
