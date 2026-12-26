import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave18d
import PyLean.Bytecode.Wave18e
import PyLean.Bytecode.Wave18f
import PyLean.Bytecode.Wave18g
import PyLean.Bytecode.Wave18h

/-!
PyLean.Tier2.LibBridgesExt103 — Auto-generated ConcreteBridgeExt2 Shards (Shard 103, 51 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt103

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (mod1 : Val) (mod3 : Val) (a6 : Val) (a8 : Val) (arg0 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18d.w18d_Lib_copyreg_py_pickle_union_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "typing" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "operator" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (mod3) "getitem" (a6)) →
    (ConcreteAttrRead2 (rt4) (mod1) "Union" (a8)) →
    (ConcreteAttrRead2 (rt4) (arg0) "__args__" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.ref ({ rt4 with heap := (rt4).heap.push (.tuple ([a8, a10] : List Val).toArray) }).heap.size) { { { rt4 with heap := (rt4).heap.push (.tuple ([a8, a10] : List Val).toArray) } with heap := ({ rt4 with heap := (rt4).heap.push (.tuple ([a8, a10] : List Val).toArray) }).heap.push (.tuple ([a6, .ref (rt4).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt4 with heap := (rt4).heap.push (.tuple ([a8, a10] : List Val).toArray) } with heap := ({ rt4 with heap := (rt4).heap.push (.tuple ([a8, a10] : List Val).toArray) }).heap.push (.tuple ([a6, .ref (rt4).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt2 rt4 mod1 mod3 a6 a8 arg0 a10 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 hga_5 hga_6 hga_7
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave18d.w18d_Lib_copyreg_py_pickle_union_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 mod1 mod3 a6 a8 arg0 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18d.w18d_Lib_ctypes___init___py_LibraryLoader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_dlltype" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18d.w18d_Lib_ctypes___init___py_LibraryLoader___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18d.w18d_Lib_dbm_dumb_py__Database_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_commit" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_index" (.none)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_datfile" (.none)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_dirfile" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_bakfile" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 rt6 rt7 rt8 rt9 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hsa_6 hsa_7 hsa_8 hsa_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18d.w18d_Lib_dbm_dumb_py__Database_close_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt7 rt8 rt9 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18d.w18d_Lib_dis_py_ArgResolver___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "co_consts" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "names" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "varname_from_oparg" (arg3)) →
    (ConcreteTruthy (rt3) (arg4) true) →
    (ConcreteAttrWrite (rt3) (rt6) (arg0) "labels_map" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt1 rt2 rt3 rt6 arg1 arg0 arg2 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hsa_7 htr_8 hsa_9
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18d.w18d_Lib_dis_py_ArgResolver___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt6 arg1 arg0 arg2 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18d.w18d_Lib_doctest_py__exception_traceback_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "StringIO" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave18d.w18d_Lib_doctest_py__exception_traceback_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_DocTestCase_run_code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_test_result" (arg1)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "run" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg1 arg0 g4 dv6 sup8 sa10 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_DocTestCase_run_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg1 arg0 g4 dv6 sup8 sa10 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_DocTestFailure___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "test" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "example" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "got" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_DocTestFailure___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_SkipDocTestCase___init___code)) →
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
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "module" (arg1) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt4 cf2 arg1 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsae_5
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_SkipDocTestCase___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_5)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_UnexpectedException___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "test" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "example" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "exc_info" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py_UnexpectedException___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py__TestClass___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "val" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_doctest_py__TestClass___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_bz2_codec_py_IncrementalDecoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bz2" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BZ2Decompressor" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "decompressobj" (call5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt6 rt7 g1 a4 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_bz2_codec_py_IncrementalDecoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 a4 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_bz2_codec_py_IncrementalEncoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bz2" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BZ2Compressor" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "compressobj" (call5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt6 rt7 g1 a4 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_bz2_codec_py_IncrementalEncoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 a4 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_IncrementalDecoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BufferedIncrementalDecoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "decoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_IncrementalDecoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_IncrementalEncoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "IncrementalEncoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "encoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_IncrementalEncoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_StreamWriter_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "StreamWriter" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "encoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_16_py_StreamWriter_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_IncrementalDecoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BufferedIncrementalDecoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "decoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_IncrementalDecoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_IncrementalEncoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "IncrementalEncoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "encoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_IncrementalEncoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_StreamWriter_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "StreamWriter" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "reset" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "encoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt9 rt10 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_32_py_StreamWriter_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_8_sig_py_IncrementalEncoder_setstate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "first" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_utf_8_sig_py_IncrementalEncoder_setstate_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_zlib_codec_py_IncrementalDecoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "decompressobj" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "decompressobj" (call5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt6 rt7 g1 a4 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_zlib_codec_py_IncrementalDecoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 a4 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_zlib_codec_py_IncrementalEncoder_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "compressobj" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "compressobj" (call5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt6 rt7 g1 a4 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_encodings_zlib_codec_py_IncrementalEncoder_reset_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 a4 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt20 : Rt) (rt22 : Rt) (rt38 : Rt) (rt42 : Rt) (rt44 : Rt) (rt56 : Rt) (rt58 : Rt) (rt60 : Rt) (rt61 : Rt) (rt73 : Rt) (rt75 : Rt) (rt77 : Rt) (rt78 : Rt) (rt90 : Rt) (rt92 : Rt) (rt94 : Rt) (rt95 : Rt) (g1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (a12 : Val) (arg0 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (call19 : Val) (call21 : Val) (g23 : Val) (g25 : Val) (g27 : Val) (g29 : Val) (a32 : Val) (a34 : Val) (a36 : Val) (call37 : Val) (a40 : Val) (call41 : Val) (call43 : Val) (g45 : Val) (g47 : Val) (a50 : Val) (g51 : Val) (a54 : Val) (call55 : Val) (call57 : Val) (call59 : Val) (g62 : Val) (g64 : Val) (a67 : Val) (g68 : Val) (a71 : Val) (call72 : Val) (call74 : Val) (call76 : Val) (g79 : Val) (g81 : Val) (a84 : Val) (g85 : Val) (a88 : Val) (call89 : Val) (call91 : Val) (call93 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase1_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zip" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "map" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "path" (a10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "normcase" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "left_list" (a14)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a12, a14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead2 (rt16) (arg0) "left_list" (a18)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call15, a18])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "dict" (g23)) →
    (ConcreteGlobalRead (rt22) f "zip" (g25)) →
    (ConcreteGlobalRead (rt22) f "map" (g27)) →
    (ConcreteGlobalRead (rt22) f "os" (g29)) →
    (ConcreteAttrRead2 (rt22) (g29) "path" (a32)) →
    (ConcreteAttrRead2 (rt22) (a32) "normcase" (a34)) →
    (ConcreteAttrRead2 (rt22) (arg0) "right_list" (a36)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [a34, a36])) ([]) (rt22) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg0) "right_list" (a40)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call37, a40])) ([]) (rt38) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [call41])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt44) f "list" (g45)) →
    (ConcreteGlobalRead (rt44) f "map" (g47)) →
    (ConcreteAttrRead2 (rt44) (call21) "__getitem__" (a50)) →
    (ConcreteGlobalRead (rt44) f "filter" (g51)) →
    (ConcreteAttrRead2 (rt44) (call43) "__contains__" (a54)) →
    (ConcreteExtCall2 ext (g51) ((withSelf (.null) [a54, call21])) ([]) (rt44) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [a50, call55])) ([]) (rt56) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [call57])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteAttrWrite (rt60) (rt61) (arg0) "common" (call59)) →
    (ConcreteGlobalRead (rt61) f "list" (g62)) →
    (ConcreteGlobalRead (rt61) f "map" (g64)) →
    (ConcreteAttrRead2 (rt61) (call21) "__getitem__" (a67)) →
    (ConcreteGlobalRead (rt61) f "filterfalse" (g68)) →
    (ConcreteAttrRead2 (rt61) (call43) "__contains__" (a71)) →
    (ConcreteExtCall2 ext (g68) ((withSelf (.null) [a71, call21])) ([]) (rt61) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteExtCall2 ext (g64) ((withSelf (.null) [a67, call72])) ([]) (rt73) (rt75) (call74)) →
    (rt75.pendingExc = .null) →
    (ConcreteExtCall2 ext (g62) ((withSelf (.null) [call74])) ([]) (rt75) (rt77) (call76)) →
    (rt77.pendingExc = .null) →
    (ConcreteAttrWrite (rt77) (rt78) (arg0) "left_only" (call76)) →
    (ConcreteGlobalRead (rt78) f "list" (g79)) →
    (ConcreteGlobalRead (rt78) f "map" (g81)) →
    (ConcreteAttrRead2 (rt78) (call43) "__getitem__" (a84)) →
    (ConcreteGlobalRead (rt78) f "filterfalse" (g85)) →
    (ConcreteAttrRead2 (rt78) (call21) "__contains__" (a88)) →
    (ConcreteExtCall2 ext (g85) ((withSelf (.null) [a88, call43])) ([]) (rt78) (rt90) (call89)) →
    (rt90.pendingExc = .null) →
    (ConcreteExtCall2 ext (g81) ((withSelf (.null) [a84, call89])) ([]) (rt90) (rt92) (call91)) →
    (rt92.pendingExc = .null) →
    (ConcreteExtCall2 ext (g79) ((withSelf (.null) [call91])) ([]) (rt92) (rt94) (call93)) →
    (rt94.pendingExc = .null) →
    (ConcreteAttrWrite (rt94) (rt95) (arg0) "right_only" (call93)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 71) f none rt = .ok (.none) { rt95 with pyRecursionRemaining := (rt95).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt16 rt20 rt22 rt38 rt42 rt44 rt56 rt58 rt60 rt61 rt73 rt75 rt77 rt78 rt90 rt92 rt94 rt95 g1 g3 g5 g7 a10 a12 arg0 a14 call15 a18 call19 call21 g23 g25 g27 g29 a32 a34 a36 call37 a40 call41 call43 g45 g47 a50 g51 a54 call55 call57 call59 g62 g64 a67 g68 a71 call72 call74 call76 g79 g81 a84 g85 a88 call89 call91 call93 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hlg_4 hga_5 hga_6 hga_7 hcall_0 hp_11 hga_12 hcall_1 hp_16 hcall_2 hp_20 hp_21 hlg_22 hlg_23 hlg_24 hlg_25 hga_26 hga_27 hga_28 hcall_3 hp_32 hga_33 hcall_4 hp_37 hcall_5 hp_41 hp_42 hlg_43 hlg_44 hga_45 hlg_46 hga_47 hcall_6 hp_51 hcall_7 hp_55 hcall_8 hp_59 hsa_60 hlg_61 hlg_62 hga_63 hlg_64 hga_65 hcall_9 hp_69 hcall_10 hp_73 hcall_11 hp_77 hsa_78 hlg_79 hlg_80 hga_81 hlg_82 hga_83 hcall_12 hp_87 hcall_13 hp_91 hcall_14 hp_95 hsa_96
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt16
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  let rt35 := rt33
  let rt39 := rt38
  let rt46 := rt44
  let rt48 := rt46
  let rt49 := rt48
  let rt52 := rt49
  let rt53 := rt52
  let rt63 := rt61
  let rt65 := rt63
  let rt66 := rt65
  let rt69 := rt66
  let rt70 := rt69
  let rt80 := rt78
  let rt82 := rt80
  let rt83 := rt82
  let rt86 := rt83
  let rt87 := rt86
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase1_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt16 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt33 rt35 rt38 rt39 rt42 rt44 rt46 rt48 rt49 rt52 rt53 rt56 rt58 rt60 rt61 rt63 rt65 rt66 rt69 rt70 rt73 rt75 rt77 rt78 rt80 rt82 rt83 rt86 rt87 rt90 rt92 rt94 rt95 g1 g3 g5 g7 a10 a12 arg0 a14 call15 a18 call19 call21 g23 g25 g27 g29 a32 a34 a36 call37 a40 call41 call43 g45 g47 a50 g51 a54 call55 call57 call59 g62 g64 a67 g68 a71 call72 call74 call76 g79 g81 a84 g85 a88 call89 call91 call93
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_59 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_69 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_73 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_77 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_78) (concrete_loadGlobal_of_read _ _ _ _ hlg_79) (concrete_loadGlobal_of_read _ _ _ _ hlg_80) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_81) (concrete_loadGlobal_of_read _ _ _ _ hlg_82) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_83) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_87 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_91 (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_95 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_96)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase4_closure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "phase4" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase4_closure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_0 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase4_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWriteErr (rt2) (rt5) (arg0) "subdirs" (mp1) (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 rt5 k_0 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_phase4_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_0 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_3)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_report_full_closure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "report" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_report_full_closure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_report_partial_closure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "report" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_filecmp_py_dircmp_report_partial_closure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18e.w18e_Lib_fileinput_py_FileInput_close_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "nextfile" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_files" (k_1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt6 k_1 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hsa_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18e.w18e_Lib_fileinput_py_FileInput_close_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 k_1 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_ftplib_py_FTP_set_debuglevel_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "debugging" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_ftplib_py_FTP_set_debuglevel_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_ftplib_py_FTP_set_pasv_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "passiveserver" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_ftplib_py_FTP_set_pasv_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_HTTPConnection_set_debuglevel_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "debuglevel" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_HTTPConnection_set_debuglevel_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_IncompleteRead___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt1) (arg0) "args" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "partial" (arg1)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "expected" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hsa_5
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_IncompleteRead___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_UnknownProtocol___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt1) (arg0) "args" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "version" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_client_py_UnknownProtocol___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_CookieJar__cookies_for_request_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_cookies" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_CookieJar__cookies_for_request_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_CookieJar_set_policy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_policy" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_CookieJar_set_policy_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg2 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_Cookie_set_nonstandard_attr_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_rest" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (arg1) (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt3 arg2 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hsi_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_Cookie_set_nonstandard_attr_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg2 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_4)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_DefaultCookiePolicy_set_blocked_domains_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_blocked_domains" (call3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt5 g1 arg1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hsa_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookiejar_py_DefaultCookiePolicy_set_blocked_domains_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt12 : Rt) (arg0 : Val) (g4 : Val) (m7 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookies_py_Morsel___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_key" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_value" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_coded_value" (.none)) →
    (ConcreteGlobalRead (rt3) f "dict" (g4)) →
    (ConcreteMethodRead (rt3) (g4) "update" (m7)) →
    (ConcreteAttrRead2 (rt3) (arg0) "_reserved_defaults" (a10)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg0, a10])) ([]) (rt3) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt1 rt2 rt3 rt12 arg0 g4 m7 a10 call11 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hlg_4 hgm_5 hga_6 hcall_0 hp_10
  let rt5 := rt3
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookies_py_Morsel___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt12 arg0 g4 m7 .null a10 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt20 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (a18 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookies_py_Morsel_copy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Morsel" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "dict" (g5)) →
    (ConcreteMethodRead (rt4) (g5) "update" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call3, arg0])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (call3) "__dict__" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "update" (m15)) →
    (ConcreteAttrRead2 (rt11) (arg0) "__dict__" (a18)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [a18])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call3) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt4 rt11 rt20 g1 call3 g5 m8 arg0 call10 a13 m15 a18 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hgm_8 hcall_1 hp_12 hga_13 hgm_14 hga_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave18f.w18f_Lib_http_cookies_py_Morsel_copy_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt12 rt14 rt17 rt20 g1 call3 g5 m8 .null arg0 call10 a13 m15 .null a18 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "path" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "path" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (g1 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "NamespacePath" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_path" (call3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt4 rt5 g1 arg1 arg2 arg3 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hsa_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg1 arg2 arg3 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib.readers" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "NamespaceReader" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_path" (a6)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [a6])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt2 rt4 rt8 k_1 mod1 impv3 arg0 a6 call7 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hga_5 hcall_0 hp_9
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 k_1 mod1 impv3 arg0 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt9 : Rt) (rt11 : Rt) (rt12 : Rt) (rt15 : Rt) (rt16 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g3 : Val) (m6 : Val) (call8 : Val) (call10 : Val) (a14 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_name" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_path" (arg2)) →
    (ConcreteGlobalRead (rt2) f "tuple" (g3)) →
    (ConcreteMethodRead (rt2) (arg0) "_get_parent_path" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_last_parent_path" (call10)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_epoch" (a14)) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "_last_epoch" (a14)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_path_finder" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt1 rt2 rt9 rt11 rt12 rt15 rt16 arg1 arg0 arg2 g3 m6 call8 call10 a14 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hlg_6 hgm_7 hcall_0 hp_11 hcall_1 hp_15 hsa_16 hga_17 hsa_18 hsa_19
  let rt4 := rt2
  let rt5 := rt4
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt9 rt11 rt12 rt13 rt15 rt16 arg1 arg0 arg2 g3 m6 .null call8 call10 a14 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg2 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_path" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (arg1) (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt3 arg2 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hsi_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg2 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_4)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (call17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_py__load_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ModuleLockManager" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "_load_unlocked" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt18 rt20 g1 arg0 a4 call5 sm7 sself8 sm10 sself11 call13 g15 call17 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hlg_13 hcall_2 hp_17 hcall_3 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave18g.w18g_Lib_importlib__bootstrap_py__load_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt12 rt14 rt16 rt18 rt20 g1 arg0 a4 call5 sm7 sself8 sm10 sself11 call13 g15 call17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata___init___py_PathDistribution___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_path" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata___init___py_PathDistribution___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (mod1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata___init___py__get_toplevel_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "inspect" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "_topmost" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt2 rt6 mod1 g3 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hlg_3 hcall_0 hp_7 htr_8
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata___init___py__get_toplevel_name_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 mod1 g3 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata__context_py_ExceptionTrap___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "exceptions" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_metadata__context_py_ExceptionTrap___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt10 : Rt) (rt19 : Rt) (rt24 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (a17 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources__common_py_from_package_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_adapters" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "wrap_spec" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_assert_spec" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [arg0])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (call9) "loader" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "get_resource_reader" (m14)) →
    (ConcreteAttrRead2 (rt10) (call9) "name" (a17)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [a17])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt19) (call18) "files" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt2 rt4 rt8 rt10 rt19 rt24 k_1 mod1 impv3 g5 arg0 call7 call9 a12 m14 a17 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hga_15 hgm_16 hga_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27
  let rt6 := rt4
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources__common_py_from_package_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt19 rt20 rt24 k_1 mod1 impv3 g5 arg0 call7 call9 a12 m14 .null a17 call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt19 : Rt) (rt21 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (callkw5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (m16 : Val) (call18 : Val) (call20 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources_abc_py_Traversable_read_text_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "open" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, arg2])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (callkw5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt14) (call13) "read" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call18) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt19 rt21 k_1 arg0 m2 arg1 arg2 callkw5 sm7 sself8 sm10 sself11 call13 m16 call18 call20 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hp_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 hcall_3 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources_abc_py_Traversable_read_text_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt9 rt12 rt14 rt15 rt19 rt21 k_1 arg0 m2 .null arg1 arg2 callkw5 sm7 sself8 sm10 sself11 call13 m16 .null call18 call20 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (a6 : Val) (call7 : Val) (a10 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources_readers_py_FileReader___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "pathlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Path" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "path" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (call7) "parent" (a10)) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "path" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt8 rt11 g1 a4 arg1 a6 call7 a10 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hga_9 hsa_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave18h.w18h_Lib_importlib_resources_readers_py_FileReader___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt9 rt11 g1 a4 arg1 a6 call7 a10 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, b_50_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard103_bridge_count : Nat := 51
def shard103_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard103_bridge_thm : shard103_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-103"
    pyFile := "Lib/copyreg.py"
    pyFns := ["libBridgesExt_shard_103"]
    statement := "ConcreteBridgeExt2 bridges for 51 real Lib functions (44 ok, 7 err; 25 pure, 26 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt103.lean"
    status := .proven
    prop := ``shard103_bridge_spec
    thm := some ``shard103_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt103
