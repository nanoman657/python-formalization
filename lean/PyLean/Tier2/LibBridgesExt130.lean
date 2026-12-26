import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave21au
import PyLean.Bytecode.Wave21av
import PyLean.Bytecode.Wave21aw
import PyLean.Bytecode.Wave21ax

/-!
PyLean.Tier2.LibBridgesExt130 — Auto-generated ConcreteBridgeExt2 Shards (Shard 130, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt130

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (g2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py__run_finalizers_L398_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "_finalizer_registry" (g2)) →
    ((g2 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt1 k_1 k_2 k_3 arg0 g2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hp_4
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py__run_finalizers_L398_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_2 k_3 arg0 g2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py_log_to_stderr_L88_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "logging" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py_log_to_stderr_L88_wp) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (arg0 : Val) (g1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py_register_after_fork_L301_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_afterfork_registry" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "next" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_afterfork_counter" (g5)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "id" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteSetItem ({ rt12 with heap := (rt12).heap.push (.tuple ([call7, call11, arg1] : List Val).toArray) }) (rt13) (g1) (.ref (rt12).heap.size) (arg0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt8 rt12 rt13 arg0 g1 g3 g5 call7 g9 call11 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13 hsi_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave21au.w21au_Lib_multiprocessing_util_py_register_after_fork_L301_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 arg0 g1 g3 g5 call7 g9 call11 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_14)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (k_0 : Val) (g1 : Val) (arg0 : Val) (fn3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py_ForkAwareLocal___init___L516_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "register_after_fork" (g1)) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn3 rt4) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, fn3])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 rt6 k_0 g1 arg0 fn3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py_ForkAwareLocal___init___L516_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_0 g1 arg0 fn3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py__cleanup_tests_L597_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "test" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt2 k_1 k_2 k_3 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py__cleanup_tests_L597_wp) P (concreteOMExt2 P ext) f rt rt2 k_1 k_2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py__flush_std_streams_L563_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 rt7 rt9 ev1 g3 g5 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py__flush_std_streams_L563_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 rt9 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py_spawnv_passfds_L577_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "_posixsubprocess" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_multiprocessing_util_py_spawnv_passfds_L577_wp) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (a4 : Val) (cmp5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__can_security_check_L10_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "name" (a4)) →
    (ConcreteCompare 72 (a4) (.str "posix") (cmp5)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (cmp5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (cmp5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt g1 a4 cmp5 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2 htr_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__can_security_check_L10_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt8 g1 a4 cmp5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__getpwuid_L15_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "pwd" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "ImportError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "LookupError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt2 rt7 rt9 ev1 g3 g5 h0 hc hip hst hown hrec hexc hime_0 hlg_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__getpwuid_L15_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr)) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__netrclex_push_token_L76_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pushback" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py__netrclex_push_token_L76_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py_netrc___repr___L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "hosts" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py_netrc___repr___L188_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_15 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py_netrc__parse_L94_code k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_netrclex" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_15 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_netrc_py_netrc__parse_L94_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_15 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__get_bothseps_L34_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.str "\\/") { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__get_bothseps_L34_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (arg9 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__getfinalpathname_nonstrict_L607_code k_3 k_4 k_5 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg9)) } = rt1) →
    (9 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "isinstance" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 5 } (ev2) (rt3))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt1 rt3 k_3 k_4 k_5 k_6 k_7 arg9 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__getfinalpathname_nonstrict_L607_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_3 k_4 k_5 k_6 k_7 arg9 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__isreservedname_L320_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGetItemErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (rt2) (arg0) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_3 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgie_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__isreservedname_L320_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getItem_of_err P HostExt2.empty ctx _ _ _ _ _ hgie_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__readlink_deep_L565_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py__readlink_deep_L565_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (k_10 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (ev6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_expandvars_L409_code k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg7)) } = rt4) →
    (7 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg8)) } = rt5) →
    (8 < f.fast.size) →
    (ConcreteGlobalMiss (rt5) (rt7) f "os" (ev6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev6)) (excFinalRt P { f with instrPtr := 7 } (ev6) (rt7))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt7 k_10 arg4 arg5 arg6 arg7 arg8 ev6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlge_15
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_expandvars_L409_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt7 k_10 arg4 arg5 arg6 arg7 arg8 ev6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_15)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_isabs_L80_code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_9 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_isabs_L80_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_ismount_L282_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_ismount_L282_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_12 : Val) (k_13 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_realpath_L674_code k_12 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "normpath" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_12 k_13 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_realpath_L674_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_12 k_13 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_split_L224_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_ntpath_py_split_L224_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral___float___L413_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt6 rt8 g1 g3 arg0 call5 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral___float___L413_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 g1 g3 arg0 call5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral___index___L342_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 6) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral___index___L342_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (intr1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral_numerator_L418_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (5) (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (intr1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .ok (intr1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt2 arg0 intr1 h0 hc hip hst hown hrec hexc hp_0 hin_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Integral_numerator_L418_wp) P (concreteOMExt2 P ext) f rt rt2 arg0 intr1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_1 fr))

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Rational___float___L317_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "numerator" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "int" (g7)) →
    (ConcreteAttrRead2 (rt6) (arg0) "denominator" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 11 (call5) (call11) (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (res13) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt6 rt12 g1 arg0 a4 call5 g7 a10 call11 res13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12 hbo_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Rational___float___L317_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 g1 arg0 a4 call5 g7 a10 call11 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real___complex___L271_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "complex" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 rt8 g1 g3 arg0 call5 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real___complex___L271_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 g1 g3 arg0 call5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (intr1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real_conjugate_L285_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (5) (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (intr1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .ok (intr1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt2 arg0 intr1 h0 hc hip hst hown hrec hexc hp_0 hin_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real_conjugate_L285_wp) P (concreteOMExt2 P ext) f rt rt2 arg0 intr1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_1 fr))

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (intr1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real_real_L276_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (5) (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (intr1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .ok (intr1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt2 arg0 intr1 h0 hc hip hst hown hrec hexc hp_0 hin_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_numbers_py_Real_real_L276_wp) P (concreteOMExt2 P ext) f rt rt2 arg0 intr1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_1 fr))

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_format_option_strings_L330_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "takes_value" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_format_option_strings_L330_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (k_3 : Val) (arg1 : Val) (res3 : Val) (res5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_set_long_opt_delimiter_L219_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_3) (arg1) true) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "%s") (arg1) (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (.str "%s") (res5)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_long_opt_fmt" (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt7 k_3 arg1 res3 res5 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hbo_3 hbo_4 hsa_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_set_long_opt_delimiter_L219_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 k_3 arg1 res3 res5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (k_3 : Val) (arg1 : Val) (res3 : Val) (res5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_set_short_opt_delimiter_L213_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_3) (arg1) true) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "%s") (arg1) (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (.str "%s") (res5)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_short_opt_fmt" (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt7 k_3 arg1 res3 res5 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hbo_3 hbo_4 hsa_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_set_short_opt_delimiter_L213_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 k_3 arg1 res3 res5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_store_option_strings_L312_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "indent" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_HelpFormatter_store_option_strings_L312_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__check_conflict_L951_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg1) "_short_opts" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__check_conflict_L951_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt10 : Rt) (rt12 : Rt) (mp1 : Val) (arg0 : Val) (mp5 : Val) (mp9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__create_option_mappings_L914_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "_short_opt" (mp1)) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (ConcreteAttrWrite (rt6) (rt8) (arg0) "_long_opt" (mp5)) →
    (mkDict (rt8) = .ok mp9 rt10) →
    (ConcreteAttrWrite (rt10) (rt12) (arg0) "defaults" (mp9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 rt4 rt6 rt8 rt10 rt12 mp1 arg0 mp5 mp9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_3 hp_4 hsa_6 hp_7 hsa_9
  let rt3 := rt2
  let rt7 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__create_option_mappings_L914_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt6 rt7 rt8 rt10 rt11 rt12 mp1 arg0 mp5 mp9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) hp_7 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt9 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__share_option_mappings_L923_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "_short_opt" (a2)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_short_opt" (a2)) →
    (ConcreteAttrRead2 (rt3) (arg1) "_long_opt" (a5)) →
    (ConcreteAttrWrite (rt3) (rt6) (arg0) "_long_opt" (a5)) →
    (ConcreteAttrRead2 (rt6) (arg1) "defaults" (a8)) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "defaults" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt3 rt6 rt9 arg1 a2 arg0 a5 a8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hsa_3 hga_4 hsa_5 hga_6 hsa_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer__share_option_mappings_L923_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt6 rt7 rt9 arg1 a2 arg0 a5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer_set_conflict_handler_L930_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_2) (arg1) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "conflict_handler" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt3 k_2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hsa_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py_OptionContainer_set_conflict_handler_L930_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py__parse_int_L400_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_parse_num" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave21av.w21av_Lib_optparse_py__parse_int_L400_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (arg1 : Val) (m2 : Val) (arg0 : Val) (m5 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionContainer_format_description_L1047_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "format_description" (m2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_description" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt8 rt10 arg1 m2 arg0 m5 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionContainer_format_description_L1047_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt10 arg1 m2 .null arg0 m5 .null call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionContainer_remove_option_L1022_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_short_opt" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionContainer_remove_option_L1022_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (arg0 : Val) (m3 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionGroup__create_option_list_L1067_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "option_list" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteMethodRead (rt1) (arg0) "_share_option_mappings" (m3)) →
    (ConcreteAttrRead2 (rt1) (arg0) "parser" (a6)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [a6])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt1 rt8 arg0 m3 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hgm_2 hga_3 hcall_0 hp_7
  let rt2 := rt1
  let rt5 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionGroup__create_option_list_L1067_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt8 arg0 m3 .null a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__create_option_list_L1213_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "option_list" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "option_groups" (.ref (rt1).heap.size)) →
    (ConcreteMethodRead (rt2) (arg0) "_create_option_mappings" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt1 rt2 rt7 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hgm_3 hcall_0 hp_7
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__create_option_list_L1213_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__get_all_options_L1283_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "option_list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_0 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__get_all_options_L1283_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__init_parsing_state_L1238_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "rargs" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "largs" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "values" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt1 rt2 rt3 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__init_parsing_state_L1238_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__process_long_opt_L1450_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "pop" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__process_long_opt_L1450_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__process_short_opts_L1486_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "pop" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser__process_short_opts_L1486_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser_format_option_help_L1590_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "store_option_strings" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py_OptionParser_format_option_help_L1590_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py__match_abbrev_L1635_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (arg0) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_optparse_py__match_abbrev_L1635_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___getitem___L724_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_data" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___getitem___L724_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___ior___L771_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "update" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___ior___L771_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___iter___L747_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___iter___L747_code) { f with instrPtr := 0 } [] [entryFrame] fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }))
private theorem b_49_thm : b_49_spec := by
  intro P f rt fnobj1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___iter___L747_wp) P (concreteOMExt2 P HostExt2.empty) f rt fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___setitem___L732_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "encodekey" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ___setitem___L732_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ_clear_L790_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_clearenv" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (arg0) "_data" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "clear" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 rt11 g1 call3 arg0 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hgm_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ_clear_L790_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 g1 call3 arg0 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ_setdefault_L766_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (arg1) true) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (arg1) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt arg1 arg0 res3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hbo_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__Environ_setdefault_L766_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 arg1 arg0 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__add_L117_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_globals" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt arg1 g1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hct_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__add_L117_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 arg1 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__check_bytes_L854_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__check_bytes_L854_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (arg6 : Val) (arg7 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__create_environ_mapping_L795_code k_1 k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg6)) } = rt1) →
    (6 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg7)) } = rt2) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt4) f "name" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt1 rt2 rt4 k_1 k_2 k_3 k_4 arg6 arg7 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__create_environ_mapping_L795_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 k_1 k_2 k_3 k_4 arg6 arg7 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (k_0 : Val) (k_1 : Val) (arg2 : Val) (arg3 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__fscodec_L873_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg3)) } = rt2) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt4) f "sys" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt1 rt2 rt4 k_0 k_1 arg2 arg3 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__fscodec_L873_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 k_0 k_1 arg2 arg3 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (arg18 : Val) (arg19 : Val) (fnobj3 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__fwalk_L511_code k_1 k_2 k_3 k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[18]? = some arg18) →
    (f.fast[19]? = some arg19) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg18)) } = rt1) →
    (18 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg19)) } = rt2) →
    (19 < f.fast.size) →
    (getFunc f.funcobj (rt2) = .ok fnobj3 (rt2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .ok (.ref (rt2).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__fwalk_L511_code k_1 k_2 k_3 k_4 k_5 k_6) { f with instrPtr := 2, fast := ((f.fast).setIfInBounds 18 (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)).setIfInBounds 19 (Val.ref (rt1).heap.size) } [] [entryFrame] fnobj3 (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt1 rt2 k_1 k_2 k_3 k_4 k_5 k_6 arg18 arg19 fnobj3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__fwalk_L511_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 k_1 k_2 k_3 k_4 k_5 k_6 arg18 arg19 fnobj3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__get_exports_list_L44_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__all__" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__get_exports_list_L44_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___exit___L1086_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "close" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___exit___L1086_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (arg1 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___getattr___L1088_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stream" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 g1 arg0 a4 arg1 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___getattr___L1088_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 arg0 a4 arg1 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___iter___L1090_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "iter" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stream" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py__wrap_close___iter___L1090_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_execle_L594_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (.int (-1)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_execle_L594_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_execlpe_L609_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (.int (-1)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_execlpe_L609_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_fwalk_L459_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_fwalk_L459_code) { f with instrPtr := 0 } [] [entryFrame] fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }))
private theorem b_64_thm : b_64_spec := by
  intro P f rt fnobj1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_fwalk_L459_wp) P (concreteOMExt2 P HostExt2.empty) f rt fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_get_exec_path_L669_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_get_exec_path_L669_wp) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_makedirs_L222_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "path" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_makedirs_L222_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_renames_L283_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "path" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_renames_L283_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_spawnle_L1003_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg2) (.int (-1)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_spawnle_L1003_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_spawnlpe_L1031_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg2) (.int (-1)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_spawnlpe_L1031_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_walk_L315_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_walk_L315_code k_2 k_3) { f with instrPtr := 0 } [] [entryFrame] fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }))
