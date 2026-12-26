import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave16f
import PyLean.Bytecode.Wave16h
import PyLean.Bytecode.Wave16i
import PyLean.Bytecode.Wave16j
import PyLean.Bytecode.Wave16m

/-!
PyLean.Tier2.LibBridgesExt82 — Auto-generated ConcreteBridgeExt2 Shards (Shard 82, 9 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt82

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16f.w16f_Lib_tkinter___init___py_Misc_grab_status_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "tk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave16f.w16f_Lib_tkinter___init___py_Misc_grab_status_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (a14 : Val) (cv5 : String) (cv11 : String) (cv15 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16h.w16h_Lib_tkinter___init___py_Misc___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__module__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "__class__" (a8)) →
    (ConcreteAttrRead2 (rt6) (a8) "__qualname__" (a10)) →
    (ConcreteExtStr ext (a10) (rt6) (rt12) (.str cv11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_w" (a14)) →
    (ConcreteExtStr ext (a14) (rt12) (rt16) (.str cv15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv5, Val.str ".", Val.str cv11, Val.str " object ", Val.str cv15, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt6 rt12 rt16 arg0 a2 a4 a8 a10 a14 cv5 cv11 cv15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hga_4 hga_5 hst_6 hga_7 hst_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave16h.w16h_Lib_tkinter___init___py_Misc___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt16 arg0 a2 a4 a8 a10 a14 cv5 cv11 cv15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_8)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16h.w16h_Lib_tkinter___init___py_Misc__getconfigure1_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "tk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave16h.w16h_Lib_tkinter___init___py_Misc__getconfigure1_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16i.w16i_Lib_tkinter___init___py_Wm_wm_colormapwindows_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave16i.w16i_Lib_tkinter___init___py_Wm_wm_colormapwindows_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (a11 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Grid_grid_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_splitdict" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "call" (m8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "grid", .str "info", a11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt15) (call14) (.str "in") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt13 rt15 g1 arg0 a4 a6 m8 a11 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hct_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Grid_grid_info_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt13 rt15 rt17 g1 arg0 a4 a6 m8 .null a11 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_15)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (a11 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Pack_pack_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_splitdict" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "call" (m8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "pack", .str "info", a11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt15) (call14) (.str "in") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt13 rt15 g1 arg0 a4 a6 m8 a11 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hct_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Pack_pack_info_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt13 rt15 rt17 g1 arg0 a4 a6 m8 .null a11 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_15)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (a11 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Place_place_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_splitdict" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "call" (m8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "place", .str "info", a11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt15) (call14) (.str "in") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt13 rt15 g1 arg0 a4 a6 m8 a11 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hct_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Place_place_info_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt13 rt15 rt17 g1 arg0 a4 a6 m8 .null a11 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_15)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt20 : Rt) (rt23 : Rt) (rt28 : Rt) (k_2 : Val) (mod1 : Val) (g3 : Val) (g5 : Val) (a8 : Val) (callkw10 : Val) (arg2 : Val) (g12 : Val) (arg1 : Val) (g15 : Val) (g18 : Val) (arg3 : Val) (g21 : Val) (m25 : Val) (call27 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Tk_report_callback_exception_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "traceback" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "print" (g3)) →
    (ConcreteGlobalRead (rt2) f "sys" (g5)) →
    (ConcreteAttrRead2 (rt2) (g5) "stderr" (a8)) →
    (kwNames (k_2) (rt2) = .ok kw9 (rt2)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [.str "Exception in Tkinter callback", a8])) (kw9) (rt2) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "sys" (g12)) →
    (ConcreteAttrWrite (rt11) (rt14) (g12) "last_exc" (arg2)) →
    (ConcreteGlobalRead (rt14) f "sys" (g15)) →
    (ConcreteAttrWrite (rt14) (rt17) (g15) "last_type" (arg1)) →
    (ConcreteGlobalRead (rt17) f "sys" (g18)) →
    (ConcreteAttrWrite (rt17) (rt20) (g18) "last_value" (arg2)) →
    (ConcreteGlobalRead (rt20) f "sys" (g21)) →
    (ConcreteAttrWrite (rt20) (rt23) (g21) "last_traceback" (arg3)) →
    (ConcreteMethodRead (rt23) (mod1) "print_exception" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt2 rt11 rt14 rt17 rt20 rt23 rt28 k_2 mod1 g3 g5 a8 callkw10 arg2 g12 arg1 g15 g18 arg3 g21 m25 call27 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 hlg_5 hlg_6 hga_7 hp_8 hcall_0 hp_12 hlg_13 hsa_14 hlg_15 hsa_16 hlg_17 hsa_18 hlg_19 hsa_20 hgm_21 hcall_1 hp_25
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  let rt16 := rt14
  let rt19 := rt17
  let rt22 := rt20
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave16j.w16j_Lib_tkinter___init___py_Tk_report_callback_exception_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt16 rt17 rt19 rt20 rt22 rt23 rt24 rt28 k_2 mod1 g3 g5 a8 callkw10 arg2 g12 arg1 g15 g18 arg3 g21 m25 .null call27 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_index_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "tk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_index_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, b_8_thm⟩⟩⟩⟩⟩⟩⟩⟩

def shard82_bridge_count : Nat := 9
def shard82_bridge_spec : Prop := chunk_0_spec
theorem shard82_bridge_thm : shard82_bridge_spec := chunk_0_thm

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-82"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["libBridgesExt_shard_82"]
    statement := "ConcreteBridgeExt2 bridges for 9 real Lib functions (5 ok, 4 err; 4 pure, 5 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt82.lean"
    status := .proven
    prop := ``shard82_bridge_spec
    thm := some ``shard82_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt82
