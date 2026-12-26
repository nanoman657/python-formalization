import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22al
import PyLean.Bytecode.Wave22am
import PyLean.Bytecode.Wave22an

/-!
PyLean.Tier2.LibBridgesExt163 — Auto-generated ConcreteBridgeExt2 Shards (Shard 163, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt163

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__recv_L411_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BytesIO" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "_handle" (a8)) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt6 g1 a4 call5 arg0 a8 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hga_9 hp_10 hp_11 hcm_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__recv_L411_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 g1 a4 call5 arg0 a8 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__recv_bytes_L451_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_recv" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__recv_bytes_L451_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__send_L402_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_handle" (a6)) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [a6, arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt8) 23 (call3) (call7) (res9)) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (res9) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt4 rt8 g1 arg1 call3 arg2 arg0 a6 call7 res9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hga_9 hcall_1 hp_13 hp_14 hbo_15 hp_16 hcm_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__send_L402_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 g1 arg1 call3 arg2 arg0 a6 call7 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt19 : Rt) (rt24 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (arg0 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__send_bytes_L428_code)) →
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
    (2 < f.fast.size) →
    (ConcreteCompare 148 (call3) (.int (2147483647)) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "struct" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "pack" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [.str "!i", call3])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (call3) (.int (16384)) (.bool true)) →
    (ConcreteMethodRead (rt12) (arg0) "_send" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call11])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "_send" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 rt12 rt19 rt24 g1 arg1 call3 g7 a10 call11 arg0 m16 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hcm_8 hlg_9 hga_10 hcall_1 hp_14 hp_15 hcm_16 hgm_17 hcall_2 hp_21 hgm_22 hcall_3 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt13 := rt12
  let rt15 := rt13
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Connection__send_bytes_L428_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt12 rt13 rt15 rt19 rt20 rt24 g1 arg1 call3 g7 a10 call11 arg0 m16 .null call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (arg2 : Val) (g3 : Val) (call5 : Val) (arg4 : Val) (arg1 : Val) (g11 : Val) (arg3 : Val) (call13 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Listener___init___L477_code)) →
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
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_validate_family" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ((arg4 : Val) = Val.none) →
    (ConcreteCompare 88 (arg2) (.str "AF_PIPE") (.bool true)) →
    (ConcreteTruthy (rt6) (arg1) true) →
    (ConcreteGlobalRead (rt6) f "PipeListener" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1, arg3])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_listener" (call13)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_authkey" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt6 rt14 rt15 rt16 arg2 g3 call5 arg4 arg1 g11 arg3 call13 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 htr_5 hp_6 hlg_7 hcall_0 hp_11 hp_12 hcm_13 htr_14 hlg_15 hcall_1 hp_19 hsa_20 hsa_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Listener___init___L477_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt14 rt15 rt16 arg2 g3 call5 arg4 arg1 g11 arg3 call13 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Pipe_L586_code k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_2 k_3 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Pipe_L586_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt13 : Rt) (rt26 : Rt) (rt33 : Rt) (rt40 : Rt) (rt47 : Rt) (rt48 : Rt) (rt49 : Rt) (rt50 : Rt) (rt53 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (arg2 : Val) (call9 : Val) (call11 : Val) (arg0 : Val) (g14 : Val) (a17 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (arg1 : Val) (call32 : Val) (a35 : Val) (m37 : Val) (arg3 : Val) (call39 : Val) (a42 : Val) (m44 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_SocketListener___init___L643_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "socket" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [g7, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_socket" (call11)) →
    (ConcreteGlobalRead (rt13) f "os" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "name" (a17)) →
    (ConcreteCompare 88 (a17) (.str "posix") (.bool false)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_socket" (a21)) →
    (ConcreteMethodRead (rt13) (a21) "setblocking" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.bool true])) ([]) (rt13) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrRead2 (rt26) (arg0) "_socket" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "bind" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [arg1])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrRead2 (rt33) (arg0) "_socket" (a35)) →
    (ConcreteMethodRead (rt33) (a35) "listen" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [arg3])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteAttrRead2 (rt40) (arg0) "_socket" (a42)) →
    (ConcreteMethodRead (rt40) (a42) "getsockname" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [])) ([]) (rt40) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteAttrWrite (rt47) (rt48) (arg0) "_address" (call46)) →
    (ConcreteAttrWrite (rt48) (rt49) (arg0) "_family" (arg2)) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "_last_accepted" (.none)) →
    (ConcreteCompare 88 (arg2) (.str "AF_UNIX") (.bool false)) →
    (ConcreteAttrWrite (rt50) (rt53) (arg0) "_unlink" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt10 rt12 rt13 rt26 rt33 rt40 rt47 rt48 rt49 rt50 rt53 k_2 g1 a4 g5 g7 arg2 call9 call11 arg0 g14 a17 a21 m23 call25 a28 m30 arg1 call32 a35 m37 arg3 call39 a42 m44 call46 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hlg_6 hlg_7 hcall_0 hp_11 hcall_1 hp_15 hsa_16 hlg_17 hga_18 hcm_19 hga_20 hgm_21 hcall_2 hp_25 hga_26 hgm_27 hcall_3 hp_31 hga_32 hgm_33 hcall_4 hp_37 hga_38 hgm_39 hcall_5 hp_43 hsa_44 hsa_45 hsa_46 hcm_47 hsa_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt27 := rt26
  let rt29 := rt27
  let rt34 := rt33
  let rt36 := rt34
  let rt41 := rt40
  let rt43 := rt41
  let rt51 := rt50
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_SocketListener___init___L643_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt15 rt16 rt18 rt20 rt22 rt26 rt27 rt29 rt33 rt34 rt36 rt40 rt41 rt43 rt47 rt48 rt49 rt50 rt51 rt53 k_2 g1 a4 g5 g7 arg2 call9 call11 arg0 g14 a17 a21 m23 .null call25 a28 m30 .null arg1 call32 a35 m37 .null arg3 call39 a42 m44 .null call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_44) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_47) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_48)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_SocketListener_accept_L668_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_socket" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_SocketListener_accept_L668_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py__verify_challenge_L945_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "hmac" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py__verify_challenge_L945_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt20 : Rt) (rt28 : Rt) (rt34 : Rt) (rt42 : Rt) (rt47 : Rt) (rt52 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (call12 : Val) (m15 : Val) (g17 : Val) (call19 : Val) (g23 : Val) (g25 : Val) (call27 : Val) (sl29 : Val) (g31 : Val) (call33 : Val) (g35 : Val) (g39 : Val) (call41 : Val) (m44 : Val) (call46 : Val) (m49 : Val) (call51 : Val) (g53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_answer_challenge_L991_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteMethodRead (rt6) (arg0) "recv_bytes" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.int (256)])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (call12) "startswith" (m15)) →
    (ConcreteGlobalRead (rt13) f "_CHALLENGE" (g17)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [g17])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    (ConcreteGlobalRead (rt20) f "len" (g23)) →
    (ConcreteGlobalRead (rt20) f "_CHALLENGE" (g25)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [g25])) ([]) (rt20) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGetItem ({ rt28 with heap := (rt28).heap.push (.slice (call27) (.none) .none) }) (call12) (.ref (rt28).heap.size) (sl29)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt28 with heap := (rt28).heap.push (.slice (call27) (.none) .none) }) f "len" (g31)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [sl29])) ([]) ({ rt28 with heap := (rt28).heap.push (.slice (call27) (.none) .none) }) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "_MD5ONLY_MESSAGE_LENGTH" (g35)) →
    (ConcreteCompare 18 (call33) (g35) (.bool false)) →
    (ConcreteGlobalRead (rt34) f "_create_response" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [arg1, sl29])) ([]) (rt34) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt42) (arg0) "send_bytes" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [call41])) ([]) (rt42) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteMethodRead (rt47) (arg0) "recv_bytes" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [.int (256)])) ([]) (rt47) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt52) f "_WELCOME" (g53)) →
    (ConcreteCompare 119 (call51) (g53) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt13 rt20 rt28 rt34 rt42 rt47 rt52 g1 arg1 g3 call5 arg0 m10 call12 m15 g17 call19 g23 g25 call27 sl29 g31 call33 g35 g39 call41 m44 call46 m49 call51 g53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hgm_9 hcall_1 hp_13 hp_14 hgm_15 hlg_16 hcall_2 hp_20 htr_21 hlg_22 hlg_23 hcall_3 hp_27 hgi_28 hp_29 hlg_30 hcall_4 hp_34 hlg_35 hcm_36 hlg_37 hcall_5 hp_41 hp_42 hgm_43 hcall_6 hp_47 hgm_48 hcall_7 hp_52 hp_53 hlg_54 hcm_55
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  let rt18 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := { rt28 with heap := (rt28).heap.push (.slice (call27) (.none) .none) }
  let rt32 := rt30
  let rt36 := rt34
  let rt37 := rt36
  let rt40 := rt37
  let rt43 := rt42
  let rt48 := rt47
  let rt54 := rt52
  let rt55 := rt54
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_answer_challenge_L991_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt37 rt40 rt42 rt43 rt47 rt48 rt52 rt54 rt55 g1 arg1 g3 call5 arg0 m10 .null call12 m15 .null g17 call19 g23 g25 call27 sl29 g31 call33 g35 g39 call41 m44 .null call46 m49 .null call51 g53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_28) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_52 hp_53 (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_55)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt22 : Rt) (rt27 : Rt) (rt38 : Rt) (rt43 : Rt) (rt47 : Rt) (rt54 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (g15 : Val) (a18 : Val) (g19 : Val) (call21 : Val) (arg2 : Val) (m24 : Val) (call26 : Val) (res28 : Val) (arg0 : Val) (m31 : Val) (g33 : Val) (res35 : Val) (call37 : Val) (m40 : Val) (call42 : Val) (g44 : Val) (call46 : Val) (m49 : Val) (g51 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_deliver_challenge_L970_code)) →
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
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "MESSAGE_LENGTH" (g9)) →
    (ConcreteGlobalRead (rt6) f "_MD5ONLY_MESSAGE_LENGTH" (g11)) →
    (ConcreteCompare 148 (g9) (g11) (.bool true)) →
    (ConcreteGlobalRead (rt6) f "os" (g15)) →
    (ConcreteAttrRead2 (rt6) (g15) "urandom" (a18)) →
    (ConcreteGlobalRead (rt6) f "MESSAGE_LENGTH" (g19)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [g19])) ([]) (rt6) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt22) (arg2) "encode" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "ascii"])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteBinOp2 ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }) 6 (.bytes [123, 37, 115, 125, 37, 115]) (.ref (rt27).heap.size) (res28)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }) (arg0) "send_bytes" (m31)) →
    (ConcreteGlobalRead ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }) f "_CHALLENGE" (g33)) →
    (ConcreteBinOp2 ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }) 0 (g33) (res28) (res35)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [res35])) ([]) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteMethodRead (rt38) (arg0) "recv_bytes" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [.int (256)])) ([]) (rt38) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt43) f "_verify_challenge" (g44)) →
    (ConcreteExtCall2 ext (g44) ((withSelf (.null) [arg1, res28, call42])) ([]) (rt43) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteMethodRead (rt47) (arg0) "send_bytes" (m49)) →
    (ConcreteGlobalRead (rt47) f "_WELCOME" (g51)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [g51])) ([]) (rt47) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt6 rt22 rt27 rt38 rt43 rt47 rt54 g1 arg1 g3 call5 g9 g11 g15 a18 g19 call21 arg2 m24 call26 res28 arg0 m31 g33 res35 call37 m40 call42 g44 call46 m49 g51 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hlg_11 hcm_12 hlg_13 hga_14 hlg_15 hcall_1 hp_19 hp_20 hgm_21 hcall_2 hp_25 hbo_26 hp_27 hgm_28 hlg_29 hbo_30 hcall_3 hp_34 hgm_35 hcall_4 hp_39 hp_40 hlg_41 hcall_5 hp_45 hgm_46 hlg_47 hcall_6 hp_51
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt23 := rt22
  let rt29 := { rt27 with heap := (rt27).heap.push (.tuple ([call26, call21] : List Val).toArray) }
  let rt30 := rt29
  let rt34 := rt30
  let rt36 := rt34
  let rt39 := rt38
  let rt45 := rt43
  let rt48 := rt47
  let rt52 := rt48
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_deliver_challenge_L970_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt27 rt29 rt30 rt34 rt36 rt38 rt39 rt43 rt45 rt47 rt48 rt52 rt54 g1 arg1 g3 call5 g9 g11 g15 a18 g19 call21 arg2 m24 .null call26 res28 arg0 m31 .null g33 res35 call37 m40 .null call42 g44 call46 m49 .null g51 call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 hp_40 (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_45 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_wait_L1184_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_WaitSelector" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_wait_L1184_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (callkw11 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_Event_L91_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "synchronize" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "Event" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_context" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (kwNames (k_2) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [call8])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt2 rt4 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 call8 callkw11 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hcall_1 hp_14
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_Event_L91_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 .null call8 callkw11 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (callkw11 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_Lock_L66_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "synchronize" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "Lock" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_context" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (kwNames (k_2) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [call8])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt2 rt4 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 call8 callkw11 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hcall_1 hp_14
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_Lock_L66_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 .null call8 callkw11 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (callkw11 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_RLock_L71_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "synchronize" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "RLock" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_context" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (kwNames (k_2) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [call8])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt2 rt4 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 call8 callkw11 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hcall_1 hp_14
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_RLock_L71_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 .null call8 callkw11 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (callkw11 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_SimpleQueue_L111_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "queues" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "SimpleQueue" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_context" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (kwNames (k_2) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [call8])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt2 rt4 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 call8 callkw11 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hcall_1 hp_14
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_context_py_BaseContext_SimpleQueue_L111_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 k_1 k_2 mod1 impv3 arg0 m6 .null call8 callkw11 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_dummy_connection_py_Connection_poll_L59_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_in" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "qsize" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteCompare 148 (call6) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.bool true) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_dummy_connection_py_Connection_poll_L59_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer__stop_L47_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_stop_unlocked" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt5 rt8 rt10 rt15 rt17 arg0 a2 sm3 sself4 sm6 sself7 call9 m12 call14 call16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hcall_2 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer__stop_L47_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt15 rt17 arg0 a2 sm3 sself4 sm6 sself7 call9 m12 .null call14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer_connect_to_new_process_L93_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "ensure_running" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer_connect_to_new_process_L93_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer_ensure_running_L143_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py_ForkServer_ensure_running_L143_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py__handle_import_error_L232_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "fail") (.bool false)) →
    (ConcreteCompare 88 (arg0) (.str "warn") (.bool false)) →
    (ConcreteCompare 88 (arg0) (.str "ignore") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt k_5 arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hcm_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py__handle_import_error_L232_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 k_5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py__serve_one_L443_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_forkserver_py__serve_one_L443_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Arena___init___L38_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "size" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 k_2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Arena___init___L38_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_BufferWrapper_create_memoryview_L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_BufferWrapper_create_memoryview_L331_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__discard_arena_L170_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "size" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_DISCARD_FREE_SPACE_LARGER_THAN" (a4)) →
    (ConcreteCompare 18 (a2) (a4) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt arg1 a2 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__discard_arena_L170_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg1 a2 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt21 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (arg1 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__malloc_L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bisect" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "bisect_left" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lengths" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "len" (g9)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_lengths" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 88 (call7) (call13) (.bool true)) →
    (ConcreteMethodRead (rt14) (arg0) "_new_arena" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg1])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt8 rt14 rt21 g1 a4 arg0 a6 arg1 call7 g9 a12 call13 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hp_9 hlg_10 hga_11 hcall_1 hp_15 hcm_16 hgm_17 hcall_2 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt15 := rt14
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__malloc_L188_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt11 rt14 rt15 rt17 rt21 g1 a4 arg0 a6 arg1 call7 g9 a12 call13 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (rt27 : Rt) (rt31 : Rt) (rt38 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (a17 : Val) (a19 : Val) (g22 : Val) (a25 : Val) (call26 : Val) (g28 : Val) (call30 : Val) (a33 : Val) (m35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__new_arena_L158_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_roundup" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "max" (g4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_size" (a7)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [a7, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "mmap" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "PAGESIZE" (a13)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call8, a13])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt15) (arg0) "_size" (a17)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_DOUBLE_ARENA_SIZE_UNTIL" (a19)) →
    (ConcreteCompare 18 (a17) (a19) (.bool false)) →
    (ConcreteGlobalRead (rt15) f "util" (g22)) →
    (ConcreteAttrRead2 (rt15) (g22) "info" (a25)) →
    (ConcreteExtCall2 ext (a25) ((withSelf (.null) [.str "allocating a new mmap of length %d", call14])) ([]) (rt15) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteGlobalRead (rt27) f "Arena" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call14])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt31) (arg0) "_arenas" (a33)) →
    (ConcreteMethodRead (rt31) (a33) "append" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [call30])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.ref (rt38).heap.size) { { rt38 with heap := (rt38).heap.push (.tuple ([call30, Val.int 0, call14] : List Val).toArray) } with pyRecursionRemaining := ({ rt38 with heap := (rt38).heap.push (.tuple ([call30, Val.int 0, call14] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt9 rt15 rt27 rt31 rt38 arg0 m2 g4 a7 arg1 call8 g10 a13 call14 a17 a19 g22 a25 call26 g28 call30 a33 m35 call37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hlg_3 hga_4 hcall_0 hp_8 hlg_9 hga_10 hcall_1 hp_14 hp_15 hga_16 hga_17 hcm_18 hlg_19 hga_20 hcall_2 hp_24 hlg_25 hcall_3 hp_29 hp_30 hga_31 hgm_32 hcall_4 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt23 := rt20
  let rt24 := rt23
  let rt29 := rt27
  let rt32 := rt31
  let rt34 := rt32
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap__new_arena_L158_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt15 rt16 rt18 rt20 rt23 rt24 rt27 rt29 rt31 rt32 rt34 rt38 arg0 m2 .null g4 a7 arg1 call8 g10 a13 call14 a17 a19 g22 a25 call26 g28 call30 a33 m35 .null call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt26 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (a21 : Val) (m23 : Val) (arg1 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap_free_L268_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "getpid" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_lastpid" (a8)) →
    (ConcreteCompare 119 (call5) (a8) (.bool false)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_lock" (a12)) →
    (ConcreteMethodRead (rt6) (a12) "acquire" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.bool false])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteAttrRead2 (rt17) (arg0) "_pending_free_blocks" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "append" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg1])) ([]) (rt17) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt6 rt17 rt26 g1 a4 call5 arg0 a8 a12 m14 call16 a21 m23 arg1 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hcm_9 hga_10 hgm_11 hcall_1 hp_15 htr_16 hga_17 hgm_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap_free_L268_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt13 rt17 rt19 rt20 rt22 rt26 g1 a4 call5 arg0 a8 a12 m14 .null call16 a21 m23 .null arg1 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap_malloc_L296_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_Heap_malloc_L296_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (a14 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_reduce_arena_L100_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fd" (a2)) →
    (ConcreteCompare 88 (a2) (.int (-1)) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "rebuild_arena" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "size" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "reduction" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "DupFd" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fd" (a14)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [a14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.ref ({ rt16 with heap := (rt16).heap.push (.tuple ([a8, call15] : List Val).toArray) }).heap.size) { { { rt16 with heap := (rt16).heap.push (.tuple ([a8, call15] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.tuple ([a8, call15] : List Val).toArray) }).heap.push (.tuple ([g5, .ref (rt16).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt16 with heap := (rt16).heap.push (.tuple ([a8, call15] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.tuple ([a8, call15] : List Val).toArray) }).heap.push (.tuple ([g5, .ref (rt16).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt16 arg0 a2 g5 a8 g9 a12 a14 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hlg_3 hga_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_heap_py_reduce_arena_L100_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt16 arg0 a2 g5 a8 g9 a12 a14 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_managers_py_dispatch_L86_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "send" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_managers_py_dispatch_L86_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt17 : Rt) (rt18 : Rt) (k_1 : Val) (k_4 : Val) (g1 : Val) (arg1 : Val) (res3 : Val) (res5 : Val) (arg4 : Val) (arg3 : Val) (g7 : Val) (arg0 : Val) (a10 : Val) (res11 : Val) (call13 : Val) (arg2 : Val) (arg5 : Val) (arg6 : Val) (callkw16 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_AutoProxy_L987_code k_1 k_4)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "listener_client" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (g1) (arg1) (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (res3) (Val.int 1) (res5)) →
    (7 < f.fast.size) →
    ((arg4 : Val) ≠ Val.none) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MakeProxyType" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "typeid" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "AutoProxy[%s]") (a10) (res11)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [res11, arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (9 < f.fast.size) →
    (kwNames (k_4) (rt14) = .ok kw15 (rt14)) →
    (ConcreteExtCall2 ext (call13) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg5, arg6])) (kw15) (rt14) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrWrite (rt17) (rt18) (callkw16) "_isauto" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (callkw16) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt14 rt17 rt18 k_1 k_4 g1 arg1 res3 res5 arg4 arg3 g7 arg0 a10 res11 call13 arg2 arg5 arg6 callkw16 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hbo_8 hbo_9 hp_10 hp_11 hp_12 hlg_13 hga_14 hbo_15 hcall_0 hp_19 hp_20 hp_21 hcall_1 hp_25 hp_26 hsa_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_AutoProxy_L987_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt17 rt18 k_1 k_4 g1 arg1 res3 res5 arg4 arg3 g7 arg0 a10 res11 call13 arg2 arg5 arg6 callkw16 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 hp_20 hp_21 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (a12 : Val) (a14 : Val) (g15 : Val) (a18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager___enter___L646_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "value" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "State" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "INITIAL" (a8)) →
    (ConcreteCompare 88 (a4) (a8) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a12) "value" (a14)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "State" (g15)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g15) "STARTED" (a18)) →
    (ConcreteCompare 119 (a14) (a18) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt arg0 a2 a4 g5 a8 a12 a14 g15 a18 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5 hga_6 hga_7 hlg_8 hga_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager___enter___L646_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt9 rt11 rt13 rt16 rt17 rt19 arg0 a2 a4 g5 a8 a12 a14 g15 a18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager__create_L605_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager__create_L605_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt16 : Rt) (k_2 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (call3 : Val) (g7 : Val) (a10 : Val) (arg3 : Val) (g12 : Val) (a15 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager__finalize_manager_L663_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_alive" (a2)) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteGlobalRead (rt4) f "State" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "SHUTDOWN" (a10)) →
    (ConcreteAttrWrite (rt4) (rt11) (arg3) "value" (a10)) →
    (ConcreteGlobalRead (rt11) f "BaseProxy" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "_address_to_local" (a15)) →
    (ConcreteDelItem (rt11) (rt16) (a15) (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt4 rt11 rt16 k_2 k_4 arg0 a2 call3 g7 a10 arg3 g12 a15 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hsa_11 hlg_12 hga_13 hdi_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager__finalize_manager_L663_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt11 rt13 rt14 rt16 k_2 k_4 arg0 a2 call3 g7 a10 arg3 g12 a15 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_14)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (a16 : Val) (a18 : Val) (a20 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager_get_server_L515_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "value" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "State" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "INITIAL" (a8)) →
    (ConcreteCompare 119 (a4) (a8) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Server" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_registry" (a14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_address" (a16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_authkey" (a18)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_serializer" (a20)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14, a16, a18, a20])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt22 arg0 a2 a4 g5 a8 g11 a14 a16 a18 a20 call21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5 hlg_6 hga_7 hga_8 hga_9 hga_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager_get_server_L515_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt15 rt17 rt19 rt22 arg0 a2 a4 g5 a8 g11 a14 a16 a18 a20 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_6 : Val) (k_8 : Val) (k_10 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager_start_L539_code k_5 k_6 k_8 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 k_5 k_6 k_8 k_10 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseManager_start_L539_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_6 k_8 k_10 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt23 : Rt) (rt28 : Rt) (rt35 : Rt) (rt37 : Rt) (rt40 : Rt) (rt43 : Rt) (rt44 : Rt) (rt49 : Rt) (rt50 : Rt) (rt51 : Rt) (rt58 : Rt) (rt59 : Rt) (rt66 : Rt) (rt78 : Rt) (g1 : Val) (a4 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (g13 : Val) (a16 : Val) (m18 : Val) (arg1 : Val) (a21 : Val) (call22 : Val) (g24 : Val) (a27 : Val) (arg0 : Val) (g29 : Val) (a32 : Val) (res33 : Val) (call36 : Val) (res38 : Val) (res41 : Val) (a46 : Val) (a48 : Val) (arg3 : Val) (arg2 : Val) (g52 : Val) (res54 : Val) (res56 : Val) (arg7 : Val) (arg4 : Val) (a61 : Val) (a63 : Val) (a65 : Val) (arg6 : Val) (g69 : Val) (a72 : Val) (g73 : Val) (a76 : Val) (call77 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy___init___L766_code)) →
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
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BaseProxy" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_mutex" (a4)) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "BaseProxy" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "_address_to_local" (a16)) →
    (ConcreteMethodRead (rt12) (a16) "get" (m18)) →
    (ConcreteAttrRead2 (rt12) (arg1) "address" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21, .none])) ([]) (rt12) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (8 < f.fast.size) →
    ((call22 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt23) f "BaseProxy" (g24)) →
    (ConcreteAttrRead2 (rt23) (g24) "_next_serial" (a27)) →
    (ConcreteAttrWrite (rt23) (rt28) (arg0) "_serial" (a27)) →
    (ConcreteGlobalRead (rt28) f "BaseProxy" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "_next_serial" (a32)) →
    (ConcreteBinOp2 (rt28) 13 (a32) (Val.int 1) (res33)) →
    (ConcreteAttrWrite (rt28) (rt35) (g29) "_next_serial" (res33)) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (((call22 : Val) == Val.null) = false) →
    (ConcreteBinOp2 (rt37) 26 (call22) (Val.int 0) (res38)) →
    (ConcreteAttrWrite (rt37) (rt40) (arg0) "_tls" (res38)) →
    (ConcreteBinOp2 (rt40) 26 (call22) (Val.int 1) (res41)) →
    (ConcreteAttrWrite (rt40) (rt43) (arg0) "_all_serials" (res41)) →
    (ConcreteAttrWrite (rt43) (rt44) (arg0) "_token" (arg1)) →
    (ConcreteAttrRead2 (rt44) (arg0) "_token" (a46)) →
    (ConcreteAttrRead2 (rt44) (a46) "id" (a48)) →
    (ConcreteAttrWrite (rt44) (rt49) (arg0) "_id" (a48)) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "_manager" (arg3)) →
    (ConcreteAttrWrite (rt50) (rt51) (arg0) "_serializer" (arg2)) →
    (ConcreteGlobalRead (rt51) f "listener_client" (g52)) →
    (ConcreteBinOp2 (rt51) 26 (g52) (arg2) (res54)) →
    (ConcreteBinOp2 (rt51) 26 (res54) (Val.int 1) (res56)) →
    (ConcreteAttrWrite (rt51) (rt58) (arg0) "_Client" (res56)) →
    (ConcreteAttrWrite (rt58) (rt59) (arg0) "_owned_by_manager" (arg7)) →
    ((arg4 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt59) (arg0) "_manager" (a61)) →
    ((a61 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt59) (arg0) "_manager" (a63)) →
    (ConcreteAttrRead2 (rt59) (a63) "_authkey" (a65)) →
    (ConcreteAttrWrite (rt59) (rt66) (arg0) "_authkey" (a65)) →
    (ConcreteTruthy (rt66) (arg6) false) →
    (ConcreteGlobalRead (rt66) f "util" (g69)) →
    (ConcreteAttrRead2 (rt66) (g69) "register_after_fork" (a72)) →
    (ConcreteGlobalRead (rt66) f "BaseProxy" (g73)) →
    (ConcreteAttrRead2 (rt66) (g73) "_after_fork" (a76)) →
    (ConcreteExtCall2 ext (a72) ((withSelf (.null) [arg0, a76])) ([]) (rt66) (rt78) (call77)) →
    (rt78.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 91) f none rt = .ok (.none) { rt78 with pyRecursionRemaining := (rt78).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt7 rt10 rt12 rt23 rt28 rt35 rt37 rt40 rt43 rt44 rt49 rt50 rt51 rt58 rt59 rt66 rt78 g1 a4 sm5 sself6 sm8 sself9 call11 g13 a16 m18 arg1 a21 call22 g24 a27 arg0 g29 a32 res33 call36 res38 res41 a46 a48 arg3 arg2 g52 res54 res56 arg7 arg4 a61 a63 a65 arg6 g69 a72 g73 a76 call77 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hga_8 hls_9 hls_10 hcall_0 hp_14 hlg_15 hga_16 hgm_17 hga_18 hcall_1 hp_22 hp_23 hp_24 hlg_25 hga_26 hsa_27 hlg_28 hga_29 hbo_30 hsa_31 hcall_2 hp_35 hp_36 hbo_37 hsa_38 hbo_39 hsa_40 hsa_41 hga_42 hga_43 hsa_44 hsa_45 hsa_46 hlg_47 hbo_48 hbo_49 hsa_50 hsa_51 hp_52 hga_53 hp_54 hga_55 hga_56 hsa_57 htr_58 hlg_59 hga_60 hlg_61 hga_62 hcall_3 hp_66
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt17
  let rt25 := rt23
  let rt26 := rt25
  let rt30 := rt28
  let rt31 := rt30
  let rt34 := rt31
  let rt39 := rt37
  let rt42 := rt40
  let rt45 := rt44
  let rt47 := rt45
  let rt53 := rt51
  let rt55 := rt53
  let rt57 := rt55
  let rt60 := rt59
  let rt62 := rt60
  let rt64 := rt62
  let rt68 := rt66
  let rt70 := rt68
  let rt71 := rt70
  let rt74 := rt71
  let rt75 := rt74
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy___init___L766_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt12 rt14 rt15 rt17 rt20 rt23 rt25 rt26 rt28 rt30 rt31 rt34 rt35 rt37 rt39 rt40 rt42 rt43 rt44 rt45 rt47 rt49 rt50 rt51 rt53 rt55 rt57 rt58 rt59 rt60 rt62 rt64 rt66 rt68 rt70 rt71 rt74 rt75 rt78 g1 a4 sm5 sself6 sm8 sself9 call11 g13 a16 m18 .null arg1 a21 call22 g24 a27 arg0 g29 a32 res33 call36 res38 res41 a46 a48 arg3 arg2 g52 res54 res56 arg7 arg4 a61 a63 a65 arg6 g69 a72 g73 a76 call77
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 hp_36 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_44) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_51) hp_52 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) hp_54 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_55) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_56) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_57) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_58) (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_66

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_4 : Val) (k_5 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy__callmethod_L819_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_tls" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 rt5 rt7 k_4 k_5 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy__callmethod_L819_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_4 k_5 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt20 : Rt) (rt36 : Rt) (rt40 : Rt) (rt43 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (a22 : Val) (arg0 : Val) (m26 : Val) (a29 : Val) (a31 : Val) (a33 : Val) (callkw35 : Val) (g37 : Val) (call39 : Val) (a42 : Val) (kw34 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy__connect_L810_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "making connection to manager"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "process" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "current_process" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (call11) "name" (a14)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "threading" (g15)) →
    (ConcreteAttrRead2 (rt12) (g15) "current_thread" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead2 (rt20) (call19) "name" (a22)) →
    (ConcreteCompare 119 (a22) (.str "MainThread") (.bool false)) →
    (ConcreteMethodRead (rt20) (arg0) "_Client" (m26)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_token" (a29)) →
    (ConcreteAttrRead2 (rt20) (a29) "address" (a31)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_authkey" (a33)) →
    (kwNames (k_3) (rt20) = .ok kw34 (rt20)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [a31, a33])) (kw34) (rt20) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt36) f "dispatch" (g37)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [callkw35, .none, .str "accept_connection", .ref (rt36).heap.size])) ([]) ({ rt36 with heap := (rt36).heap.push (.tuple ([a14] : List Val).toArray) }) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteAttrRead2 (rt40) (arg0) "_tls" (a42)) →
    (ConcreteAttrWrite (rt40) (rt43) (a42) "connection" (callkw35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt12 rt20 rt36 rt40 rt43 k_3 g1 a4 call5 g7 a10 call11 a14 g15 a18 call19 a22 arg0 m26 a29 a31 a33 callkw35 g37 call39 a42 kw34 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12 hga_13 hp_14 hlg_15 hga_16 hcall_2 hp_20 hga_21 hcm_22 hgm_23 hga_24 hga_25 hga_26 hp_27 hcall_3 hp_31 hp_32 hlg_33 hcall_4 hp_37 hga_38 hsa_39
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt25 := rt23
  let rt28 := rt25
  let rt30 := rt28
  let rt32 := rt30
  let rt38 := rt36
  let rt41 := rt40
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_BaseProxy__connect_L810_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt25 rt28 rt30 rt32 rt36 rt38 rt40 rt41 rt43 k_3 g1 a4 call5 g7 a10 call11 a14 g15 a18 call19 a22 arg0 m26 .null a29 a31 a33 callkw35 g37 call39 a42 kw34
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) hp_27 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (res1 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___L1146_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (ConcreteCompare 88 (res1) (.str "_") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__delattr__" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt11 arg1 res1 g5 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hcm_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___L1146_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 arg1 res1 g5 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (res1 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___L1136_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (ConcreteCompare 88 (res1) (.str "_") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__getattribute__" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt11 arg1 res1 g5 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hcm_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___L1136_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 arg1 res1 g5 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (res1 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___L1141_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (ConcreteCompare 88 (res1) (.str "_") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__setattr__" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt11 arg1 res1 g5 m8 arg0 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hlg_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___L1141_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 arg1 res1 g5 m8 .null arg0 arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt11 : Rt) (rt16 : Rt) (ev1 : Val) (g3 : Val) (g8 : Val) (call10 : Val) (arg1 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server__handle_request_L200_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "connection" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "Exception" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteGlobalRead (rt7) f "format_exc" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) ({ rt11 with heap := (rt11).heap.push (.tuple ([.str "#TRACEBACK", call10] : List Val).toArray) })) (arg1) "send" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.ref (rt11).heap.size])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) ({ rt11 with heap := (rt11).heap.push (.tuple ([.str "#TRACEBACK", call10] : List Val).toArray) })) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt2 rt5 rt7 rt11 rt16 ev1 g3 g8 call10 arg1 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2 hlg_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  let rt9 := rt7
  let rt12 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) ({ rt11 with heap := (rt11).heap.push (.tuple ([.str "#TRACEBACK", call10] : List Val).toArray) })
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server__handle_request_L200_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt12 rt16 ev1 g3 g8 call10 arg1 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (rt27 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (a12 : Val) (call13 : Val) (arg1 : Val) (a16 : Val) (a18 : Val) (arg0 : Val) (a20 : Val) (a22 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server_serve_client_L242_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "current_thread" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (call9) "name" (a12)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "starting server thread to service %r", a12])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg1) "recv" (a16)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg1) "send" (a18)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "id_to_obj" (a20)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "stop_event" (a22)) →
    (ConcreteMethodRead (rt14) (a22) "is_set" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt10 rt14 rt27 g1 a4 g5 a8 call9 a12 call13 arg1 a16 a18 arg0 a20 a22 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hlg_4 hga_5 hcall_0 hp_9 hga_10 hcall_1 hp_14 hga_15 hp_16 hga_17 hp_18 hga_19 hp_20 hga_21 hgm_22 hcall_2 hp_26 htr_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server_serve_client_L242_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt19 rt21 rt23 rt27 rt29 g1 a4 g5 a8 call9 a12 call13 arg1 a16 a18 arg0 a20 a22 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt13 : Rt) (rt14 : Rt) (rt23 : Rt) (rt24 : Rt) (rt29 : Rt) (rt36 : Rt) (rt54 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (g15 : Val) (a18 : Val) (a20 : Val) (callkw22 : Val) (m26 : Val) (call28 : Val) (a31 : Val) (m33 : Val) (call35 : Val) (g39 : Val) (a42 : Val) (g43 : Val) (a46 : Val) (g49 : Val) (a52 : Val) (call53 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server_serve_forever_L168_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Event" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "stop_event" (call5)) →
    (ConcreteGlobalRead (rt7) f "process" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "current_process" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (call12) "_manager_server" (arg0)) →
    (ConcreteGlobalRead (rt14) f "threading" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "Thread" (a18)) →
    (ConcreteAttrRead2 (rt14) (arg0) "accepter" (a20)) →
    (kwNames (k_1) (rt14) = .ok kw21 (rt14)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [a20])) (kw21) (rt14) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt23) (rt24) (callkw22) "daemon" (.bool true)) →
    (ConcreteMethodRead (rt24) (callkw22) "start" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "stop_event" (a31)) →
    (ConcreteMethodRead (rt29) (a31) "is_set" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteTruthy (rt36) (call35) true) →
    (ConcreteGlobalRead (rt36) f "sys" (g39)) →
    (ConcreteAttrRead2 (rt36) (g39) "stdout" (a42)) →
    (ConcreteGlobalRead (rt36) f "sys" (g43)) →
    (ConcreteAttrRead2 (rt36) (g43) "__stdout__" (a46)) →
    (ConcreteCompare 119 (a42) (a46) (.bool false)) →
    (ConcreteGlobalRead (rt36) f "sys" (g49)) →
    (ConcreteAttrRead2 (rt36) (g49) "exit" (a52)) →
    (ConcreteExtCall2 ext (a52) ((withSelf (.null) [Val.int 0])) ([]) (rt36) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt6 rt7 rt13 rt14 rt23 rt24 rt29 rt36 rt54 k_1 g1 a4 call5 arg0 g8 a11 call12 g15 a18 a20 callkw22 m26 call28 a31 m33 call35 g39 a42 g43 a46 g49 a52 call53 kw21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7 hlg_8 hga_9 hcall_1 hp_13 hsa_14 hlg_15 hga_16 hga_17 hp_18 hcall_2 hp_22 hp_23 hsa_24 hgm_25 hcall_3 hp_29 hga_30 hgm_31 hcall_4 hp_35 htr_36 hlg_37 hga_38 hlg_39 hga_40 hcm_41 hlg_42 hga_43 hcall_5 hp_47
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt25 := rt24
  let rt30 := rt29
  let rt32 := rt30
  let rt38 := rt36
  let rt40 := rt38
  let rt41 := rt40
  let rt44 := rt41
  let rt45 := rt44
  let rt47 := rt45
  let rt50 := rt47
  let rt51 := rt50
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_Server_serve_forever_L168_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt13 rt14 rt16 rt17 rt19 rt23 rt24 rt25 rt29 rt30 rt32 rt36 rt38 rt40 rt41 rt44 rt45 rt47 rt50 rt51 rt54 k_1 g1 a4 call5 arg0 g8 a11 call12 g15 a18 a20 callkw22 m26 .null call28 a31 m33 .null call35 g39 a42 g43 a46 g49 a52 call53 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_41) (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_47

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (rt16 : Rt) (rt18 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (a8 : Val) (fmt9 : Val) (g11 : Val) (call13 : Val) (fmt15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager___del___L1400_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "__name__" (a8)) →
    (∀ sv, (a8 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a8) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (fmt9)) →
    (ConcreteGlobalRead (rt10) f "getpid" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (∀ sv, (call13 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call13) (.null) (rt14) (rt16) (fmt15)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str (String.join (([fmt9, Val.str ".__del__ by pid ", fmt15] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt10 rt14 rt16 rt18 g1 a4 arg0 a6 a8 fmt9 g11 call13 fmt15 call17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hga_4 hp_5 hfm_6 hlg_7 hcall_0 hp_11 hp_12 hfm_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager___del___L1400_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt12 rt14 rt16 rt18 g1 a4 arg0 a6 a8 fmt9 g11 call13 fmt15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager___init___L1388_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager___init___L1388_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (m12 : Val) (a15 : Val) (a17 : Val) (a19 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager_get_server_L1403_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "value" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "State" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "INITIAL" (a8)) →
    (ConcreteCompare 119 (a4) (a8) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Server" (m12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_registry" (a15)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_address" (a17)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_authkey" (a19)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_serializer" (a21)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, a17, a19, a21])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt23 arg0 a2 a4 g5 a8 m12 a15 a17 a19 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5 hgm_6 hga_7 hga_8 hga_9 hga_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryManager_get_server_L1403_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt11 rt14 rt16 rt18 rt20 rt23 arg0 a2 a4 g5 a8 m12 .null a15 a17 a19 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryServer_create_L1346_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_SharedMemoryServer_create_L1346_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_5 : Val) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_convert_to_error_L99_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg0) (.str "#ERROR") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (arg1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt k_5 arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_managers_py_convert_to_error_L99_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_5 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool___del___L266_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteCompare 88 (a2) (arg2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt k_1 arg0 a2 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool___del___L266_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__check_running_L351_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "RUN" (g3)) →
    (ConcreteCompare 119 (a2) (g3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__check_running_L351_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt20 : Rt) (rt26 : Rt) (rt36 : Rt) (rt40 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg1 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (arg2 : Val) (g23 : Val) (arg0 : Val) (call25 : Val) (g29 : Val) (a32 : Val) (g33 : Val) (call35 : Val) (a38 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_results_L574_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "current_thread" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (arg1) ((withSelf (.null) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (call5) "_state" (a10)) →
    (ConcreteGlobalRead (rt8) f "RUN" (g11)) →
    (ConcreteCompare 119 (a10) (g11) (.bool false)) →
    ((call7 : Val) = Val.none) →
    (ConcreteGlobalRead (rt8) f "util" (g15)) →
    (ConcreteAttrRead2 (rt8) (g15) "debug" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [.str "result handler got sentinel"])) ([]) (rt8) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (arg2) false) →
    (ConcreteGlobalRead (rt20) f "hasattr" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg0, .str "_reader"])) ([]) (rt20) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteGlobalRead (rt26) f "util" (g29)) →
    (ConcreteAttrRead2 (rt26) (g29) "debug" (a32)) →
    (ConcreteGlobalRead (rt26) f "len" (g33)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [arg2])) ([]) (rt26) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrRead2 (rt36) (call5) "_state" (a38)) →
    (ConcreteExtCall2 ext (a32) ((withSelf (.null) [.str "result handler exiting: len(cache)=%s, thread._state=%s", call35, a38])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt6 rt8 rt20 rt26 rt36 rt40 g1 a4 call5 arg1 call7 a10 g11 g15 a18 call19 arg2 g23 arg0 call25 g29 a32 g33 call35 a38 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 hcall_1 hp_13 hp_14 hga_15 hlg_16 hcm_17 hp_18 hlg_19 hga_20 hcall_2 hp_24 htr_25 hlg_26 hcall_3 hp_30 htr_31 hlg_32 hga_33 hlg_34 hcall_4 hp_38 hga_39 hcall_5 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt22 := rt20
  let rt24 := rt22
  let rt28 := rt26
  let rt30 := rt28
  let rt31 := rt30
  let rt34 := rt31
  let rt37 := rt36
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_results_L574_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt36 rt37 rt40 g1 a4 call5 arg1 call7 a10 g11 g15 a18 call19 arg2 g23 arg0 call25 g29 a32 g33 call35 a38 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_tasks_L528_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "threading" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_tasks_L528_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (rt25 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (a8 : Val) (g9 : Val) (arg1 : Val) (arg2 : Val) (m16 : Val) (call18 : Val) (g20 : Val) (a23 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_workers_L507_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "current_thread" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (15 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (call5) "_state" (a8)) →
    (ConcreteGlobalRead (rt6) f "RUN" (g9)) →
    (ConcreteCompare 88 (a8) (g9) (.bool false)) →
    (ConcreteTruthy (rt6) (arg1) false) →
    (ConcreteMethodRead (rt6) (arg2) "put" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.none])) ([]) (rt6) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteGlobalRead (rt19) f "util" (g20)) →
    (ConcreteAttrRead2 (rt19) (g20) "debug" (a23)) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [.str "worker handler exiting"])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt6 rt19 rt25 g1 a4 call5 a8 g9 arg1 arg2 m16 call18 g20 a23 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hga_9 hlg_10 hcm_11 htr_12 hgm_13 hcall_1 hp_17 hlg_18 hga_19 hcall_2 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt21 := rt19
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__handle_workers_L507_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt19 rt21 rt22 rt25 g1 a4 call5 a8 g9 arg1 arg2 m16 .null call18 g20 a23 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt15 : Rt) (rt24 : Rt) (rt30 : Rt) (rt33 : Rt) (rt45 : Rt) (rt47 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg2 : Val) (call8 : Val) (arg4 : Val) (g12 : Val) (call14 : Val) (g18 : Val) (m21 : Val) (arg1 : Val) (call23 : Val) (g25 : Val) (g27 : Val) (call29 : Val) (arg5 : Val) (arg6 : Val) (callkw32 : Val) (a35 : Val) (m37 : Val) (m40 : Val) (a43 : Val) (arg3 : Val) (call44 : Val) (call46 : Val) (kw31 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__map_async_L471_code k_2)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_running" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "hasattr" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg2, .str "__len__"])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt9) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg2])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 88 (call14) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt15) f "Pool" (g18)) →
    (ConcreteMethodRead (rt15) (g18) "_get_tasks" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1, arg2, arg4])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "MapResult" (g25)) →
    (ConcreteGlobalRead (rt24) f "len" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg2])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (kwNames (k_2) (rt30) = .ok kw31 (rt30)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg0, arg4, call29, arg5, arg6])) (kw31) (rt30) (rt33) (callkw32)) →
    (rt33.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt33) (arg0) "_taskqueue" (a35)) →
    (ConcreteMethodRead (rt33) (a35) "put" (m37)) →
    (ConcreteMethodRead (rt33) (arg0) "_guarded_task_generation" (m40)) →
    (ConcreteAttrRead2 (rt33) (callkw32) "_job" (a43)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [a43, arg3, call23])) ([]) (rt33) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [.ref (rt45).heap.size])) ([]) ({ rt45 with heap := (rt45).heap.push (.tuple ([call44, .none] : List Val).toArray) }) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (callkw32) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt5 rt9 rt15 rt24 rt30 rt33 rt45 rt47 k_2 arg0 m2 call4 g6 arg2 call8 arg4 g12 call14 g18 m21 arg1 call23 g25 g27 call29 arg5 arg6 callkw32 a35 m37 m40 a43 arg3 call44 call46 kw31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 hlg_12 hcall_1 hp_16 htr_17 hp_18 hlg_19 hcall_2 hp_23 hcm_24 hlg_25 hgm_26 hcall_3 hp_30 hp_31 hlg_32 hlg_33 hcall_4 hp_37 hp_38 hcall_5 hp_42 hp_43 hga_44 hgm_45 hgm_46 hga_47 hcall_6 hp_51 hcall_7 hp_55
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt26 := rt24
  let rt28 := rt26
  let rt34 := rt33
  let rt36 := rt34
  let rt39 := rt36
  let rt42 := rt39
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__map_async_L471_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt19 rt20 rt24 rt26 rt28 rt30 rt33 rt34 rt36 rt39 rt42 rt45 rt47 k_2 arg0 m2 .null call4 g6 arg2 call8 arg4 g12 call14 g18 m21 .null arg1 call23 g25 g27 call29 arg5 arg6 callkw32 a35 m37 .null m40 .null a43 arg3 call44 call46 kw31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt25 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (a13 : Val) (a15 : Val) (a17 : Val) (a19 : Val) (a21 : Val) (a23 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__repopulate_pool_L305_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_repopulate_pool_static" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ctx" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "Process" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_processes" (a9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pool" (a11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_inqueue" (a13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_outqueue" (a15)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initializer" (a17)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initargs" (a19)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_maxtasksperchild" (a21)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_wrap_exception" (a23)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a5, a7, a9, a11, a13, a15, a17, a19, a21, a23])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt25 arg0 m2 a5 a7 a9 a11 a13 a15 a17 a19 a21 a23 call24 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hga_3 hga_4 hga_5 hga_6 hga_7 hga_8 hga_9 hga_10 hga_11 hcall_0 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__repopulate_pool_L305_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt25 arg0 m2 .null a5 a7 a9 a11 a13 a15 a17 a19 a21 a23 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt15 : Rt) (rt16 : Rt) (rt23 : Rt) (rt30 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (a18 : Val) (a20 : Val) (a22 : Val) (a25 : Val) (a27 : Val) (a29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__setup_queues_L345_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ctx" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "SimpleQueue" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_inqueue" (call6)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_ctx" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "SimpleQueue" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_outqueue" (call14)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_inqueue" (a18)) →
    (ConcreteAttrRead2 (rt16) (a18) "_writer" (a20)) →
    (ConcreteAttrRead2 (rt16) (a20) "send" (a22)) →
    (ConcreteAttrWrite (rt16) (rt23) (arg0) "_quick_put" (a22)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_outqueue" (a25)) →
    (ConcreteAttrRead2 (rt23) (a25) "_reader" (a27)) →
    (ConcreteAttrRead2 (rt23) (a27) "recv" (a29)) →
    (ConcreteAttrWrite (rt23) (rt30) (arg0) "_quick_get" (a29)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt7 rt8 rt15 rt16 rt23 rt30 arg0 a2 m4 call6 a10 m12 call14 a18 a20 a22 a25 a27 a29 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hsa_7 hga_8 hgm_9 hcall_1 hp_13 hsa_14 hga_15 hga_16 hga_17 hsa_18 hga_19 hga_20 hga_21 hsa_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt24 := rt23
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool__setup_queues_L345_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt9 rt11 rt15 rt16 rt17 rt19 rt21 rt23 rt24 rt26 rt28 rt30 arg0 a2 m4 .null call6 a10 m12 .null call14 a18 a20 a22 a25 a27 a29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_close_L647_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "closing pool"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_state" (a8)) →
    (ConcreteGlobalRead (rt6) f "RUN" (g9)) →
    (ConcreteCompare 88 (a8) (g9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt6 g1 a4 call5 arg0 a8 g9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hga_7 hlg_8 hcm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_close_L647_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 g1 a4 call5 arg0 a8 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt23 : Rt) (rt27 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg3 : Val) (g8 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (m18 : Val) (a21 : Val) (arg1 : Val) (arg2 : Val) (call22 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_imap_L396_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_running" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteCompare 88 (arg3) (Val.int 1) (.bool true)) →
    (ConcreteGlobalRead (rt5) f "IMapIterator" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg0])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_taskqueue" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "put" (m15)) →
    (ConcreteMethodRead (rt11) (arg0) "_guarded_task_generation" (m18)) →
    (ConcreteAttrRead2 (rt11) (call10) "_job" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21, arg1, arg2])) ([]) (rt11) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrRead2 (rt23) (call10) "_set_length" (a25)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.ref (rt23).heap.size])) ([]) ({ rt23 with heap := (rt23).heap.push (.tuple ([call22, a25] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call10) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 rt11 rt23 rt27 k_2 arg0 m2 call4 arg3 g8 call10 a13 m15 m18 a21 arg1 arg2 call22 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hcm_9 hlg_10 hcall_1 hp_14 hp_15 hga_16 hgm_17 hgm_18 hga_19 hcall_2 hp_23 hga_24 hcall_3 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt20 := rt17
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_imap_L396_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt14 rt17 rt20 rt23 rt24 rt27 k_2 arg0 m2 .null call4 arg3 g8 call10 a13 m15 .null m18 .null a21 arg1 arg2 call22 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt23 : Rt) (rt27 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg3 : Val) (g8 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (m18 : Val) (a21 : Val) (arg1 : Val) (arg2 : Val) (call22 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_imap_unordered_L425_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_running" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteCompare 88 (arg3) (Val.int 1) (.bool true)) →
    (ConcreteGlobalRead (rt5) f "IMapUnorderedIterator" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg0])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_taskqueue" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "put" (m15)) →
    (ConcreteMethodRead (rt11) (arg0) "_guarded_task_generation" (m18)) →
    (ConcreteAttrRead2 (rt11) (call10) "_job" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21, arg1, arg2])) ([]) (rt11) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrRead2 (rt23) (call10) "_set_length" (a25)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.ref (rt23).heap.size])) ([]) ({ rt23 with heap := (rt23).heap.push (.tuple ([call22, a25] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call10) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt11 rt23 rt27 k_2 arg0 m2 call4 arg3 g8 call10 a13 m15 m18 a21 arg1 arg2 call22 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hcm_9 hlg_10 hcall_1 hp_14 hp_15 hga_16 hgm_17 hgm_18 hga_19 hcall_2 hp_23 hga_24 hcall_3 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt20 := rt17
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_imap_unordered_L425_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt14 rt17 rt20 rt23 rt24 rt27 k_2 arg0 m2 .null call4 arg3 g8 call10 a13 m15 .null m18 .null a21 arg1 arg2 call22 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_join_L659_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "util" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_Pool_join_L659_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt18 : Rt) (rt30 : Rt) (arg4 : Val) (g1 : Val) (g3 : Val) (call5 : Val) (arg1 : Val) (a12 : Val) (arg0 : Val) (a14 : Val) (g15 : Val) (call17 : Val) (arg2 : Val) (g23 : Val) (a26 : Val) (res27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_worker_L97_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg4, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteCompare 188 (arg4) (Val.int 1) (.bool true)) →
    (ConcreteAttrRead2 (rt6) (arg1) "put" (a12)) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "get" (a14)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "hasattr" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, .str "_writer"])) ([]) (rt6) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    ((arg2 : Val) = Val.none) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt18) (arg4) false) →
    (ConcreteGlobalRead (rt18) f "util" (g23)) →
    (ConcreteAttrRead2 (rt18) (g23) "debug" (a26)) →
    (ConcreteBinOp2 (rt18) 6 (.str "worker exiting after %d tasks") (Val.int 0) (res27)) →
    (ConcreteExtCall2 ext (a26) ((withSelf (.null) [res27])) ([]) (rt18) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt6 rt18 rt30 arg4 g1 g3 call5 arg1 a12 arg0 a14 g15 call17 arg2 g23 a26 res27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hcm_12 hga_13 hp_14 hga_15 hp_16 hlg_17 hcall_1 hp_21 htr_22 hp_23 hp_24 htr_25 hlg_26 hga_27 hbo_28 hcall_2 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt16 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave22am.w22am_Lib_multiprocessing_pool_py_worker_L97_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 arg4 g1 g3 call5 arg1 a12 arg0 a14 g15 call17 arg2 g23 a26 res27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) hp_23 hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (arg1 : Val) (arg2 : Val) (a16 : Val) (a19 : Val) (a21 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapIterator__set_L877_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cond" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_index" (a12)) →
    (ConcreteCompare 88 (a12) (arg1) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_unsorted" (a16)) →
    (ConcreteSetItem (rt10) (rt17) (a16) (arg1) (arg2)) →
    (ConcreteAttrRead2 (rt17) (arg0) "_index" (a19)) →
    (ConcreteAttrRead2 (rt17) (arg0) "_length" (a21)) →
    (ConcreteCompare 88 (a19) (a21) (.bool false)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt17) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt5 rt8 rt10 rt17 rt25 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 arg1 arg2 a16 a19 a21 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hls_4 hls_5 hcall_0 hp_9 hga_10 hcm_11 hga_12 hsi_13 hga_14 hga_15 hcm_16 hcall_1 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapIterator__set_L877_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt13 rt15 rt17 rt18 rt20 rt22 rt25 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 arg1 arg2 a16 a19 a21 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg1 : Val) (a13 : Val) (a15 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapIterator__set_length_L894_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cond" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_length" (arg1)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_index" (a13)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_length" (a15)) →
    (ConcreteCompare 88 (a13) (a15) (.bool false)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt11) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 rt8 rt10 rt11 rt19 arg0 a2 sm3 sself4 sm6 sself7 call9 arg1 a13 a15 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hls_3 hls_4 hcall_0 hp_8 hsa_9 hga_10 hga_11 hcm_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapIterator__set_length_L894_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt12 rt14 rt16 rt19 arg0 a2 sm3 sself4 sm6 sself7 call9 arg1 a13 a15 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt22 : Rt) (rt29 : Rt) (rt37 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (arg2 : Val) (call16 : Val) (a19 : Val) (res20 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (a31 : Val) (a33 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapUnorderedIterator__set_L908_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cond" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_items" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "append" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg2])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrRead2 (rt17) (arg0) "_index" (a19)) →
    (ConcreteBinOp2 (rt17) 13 (a19) (Val.int 1) (res20)) →
    (ConcreteAttrWrite (rt17) (rt22) (arg0) "_index" (res20)) →
    (ConcreteAttrRead2 (rt22) (arg0) "_cond" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "notify" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "_index" (a31)) →
    (ConcreteAttrRead2 (rt29) (arg0) "_length" (a33)) →
    (ConcreteCompare 88 (a31) (a33) (.bool false)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt29) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt5 rt8 rt10 rt17 rt22 rt29 rt37 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m14 arg2 call16 a19 res20 a24 m26 call28 a31 a33 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hgm_10 hcall_1 hp_14 hga_15 hbo_16 hsa_17 hga_18 hgm_19 hcall_2 hp_23 hga_24 hga_25 hcm_26 hcall_3 hp_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt13 := rt11
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  let rt32 := rt30
  let rt34 := rt32
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_IMapUnorderedIterator__set_L908_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt13 rt17 rt18 rt21 rt22 rt23 rt25 rt29 rt30 rt32 rt34 rt37 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m14 .null arg2 call16 a19 res20 a24 m26 .null call28 a31 a33 call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (rt12 : Rt) (rt13 : Rt) (rt23 : Rt) (rt26 : Rt) (k_0 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (arg5 : Val) (callkw7 : Val) (arg3 : Val) (res10 : Val) (arg2 : Val) (res16 : Val) (g18 : Val) (res20 : Val) (call22 : Val) (res24 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_MapResult___init___L796_code k_0)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ApplyResult" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg4, arg5])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_success" (.bool true)) →
    (ConcreteBinOp2 ({ rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }) 5 (.ref (rt9).heap.size) (arg3) (res10)) →
    (ConcreteAttrWrite ({ rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }) (rt12) (arg0) "_value" (res10)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_chunksize" (arg2)) →
    (ConcreteCompare 58 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 (rt13) 2 (arg3) (arg2) (res16)) →
    (ConcreteGlobalRead (rt13) f "bool" (g18)) →
    (ConcreteBinOp2 (rt13) 6 (arg3) (arg2) (res20)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [res20])) ([]) (rt13) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteBinOp2 (rt23) 0 (res16) (call22) (res24)) →
    (ConcreteAttrWrite (rt23) (rt26) (arg0) "_number_left" (res24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt8 rt9 rt12 rt13 rt23 rt26 k_0 g1 m4 arg0 arg1 arg4 arg5 callkw7 arg3 res10 arg2 res16 g18 res20 call22 res24 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hgm_7 hp_8 hcall_0 hp_12 hsa_13 hbo_14 hsa_15 hsa_16 hcm_17 hbo_18 hlg_19 hbo_20 hcall_1 hp_24 hbo_25 hsa_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt11 := { rt9 with heap := (rt9).heap.push (.list ([.none] : List Val).toArray) }
  let rt14 := rt13
  let rt17 := rt14
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_MapResult___init___L796_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt9 rt11 rt12 rt13 rt14 rt17 rt19 rt21 rt23 rt25 rt26 k_0 g1 m4 .null arg0 arg1 arg4 arg5 callkw7 arg3 res10 arg2 res16 g18 res20 call22 res24 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_MapResult__set_L809_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_number_left" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_MapResult__set_L809_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt18 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (arg1 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_Pool__help_stuff_finish_L672_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "removing tasks from inqueue until task handler finished"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_rlock" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "acquire" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg1) "is_alive" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt6 rt13 rt18 g1 a4 call5 arg0 a8 m10 call12 arg1 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 hgm_14 hcall_2 hp_18 htr_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt14 := rt13
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_Pool__help_stuff_finish_L672_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt13 rt14 rt18 rt20 g1 a4 call5 arg0 a8 m10 .null call12 arg1 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt14 : Rt) (rt17 : Rt) (rt23 : Rt) (rt30 : Rt) (rt32 : Rt) (rt37 : Rt) (rt42 : Rt) (rt47 : Rt) (rt52 : Rt) (rt58 : Rt) (rt64 : Rt) (rt72 : Rt) (rt78 : Rt) (rt84 : Rt) (rt90 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (arg6 : Val) (arg5 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (arg7 : Val) (g18 : Val) (a21 : Val) (call22 : Val) (arg0 : Val) (m25 : Val) (arg2 : Val) (g27 : Val) (arg4 : Val) (call29 : Val) (call31 : Val) (arg8 : Val) (m34 : Val) (call36 : Val) (g40 : Val) (m44 : Val) (call46 : Val) (arg3 : Val) (m49 : Val) (call51 : Val) (g53 : Val) (a56 : Val) (call57 : Val) (g59 : Val) (a62 : Val) (call63 : Val) (g67 : Val) (a70 : Val) (call71 : Val) (g73 : Val) (a76 : Val) (call77 : Val) (g79 : Val) (a82 : Val) (call83 : Val) (g85 : Val) (a88 : Val) (call89 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_Pool__terminate_pool_L681_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "util" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "debug" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "finalizing pool"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "TERMINATE" (g7)) →
    (ConcreteAttrWrite (rt6) (rt9) (arg6) "_state" (g7)) →
    (ConcreteMethodRead (rt9) (arg5) "put" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.none])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "TERMINATE" (g15)) →
    (ConcreteAttrWrite (rt14) (rt17) (arg7) "_state" (g15)) →
    (ConcreteGlobalRead (rt17) f "util" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "debug" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [.str "helping task handler/workers to finish"])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (arg0) "_help_stuff_finish" (m25)) →
    (ConcreteGlobalRead (rt23) f "len" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg4])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [arg2, arg7, call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteMethodRead (rt32) (arg8) "is_alive" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteTruthy (rt37) (call36) true) →
    (ConcreteGlobalRead (rt37) f "TERMINATE" (g40)) →
    (ConcreteAttrWrite (rt37) (rt42) (arg8) "_state" (g40)) →
    (ConcreteMethodRead (rt42) (arg5) "put" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [.none])) ([]) (rt42) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteMethodRead (rt47) (arg3) "put" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [.none])) ([]) (rt47) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteGlobalRead (rt52) f "util" (g53)) →
    (ConcreteAttrRead2 (rt52) (g53) "debug" (a56)) →
    (ConcreteExtCall2 ext (a56) ((withSelf (.null) [.str "joining worker handler"])) ([]) (rt52) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteGlobalRead (rt58) f "threading" (g59)) →
    (ConcreteAttrRead2 (rt58) (g59) "current_thread" (a62)) →
    (ConcreteExtCall2 ext (a62) ((withSelf (.null) [])) ([]) (rt58) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (((((if pyIs (rt64) (call63) (arg6) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteTruthy (rt64) (arg4) false) →
    (ConcreteGlobalRead (rt64) f "util" (g67)) →
    (ConcreteAttrRead2 (rt64) (g67) "debug" (a70)) →
    (ConcreteExtCall2 ext (a70) ((withSelf (.null) [.str "joining task handler"])) ([]) (rt64) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (ConcreteGlobalRead (rt72) f "threading" (g73)) →
    (ConcreteAttrRead2 (rt72) (g73) "current_thread" (a76)) →
    (ConcreteExtCall2 ext (a76) ((withSelf (.null) [])) ([]) (rt72) (rt78) (call77)) →
    (rt78.pendingExc = .null) →
    (((((if pyIs (rt78) (call77) (arg7) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteGlobalRead (rt78) f "util" (g79)) →
    (ConcreteAttrRead2 (rt78) (g79) "debug" (a82)) →
    (ConcreteExtCall2 ext (a82) ((withSelf (.null) [.str "joining result handler"])) ([]) (rt78) (rt84) (call83)) →
    (rt84.pendingExc = .null) →
    (ConcreteGlobalRead (rt84) f "threading" (g85)) →
    (ConcreteAttrRead2 (rt84) (g85) "current_thread" (a88)) →
    (ConcreteExtCall2 ext (a88) ((withSelf (.null) [])) ([]) (rt84) (rt90) (call89)) →
    (rt90.pendingExc = .null) →
    (((((if pyIs (rt90) (call89) (arg8) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteTruthy (rt90) (arg4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 98) f none rt = .ok (.none) { rt90 with pyRecursionRemaining := (rt90).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt6 rt9 rt14 rt17 rt23 rt30 rt32 rt37 rt42 rt47 rt52 rt58 rt64 rt72 rt78 rt84 rt90 g1 a4 call5 g7 arg6 arg5 m11 call13 g15 arg7 g18 a21 call22 arg0 m25 arg2 g27 arg4 call29 call31 arg8 m34 call36 g40 m44 call46 arg3 m49 call51 g53 a56 call57 g59 a62 call63 g67 a70 call71 g73 a76 call77 g79 a82 call83 g85 a88 call89 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hga_9 hcall_0 hp_13 hlg_14 hsa_15 hgm_16 hcall_1 hp_20 hlg_21 hsa_22 hlg_23 hga_24 hcall_2 hp_28 hgm_29 hlg_30 hcall_3 hp_34 hcall_4 hp_38 hgm_39 hcall_5 hp_43 htr_44 hlg_45 hsa_46 hgm_47 hcall_6 hp_51 hgm_52 hcall_7 hp_56 hlg_57 hga_58 hcall_8 hp_62 hlg_63 hga_64 hcall_9 hp_68 hp_69 htr_70 hlg_71 hga_72 hcall_10 hp_76 hlg_77 hga_78 hcall_11 hp_82 hp_83 hlg_84 hga_85 hcall_12 hp_89 hlg_90 hga_91 hcall_13 hp_95 hp_96 htr_97
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt9
  let rt16 := rt14
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt23
  let rt28 := rt24
  let rt33 := rt32
  let rt39 := rt37
  let rt41 := rt39
  let rt43 := rt42
  let rt48 := rt47
  let rt54 := rt52
  let rt55 := rt54
  let rt60 := rt58
  let rt61 := rt60
  let rt66 := rt64
  let rt68 := rt66
  let rt69 := rt68
  let rt74 := rt72
  let rt75 := rt74
  let rt80 := rt78
  let rt81 := rt80
  let rt86 := rt84
  let rt87 := rt86
  let rt92 := rt90
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_Pool__terminate_pool_L681_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt10 rt14 rt16 rt17 rt19 rt20 rt23 rt24 rt28 rt30 rt32 rt33 rt37 rt39 rt41 rt42 rt43 rt47 rt48 rt52 rt54 rt55 rt58 rt60 rt61 rt64 rt66 rt68 rt69 rt72 rt74 rt75 rt78 rt80 rt81 rt84 rt86 rt87 rt90 rt92 g1 a4 call5 g7 arg6 arg5 m11 .null call13 g15 arg7 g18 a21 call22 arg0 m25 .null arg2 g27 arg4 call29 call31 arg8 m34 .null call36 g40 m44 .null call46 arg3 m49 .null call51 g53 a56 call57 g59 a62 call63 g67 a70 call71 g73 a76 call77 g79 a82 call83 g85 a88 call89
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_44) (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56 (concrete_loadGlobal_of_read _ _ _ _ hlg_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 (concrete_loadGlobal_of_read _ _ _ _ hlg_63) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_64) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_68 hp_69 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_70) (concrete_loadGlobal_of_read _ _ _ _ hlg_71) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_72) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_76 (concrete_loadGlobal_of_read _ _ _ _ hlg_77) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_78) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_82 hp_83 (concrete_loadGlobal_of_read _ _ _ _ hlg_84) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_85) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_89 (concrete_loadGlobal_of_read _ _ _ _ hlg_90) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_91) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_95 hp_96 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_97)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (rt24 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (a16 : Val) (a18 : Val) (a21 : Val) (a23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_ThreadPool__setup_queues_L932_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "queue" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "SimpleQueue" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_inqueue" (call5)) →
    (ConcreteGlobalRead (rt7) f "queue" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "SimpleQueue" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_outqueue" (call12)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_inqueue" (a16)) →
    (ConcreteAttrRead2 (rt14) (a16) "put" (a18)) →
    (ConcreteAttrWrite (rt14) (rt19) (arg0) "_quick_put" (a18)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_outqueue" (a21)) →
    (ConcreteAttrRead2 (rt19) (a21) "get" (a23)) →
    (ConcreteAttrWrite (rt19) (rt24) (arg0) "_quick_get" (a23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt6 rt7 rt13 rt14 rt19 rt24 g1 a4 call5 arg0 g8 a11 call12 a16 a18 a21 a23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7 hlg_8 hga_9 hcall_1 hp_13 hsa_14 hga_15 hga_16 hsa_17 hga_18 hga_19 hsa_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt19
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_pool_py_ThreadPool__setup_queues_L932_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt13 rt14 rt15 rt17 rt19 rt20 rt22 rt24 g1 a4 call5 arg0 g8 a11 call12 a16 a18 a21 a23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_fork_py_Popen__launch_L66_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_fork_py_Popen__launch_L66_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_forkserver_py_Popen___init___L33_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrWriteErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt4) (arg0) "_fds" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_forkserver_py_Popen___init___L33_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_forkserver_py_Popen__launch_L41_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "spawn" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_forkserver_py_Popen__launch_L41_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard163_bridge_count : Nat := 75
def shard163_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard163_bridge_thm : shard163_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-163"
    pyFile := "Lib/multiprocessing/connection.py"
    pyFns := ["libBridgesExt_shard_163"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (52 ok, 23 err; 28 pure, 47 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt163.lean"
    status := .proven
    prop := ``shard163_bridge_spec
    thm := some ``shard163_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt163