private theorem b_70_thm : b_70_spec := by
  intro P f rt k_2 k_3 fnobj1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_os_py_walk_L315_wp) P (concreteOMExt2 P HostExt2.empty) f rt k_2 k_3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21aw.w21aw_Lib_pathlib___init___py__PathParents___init___L57_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_path" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg1) "drive" (a3)) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "_drv" (a3)) →
    (ConcreteAttrRead2 (rt4) (arg1) "root" (a6)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "_root" (a6)) →
    (ConcreteAttrRead2 (rt7) (arg1) "_tail" (a9)) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_tail" (a9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt1 rt4 rt7 rt10 arg1 arg0 a3 a6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hsa_4 hga_5 hsa_6 hga_7 hsa_8
  let rt2 := rt1
  let rt5 := rt4
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave21aw.w21aw_Lib_pathlib___init___py__PathParents___init___L57_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt5 rt7 rt8 rt10 arg1 arg0 a3 a6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path__filter_trailing_slash_L1014_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path__filter_trailing_slash_L1014_code) { f with instrPtr := 0 } [] [entryFrame] fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }))
private theorem b_72_thm : b_72_spec := by
  intro P f rt fnobj1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path__filter_trailing_slash_L1014_wp) P (concreteOMExt2 P HostExt2.empty) f rt fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path__from_dir_entry_L1022_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "with_segments" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path__from_dir_entry_L1022_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path_absolute_L1093_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_absolute" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave21ax.w21ax_Lib_pathlib___init___py_Path_absolute_L1093_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard130_bridge_count : Nat := 75
def shard130_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard130_bridge_thm : shard130_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-130"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["libBridgesExt_shard_130"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (40 ok, 35 err; 47 pure, 28 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt130.lean"
    status := .proven
    prop := ``shard130_bridge_spec
    thm := some ``shard130_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt130
