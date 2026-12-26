import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17bh
import PyLean.Bytecode.Wave17bi
import PyLean.Bytecode.Wave17bj
import PyLean.Bytecode.Wave17bk
import PyLean.Bytecode.Wave17bl

/-!
PyLean.Tier2.LibBridgesExt94 — Auto-generated ConcreteBridgeExt2 Shards (Shard 94, 64 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt94

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_start_subprocess_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "HOST" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_start_subprocess_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_ranges_to_linenumbers_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_ranges_to_linenumbers_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt19 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (rt29 : Rt) (rt30 : Rt) (rt36 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a11 : Val) (g12 : Val) (a16 : Val) (g17 : Val) (a21 : Val) (g22 : Val) (a28 : Val) (g31 : Val) (a34 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell__close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "close_debugger" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "use_subprocess" (g6)) →
    (ConcreteTruthy (rt5) (g6) false) →
    (ConcreteAttrRead2 (rt5) (arg0) "save_stdout" (a11)) →
    (ConcreteGlobalRead (rt5) f "sys" (g12)) →
    (ConcreteAttrWrite (rt5) (rt14) (g12) "stdout" (a11)) →
    (ConcreteAttrRead2 (rt14) (arg0) "save_stderr" (a16)) →
    (ConcreteGlobalRead (rt14) f "sys" (g17)) →
    (ConcreteAttrWrite (rt14) (rt19) (g17) "stderr" (a16)) →
    (ConcreteAttrRead2 (rt19) (arg0) "save_stdin" (a21)) →
    (ConcreteGlobalRead (rt19) f "sys" (g22)) →
    (ConcreteAttrWrite (rt19) (rt24) (g22) "stdin" (a21)) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "interp" (.none)) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "console" (.none)) →
    (ConcreteAttrRead2 (rt26) (arg0) "flist" (a28)) →
    (ConcreteAttrWrite (rt26) (rt29) (a28) "pyshell" (.none)) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "history" (.none)) →
    (ConcreteGlobalRead (rt30) f "EditorWindow" (g31)) →
    (ConcreteAttrRead2 (rt30) (g31) "_close" (a34)) →
    (ConcreteExtCall2 ext (a34) ((withSelf (.null) [arg0])) ([]) (rt30) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 rt14 rt19 rt24 rt25 rt26 rt29 rt30 rt36 arg0 m2 call4 g6 a11 g12 a16 g17 a21 g22 a28 g31 a34 call35 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 htr_7 hga_8 hlg_9 hsa_10 hga_11 hlg_12 hsa_13 hga_14 hlg_15 hsa_16 hsa_17 hsa_18 hga_19 hsa_20 hsa_21 hlg_22 hga_23 hcall_1 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt19
  let rt23 := rt20
  let rt27 := rt26
  let rt32 := rt30
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell__close_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt14 rt15 rt18 rt19 rt20 rt23 rt24 rt25 rt26 rt27 rt29 rt30 rt32 rt33 rt36 arg0 m2 .null call4 g6 a11 g12 a16 g17 a21 g22 a28 g31 a34 call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_endexecuting_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "executing" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "canceled" (.bool false)) →
    (ConcreteMethodRead (rt2) (arg0) "showprompt" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt1 rt2 rt7 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hgm_3 hcall_0 hp_7
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_endexecuting_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_extended_linecache_checkcache_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "linecache" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_extended_linecache_checkcache_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (ev1 : Val) (g3 : Val) (arg0 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_query_py_Goto_entry_ok_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteMethodRead (rt7) (arg0) "showerror" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "not a base 10 integer."])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt5 rt7 rt12 ev1 g3 arg0 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hp_3 hp_4 hgm_5 hcall_0 hp_9
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_query_py_Goto_entry_ok_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt12 ev1 g3 arg0 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt8 : Rt) (rt13 : Rt) (rt20 : Rt) (rt27 : Rt) (mp1 : Val) (arg0 : Val) (arg1 : Val) (a7 : Val) (a10 : Val) (res11 : Val) (m15 : Val) (a18 : Val) (call19 : Val) (m22 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_redirector_py_WidgetRedirector___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "_operations" (mp1)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "widget" (arg1)) →
    (ConcreteAttrRead2 (rt5) (arg1) "tk" (a7)) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "tk" (a7)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (arg1) "_w" (a10)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt8) 0 (a10) (.str "_orig") (res11)) →
    (ConcreteAttrWrite (rt8) (rt13) (arg0) "orig" (res11)) →
    (ConcreteMethodRead (rt13) (a7) "call" (m15)) →
    (ConcreteAttrRead2 (rt13) (arg0) "orig" (a18)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "rename", a10, a18])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (a7) "createcommand" (m22)) →
    (ConcreteAttrRead2 (rt20) (arg0) "dispatch" (a25)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [a10, a25])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt2 rt4 rt5 rt8 rt13 rt20 rt27 mp1 arg0 arg1 a7 a10 res11 m15 a18 call19 m22 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_4 hsa_5 hga_6 hsa_7 hp_8 hga_9 hp_10 hbo_11 hsa_12 hgm_13 hga_14 hcall_0 hp_18 hgm_19 hga_20 hcall_1 hp_24
  let rt3 := rt2
  let rt6 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt13
  let rt17 := rt14
  let rt21 := rt20
  let rt24 := rt21
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_redirector_py_WidgetRedirector___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt5 rt6 rt8 rt9 rt12 rt13 rt14 rt17 rt20 rt21 rt24 rt27 mp1 arg0 arg1 a7 a10 res11 m15 .null a18 call19 m22 .null a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_redirector_py_WidgetRedirector_unregister_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_operations" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_redirector_py_WidgetRedirector_unregister_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt23 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (rt27 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (arg3 : Val) (arg1 : Val) (arg2 : Val) (mp10 : Val) (mp14 : Val) (g18 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "current_thread" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "sockthread" (call5)) →
    (arg3 = .none) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "sock" (arg1)) →
    (arg2 ≠ .none) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "objtable" (arg2)) →
    (mkDict (rt9) = .ok mp10 rt11) →
    (ConcreteAttrWrite (rt11) (rt13) (arg0) "responses" (mp10)) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (ConcreteAttrWrite (rt15) (rt17) (arg0) "cvars" (mp14)) →
    (ConcreteGlobalRead (rt17) f "threading" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "Lock" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "sendlock" (call22)) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "buff" (.bytes [])) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "bufneed" (Val.int 4)) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "bufstate" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt7 rt8 rt9 rt11 rt13 rt15 rt17 rt23 rt24 rt25 rt26 rt27 g1 a4 call5 arg0 arg3 arg1 arg2 mp10 mp14 g18 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hp_11 hsa_12 hp_13 hsa_14 hp_15 hsa_17 hp_18 hsa_20 hlg_21 hga_22 hcall_1 hp_26 hsa_27 hsa_28 hsa_29 hsa_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt12 := rt11
  let rt16 := rt15
  let rt19 := rt17
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO___init___wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 rt9 rt11 rt12 rt13 rt15 rt16 rt17 rt19 rt20 rt23 rt24 rt25 rt26 rt27 g1 a4 call5 arg0 arg3 arg1 arg2 mp10 mp14 g18 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) hp_18 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_asynccall_code)) →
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
    (5 < f.fast.size) →
    (ConcreteMethodErr ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "CALL", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (rt2) (arg0) "newseq" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 arg1 arg2 arg3 arg4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgme_6
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_asynccall_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg2 arg3 arg4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_6)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_asyncqueue_code)) →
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
    (5 < f.fast.size) →
    (ConcreteMethodErr ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "QUEUE", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (rt2) (arg0) "newseq" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg1 arg2 arg3 arg4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgme_6
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_asyncqueue_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg2 arg3 arg4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_6)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_handle_EOF_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "EOFhook" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_handle_EOF_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py__getattributes_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py__getattributes_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py__getmethods_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py__getmethods_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (a5 : Val) (mp6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_Executive___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "rpchandler" (arg1)) →
    (ConcreteGlobalRead (rt1) f "idlelib" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "testing" (a5)) →
    (((((if pyIs (rt1) (a5) (.bool false) then 1 else 0) ^^^ 0) != 0)) = false) →
    (mkDict (rt1) = .ok mp6 rt7) →
    (ConcreteAttrWrite (rt7) (rt9) (arg0) "locals" (mp6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt1 rt7 rt9 arg1 arg0 g2 a5 mp6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hga_4 hp_5 hp_6 hsa_8
  let rt3 := rt1
  let rt4 := rt3
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_Executive___init___wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt7 rt8 rt9 arg1 arg0 g2 a5 mp6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 hp_6 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_StdioFile___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "shell" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_StdioFile___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_manage_socket_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_manage_socket_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a5 : Val) (a8 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_runscript_py_ScriptBinding___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "editwin" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "editwin" (a3)) →
    (ConcreteAttrRead2 (rt1) (a3) "flist" (a5)) →
    (ConcreteAttrWrite (rt1) (rt6) (arg0) "flist" (a5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "editwin" (a8)) →
    (ConcreteAttrRead2 (rt6) (a8) "root" (a10)) →
    (ConcreteAttrWrite (rt6) (rt11) (arg0) "root" (a10)) →
    (ConcreteAttrWrite ({ rt11 with heap := (rt11).heap.push (.list ([] : List Val).toArray) }) (rt12) (arg0) "cli_args" (.ref (rt11).heap.size)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "perf" (.float (UInt64.ofNat 0))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 22) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt1 rt6 rt11 rt12 rt13 arg1 arg0 a3 a5 a8 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hga_4 hsa_5 hga_6 hga_7 hsa_8 hsa_9 hsa_10
  let rt2 := rt1
  let rt4 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_runscript_py_ScriptBinding___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 rt7 rt9 rt11 rt12 rt13 arg1 arg0 a3 a5 a8 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt10 : Rt) (rt20 : Rt) (rt22 : Rt) (rt31 : Rt) (rt38 : Rt) (rt45 : Rt) (rt52 : Rt) (rt57 : Rt) (rt62 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (m17 : Val) (call19 : Val) (call21 : Val) (arg2 : Val) (a26 : Val) (m28 : Val) (call30 : Val) (a33 : Val) (m35 : Val) (call37 : Val) (a40 : Val) (m42 : Val) (call44 : Val) (a47 : Val) (m49 : Val) (call51 : Val) (m54 : Val) (call56 : Val) (a59 : Val) (a61 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchbase_py_SearchDialogBase_open_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "text" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "top" (a3)) →
    (ConcreteTruthy (rt1) (a3) false) →
    (ConcreteMethodRead (rt1) (arg0) "create_widgets" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt1) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "top" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "transient" (m14)) →
    (ConcreteMethodRead (rt10) (arg1) "winfo_toplevel" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt10) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (arg2) false) →
    (ConcreteAttrRead2 (rt22) (arg0) "ent" (a26)) →
    (ConcreteMethodRead (rt22) (a26) "focus_set" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt22) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrRead2 (rt31) (arg0) "ent" (a33)) →
    (ConcreteMethodRead (rt31) (a33) "selection_range" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [Val.int 0, .str "end"])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg0) "ent" (a40)) →
    (ConcreteMethodRead (rt38) (a40) "icursor" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [Val.int 0])) ([]) (rt38) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteAttrRead2 (rt45) (arg0) "top" (a47)) →
    (ConcreteMethodRead (rt45) (a47) "grab_set" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [])) ([]) (rt45) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteMethodRead (rt52) (arg0) "show_error" (m54)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [.str ""])) ([]) (rt52) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteAttrRead2 (rt57) (arg0) "show_error" (a59)) →
    (ConcreteAttrRead2 (rt57) (arg0) "engine" (a61)) →
    (ConcreteAttrWrite (rt57) (rt62) (a61) "error_handler" (a59)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt10 rt20 rt22 rt31 rt38 rt45 rt52 rt57 rt62 arg1 arg0 a3 m7 call9 a12 m14 m17 call19 call21 arg2 a26 m28 call30 a33 m35 call37 a40 m42 call44 a47 m49 call51 m54 call56 a59 a61 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hga_4 htr_5 hgm_6 hcall_0 hp_10 hga_11 hgm_12 hgm_13 hcall_1 hp_17 hcall_2 hp_21 htr_22 hga_23 hgm_24 hcall_3 hp_28 hga_29 hgm_30 hcall_4 hp_34 hga_35 hgm_36 hcall_5 hp_40 hga_41 hgm_42 hcall_6 hp_46 hgm_47 hcall_7 hp_51 hga_52 hga_53 hsa_54
  let rt2 := rt1
  let rt5 := rt2
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt32 := rt31
  let rt34 := rt32
  let rt39 := rt38
  let rt41 := rt39
  let rt46 := rt45
  let rt48 := rt46
  let rt53 := rt52
  let rt58 := rt57
  let rt60 := rt58
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchbase_py_SearchDialogBase_open_wp.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt6 rt10 rt11 rt13 rt16 rt20 rt22 rt24 rt25 rt27 rt31 rt32 rt34 rt38 rt39 rt41 rt45 rt46 rt48 rt52 rt53 rt57 rt58 rt60 rt62 arg1 arg0 a3 m7 .null call9 a12 m14 .null m17 .null call19 call21 arg2 a26 m28 .null call30 a33 m35 .null call37 a40 m42 .null call44 a47 m49 .null call51 m54 .null call56 a59 a61
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_46 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_54)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt10 : Rt) (rt11 : Rt) (rt15 : Rt) (rt16 : Rt) (rt20 : Rt) (rt21 : Rt) (rt25 : Rt) (rt26 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val) (g7 : Val) (call9 : Val) (g12 : Val) (call14 : Val) (g17 : Val) (call19 : Val) (g22 : Val) (call24 : Val) (g27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_SearchEngine___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "root" (arg1)) →
    (ConcreteGlobalRead (rt1) f "StringVar" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, .str ""])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "patvar" (call4)) →
    (ConcreteGlobalRead (rt6) f "BooleanVar" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, .bool false])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "revar" (call9)) →
    (ConcreteGlobalRead (rt11) f "BooleanVar" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg1, .bool false])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "casevar" (call14)) →
    (ConcreteGlobalRead (rt16) f "BooleanVar" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1, .bool false])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "wordvar" (call19)) →
    (ConcreteGlobalRead (rt21) f "BooleanVar" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg1, .bool true])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "wrapvar" (call24)) →
    (ConcreteGlobalRead (rt26) f "BooleanVar" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg1, .bool false])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "backvar" (call29)) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "error_handler" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt1 rt5 rt6 rt10 rt11 rt15 rt16 rt20 rt21 rt25 rt26 rt30 rt31 rt32 arg1 arg0 g2 call4 g7 call9 g12 call14 g17 call19 g22 call24 g27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hcall_0 hp_7 hsa_8 hlg_9 hcall_1 hp_13 hsa_14 hlg_15 hcall_2 hp_19 hsa_20 hlg_21 hcall_3 hp_25 hsa_26 hlg_27 hcall_4 hp_31 hsa_32 hlg_33 hcall_5 hp_37 hsa_38 hsa_39
  let rt3 := rt1
  let rt8 := rt6
  let rt13 := rt11
  let rt18 := rt16
  let rt23 := rt21
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_SearchEngine___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt10 rt11 rt13 rt15 rt16 rt18 rt20 rt21 rt23 rt25 rt26 rt28 rt30 rt31 rt32 arg1 arg0 g2 call4 g7 call9 g12 call14 g17 call19 g22 call24 g27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt7 : Rt) (rt8 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (rt24 : Rt) (rt29 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a6 : Val) (m10 : Val) (call12 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_sidebar_py_BaseSideBar___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "editwin" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg1) "text_frame" (a3)) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "parent" (a3)) →
    (ConcreteAttrRead2 (rt4) (arg1) "text" (a6)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "text" (a6)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "is_shown" (.bool false)) →
    (ConcreteMethodRead (rt8) (arg0) "init_widgets" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "main_widget" (call12)) →
    (ConcreteMethodRead (rt14) (arg0) "bind_events" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "update_font" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (arg0) "update_colors" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt1 rt4 rt7 rt8 rt13 rt14 rt19 rt24 rt29 arg1 arg0 a3 a6 m10 call12 m16 call18 m21 call23 m26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hsa_4 hga_5 hsa_6 hsa_7 hgm_8 hcall_0 hp_12 hsa_13 hgm_14 hcall_1 hp_18 hgm_19 hcall_2 hp_23 hgm_24 hcall_3 hp_28
  let rt2 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt15 := rt14
  let rt20 := rt19
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_sidebar_py_BaseSideBar___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt8 rt9 rt13 rt14 rt15 rt19 rt20 rt24 rt25 rt29 arg1 arg0 a3 a6 m10 .null call12 m16 .null call18 m21 .null call23 m26 .null call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_squeezer_py_Squeezer_squeeze_current_text_code k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "text" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_5 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_squeezer_py_Squeezer_squeeze_current_text_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt7 : Rt) (rt11 : Rt) (rt15 : Rt) (rt19 : Rt) (rt21 : Rt) (rt22 : Rt) (arg2 : Val) (arg0 : Val) (m3 : Val) (arg1 : Val) (call5 : Val) (g8 : Val) (call10 : Val) (a13 : Val) (fmt14 : Val) (g16 : Val) (call18 : Val) (fmt20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_stackviewer_py_StackTreeItem___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "flist" (arg2)) →
    (ConcreteMethodRead (rt1) (arg0) "get_stack" (m3)) →
    (arg1 = .none) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [.none])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "stack" (call5)) →
    (ConcreteGlobalRead (rt7) f "type" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg1])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (call10) "__name__" (a13)) →
    (∀ sv, (a13) ≠ .str sv) →
    (ConcreteExtFormat ext (a13) (.null) (rt11) (rt15) (fmt14)) →
    (ConcreteGlobalRead (rt15) f "str" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg1])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (∀ sv, (call18) ≠ .str sv) →
    (ConcreteExtFormat ext (call18) (.null) (rt19) (rt21) (fmt20)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "text" (.str (String.join (([fmt14, Val.str ": ", fmt20] : List Val).map fun | Val.str sv => sv | _ => "")))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt1 rt6 rt7 rt11 rt15 rt19 rt21 rt22 arg2 arg0 m3 arg1 call5 g8 call10 a13 fmt14 g16 call18 fmt20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hgm_4 hp_5 hcall_0 hp_9 hsa_10 hlg_11 hcall_1 hp_15 hga_16 hp_17 hfm_18 hlg_19 hcall_2 hp_23 hp_24 hfm_25 hsa_26
  let rt2 := rt1
  let rt9 := rt7
  let rt12 := rt11
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_stackviewer_py_StackTreeItem___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt9 rt11 rt12 rt15 rt17 rt19 rt21 rt22 arg2 arg0 m3 .null arg1 call5 g8 call10 a13 fmt14 g16 call18 fmt20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_textview_py_AutoHideScrollbar_set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "float" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_textview_py_AutoHideScrollbar_set_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_OnHoverTooltipBase___init___code)) →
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
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_OnHoverTooltipBase___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_TooltipBase_position_window_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_position" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_TooltipBase_position_window_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt10 : Rt) (rt12 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (mp9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "canvas" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "parent" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "item" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "state" (.str "collapsed")) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "selected" (.bool false)) →
    (ConcreteAttrWrite ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) (rt6) (arg0) "children" (.ref (rt5).heap.size)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "x" (.none)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "y" (.none)) →
    (mkDict (rt8) = .ok mp9 rt10) →
    (ConcreteAttrWrite (rt10) (rt12) (arg0) "iconimages" (mp9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt10 rt12 arg1 arg0 arg2 arg3 mp9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hp_12 hsa_14
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt10 rt11 rt12 arg1 arg0 arg2 arg3 mp9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) hp_12 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_deselecttree_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "selected" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_deselecttree_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_5 : Val) (k_8 : Val) (arg1 : Val) (arg2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_draw_code k_2 k_5 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "x" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 k_2 k_5 k_8 arg1 arg2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsae_3
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_draw_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_5 k_8 arg1 arg2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_3)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_2 : Val) (k_6 : Val) (k_9 : Val) (k_10 : Val) (arg0 : Val) (dv1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_drawtext_code k_2 k_6 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    (dv1 ≠ .null) →
    (ConcreteAttrErr (rt2) (rt4) (dv1) "x" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 rt4 k_2 k_6 k_9 k_10 arg0 dv1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tree_py_TreeNode_drawtext_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_2 k_6 k_9 k_10 arg0 dv1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_CommandSequence___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "cmds" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "depth" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_CommandSequence___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (mp1 : Val) (arg0 : Val) (mp5 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_Command___init___code)) →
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
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "marks_before" (mp1)) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (ConcreteAttrWrite (rt6) (rt8) (arg0) "marks_after" (mp5)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "index1" (arg1)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "index2" (arg2)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "chars" (arg3)) →
    (ConcreteTruthy (rt11) (arg4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 rt4 rt6 rt8 rt9 rt10 rt11 mp1 arg0 mp5 arg1 arg2 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_7 hp_8 hsa_10 hsa_11 hsa_12 hsa_13 htr_14
  let rt3 := rt2
  let rt7 := rt6
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_Command___init___wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt6 rt7 rt8 rt9 rt10 rt11 rt13 mp1 arg0 mp5 arg1 arg2 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) hp_8 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_14)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_Command_save_marks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt5) (arg1) "mark_names" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 rt5 mp1 arg1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgme_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_Command_save_marks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt9 : Rt) (arg0 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_UndoDelegator_reset_undo_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "was_saved" (.int (-1))) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "pointer" (Val.int 0)) →
    (ConcreteAttrWrite ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "undolist" (.ref (rt2).heap.size)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "undoblock" (Val.int 0)) →
    (ConcreteMethodRead (rt4) (arg0) "set_saved" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [Val.int 1])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt9 arg0 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hgm_5 hcall_0 hp_9
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_undo_py_UndoDelegator_reset_undo_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt9 arg0 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (cmp7 : Val) (arg1 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_util_py_wheel_event_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "num" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_4) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "num" (a6)) →
    (ConcreteCompare 72 (a6) (Val.int 4) (cmp7)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (cmp7) true) →
    (3 < f.fast.size) →
    (arg1 ≠ .none) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "yview" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "scroll", .int (-5), .str "units"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.str "break") { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt15 k_4 arg0 a2 a6 cmp7 arg1 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hga_4 hcm_5 hp_6 htr_7 hp_8 hp_9 hp_10 hgm_11 hcall_0 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_util_py_wheel_event_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt15 k_4 arg0 a2 a6 cmp7 arg1 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (cmp5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_util_py_x11_buttons_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tkinter" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "TkVersion" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteCompare 2 (impv3) (.float (UInt64.ofNat 4621087282649523814)) (cmp5)) →
    (ConcreteTruthy (rt4) (cmp5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (cmp5) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt4 k_1 mod1 impv3 cmp5 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hcm_4 htr_5
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_util_py_x11_buttons_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 k_1 mod1 impv3 cmp5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_window_py_ListedToplevel_wakeup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "wm_state" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "TclError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_window_py_ListedToplevel_wakeup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_window_py_WindowList_call_callbacks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "callbacks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_window_py_WindowList_call_callbacks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt17 : Rt) (arg3 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (arg0 : Val) (a8 : Val) (arg2 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable___init___code)) →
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
    (arg1 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "_root" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_root" (call4)) →
    (ConcreteAttrRead2 (rt6) (arg1) "tk" (a8)) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "_tk" (a8)) →
    (ConcreteTruthy (rt9) (arg3) true) →
    (ConcreteAttrWrite (rt9) (rt12) (arg0) "_name" (arg3)) →
    (arg2 ≠ .none) →
    (ConcreteMethodRead (rt12) (arg0) "initialize" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg2])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt5 rt6 rt9 rt12 rt17 arg3 arg1 m2 call4 arg0 a8 arg2 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hsa_11 hga_12 hsa_13 htr_14 hsa_15 hp_16 hgm_17 hcall_1 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt11 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable___init___wp.2.2.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt7 rt9 rt11 rt12 rt13 rt17 arg3 arg1 m2 .null call4 arg0 a8 arg2 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable_trace_remove_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_tk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable_trace_remove_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_2 : Val) (mod1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable_trace_vdelete_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt4) (mod1) "warn" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt2 rt4 k_2 mod1 ev3 h0 hc hip hst hown hrec hexc him_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable_trace_vdelete_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 k_2 mod1 ev3
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_2)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__exit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__exit_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_BaseWidget__setup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_get_default_root" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_BaseWidget__setup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_BaseWidget_destroy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_BaseWidget_destroy_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt15 : Rt) (rt18 : Rt) (k_5 : Val) (g1 : Val) (arg2 : Val) (arg3 : Val) (call3 : Val) (g9 : Val) (m12 : Val) (arg0 : Val) (arg1 : Val) (mp14 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Frame___init___code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_cnfmerge" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg2, arg3] : List Val).toArray) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteContains (rt4) (call3) (.str "class_") false) →
    (ConcreteContains (rt4) (call3) (.str "class") false) →
    (ConcreteGlobalRead (rt4) f "Widget" (g9)) →
    (ConcreteMethodRead (rt4) (g9) "__init__" (m12)) →
    (mkDict (rt4) = .ok mp14 rt15) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg0, arg1, .str "frame", call3, mp14, k_5])) ([]) (rt15) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt4 rt15 rt18 k_5 g1 arg2 arg3 call3 g9 m12 arg0 arg1 mp14 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hp_10 hct_11 hct_12 hlg_13 hgm_14 hp_15 hcall_1 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Frame___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt16 rt18 k_5 g1 arg2 arg3 call3 g9 m12 .null arg0 arg1 mp14 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Image_configure_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_cnfmerge" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Image_configure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Menu_index_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7, .str "index", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteContains (rt9) (k_2) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 k_2 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 hp_9 hct_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Menu_index_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt11 k_2 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__getconfigure_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "tk" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 rt5 k_1 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgae_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__getconfigure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__options_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 k_4 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__options_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg25 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__substitute_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[25]? = some arg25) →
    (25 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg25)) }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 k_1 k_2 arg25 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__substitute_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg25 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_generate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_w" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_generate_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_grid_bbox_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_w" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_grid_bbox_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_children_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "tk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_children_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Tk_destroy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Tk_destroy_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_commondialog_py_Dialog___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "master" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "options" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_commondialog_py_Dialog___init___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tuple" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font__mkdict_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "range" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 rt5 k_1 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font__mkdict_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font__set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg1) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font__set_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_2 : Val) (k_3 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (arg7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[7]? = some arg7) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg7) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt17 : Rt) (rt22 : Rt) (rt23 : Rt) (rt37 : Rt) (k_0 : Val) (k_1 : Val) (k_3 : Val) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (callkw8 : Val) (m11 : Val) (g13 : Val) (callkw16 : Val) (g18 : Val) (callkw21 : Val) (a25 : Val) (m27 : Val) (g29 : Val) (g31 : Val) (res33 : Val) (callkw36 : Val) (a39 : Val) (a41 : Val) (kw7 : List String) (kw15 : List String) (kw20 : List String) (kw35 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_code k_0 k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Label" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "prompt" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LEFT" (g5)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a4, g5])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt9) (callkw8) "grid" (m11)) →
    (ConcreteGlobalRead (rt9) f "W" (g13)) →
    (kwNames (k_1) (rt9) = .ok kw15 (rt9)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [Val.int 0, Val.int 5, g13])) (kw15) (rt9) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteGlobalRead (rt17) f "Entry" (g18)) →
    (kwNames (k_3) (rt17) = .ok kw20 (rt17)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [arg1, .str "entry"])) (kw20) (rt17) (rt22) (callkw21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "entry" (callkw21)) →
    (ConcreteAttrRead2 (rt23) (arg0) "entry" (a25)) →
    (ConcreteMethodRead (rt23) (a25) "grid" (m27)) →
    (ConcreteGlobalRead (rt23) f "W" (g29)) →
    (ConcreteGlobalRead (rt23) f "E" (g31)) →
    (ConcreteBinOp2 (rt23) 0 (g29) (g31) (res33)) →
    (kwNames (k_1) (rt23) = .ok kw35 (rt23)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [Val.int 1, Val.int 5, res33])) (kw35) (rt23) (rt37) (callkw36)) →
    (rt37.pendingExc = .null) →
    (ConcreteAttrRead2 (rt37) (arg0) "initialvalue" (a39)) →
    (a39 = .none) →
    (ConcreteAttrRead2 (rt37) (arg0) "entry" (a41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (a41) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt9 rt17 rt22 rt23 rt37 k_0 k_1 k_3 g1 arg1 arg0 a4 g5 callkw8 m11 g13 callkw16 g18 callkw21 a25 m27 g29 g31 res33 callkw36 a39 a41 kw7 kw15 kw20 kw35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hlg_4 hp_5 hcall_0 hp_9 hp_10 hgm_11 hlg_12 hp_13 hcall_1 hp_17 hlg_18 hp_19 hcall_2 hp_23 hsa_24 hga_25 hgm_26 hlg_27 hlg_28 hbo_29 hp_30 hcall_3 hp_34 hga_35 hp_36 hga_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt9
  let rt14 := rt10
  let rt19 := rt17
  let rt24 := rt23
  let rt26 := rt24
  let rt30 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt38 := rt37
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt10 rt14 rt17 rt19 rt22 rt23 rt24 rt26 rt30 rt32 rt34 rt37 rt38 rt40 k_0 k_1 k_3 g1 arg1 arg0 a4 g5 callkw8 m11 .null g13 callkw16 g18 callkw21 a25 m27 .null g29 g31 res33 callkw36 a39 a41 kw7 kw15 kw20 kw35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getresult" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "minvalue" (a7)) →
    (a7 = .none) →
    (ConcreteAttrRead2 (rt5) (arg0) "maxvalue" (a9)) →
    (a9 = .none) →
    (ConcreteAttrWrite (rt5) (rt10) (arg0) "result" (call4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (Val.int 1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 rt10 k_2 arg0 m2 call4 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hp_8 hga_9 hp_10 hsa_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 k_2 arg0 m2 .null call4 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__format_mapdict_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__format_mapdict_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__format_optdict_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (3 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__format_optdict_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__val_or_dict_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_format_optdict" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__val_or_dict_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec)))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, b_63_thm⟩⟩⟩

def shard94_bridge_count : Nat := 64
def shard94_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard94_bridge_thm : shard94_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-94"
    pyFile := "Lib/idlelib/pyshell.py"
    pyFns := ["libBridgesExt_shard_94"]
    statement := "ConcreteBridgeExt2 bridges for 64 real Lib functions (26 ok, 38 err; 46 pure, 18 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt94.lean"
    status := .proven
    prop := ``shard94_bridge_spec
    thm := some ``shard94_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt94
