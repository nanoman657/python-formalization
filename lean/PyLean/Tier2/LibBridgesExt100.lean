import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17u
import PyLean.Bytecode.Wave17v
import PyLean.Bytecode.Wave17w
import PyLean.Bytecode.Wave17x
import PyLean.Bytecode.Wave17y

/-!
PyLean.Tier2.LibBridgesExt100 — Auto-generated ConcreteBridgeExt2 Shards (Shard 100, 48 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt100

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_macholib_dyld_py_dyld_find_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dyld_image_suffix_search" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_macholib_dyld_py_dyld_find_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_util_py__is_elf_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "open" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "FileNotFoundError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_util_py__is_elf_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (rt18 : Rt) (rt21 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (m14 : Val) (call16 : Val) (a20 : Val) (m23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database___delitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readonly" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteMethodRead (rt10) (arg0) "_verify_open" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_modified" (.bool true)) →
    (ConcreteAttrRead2 (rt18) (arg0) "_index" (a20)) →
    (ConcreteDelItem (rt18) (rt21) (a20) (arg1)) →
    (ConcreteMethodRead (rt21) (arg0) "_commit" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt10 rt17 rt18 rt21 rt26 arg0 a2 g5 arg1 g7 call9 m14 call16 a20 m23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hgm_11 hcall_1 hp_15 hsa_16 hga_17 hdi_18 hgm_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt19 := rt18
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database___delitem___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt21 rt22 rt26 arg0 a2 g5 arg1 g7 call9 m14 .null call16 a20 m23 .null call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (rt23 : Rt) (rt30 : Rt) (rt35 : Rt) (rt36 : Rt) (rt48 : Rt) (rt50 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (m14 : Val) (call16 : Val) (g18 : Val) (arg2 : Val) (g20 : Val) (call22 : Val) (m27 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (a38 : Val) (m42 : Val) (m45 : Val) (call47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database___setitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readonly" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteMethodRead (rt10) (arg1) "encode" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "utf-8"])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "isinstance" (g18)) →
    (ConcreteGlobalRead (rt17) f "str" (g20)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [arg2, g20])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) true) →
    (ConcreteMethodRead (rt23) (arg2) "encode" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [.str "utf-8"])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt30) (arg0) "_verify_open" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "_modified" (.bool true)) →
    (ConcreteAttrRead2 (rt36) (arg0) "_index" (a38)) →
    (ConcreteContains (rt36) (a38) (call16) false) →
    (ConcreteMethodRead (rt36) (arg0) "_addkey" (m42)) →
    (ConcreteMethodRead (rt36) (arg0) "_addval" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [call29])) ([]) (rt36) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [call16, call47])) ([]) (rt48) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 54) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt10 rt17 rt23 rt30 rt35 rt36 rt48 rt50 arg0 a2 g5 arg1 g7 call9 m14 call16 g18 arg2 g20 call22 m27 call29 m32 call34 a38 m42 m45 call47 call49 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hgm_12 hcall_1 hp_16 hp_17 hlg_18 hlg_19 hcall_2 hp_23 htr_24 hgm_25 hcall_3 hp_29 hp_30 hgm_31 hcall_4 hp_35 hsa_36 hga_37 hct_38 hgm_39 hgm_40 hcall_5 hp_44 hcall_6 hp_48
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt23
  let rt26 := rt25
  let rt31 := rt30
  let rt37 := rt36
  let rt40 := rt37
  let rt41 := rt40
  let rt44 := rt41
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database___setitem___wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt19 rt21 rt23 rt25 rt26 rt30 rt31 rt35 rt36 rt37 rt40 rt41 rt44 rt48 rt50 arg0 a2 g5 arg1 g7 call9 m14 .null call16 g18 arg2 g20 call22 m27 .null call29 m32 .null call34 a38 m42 .null m45 .null call47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt14 : Rt) (rt16 : Rt) (rt21 : Rt) (rt28 : Rt) (rt30 : Rt) (rt53 : Rt) (rt58 : Rt) (rt60 : Rt) (rt64 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (sm9 : Val) (sself10 : Val) (sm12 : Val) (sself13 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (g22 : Val) (m25 : Val) (call27 : Val) (call29 : Val) (g31 : Val) (res33 : Val) (res35 : Val) (g37 : Val) (res39 : Val) (g41 : Val) (res43 : Val) (m46 : Val) (res48 : Val) (res50 : Val) (call52 : Val) (m55 : Val) (arg1 : Val) (call57 : Val) (call59 : Val) (g61 : Val) (call63 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database__addval_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "open" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datfile" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6, .str "rb+"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 1) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 0) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt16) (call15) "seek" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "int" (g22)) →
    (ConcreteMethodRead (rt21) (call15) "tell" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [call27])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "_BLOCKSIZE" (g31)) →
    (ConcreteBinOp2 (rt30) 0 (call29) (g31) (res33)) →
    (ConcreteBinOp2 (rt30) 10 (res33) (Val.int 1) (res35)) →
    (ConcreteGlobalRead (rt30) f "_BLOCKSIZE" (g37)) →
    (ConcreteBinOp2 (rt30) 2 (res35) (g37) (res39)) →
    (ConcreteGlobalRead (rt30) f "_BLOCKSIZE" (g41)) →
    (ConcreteBinOp2 (rt30) 5 (res39) (g41) (res43)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt30) (call15) "write" (m46)) →
    (ConcreteBinOp2 (rt30) 10 (res43) (call29) (res48)) →
    (ConcreteBinOp2 (rt30) 5 (.bytes [0]) (res48) (res50)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [res50])) ([]) (rt30) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt53) (call15) "write" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [arg1])) ([]) (rt53) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [.none, .none, .none])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    ((res43 == .null) = false) →
    (ConcreteGlobalRead (rt60) f "len" (g61)) →
    (ConcreteExtCall2 ext (g61) ((withSelf (.null) [arg1])) ([]) (rt60) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.ref (rt64).heap.size) { { rt64 with heap := (rt64).heap.push (.tuple ([res43, call63] : List Val).toArray) } with pyRecursionRemaining := ({ rt64 with heap := (rt64).heap.push (.tuple ([res43, call63] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt8 rt11 rt14 rt16 rt21 rt28 rt30 rt53 rt58 rt60 rt64 g1 a4 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 call20 g22 m25 call27 call29 g31 res33 res35 g37 res39 g41 res43 m46 res48 res50 call52 m55 arg1 call57 call59 g61 call63 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 hlg_21 hgm_22 hcall_3 hp_26 hcall_4 hp_30 hp_31 hlg_32 hbo_33 hbo_34 hlg_35 hbo_36 hlg_37 hbo_38 hp_39 hgm_40 hbo_41 hbo_42 hcall_5 hp_46 hp_47 hgm_48 hcall_6 hp_52 hcall_7 hp_56 hp_57 hlg_58 hcall_8 hp_62
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt17 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt45 := rt44
  let rt49 := rt45
  let rt51 := rt49
  let rt54 := rt53
  let rt62 := rt60
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py__Database__addval_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt14 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt45 rt49 rt51 rt53 rt54 rt58 rt60 rt62 rt64 g1 a4 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 .null call20 g22 m25 .null call27 call29 g31 res33 res35 g37 res39 g41 res43 m46 .null res48 res50 call52 m55 .null arg1 call57 call59 g61 call63
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_52 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56 hp_57 (concrete_loadGlobal_of_read _ _ _ _ hlg_58) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt14 : Rt) (k_2 : Val) (k_3 : Val) (ev1 : Val) (g3 : Val) (arg1 : Val) (g10 : Val) (arg0 : Val) (arg2 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py_open_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_os" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteContains (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (k_3) (arg1) true) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) f "_Database" (g10)) →
    (kwNames (k_2) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) = .ok kw12 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7))) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, arg2, arg1])) (kw12) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (callkw13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt5 rt7 rt14 k_2 k_3 ev1 g3 arg1 g10 arg0 arg2 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3 hlg_4 hp_5 hp_6 hct_7 hlg_8 hp_9 hcall_0 hp_13
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_dumb_py_open_wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt14 k_2 k_3 ev1 g3 arg1 g10 arg0 arg2 callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (arg1 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (call21 : Val) (res25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_sqlite3_py__Database___getitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_execute" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LOOKUP_KEY" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt15) (call14) "fetchone" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ((call19 == .null) = false) →
    (ConcreteTruthy (rt22) (call19) true) →
    (ConcreteBinOp2 (rt22) 26 (call19) (Val.int 0) (res25)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (res25) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt7 rt10 rt13 rt15 rt20 rt22 arg0 m2 g4 arg1 call6 sm8 sself9 sm11 sself12 call14 m17 call19 call21 res25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hlg_3 hcall_0 hp_7 hls_8 hls_9 hcall_1 hp_13 hp_14 hgm_15 hcall_2 hp_19 hp_20 hcall_3 hp_24 hp_25 htr_26 hbo_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt16 := rt15
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_sqlite3_py__Database___getitem___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt10 rt13 rt15 rt16 rt20 rt22 rt24 rt26 arg0 m2 .null g4 arg1 call6 sm8 sself9 sm11 sself12 call14 m17 .null call19 call21 res25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (k_9 : Val) (k_10 : Val) (k_14 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_sqlite3_py__Database___init___code k_7 k_9 k_10 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_7 k_9 k_10 k_14 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dbm_sqlite3_py__Database___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 k_9 k_10 k_14 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt8 : Rt) (rt9 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (rt27 : Rt) (rt28 : Rt) (rt29 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val) (arg2 : Val) (a7 : Val) (g10 : Val) (g12 : Val) (call14 : Val) (call16 : Val) (arg3 : Val) (g21 : Val) (call23 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Bytecode___init___code)) →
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
    (f.fast[7]? = some arg7) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_code_object" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "codeobj" (call3)) →
    (8 < f.fast.size) →
    (arg2 = .none) →
    (ConcreteAttrRead2 (rt5) (call3) "co_firstlineno" (a7)) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "first_line" (a7)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_line_offset" (Val.int 0)) →
    (ConcreteGlobalRead (rt9) f "dict" (g10)) →
    (ConcreteGlobalRead (rt9) f "findlinestarts" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call3])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_linestarts" (call16)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_original_object" (arg1)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "current_offset" (arg3)) →
    (ConcreteGlobalRead (rt20) f "_parse_exception_table" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [call3])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "exception_entries" (call23)) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "show_caches" (arg4)) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "adaptive" (arg5)) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "show_offsets" (arg6)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "show_positions" (arg7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt4 rt5 rt8 rt9 rt15 rt17 rt18 rt19 rt20 rt24 rt25 rt26 rt27 rt28 rt29 g1 arg1 call3 arg0 arg2 a7 g10 g12 call14 call16 arg3 g21 call23 arg4 arg5 arg6 arg7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hcall_0 hp_12 hsa_13 hp_14 hp_15 hga_16 hsa_17 hsa_18 hlg_19 hlg_20 hcall_1 hp_24 hcall_2 hp_28 hsa_29 hsa_30 hsa_31 hlg_32 hcall_3 hp_36 hsa_37 hsa_38 hsa_39 hsa_40 hsa_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Bytecode___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt13 rt15 rt17 rt18 rt19 rt20 rt22 rt24 rt25 rt26 rt27 rt28 rt29 g1 arg1 call3 arg0 arg2 a7 g10 g12 call14 call16 arg3 g21 call23 arg4 arg5 arg6 arg7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg6 : Val) (arg7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Formatter___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "file" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "lineno_width" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "offset_width" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "label_width" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "show_caches" (arg6)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "show_positions" (arg7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg2 arg3 arg4 arg6 arg7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Formatter___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg2 arg3 arg4 arg6 arg7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_2 : Val) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__disassemble_recursive_code k_0 k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "disassemble" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 k_0 k_2 k_5 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__disassemble_recursive_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_2 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestCase___init___code)) →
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
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestCase___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg2 : Val) (arg0 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestFinder___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_parser" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_verbose" (arg1)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_recurse" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_exclude_empty" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg2 arg0 arg1 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hsa_7 hsa_8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestFinder___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg2 arg0 arg1 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestParser__check_prefix_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestParser__check_prefix_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestParser__check_prompt_blank_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestParser__check_prompt_blank_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt17 : Rt) (rt18 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (mp10 : Val) (g14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestRunner___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_checker" (arg1)) →
    (arg2 ≠ .none) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_verbose" (arg2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "optionflags" (arg3)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "original_optionflags" (arg3)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "tries" (Val.int 0)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "failures" (Val.int 0)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "skips" (Val.int 0)) →
    (mkDict (rt9) = .ok mp10 rt11) →
    (ConcreteAttrWrite (rt11) (rt13) (arg0) "_stats" (mp10)) →
    (ConcreteGlobalRead (rt13) f "_SpoofOut" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [])) ([]) (rt13) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_fakeout" (call16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 rt13 rt17 rt18 arg1 arg0 arg2 arg3 mp10 g14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hsa_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hp_13 hsa_15 hlg_16 hcall_0 hp_20 hsa_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt11
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestRunner___init___wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 rt12 rt13 rt15 rt17 rt18 arg1 arg0 arg2 arg3 mp10 g14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestSuite_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (arg3 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "DocTestFinder" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_1 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestSuite_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_Example___init___code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "endswith" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "\n"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    (ConcreteTruthy (rt5) (arg2) false) →
    (arg3 = .none) →
    (ConcreteAttrWrite (rt5) (rt10) (arg0) "source" (arg1)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "want" (arg2)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "lineno" (arg4)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "indent" (arg5)) →
    (arg6 ≠ .none) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "options" (arg6)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "exc_msg" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt5 rt10 rt11 rt12 rt13 rt14 rt15 arg1 m2 call4 arg2 arg3 arg0 arg4 arg5 arg6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 htr_12 htr_13 hp_14 hsa_15 hsa_16 hsa_17 hsa_18 hp_19 hsa_20 hsa_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_Example___init___wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt11 rt12 rt13 rt14 rt15 arg1 m2 .null call4 arg2 arg3 arg0 arg4 arg5 arg6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (arg2 : Val) (call11 : Val) (arg3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_TestResults___new___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (call11) "skipped" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call11) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt6 rt8 rt12 rt13 cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 call11 arg3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hp_8 hp_9 hcall_0 hga_11 hcall_1 hp_15 hp_16 hsa_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_TestResults___new___wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 call11 arg3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 hp_9 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (rt18 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (fmt9 : Val) (a12 : Val) (fmt13 : Val) (a16 : Val) (fmt17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_TestResults___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "skipped" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "failed" (a8)) →
    (∀ sv, (a8) ≠ .str sv) →
    (ConcreteExtFormat ext (a8) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (fmt9)) →
    (ConcreteAttrRead2 (rt10) (arg0) "attempted" (a12)) →
    (∀ sv, (a12) ≠ .str sv) →
    (ConcreteExtFormat ext (a12) (.null) (rt10) (rt14) (fmt13)) →
    (ConcreteAttrRead2 (rt14) (arg0) "skipped" (a16)) →
    (∀ sv, (a16) ≠ .str sv) →
    (ConcreteExtFormat ext (a16) (.null) (rt14) (rt18) (fmt17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.str (String.join (([Val.str "TestResults(failed=", fmt9, Val.str ", attempted=", fmt13, Val.str ", skipped=", fmt17, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt10 rt14 rt18 cf2 arg0 a4 a8 fmt9 a12 fmt13 a16 fmt17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hga_6 hp_7 hfm_8 hga_9 hp_10 hfm_11 hga_12 hp_13 hfm_14
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_TestResults___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt18 cf2 arg0 a4 a8 fmt9 a12 fmt13 a16 fmt17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_14)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt17 : Rt) (rt20 : Rt) (rt25 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (a9 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (mp16 : Val) (call19 : Val) (a22 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner__subTest_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "unittest" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "case" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "_SubTest" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_test_case" (a9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_examplenum" (a13)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a13])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (mkDict (rt15) = .ok mp16 rt17) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9, call14, mp16])) ([]) (rt17) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt20) (arg0) "_examplenum" (a22)) →
    (ConcreteBinOp2 (rt20) 13 (a22) (Val.int 1) (res23)) →
    (ConcreteAttrWrite (rt20) (rt25) (arg0) "_examplenum" (res23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call19) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt15 rt17 rt20 rt25 g1 a4 m6 arg0 a9 g10 a13 call14 mp16 call19 a22 res23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hga_4 hlg_5 hga_6 hcall_0 hp_10 hp_11 hcall_1 hp_16 hp_17 hga_18 hbo_19 hsa_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt11 := rt8
  let rt12 := rt11
  let rt18 := rt17
  let rt21 := rt20
  let rt24 := rt21
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner__subTest_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt12 rt15 rt17 rt18 rt20 rt21 rt24 rt25 g1 a4 m6 .null arg0 a9 g10 a13 call14 mp16 call19 a22 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun e => concrete_dictFromItems_nil e _ _) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt11 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (g2 : Val) (a5 : Val) (m7 : Val) (arg2 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__OutputRedirectingPdb_set_trace_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_OutputRedirectingPdb__debugger_used" (.bool true)) →
    (arg1 ≠ .none) →
    (ConcreteGlobalRead (rt1) f "pdb" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "Pdb" (a5)) →
    (ConcreteMethodRead (rt1) (a5) "set_trace" (m7)) →
    (kwNames (k_1) (rt1) = .ok kw9 (rt1)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg0, arg1, arg2])) (kw9) (rt1) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt1 rt11 k_1 arg0 arg1 g2 a5 m7 arg2 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hp_4 hlg_5 hga_6 hgm_7 hp_8 hcall_0 hp_12
  let rt3 := rt1
  let rt4 := rt3
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__OutputRedirectingPdb_set_trace_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt11 k_1 arg0 arg1 g2 a5 m7 .null arg2 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__extract_future_flags_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "__future__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__extract_future_flags_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_run_docstring_examples_code k_1 k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "DocTestFinder" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 k_1 k_2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_run_docstring_examples_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt13 : Rt) (k_1 : Val) (mod1 : Val) (arg2 : Val) (mp5 : Val) (arg1 : Val) (g10 : Val) (arg0 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_doctest_py_debug_script_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "pdb" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt2) (arg2) false) →
    (mkDict (rt2) = .ok mp5 rt6) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg1) true) →
    (ConcreteGlobalRead (rt6) f "exec" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, mp5, mp5])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt2 rt6 rt13 k_1 mod1 arg2 mp5 arg1 g10 arg0 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 htr_5 hp_6 hp_8 htr_9 hlg_10 hcall_0 hp_14
  let rt4 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_doctest_py_debug_script_wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 rt13 k_1 mod1 arg2 mp5 arg1 g10 arg0 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) hp_6 (fun e => concrete_dictFromItems_nil e _ _) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_idna_py_ToASCII_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "encode" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "UnicodeEncodeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_idna_py_ToASCII_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_IncrementalDecoder_decode_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "errors" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_2) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "punycode_decode" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "errors" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt10 k_2 arg0 a2 g5 arg1 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hlg_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_IncrementalDecoder_decode_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 k_2 arg0 a2 g5 arg1 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (arg1 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_decode_generalized_number_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (arg1) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))) f "IndexError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 rt5 rt7 arg0 arg1 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hboe_5 hlg_6 hp_7 hp_8
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 11 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_decode_generalized_number_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 arg1 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_punycode_encode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "segregate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_punycode_encode_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_segregate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "bytearray" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_segregate_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt10 : Rt) (arg0 : Val) (g2 : Val) (a5 : Val) (m7 : Val) (arg1 : Val) (arg2 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_py_StreamWriter___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "encoder" (.none)) →
    (ConcreteGlobalRead (rt1) f "codecs" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "StreamWriter" (a5)) →
    (ConcreteMethodRead (rt1) (a5) "__init__" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt1) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt1 rt10 arg0 g2 a5 m7 arg1 arg2 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10
  let rt3 := rt1
  let rt4 := rt3
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_py_StreamWriter___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt10 arg0 g2 a5 m7 .null arg1 arg2 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py__do_cmp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "BUFSIZE" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py__do_cmp_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_cmp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_sig" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_cmp_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (k_4 : Val) (mod1 : Val) (mod3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_demo_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "sys" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (0 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "getopt" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (1 < f.fast.size) →
    (ConcreteMethodErr (rt4) (rt6) (mod3) "getopt" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 11 } (ev5) (rt6))
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 k_4 mod1 mod3 ev5 h0 hc hip hst hown hrec hexc him_0 hp_1 him_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_demo_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 k_4 mod1 mod3 ev5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_4)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val) (call9 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp___getattr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "methodmap" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "methodmap" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (arg1) (res7)) →
    (ConcreteExtCall2 ext (res7) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "getattr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, arg1])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt10 rt14 arg1 arg0 a2 a6 res7 call9 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hga_4 hbo_5 hcall_0 hp_9 hlg_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp___getattr___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 rt14 arg1 arg0 a2 a6 res7 call9 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (arg5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "left" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "right" (arg2)) →
    (arg4 ≠ .none) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "hide" (arg4)) →
    (arg3 ≠ .none) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "ignore" (arg3)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "shallow" (arg5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 arg1 arg0 arg2 arg4 arg3 arg5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hp_8 hsa_9 hp_10 hsa_11 hsa_12
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp___init___wp.2.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 arg1 arg0 arg2 arg4 arg3 arg5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt18 : Rt) (rt19 : Rt) (rt29 : Rt) (rt37 : Rt) (rt38 : Rt) (rt45 : Rt) (rt52 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (a8 : Val) (call9 : Val) (a12 : Val) (a14 : Val) (res15 : Val) (call17 : Val) (g20 : Val) (g22 : Val) (a25 : Val) (a27 : Val) (call28 : Val) (a31 : Val) (a33 : Val) (res34 : Val) (call36 : Val) (a40 : Val) (m42 : Val) (call44 : Val) (a47 : Val) (m49 : Val) (call51 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp_phase0_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_filter" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "listdir" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "left" (a8)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "hide" (a12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "ignore" (a14)) →
    (ConcreteBinOp2 (rt10) 0 (a12) (a14) (res15)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call9, res15])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "left_list" (call17)) →
    (ConcreteGlobalRead (rt19) f "_filter" (g20)) →
    (ConcreteGlobalRead (rt19) f "os" (g22)) →
    (ConcreteAttrRead2 (rt19) (g22) "listdir" (a25)) →
    (ConcreteAttrRead2 (rt19) (arg0) "right" (a27)) →
    (ConcreteExtCall2 ext (a25) ((withSelf (.null) [a27])) ([]) (rt19) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "hide" (a31)) →
    (ConcreteAttrRead2 (rt29) (arg0) "ignore" (a33)) →
    (ConcreteBinOp2 (rt29) 0 (a31) (a33) (res34)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [call28, res34])) ([]) (rt29) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "right_list" (call36)) →
    (ConcreteAttrRead2 (rt38) (arg0) "left_list" (a40)) →
    (ConcreteMethodRead (rt38) (a40) "sort" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [])) ([]) (rt38) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteAttrRead2 (rt45) (arg0) "right_list" (a47)) →
    (ConcreteMethodRead (rt45) (a47) "sort" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [])) ([]) (rt45) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (.none) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt10 rt18 rt19 rt29 rt37 rt38 rt45 rt52 g1 g3 a6 arg0 a8 call9 a12 a14 res15 call17 g20 g22 a25 a27 call28 a31 a33 res34 call36 a40 m42 call44 a47 m49 call51 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hga_9 hga_10 hbo_11 hcall_1 hp_15 hsa_16 hlg_17 hlg_18 hga_19 hga_20 hcall_2 hp_24 hga_25 hga_26 hbo_27 hcall_3 hp_31 hsa_32 hga_33 hgm_34 hcall_4 hp_38 hga_39 hgm_40 hcall_5 hp_44
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt21 := rt19
  let rt23 := rt21
  let rt24 := rt23
  let rt26 := rt24
  let rt30 := rt29
  let rt32 := rt30
  let rt35 := rt32
  let rt39 := rt38
  let rt41 := rt39
  let rt46 := rt45
  let rt48 := rt46
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_filecmp_py_dircmp_phase0_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt11 rt13 rt16 rt18 rt19 rt21 rt23 rt24 rt26 rt29 rt30 rt32 rt35 rt37 rt38 rt39 rt41 rt45 rt46 rt48 rt52 g1 g3 a6 arg0 a8 call9 a12 a14 res15 call17 g20 g22 a25 a27 call28 a31 a33 res34 call36 a40 m42 .null call44 a47 m49 .null call51
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt16 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (res3 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (m13 : Val) (call15 : Val) (res17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_abort_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "B_CRLF" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.bytes [65, 66, 79, 82]) (g1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "sendall" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [res3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteMethodRead (rt11) (arg0) "getmultiline" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt16) 26 (call15) (k_1) (res17)) →
    (ConcreteContains (rt16) (k_2) (res17) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt11 rt16 k_1 k_2 g1 res3 arg0 a6 m8 call10 m13 call15 res17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hp_15 hbo_16 hct_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_abort_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt12 rt16 rt18 rt20 k_1 k_2 g1 res3 arg0 a6 m8 .null call10 m13 .null call15 res17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_17)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (k_6 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_auth_code k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 k_4 k_6 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_auth_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 k_6 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg7 : Val) (arg0 : Val) (arg6 : Val) (arg5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "encoding" (arg7)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "source_address" (arg6)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "timeout" (arg5)) →
    (ConcreteTruthy (rt3) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 rt2 rt3 arg7 arg0 arg6 arg5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hsa_7 htr_8
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 arg7 arg0 arg6 arg5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (arg0 : Val) (a2 : Val) (a5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "file" (.none)) →
    (a2 = .none) →
    (ConcreteAttrRead2 (rt3) (arg0) "sock" (a5)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt3) (rt6) (arg0) "sock" (.none)) →
    (a5 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt3 rt6 arg0 a2 a5 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hsa_3 hp_4 hga_5 hp_6 hsa_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_close_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt6 arg0 a2 a5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) hp_8

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (call6 : Val) (res8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_delete_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sendcmd" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "DELE ") (arg1) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt7) 26 (call6) (k_2) (res8)) →
    (ConcreteContains (rt7) (k_3) (res8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt7 k_2 k_3 arg0 m2 arg1 res4 call6 res8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hbo_3 hcall_0 hp_7 hp_8 hbo_9 hct_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_delete_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 k_2 k_3 arg0 m2 .null arg1 res4 call6 res8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (k_5 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (res10 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_getresp_code k_1 k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getmultiline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "debugging" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteBinOp2 (rt5) 26 (call4) (k_1) (res10)) →
    (ConcreteAttrWrite (rt5) (rt12) (arg0) "lastresp" (res10)) →
    (ConcreteBinOp2 (rt12) 26 (call4) (k_2) (res13)) →
    (2 < f.fast.size) →
    (ConcreteContains (rt12) (k_5) (res13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call4) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt5 rt12 k_1 k_2 k_5 arg0 m2 call4 a7 res10 res13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 htr_8 hbo_9 hsa_10 hbo_11 hp_12 hct_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_getresp_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt14 rt16 k_1 k_2 k_5 arg0 m2 .null call4 a7 res10 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_13)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt23 : Rt) (rt29 : Rt) (rt34 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (arg4 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (m20 : Val) (arg3 : Val) (call22 : Val) (g26 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_retrbinary_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "voidcmd" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "TYPE I"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "transfercmd" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, arg4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "recv" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg3])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteGlobalRead (rt23) f "_SSLSocket" (g26)) →
    (g26 = .none) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "voidresp" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt10 rt13 rt16 rt18 rt23 rt29 rt34 arg0 m2 call4 m7 arg1 arg4 call9 sm11 sself12 sm14 sself15 call17 m20 arg3 call22 g26 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25 hp_26 htr_27 hlg_28 hp_29 hcall_4 hp_33 hgm_34 hcall_5 hp_38
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt19 := rt18
  let rt25 := rt23
  let rt27 := rt25
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_retrbinary_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt13 rt16 rt18 rt19 rt23 rt25 rt27 rt29 rt30 rt34 arg0 m2 .null call4 m7 .null arg1 arg4 call9 sm11 sself12 sm14 sself15 call17 m20 .null arg3 call22 g26 call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) hp_29 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_retrlines_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "print_line" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 k_3 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_retrlines_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt17 : Rt) (rt24 : Rt) (rt31 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg2 : Val) (res8 : Val) (call10 : Val) (g12 : Val) (res14 : Val) (call16 : Val) (res18 : Val) (m21 : Val) (call23 : Val) (res25 : Val) (arg0 : Val) (m28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_sendport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "repr" (g6)) →
    (ConcreteBinOp2 (rt5) 2 (arg2) (.int (256)) (res8)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [res8])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "repr" (g12)) →
    (ConcreteBinOp2 (rt11) 6 (arg2) (.int (256)) (res14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [res14])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 ({ rt17 with heap := (rt17).heap.push (.list ([call10, call16] : List Val).toArray) }) 0 (call4) (.ref (rt17).heap.size) (res18)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead ({ rt17 with heap := (rt17).heap.push (.list ([call10, call16] : List Val).toArray) }) (.str ",") "join" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [res18])) ([]) ({ rt17 with heap := (rt17).heap.push (.list ([call10, call16] : List Val).toArray) }) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteBinOp2 (rt24) 0 (.str "PORT ") (call23) (res25)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt24) (arg0) "voidcmd" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [res25])) ([]) (rt24) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt5 rt11 rt17 rt24 rt31 arg1 m2 call4 g6 arg2 res8 call10 g12 res14 call16 res18 m21 call23 res25 arg0 m28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hbo_10 hcall_1 hp_14 hlg_15 hbo_16 hcall_2 hp_20 hp_21 hbo_22 hp_23 hgm_24 hcall_3 hp_28 hbo_29 hp_30 hgm_31 hcall_4 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := { rt17 with heap := (rt17).heap.push (.list ([call10, call16] : List Val).toArray) }
  let rt20 := rt19
  let rt26 := rt24
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_sendport_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt24 rt26 rt27 rt31 arg1 m2 .null call4 g6 arg2 res8 call10 g12 res14 call16 res18 m21 .null call23 res25 arg0 m28 .null call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_getpass_py__get_terminal_ctrl_chars_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dict" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_getpass_py__get_terminal_ctrl_chars_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt14 : Rt) (rt21 : Rt) (rt26 : Rt) (k_2 : Val) (k_4 : Val) (k_5 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (mod5 : Val) (m8 : Val) (g10 : Val) (callkw13 : Val) (arg1 : Val) (g17 : Val) (callkw20 : Val) (g22 : Val) (arg0 : Val) (callkw25 : Val) (kw12 : List String) (kw19 : List String) (kw24 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_getpass_py_fallback_getpass_code k_2 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_check_echo_char" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) (rt4) (rt6) (mod5)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt6) (mod5) "warn" (m8)) →
    (ConcreteGlobalRead (rt6) f "GetPassWarning" (g10)) →
    (kwNames (k_2) (rt6) = .ok kw12 (rt6)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "Can not control echo on the terminal.", g10, Val.int 2])) (kw12) (rt6) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (arg1) true) →
    (ConcreteGlobalRead (rt14) f "print" (g17)) →
    (kwNames (k_4) (rt14) = .ok kw19 (rt14)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [.str "Warning: Password input may be echoed.", arg1])) (kw19) (rt14) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "_raw_input" (g22)) →
    (kwNames (k_5) (rt21) = .ok kw24 (rt21)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg0, arg1, arg2])) (kw24) (rt21) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (callkw25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt4 rt6 rt14 rt21 rt26 k_2 k_4 k_5 g1 arg2 call3 mod5 m8 g10 callkw13 arg1 g17 callkw20 g22 arg0 callkw25 kw12 kw19 kw24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 him_8 hp_9 hgm_10 hlg_11 hp_12 hcall_1 hp_16 htr_17 hlg_18 hp_19 hcall_2 hp_23 hlg_24 hp_25 hcall_3 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt11 := rt7
  let rt16 := rt14
  let rt18 := rt16
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_getpass_py_fallback_getpass_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt14 rt16 rt18 rt21 rt23 rt26 k_2 k_4 k_5 g1 arg2 call3 mod5 m8 .null g10 callkw13 arg1 g17 callkw20 g22 arg0 callkw25 kw12 kw19 kw24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_8 fr)) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec)))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, b_47_thm⟩⟩⟩⟩⟩⟩⟩

def shard100_bridge_count : Nat := 48
def shard100_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard100_bridge_thm : shard100_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-100"
    pyFile := "Lib/ctypes/macholib/dyld.py"
    pyFns := ["libBridgesExt_shard_100"]
    statement := "ConcreteBridgeExt2 bridges for 48 real Lib functions (29 ok, 19 err; 24 pure, 24 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt100.lean"
    status := .proven
    prop := ``shard100_bridge_spec
    thm := some ``shard100_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt100
