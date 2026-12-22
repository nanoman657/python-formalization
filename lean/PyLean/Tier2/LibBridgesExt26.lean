import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave16m
import PyLean.Bytecode.Wave16n
import PyLean.Bytecode.Wave16o

/-!
PyLean.Tier2.LibBridgesExt26 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 26, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt26

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "get", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt9 arg2 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_get_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg2 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (res8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_insert_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg2)) (res8)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res8])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt11 arg0 a2 m4 a7 arg1 arg2 res8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := { rt6 with heap := (rt6).heap.push (.tuple ([a7, .str "insert", arg1] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_insert_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 arg2 res8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (res8 : Val) (res10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_itemcget_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) }) 0 ((.str "-")) ((arg2)) (res8)) →
    (ConcreteBinOp ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) }).heap.push (.tuple ([arg1, res8] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) }).heap.size)) (res10)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res10])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) }).heap.push (.tuple ([arg1, res8] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt13 arg0 a2 m4 a7 arg1 arg2 res8 res10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hbo_6 hbo_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := { rt6 with heap := (rt6).heap.push (.tuple ([a7, .str "itemcget"] : List Val).toArray) }
  let rt11 := { rt9 with heap := (rt9).heap.push (.tuple ([arg1, res8] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_itemcget_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 rt13 arg0 a2 m4 .null a7 arg1 arg2 res8 res10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_itemconfigure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_configure" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg2, arg3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "itemconfigure", arg1] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 arg3 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_itemconfigure_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 arg2 arg3 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_nearest_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getint" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "nearest", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_nearest_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_scan_dragto_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "scan", .str "dragto", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_scan_dragto_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_scan_mark_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "scan", .str "mark", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_scan_mark_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_see_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "see", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_see_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_anchor_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "selection", .str "anchor", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_anchor_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_clear_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "selection", .str "clear", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_clear_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_includes_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getboolean" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "selection", .str "includes", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_includes_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "selection", .str "set", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_selection_set_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_size_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getint" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "size"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Listbox_size_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "menu", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_activate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "activate", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_activate_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_cascade_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "cascade", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 htr_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_cascade_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_checkbutton_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "checkbutton", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 htr_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_checkbutton_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_command_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "command", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 htr_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_command_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (m9 : Val) (arg2 : Val) (arg3 : Val) (call11 : Val) (res13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "add", arg1] : List Val).toArray) }) (arg0) "_options" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [arg2, arg3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "add", arg1] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp (rt12) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((call11)) (res13)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res13])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt12 rt16 arg0 a2 m4 a7 arg1 m9 arg2 arg3 call11 res13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hgm_7 hcall_0 hp_11 hbo_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := { rt6 with heap := (rt6).heap.push (.tuple ([a7, .str "add", arg1] : List Val).toArray) }
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_add_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt12 rt14 rt16 arg0 a2 m4 .null a7 arg1 m9 .null arg2 arg3 call11 res13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_tk_popup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "tk_popup", a7, arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 arg3 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16m.w16m_Lib_tkinter___init___py_Menu_tk_popup_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 arg3 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_add_radiobutton_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "radiobutton", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 htr_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_add_radiobutton_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_add_separator_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "separator", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 htr_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_add_separator_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (res8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_entrycget_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((.str "-")) ((arg2)) (res8)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "entrycget", arg1, res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt11 arg0 a2 m4 a7 arg1 arg2 res8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_entrycget_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 arg2 res8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_entryconfigure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_configure" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg2, arg3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "entryconfigure", arg1] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 arg3 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_entryconfigure_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 arg2 arg3 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_cascade_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "insert" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "cascade", arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 htr_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_cascade_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_checkbutton_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "insert" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "checkbutton", arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 htr_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_checkbutton_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_command_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "insert" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "command", arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 htr_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_command_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_radiobutton_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "insert" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "radiobutton", arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 htr_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_radiobutton_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_separator_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "insert" (m2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "separator", arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 htr_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_separator_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (m9 : Val) (arg3 : Val) (arg4 : Val) (call11 : Val) (res13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_code)) →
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
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }) (arg0) "_options" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [arg3, arg4])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp (rt12) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((call11)) (res13)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res13])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt12 rt16 arg0 a2 m4 a7 arg1 arg2 m9 arg3 arg4 call11 res13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hgm_6 hga_7 hgm_8 hcall_0 hp_12 hbo_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := { rt6 with heap := (rt6).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_insert_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt12 rt14 rt16 arg0 a2 m4 .null a7 arg1 arg2 m9 .null arg3 arg4 call11 res13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_invoke_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "invoke", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_invoke_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_post_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "post", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_post_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_type_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "type", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_type_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_unpost_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "unpost"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_unpost_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_xposition_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getint" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "xposition", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_xposition_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_yposition_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getint" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "yposition", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menu_yposition_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menubutton___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "menubutton", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Menubutton___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Message___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "message", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Message___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "radiobutton", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_deselect_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "deselect"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_deselect_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_flash_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "flash"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_flash_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_invoke_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "invoke"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_invoke_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_select_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "select"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Radiobutton_select_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "scale", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_coords_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10, .str "coords", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt12 rt14 arg0 m2 a5 m7 a10 arg1 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_coords_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 arg0 m2 .null a5 m7 .null a10 arg1 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "get"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt9) (arg0) "tk" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "getint" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [call8])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt9 rt16 arg0 a2 m4 a7 call8 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 hga_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_get_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt10 rt12 rt16 arg0 a2 m4 .null a7 call8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_identify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "identify", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_identify_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "set", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scale_set_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scrollbar___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "scrollbar", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scrollbar___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scrollbar_activate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "activate", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave16n.w16n_Lib_tkinter___init___py_Scrollbar_activate_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (arg2 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_delta_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getdouble" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "delta", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 arg2 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hgm_6 hga_7 hcall_0 hp_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_delta_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 arg2 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (arg2 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_fraction_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getdouble" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "fraction", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 arg2 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hgm_6 hga_7 hcall_0 hp_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_fraction_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 arg2 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getdoubles" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10, .str "get"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt12 rt14 arg0 m2 a5 m7 a10 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 hcall_1 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_get_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 arg0 m2 .null a5 m7 .null a10 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_identify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "identify", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_identify_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "set", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Scrollbar_set_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Widget" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .str "text", arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 arg2 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text___init___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 g1 m4 .null arg0 arg1 arg2 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_bbox_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10, .str "bbox", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt12 rt14 arg0 m2 a5 m7 a10 arg1 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_bbox_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 arg0 m2 .null a5 m7 .null a10 arg1 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_compare_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getboolean" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "compare", arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 arg1 arg2 arg3 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hgm_7 hga_8 hcall_0 hp_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_compare_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 arg1 arg2 arg3 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_debug_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "debug", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt9 arg1 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_debug_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg1 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_delete_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "delete", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_delete_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_dlineinfo_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10, .str "dlineinfo", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt12 rt14 arg0 m2 a5 m7 a10 arg1 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_dlineinfo_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 arg0 m2 .null a5 m7 .null a10 arg1 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_modified_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "edit" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "modified", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_modified_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_redo_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "edit" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "redo"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_redo_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "edit" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "reset"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_reset_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_separator_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "edit" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "separator"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_separator_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_undo_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "edit" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "undo"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_edit_undo_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "get", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_get_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_image_configure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_configure" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg2, arg3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "image", .str "configure", arg1] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 arg3 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_image_configure_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 arg2 arg3 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_image_names_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "image", .str "names"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_image_names_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (a9 : Val) (arg1 : Val) (call10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_index_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "call" (m6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a9)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [a9, .str "index", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt11 rt13 g1 arg0 a4 m6 a9 arg1 call10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_index_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 rt11 rt13 g1 arg0 a4 m6 .null a9 arg1 call10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (res8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_insert_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg3)) (res8)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res8])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt11 arg0 a2 m4 a7 arg1 arg2 arg3 res8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hbo_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := { rt6 with heap := (rt6).heap.push (.tuple ([a7, .str "insert", arg1, arg2] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_insert_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 arg2 arg3 res8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_gravity_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a7, .str "mark", .str "gravity", arg1, arg2] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_gravity_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_names_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "splitlist" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "mark", .str "names"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt14 rt16 arg0 a2 m4 a7 m9 a12 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_names_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 arg0 a2 m4 .null a7 m9 .null a12 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_next_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "mark", .str "next", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_next_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_previous_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "mark", .str "previous", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave16o.w16o_Lib_tkinter___init___py_Text_mark_previous_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard26_bridge_count : Nat := 75
def shard26_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard26_bridge_thm : shard26_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-26"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["libBridgesExt_shard_26"]
    statement := "Concrete ObjModel bridges for 75 real Lib functions (0 pure concreteOM, 75 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt26.lean"
    status := .proven
    prop := ``shard26_bridge_spec
    thm := some ``shard26_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt26
