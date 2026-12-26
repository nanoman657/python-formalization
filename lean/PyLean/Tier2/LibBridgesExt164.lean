import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22an
import PyLean.Bytecode.Wave22ao
import PyLean.Bytecode.Wave22ap

/-!
PyLean.Tier2.LibBridgesExt164 — Auto-generated ConcreteBridgeExt2 Shards (Shard 164, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt164

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_spawn_posix_py_Popen___init___L30_code)) →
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
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_popen_spawn_posix_py_Popen___init___L30_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt12 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (arg0 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_AuthenticationString___reduce___L354_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "context" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "get_spawning_popen" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ((call5 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt6) f "AuthenticationString" (g7)) →
    (ConcreteGlobalRead (rt6) f "bytes" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.ref ({ rt12 with heap := (rt12).heap.push (.tuple ([call11] : List Val).toArray) }).heap.size) { { { rt12 with heap := (rt12).heap.push (.tuple ([call11] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.tuple ([call11] : List Val).toArray) }).heap.push (.tuple ([g7, .ref (rt12).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt12 with heap := (rt12).heap.push (.tuple ([call11] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.tuple ([call11] : List Val).toArray) }).heap.push (.tuple ([g7, .ref (rt12).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt2 rt4 rt6 rt12 k_1 mod1 impv3 call5 g7 g9 arg0 call11 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hcall_0 hp_8 hp_9 hlg_10 hlg_11 hcall_1 hp_15
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_AuthenticationString___reduce___L354_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 k_1 mod1 impv3 call5 g7 g9 arg0 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt22 : Rt) (rt23 : Rt) (rt29 : Rt) (rt30 : Rt) (rt35 : Rt) (rt36 : Rt) (rt37 : Rt) (rt38 : Rt) (rt42 : Rt) (rt43 : Rt) (rt47 : Rt) (rt49 : Rt) (rt52 : Rt) (rt59 : Rt) (k_4 : Val) (arg1 : Val) (g1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (res11 : Val) (arg0 : Val) (g14 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (g31 : Val) (a34 : Val) (arg2 : Val) (g39 : Val) (arg4 : Val) (call41 : Val) (arg5 : Val) (mp46 : Val) (arg3 : Val) (arg6 : Val) (g53 : Val) (m56 : Val) (call58 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess___init___L80_code k_4)) →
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
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "next" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_process_counter" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_current_process" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "_identity" (a10)) →
    (ConcreteBinOp2 ({ rt6 with heap := (rt6).heap.push (.tuple ([call5] : List Val).toArray) }) 0 (a10) (.ref (rt6).heap.size) (res11)) →
    (ConcreteAttrWrite ({ rt6 with heap := (rt6).heap.push (.tuple ([call5] : List Val).toArray) }) (rt13) (arg0) "_identity" (res11)) →
    (ConcreteGlobalRead (rt13) f "_current_process" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "_config" (a17)) →
    (ConcreteMethodRead (rt13) (a17) "copy" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt13) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_config" (call21)) →
    (ConcreteGlobalRead (rt23) f "os" (g24)) →
    (ConcreteAttrRead2 (rt23) (g24) "getpid" (a27)) →
    (ConcreteExtCall2 ext (a27) ((withSelf (.null) [])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "_parent_pid" (call28)) →
    (ConcreteGlobalRead (rt30) f "_current_process" (g31)) →
    (ConcreteAttrRead2 (rt30) (g31) "name" (a34)) →
    (ConcreteAttrWrite (rt30) (rt35) (arg0) "_parent_name" (a34)) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "_popen" (.none)) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "_closed" (.bool false)) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "_target" (arg2)) →
    (ConcreteGlobalRead (rt38) f "tuple" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [arg4])) ([]) (rt38) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteAttrWrite (rt42) (rt43) (arg0) "_args" (call41)) →
    (ConcreteTruthy (rt43) (arg5) false) →
    (mkDict (rt43) = .ok mp46 rt47) →
    (ConcreteAttrWrite (rt47) (rt49) (arg0) "_kwargs" (mp46)) →
    (ConcreteTruthy (rt49) (arg3) true) →
    (ConcreteAttrWrite (rt49) (rt52) (arg0) "_name" (arg3)) →
    ((arg6 : Val) = Val.none) →
    (ConcreteGlobalRead (rt52) f "_dangling" (g53)) →
    (ConcreteMethodRead (rt52) (g53) "add" (m56)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [arg0])) ([]) (rt52) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 65) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt6 rt13 rt22 rt23 rt29 rt30 rt35 rt36 rt37 rt38 rt42 rt43 rt47 rt49 rt52 rt59 k_4 arg1 g1 g3 call5 g7 a10 res11 arg0 g14 a17 m19 call21 g24 a27 call28 g31 a34 arg2 g39 arg4 call41 arg5 mp46 arg3 arg6 g53 m56 call58 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hlg_9 hcall_0 hp_13 hp_14 hlg_15 hga_16 hbo_17 hsa_18 hlg_19 hga_20 hgm_21 hcall_1 hp_25 hsa_26 hlg_27 hga_28 hcall_2 hp_32 hsa_33 hlg_34 hga_35 hsa_36 hsa_37 hsa_38 hsa_39 hlg_40 hcall_3 hp_44 hsa_45 htr_46 hp_47 hsa_49 htr_50 hsa_51 hp_52 hlg_53 hgm_54 hcall_4 hp_58
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([call5] : List Val).toArray) }
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt25 := rt23
  let rt26 := rt25
  let rt32 := rt30
  let rt33 := rt32
  let rt40 := rt38
  let rt45 := rt43
  let rt48 := rt47
  let rt51 := rt49
  let rt54 := rt52
  let rt55 := rt54
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess___init___L80_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt26 rt29 rt30 rt32 rt33 rt35 rt36 rt37 rt38 rt40 rt42 rt43 rt45 rt47 rt48 rt49 rt51 rt52 rt54 rt55 rt59 k_4 arg1 g1 g3 call5 g7 a10 res11 arg0 g14 a17 m19 .null call21 g24 a27 call28 g31 a34 arg2 g39 arg4 call41 arg5 mp46 arg3 arg6 g53 m56 .null call58
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_44 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) hp_47 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_50) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_51) hp_52 (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_54) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_58

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt23 : Rt) (rt28 : Rt) (rt37 : Rt) (arg0 : Val) (g1 : Val) (g3 : Val) (call5 : Val) (a8 : Val) (a10 : Val) (res11 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (res20 : Val) (call22 : Val) (m25 : Val) (call27 : Val) (a30 : Val) (m34 : Val) (call36 : Val) (res38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess___repr___L266_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_current_process" (g1)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (g1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (call5) "__name__" (a8)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_name" (a10)) →
    (ConcreteBinOp2 (rt6) 6 (.str "name=%r") (a10) (res11)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.list ([a8, res11] : List Val).toArray) }) (arg0) "_popen" (a14)) →
    ((a14 : Val) = Val.none) →
    (ConcreteMethodRead ({ rt6 with heap := (rt6).heap.push (.list ([a8, res11] : List Val).toArray) }) (.ref (rt6).heap.size) "append" (m16)) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.list ([a8, res11] : List Val).toArray) }) (arg0) "_parent_pid" (a19)) →
    (ConcreteBinOp2 ({ rt6 with heap := (rt6).heap.push (.list ([a8, res11] : List Val).toArray) }) 6 (.str "parent=%s") (a19) (res20)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [res20])) ([]) ({ rt6 with heap := (rt6).heap.push (.list ([a8, res11] : List Val).toArray) }) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (.ref (rt6).heap.size) "append" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [.str "started"])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead2 (rt28) (arg0) "daemon" (a30)) →
    (ConcreteTruthy (rt28) (a30) false) →
    (ConcreteMethodRead (rt28) (.str " ") "join" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [.ref (rt6).heap.size])) ([]) (rt28) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteBinOp2 (rt37) 6 (.str "<%s>") (call36) (res38)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (res38) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt6 rt23 rt28 rt37 arg0 g1 g3 call5 a8 a10 res11 a14 m16 a19 res20 call22 m25 call27 a30 m34 call36 res38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hga_10 hga_11 hbo_12 hp_13 hga_14 hp_15 hgm_16 hga_17 hbo_18 hcall_1 hp_22 hgm_23 hcall_2 hp_27 hga_28 htr_29 hgm_30 hcall_3 hp_34 hbo_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := { rt12 with heap := (rt12).heap.push (.list ([a8, res11] : List Val).toArray) }
  let rt15 := rt13
  let rt18 := rt15
  let rt21 := rt18
  let rt24 := rt23
  let rt29 := rt28
  let rt32 := rt29
  let rt33 := rt32
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess___repr___L266_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 rt18 rt21 rt23 rt24 rt28 rt29 rt32 rt33 rt37 rt39 arg0 g1 g3 call5 a8 a10 res11 a14 m16 .null a19 res20 call22 m25 .null call27 a30 m34 .null call36 res38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (rt16 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess__after_fork_L343_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "util" (rt2) (rt4) (impv3)) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (impv3) "_finalizer_registry" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "clear" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteMethodRead (rt11) (impv3) "_run_after_forkers" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt2 rt4 rt11 rt16 k_1 mod1 impv3 a6 m8 call10 m13 call15 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess__after_fork_L343_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt12 rt16 k_1 mod1 impv3 a6 m8 .null call10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt14 : Rt) (rt15 : Rt) (rt19 : Rt) (rt20 : Rt) (rt25 : Rt) (rt28 : Rt) (rt36 : Rt) (rt37 : Rt) (rt48 : Rt) (rt53 : Rt) (rt58 : Rt) (rt64 : Rt) (rt71 : Rt) (rt76 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (impv5 : Val) (arg0 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g16 : Val) (call18 : Val) (m22 : Val) (call24 : Val) (g26 : Val) (g29 : Val) (a32 : Val) (a34 : Val) (arg1 : Val) (call35 : Val) (g38 : Val) (a41 : Val) (m45 : Val) (call47 : Val) (m50 : Val) (call52 : Val) (m55 : Val) (call57 : Val) (g59 : Val) (a62 : Val) (call63 : Val) (m66 : Val) (res68 : Val) (call70 : Val) (m73 : Val) (call75 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess__bootstrap_L297_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "util" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteExtIsLazyImport ext (mod1) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod1) "context" (rt4) (rt6) (impv5)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "_start_method" (a8)) →
    ((a8 : Val) = Val.none) →
    (ConcreteGlobalRead (rt6) f "itertools" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "count" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [Val.int 1])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ((dictSetStr f.globals "_process_counter" (call13) : RM Unit) (rt14) = .ok () rt15) →
    (ConcreteGlobalRead (rt15) f "set" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ((dictSetStr f.globals "_children" (call18) : RM Unit) (rt19) = .ok () rt20) →
    (ConcreteMethodRead (rt20) (impv3) "_close_stdin" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteGlobalRead (rt25) f "_current_process" (g26)) →
    (4 < f.fast.size) →
    ((dictSetStr f.globals "_current_process" (arg0) : RM Unit) (rt25) = .ok () rt28) →
    (ConcreteGlobalRead (rt28) f "_ParentProcess" (g29)) →
    (ConcreteAttrRead2 (rt28) (arg0) "_parent_name" (a32)) →
    (ConcreteAttrRead2 (rt28) (arg0) "_parent_pid" (a34)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [a32, a34, arg1])) ([]) (rt28) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ((dictSetStr f.globals "_parent_process" (call35) : RM Unit) (rt36) = .ok () rt37) →
    (ConcreteGlobalRead (rt37) f "threading" (g38)) →
    (ConcreteAttrRead2 (rt37) (g38) "_HAVE_THREAD_NATIVE_ID" (a41)) →
    (ConcreteTruthy (rt37) (a41) false) →
    (ConcreteMethodRead (rt37) (arg0) "_after_fork" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [])) ([]) (rt37) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (((g26 : Val) == Val.null) = false) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt48) (impv3) "info" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [.str "child process calling self.run()"])) ([]) (rt48) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteMethodRead (rt53) (arg0) "run" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [])) ([]) (rt53) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt58) f "threading" (g59)) →
    (ConcreteAttrRead2 (rt58) (g59) "_shutdown" (a62)) →
    (ConcreteExtCall2 ext (a62) ((withSelf (.null) [])) ([]) (rt58) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteMethodRead (rt64) (impv3) "info" (m66)) →
    (ConcreteBinOp2 (rt64) 6 (.str "process exiting with exitcode %d") (Val.int 0) (res68)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [res68])) ([]) (rt64) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteMethodRead (rt71) (impv3) "_flush_std_streams" (m73)) →
    (ConcreteExtCall2 ext (m73) ((withSelf (.null) [])) ([]) (rt71) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 78) f none rt = .ok (Val.int 0) { rt76 with pyRecursionRemaining := (rt76).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt4 rt6 rt14 rt15 rt19 rt20 rt25 rt28 rt36 rt37 rt48 rt53 rt58 rt64 rt71 rt76 k_1 mod1 impv3 impv5 arg0 a8 g9 a12 call13 g16 call18 m22 call24 g26 g29 a32 a34 arg1 call35 g38 a41 m45 call47 m50 call52 m55 call57 g59 a62 call63 m66 res68 call70 m73 call75 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hlz_6 hif_7 hp_8 hga_9 hp_10 hlg_11 hga_12 hcall_0 hp_16 hp_17 hlg_18 hcall_1 hp_22 hp_23 hgm_24 hcall_2 hp_28 hlg_29 hp_30 hp_31 hlg_32 hga_33 hga_34 hcall_3 hp_38 hp_39 hlg_40 hga_41 htr_42 hgm_43 hcall_4 hp_47 hp_48 hp_49 hgm_50 hcall_5 hp_54 hgm_55 hcall_6 hp_59 hp_60 hlg_61 hga_62 hcall_7 hp_66 hgm_67 hbo_68 hcall_8 hp_72 hgm_73 hcall_9 hp_77
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt17 := rt15
  let rt21 := rt20
  let rt27 := rt25
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  let rt39 := rt37
  let rt40 := rt39
  let rt43 := rt40
  let rt44 := rt43
  let rt49 := rt48
  let rt54 := rt53
  let rt60 := rt58
  let rt61 := rt60
  let rt65 := rt64
  let rt69 := rt65
  let rt72 := rt71
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess__bootstrap_L297_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt19 rt20 rt21 rt25 rt27 rt28 rt30 rt31 rt33 rt36 rt37 rt39 rt40 rt43 rt44 rt48 rt49 rt53 rt54 rt58 rt60 rt61 rt64 rt65 rt69 rt71 rt72 rt76 k_1 mod1 impv3 impv5 arg0 a8 g9 a12 call13 g16 call18 m22 .null call24 g26 g29 a32 a34 arg1 call35 g38 a41 m45 .null call47 m50 .null call52 m55 .null call57 g59 a62 call63 m66 .null res68 call70 m73 .null call75
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (concreteOMExt2_isLazyImport_of_ext P ext hlz_6) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_42) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 hp_48 hp_49 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_54 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_59 hp_60 (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_66 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_67) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_68) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_72 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_77

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt24 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (a17 : Val) (a19 : Val) (m21 : Val) (arg1 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess_join_L149_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_parent_pid" (a7)) →
    (ConcreteGlobalRead (rt5) f "os" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "getpid" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 88 (a7) (call12) (.bool true)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_popen" (a17)) →
    ((a17 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt13) (arg0) "_popen" (a19)) →
    (ConcreteMethodRead (rt13) (a19) "wait" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt13) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call23 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt5 rt13 rt24 arg0 m2 call4 a7 g8 a11 call12 a17 a19 m21 arg1 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hlg_8 hga_9 hcall_1 hp_13 hcm_14 hga_15 hp_16 hga_17 hgm_18 hcall_2 hp_22 hp_23 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess_join_L149_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt13 rt14 rt16 rt18 rt20 rt24 arg0 m2 .null call4 a7 g8 a11 call12 a17 a19 m21 .null arg1 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 hp_24

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (rt26 : Rt) (rt32 : Rt) (rt37 : Rt) (rt38 : Rt) (rt43 : Rt) (rt44 : Rt) (rt45 : Rt) (rt46 : Rt) (rt53 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (g18 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (g29 : Val) (call31 : Val) (m34 : Val) (call36 : Val) (a40 : Val) (a42 : Val) (g47 : Val) (m50 : Val) (call52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess_start_L110_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_popen" (a7)) →
    ((a7 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt5) (arg0) "_parent_pid" (a9)) →
    (ConcreteGlobalRead (rt5) f "os" (g10)) →
    (ConcreteAttrRead2 (rt5) (g10) "getpid" (a13)) →
    (ConcreteExtCall2 ext (a13) ((withSelf (.null) [])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 88 (a9) (call14) (.bool true)) →
    (ConcreteGlobalRead (rt15) f "_current_process" (g18)) →
    (ConcreteAttrRead2 (rt15) (g18) "_config" (a21)) →
    (ConcreteMethodRead (rt15) (a21) "get" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.str "daemon"])) ([]) (rt15) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteGlobalRead (rt26) f "_cleanup" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [])) ([]) (rt26) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteMethodRead (rt32) (arg0) "_Popen" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [arg0])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "_popen" (call36)) →
    (ConcreteAttrRead2 (rt38) (arg0) "_popen" (a40)) →
    (ConcreteAttrRead2 (rt38) (a40) "sentinel" (a42)) →
    (ConcreteAttrWrite (rt38) (rt43) (arg0) "_sentinel" (a42)) →
    (ConcreteExtDelAttr ext (arg0) "_target" (rt43) (rt44)) →
    (ConcreteExtDelAttr ext (arg0) "_args" (rt44) (rt45)) →
    (ConcreteExtDelAttr ext (arg0) "_kwargs" (rt45) (rt46)) →
    (ConcreteGlobalRead (rt46) f "_children" (g47)) →
    (ConcreteMethodRead (rt46) (g47) "add" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [arg0])) ([]) (rt46) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt5 rt15 rt26 rt32 rt37 rt38 rt43 rt44 rt45 rt46 rt53 arg0 m2 call4 a7 a9 g10 a13 call14 g18 a21 m23 call25 g29 call31 m34 call36 a40 a42 g47 m50 call52 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hp_7 hga_8 hlg_9 hga_10 hcall_1 hp_14 hcm_15 hlg_16 hga_17 hgm_18 hcall_2 hp_22 htr_23 hlg_24 hcall_3 hp_28 hgm_29 hcall_4 hp_33 hsa_34 hga_35 hga_36 hsa_37 hda_38 hda_39 hda_40 hlg_41 hgm_42 hcall_5 hp_46
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  let rt12 := rt11
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt22 := rt20
  let rt28 := rt26
  let rt30 := rt28
  let rt33 := rt32
  let rt39 := rt38
  let rt41 := rt39
  let rt48 := rt46
  let rt49 := rt48
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py_BaseProcess_start_L110_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt11 rt12 rt15 rt16 rt19 rt20 rt22 rt26 rt28 rt30 rt32 rt33 rt37 rt38 rt39 rt41 rt43 rt44 rt45 rt46 rt48 rt49 rt53 arg0 m2 .null call4 a7 a9 g10 a13 call14 g18 a21 m23 .null call25 g29 call31 m34 .null call36 a40 a42 g47 m50 .null call52
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_38) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_39) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py__MainProcess___init___L403_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_identity" (k_4) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_process_py__MainProcess___init___L403_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_JoinableQueue___setstate___L324_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Queue" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_JoinableQueue___setstate___L324_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue___init___L35_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 k_1 k_2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue___init___L35_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt22 : Rt) (rt26 : Rt) (rt28 : Rt) (rt32 : Rt) (rt34 : Rt) (rt36 : Rt) (g1 : Val) (call3 : Val) (arg1 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (arg0 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (a18 : Val) (call21 : Val) (call25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (arg4 : Val) (call33 : Val) (arg5 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue__feed_L230_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "debug" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "starting thread to feed data to pipe"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (arg1) "acquire" (a6)) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg1) "release" (a8)) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg1) "wait" (a10)) →
    (11 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "popleft" (a12)) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_sentinel" (g13)) →
    (13 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "sys" (g15)) →
    (ConcreteAttrRead2 (rt4) (g15) "platform" (a18)) →
    (ConcreteCompare 119 (a18) (.str "win32") (.bool false)) →
    (14 < f.fast.size) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt4) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (arg0) true) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (16 < f.fast.size) →
    (((((if pyIs (rt28) (call27) (g13) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteGlobalRead (rt28) f "debug" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [.str "feeder thread got sentinel -- exiting"])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg4) ((withSelf (.null) [])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg5) ((withSelf (.null) [])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 65) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 rt22 rt26 rt28 rt32 rt34 rt36 g1 call3 arg1 a6 a8 a10 arg0 a12 g13 g15 a18 call21 call25 call27 g29 call31 arg4 call33 arg5 call35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hga_9 hp_10 hga_11 hp_12 hga_13 hp_14 hga_15 hp_16 hlg_17 hp_18 hlg_19 hga_20 hcm_21 hp_22 hcall_1 hp_26 htr_27 hcall_2 hp_31 hcall_3 hp_35 hp_36 hp_37 hlg_38 hcall_4 hp_42 hcall_5 hp_46 hcall_6 hp_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt24 := rt22
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue__feed_L230_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 g1 call3 arg1 a6 a8 a10 arg0 a12 g13 g15 a18 call21 call25 call27 g29 call31 arg4 call33 arg5 call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) hp_22 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 hp_36 hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (m15 : Val) (call17 : Val) (m20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue__terminate_broken_L159_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_reader" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "close" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "sys" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "platform" (a11)) →
    (ConcreteCompare 88 (a11) (.str "win32") (.bool false)) →
    (ConcreteMethodRead (rt7) (arg0) "close" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (arg0) "join_thread" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt7 rt18 rt23 arg0 a2 m4 call6 g8 a11 m15 call17 m20 call22 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hlg_7 hga_8 hcm_9 hgm_10 hcall_1 hp_14 hgm_15 hcall_2 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue__terminate_broken_L159_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt14 rt18 rt19 rt23 arg0 a2 m4 .null call6 g8 a11 m15 .null call17 m20 .null call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt14 : Rt) (rt16 : Rt) (rt21 : Rt) (rt23 : Rt) (rt30 : Rt) (rt37 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (arg2 : Val) (a8 : Val) (sm9 : Val) (sself10 : Val) (sm12 : Val) (sself13 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (call22 : Val) (a25 : Val) (m27 : Val) (call29 : Val) (g31 : Val) (m34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue_get_L96_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    ((arg2 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_rlock" (a8)) →
    (ConcreteExtLookupSpecial ext (a8) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (some (sm9, sself10))) →
    (ConcreteExtLookupSpecial ext (a8) (specialName 0) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (arg0) "_recv_bytes" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [.none, .none, .none])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrRead2 (rt23) (arg0) "_sem" (a25)) →
    (ConcreteMethodRead (rt23) (a25) "release" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "_ForkingPickler" (g31)) →
    (ConcreteMethodRead (rt30) (g31) "loads" (m34)) →
    (((call20 : Val) == Val.null) = false) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [call20])) ([]) (rt30) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt11 rt14 rt16 rt21 rt23 rt30 rt37 arg0 a2 arg1 arg2 a8 sm9 sself10 sm12 sself13 call15 m18 call20 call22 a25 m27 call29 g31 m34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 htr_5 hp_6 hga_7 hls_8 hls_9 hcall_0 hp_13 hgm_14 hcall_1 hp_18 hp_19 hcall_2 hp_23 hga_24 hgm_25 hcall_3 hp_29 hlg_30 hgm_31 hp_32 hcall_4 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt17 := rt16
  let rt24 := rt23
  let rt26 := rt24
  let rt32 := rt30
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_Queue_get_L96_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt11 rt14 rt16 rt17 rt21 rt23 rt24 rt26 rt30 rt32 rt33 rt37 arg0 a2 arg1 arg2 a8 sm9 sself10 sm12 sself13 call15 m18 .null call20 call22 a25 m27 .null call29 g31 m34 .null call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) hp_32 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_SimpleQueue___init___L359_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "connection" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_queues_py_SimpleQueue___init___L359_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt26 : Rt) (rt30 : Rt) (rt40 : Rt) (rt44 : Rt) (rt54 : Rt) (rt64 : Rt) (g1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (a24 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (g31 : Val) (g33 : Val) (g35 : Val) (a38 : Val) (call39 : Val) (g41 : Val) (call43 : Val) (g45 : Val) (g47 : Val) (a50 : Val) (g51 : Val) (call53 : Val) (g55 : Val) (g57 : Val) (a60 : Val) (g61 : Val) (call63 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_AbstractReducer___init___L276_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "register" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_C" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (call7) "f" (a10)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a10])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "_reduce_method" (g13)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call11, g13])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "register" (g17)) →
    (ConcreteGlobalRead (rt16) f "type" (g19)) →
    (ConcreteGlobalRead (rt16) f "list" (g21)) →
    (ConcreteAttrRead2 (rt16) (g21) "append" (a24)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [a24])) ([]) (rt16) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "_reduce_method_descriptor" (g27)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call25, g27])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "register" (g31)) →
    (ConcreteGlobalRead (rt30) f "type" (g33)) →
    (ConcreteGlobalRead (rt30) f "int" (g35)) →
    (ConcreteAttrRead2 (rt30) (g35) "__add__" (a38)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [a38])) ([]) (rt30) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteGlobalRead (rt40) f "_reduce_method_descriptor" (g41)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [call39, g41])) ([]) (rt40) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteGlobalRead (rt44) f "register" (g45)) →
    (ConcreteGlobalRead (rt44) f "functools" (g47)) →
    (ConcreteAttrRead2 (rt44) (g47) "partial" (a50)) →
    (ConcreteGlobalRead (rt44) f "_reduce_partial" (g51)) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [a50, g51])) ([]) (rt44) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteGlobalRead (rt54) f "register" (g55)) →
    (ConcreteGlobalRead (rt54) f "socket" (g57)) →
    (ConcreteAttrRead2 (rt54) (g57) "socket" (a60)) →
    (ConcreteGlobalRead (rt54) f "_reduce_socket" (g61)) →
    (ConcreteExtCall2 ext (g55) ((withSelf (.null) [a60, g61])) ([]) (rt54) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.none) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt8 rt12 rt16 rt26 rt30 rt40 rt44 rt54 rt64 g1 g3 g5 call7 a10 call11 g13 call15 g17 g19 g21 a24 call25 g27 call29 g31 g33 g35 a38 call39 g41 call43 g45 g47 a50 g51 call53 g55 g57 a60 g61 call63 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hlg_2 hcall_0 hp_6 hga_7 hcall_1 hp_11 hlg_12 hcall_2 hp_16 hlg_17 hlg_18 hlg_19 hga_20 hcall_3 hp_24 hlg_25 hcall_4 hp_29 hlg_30 hlg_31 hlg_32 hga_33 hcall_5 hp_37 hlg_38 hcall_6 hp_42 hlg_43 hlg_44 hga_45 hlg_46 hcall_7 hp_50 hlg_51 hlg_52 hga_53 hlg_54 hcall_8 hp_58
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt9 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt37 := rt36
  let rt42 := rt40
  let rt46 := rt44
  let rt48 := rt46
  let rt49 := rt48
  let rt52 := rt49
  let rt56 := rt54
  let rt58 := rt56
  let rt59 := rt58
  let rt62 := rt59
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_AbstractReducer___init___L276_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt26 rt28 rt30 rt32 rt34 rt36 rt37 rt40 rt42 rt44 rt46 rt48 rt49 rt52 rt54 rt56 rt58 rt59 rt62 rt64 g1 g3 g5 call7 a10 call11 g13 call15 g17 g19 g21 a24 call25 g27 call29 g31 g33 g35 a38 call39 g41 call43 g45 g47 a50 g51 call53 g55 g57 a60 g61 call63
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_50 (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_58

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (call8 : Val) (g10 : Val) (a13 : Val) (a15 : Val) (a17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py__reduce_socket_L242_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DupFd" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileno" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "_rebuild_socket" (g10)) →
    (ConcreteAttrRead2 (rt9) (arg0) "family" (a13)) →
    (ConcreteAttrRead2 (rt9) (arg0) "type" (a15)) →
    (ConcreteAttrRead2 (rt9) (arg0) "proto" (a17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.ref ({ rt9 with heap := (rt9).heap.push (.tuple ([call8, a13, a15, a17] : List Val).toArray) }).heap.size) { { { rt9 with heap := (rt9).heap.push (.tuple ([call8, a13, a15, a17] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([call8, a13, a15, a17] : List Val).toArray) }).heap.push (.tuple ([g10, .ref (rt9).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt9 with heap := (rt9).heap.push (.tuple ([call8, a13, a15, a17] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([call8, a13, a15, a17] : List Val).toArray) }).heap.push (.tuple ([g10, .ref (rt9).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 rt9 g1 arg0 m4 call6 call8 g10 a13 a15 a17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hlg_12 hga_13 hga_14 hga_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py__reduce_socket_L242_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt12 rt14 rt16 g1 arg0 m4 .null call6 call8 g10 a13 a15 a17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_recvfds_L150_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "array" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_recvfds_L150_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt19 : Rt) (rt22 : Rt) (rt25 : Rt) (rt27 : Rt) (rt31 : Rt) (rt33 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (a13 : Val) (g14 : Val) (a17 : Val) (call18 : Val) (sm20 : Val) (sself21 : Val) (sm23 : Val) (sself24 : Val) (call26 : Val) (g28 : Val) (arg1 : Val) (call30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_send_handle_L181_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fromfd" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileno" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "socket" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "AF_UNIX" (a13)) →
    (ConcreteGlobalRead (rt9) f "socket" (g14)) →
    (ConcreteAttrRead2 (rt9) (g14) "SOCK_STREAM" (a17)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call8, a13, a17])) ([]) (rt9) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call18) (specialName 1) (rt19) (rt22) (some (sm20, sself21))) →
    (ConcreteExtLookupSpecial ext (call18) (specialName 0) (rt22) (rt25) (some (sm23, sself24))) →
    (ConcreteExtCall2 ext (sm23) ((withSelf (sself24) [])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "sendfds" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call26, .ref (rt27).heap.size])) ([]) ({ rt27 with heap := (rt27).heap.push (.list ([arg1] : List Val).toArray) }) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm20) ((withSelf (sself21) [.none, .none, .none])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt9 rt19 rt22 rt25 rt27 rt31 rt33 g1 a4 arg0 m6 call8 g10 a13 g14 a17 call18 sm20 sself21 sm23 sself24 call26 g28 arg1 call30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hlg_9 hga_10 hlg_11 hga_12 hcall_1 hp_16 hls_17 hls_18 hcall_2 hp_22 hp_23 hlg_24 hcall_3 hp_28 hcall_4 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_send_handle_L181_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt15 rt16 rt19 rt22 rt25 rt27 rt29 rt31 rt33 g1 a4 arg0 m6 .null call8 g10 a13 g14 a17 call18 sm20 sself21 sm23 sself24 call26 g28 arg1 call30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt16 : Rt) (rt29 : Rt) (rt34 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (res13 : Val) (call15 : Val) (arg0 : Val) (m18 : Val) (g20 : Val) (a23 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_sendfds_L142_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "array" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "array" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "i", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "bytes" (g7)) →
    (ConcreteGlobalRead (rt6) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call5])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 6 (call11) (.int (256)) (res13)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [.ref (rt12).heap.size])) ([]) ({ rt12 with heap := (rt12).heap.push (.list ([res13] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt16) (arg0) "sendmsg" (m18)) →
    (ConcreteGlobalRead ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }) f "socket" (g20)) →
    (ConcreteAttrRead2 ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }) (g20) "SOL_SOCKET" (a23)) →
    (ConcreteGlobalRead ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }) f "socket" (g24)) →
    (ConcreteAttrRead2 ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }) (g24) "SCM_RIGHTS" (a27)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.ref (rt16).heap.size, .ref ({ { rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }).heap.push (.tuple ([a23, a27, call5] : List Val).toArray) }).heap.size])) ([]) ({ { { rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }).heap.push (.tuple ([a23, a27, call5] : List Val).toArray) } with heap := ({ { rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }).heap.push (.tuple ([a23, a27, call5] : List Val).toArray) }).heap.push (.list ([.ref ({ rt16 with heap := (rt16).heap.push (.list ([call15] : List Val).toArray) }).heap.size] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "recv" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [Val.int 1])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteCompare 119 (call33) (.bytes [65]) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt6 rt12 rt16 rt29 rt34 g1 a4 arg1 call5 g7 g9 call11 res13 call15 arg0 m18 g20 a23 g24 a27 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hlg_9 hlg_10 hcall_1 hp_14 hbo_15 hcall_2 hp_19 hp_20 hgm_21 hlg_22 hga_23 hlg_24 hga_25 hcall_3 hp_29 hgm_30 hcall_4 hp_34 hcm_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt17 := rt16
  let rt21 := { rt17 with heap := (rt17).heap.push (.list ([call15] : List Val).toArray) }
  let rt22 := rt21
  let rt25 := rt22
  let rt26 := rt25
  let rt30 := rt29
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_reduction_py_sendfds_L142_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt21 rt22 rt25 rt26 rt29 rt30 rt34 rt35 g1 a4 arg1 call5 g7 g9 call11 res13 call15 arg0 m18 .null g20 a23 g24 a27 call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_resource_sharer_py__ResourceSharer_get_connection_L82_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "connection" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_resource_sharer_py__ResourceSharer_get_connection_L82_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (k_1 : Val) (k_2 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (a6 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (a16 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_resource_sharer_py__ResourceSharer_stop_L90_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "connection" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "Client" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_lock" (a6)) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 1) (rt4) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "_address" (a16)) →
    ((a16 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt2 rt4 rt9 rt12 rt14 rt18 k_1 k_2 mod1 impv3 arg0 a6 sm7 sself8 sm10 sself11 call13 a16 call17 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hga_5 hls_6 hls_7 hcall_0 hp_11 hga_12 hp_13 hcall_1 hp_17
  let rt5 := rt4
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22an.w22an_Lib_multiprocessing_resource_sharer_py__ResourceSharer_stop_L90_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt12 rt14 rt15 rt18 k_1 k_2 mod1 impv3 arg0 a6 sm7 sself8 sm10 sself11 call13 a16 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt18 : Rt) (rt21 : Rt) (rt23 : Rt) (rt28 : Rt) (rt30 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (sm16 : Val) (sself17 : Val) (sm19 : Val) (sself20 : Val) (call22 : Val) (m25 : Val) (call27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_sharer_py__ResourceSharer__serve_L133_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "signal" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, .str "pthread_sigmask"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead2 (rt6) (arg0) "_listener" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "accept" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call14) (specialName 1) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtLookupSpecial ext (call14) (specialName 0) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt23) (call22) "recv" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call27 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [.none, .none, .none])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt6 rt15 rt18 rt21 rt23 rt28 rt30 g1 g3 call5 arg0 a10 m12 call14 sm16 sself17 sm19 sself20 call22 m25 call27 call29 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hga_8 hgm_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25 hp_26 hp_27 hcall_4 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_sharer_py__ResourceSharer__serve_L133_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt18 rt21 rt23 rt24 rt28 rt30 g1 g3 call5 arg0 a10 m12 .null call14 sm16 sself17 sm19 sself20 call22 m25 .null call27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 hp_26 hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt26 : Rt) (rt28 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (arg1 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__ensure_running_and_write_L289_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_lock" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "_recursion_count" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 148 (call16) (Val.int 1) (.bool true)) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt17) (arg0) "_reentrant_messages" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "append" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg1])) ([]) (rt17) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (call25) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt8 rt10 rt17 rt26 rt28 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m14 call16 arg1 a21 m23 call25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hgm_10 hcall_1 hp_14 hcm_15 hp_16 hga_17 hgm_18 hcall_2 hp_22 hcall_3 hp_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt13 := rt11
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__ensure_running_and_write_L289_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt13 rt17 rt18 rt20 rt22 rt26 rt28 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m14 .null call16 arg1 a21 m23 .null call25 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (rt21 : Rt) (rt28 : Rt) (k_11 : Val) (k_15 : Val) (arg0 : Val) (a2 : Val) (arg2 : Val) (arg1 : Val) (fmt7 : Val) (fmt9 : Val) (arg3 : Val) (fmt11 : Val) (m14 : Val) (call16 : Val) (g18 : Val) (call20 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__send_L345_code k_11 k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_use_simple_format" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (.str "\n") false) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (fmt7)) →
    (∀ sv, (arg2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg2) (.null) (rt8) (rt10) (fmt9)) →
    (∀ sv, (arg3 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg3) (.null) (rt10) (rt12) (fmt11)) →
    (ConcreteMethodRead (rt12) (.str (String.join (([fmt7, Val.str ":", fmt9, Val.str ":", fmt11, Val.str "\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) "encode" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "ascii"])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "len" (g18)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [call16])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteCompare 148 (call20) (.int (512)) (.bool false)) →
    (ConcreteMethodRead (rt21) (arg0) "_ensure_running_and_write" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call16])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt8 rt10 rt12 rt17 rt21 rt28 k_11 k_15 arg0 a2 arg2 arg1 fmt7 fmt9 arg3 fmt11 m14 call16 g18 call20 m25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hct_6 hp_7 hfm_8 hp_9 hfm_10 hp_11 hfm_12 hgm_13 hcall_0 hp_17 hp_18 hlg_19 hcall_1 hp_23 hcm_24 hgm_25 hcall_2 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt13 := rt12
  let rt19 := rt17
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__send_L345_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt19 rt21 rt22 rt24 rt28 k_11 k_15 arg0 a2 arg2 arg1 fmt7 fmt9 arg3 fmt11 m14 .null call16 g18 call20 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) hp_9 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) hp_11 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__stop_locked_L144_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_recursion_count" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteCompare 148 (call6) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_fd" (a11)) →
    ((a11 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 a11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hcm_7 hga_8 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__stop_locked_L144_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 arg0 a2 m4 .null call6 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (arg1 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__write_L341_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "write" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteCompare 88 (call7) (call11) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt8 rt12 g1 a4 arg0 a6 arg1 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hcm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_ResourceTracker__write_L341_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt12 rt13 g1 a4 arg0 a6 arg1 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py__decode_message_L397_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "startswith" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 k_11 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py__decode_message_L397_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_main_L421_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_resource_tracker_py_main_L421_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___getitem___L434_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 188 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___getitem___L434_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt10 : Rt) (rt11 : Rt) (rt25 : Rt) (rt27 : Rt) (rt28 : Rt) (k_1 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (arg9 : Val) (arg2 : Val) (arg1 : Val) (g2 : Val) (call4 : Val) (arg0 : Val) (g7 : Val) (call9 : Val) (g12 : Val) (g14 : Val) (a17 : Val) (a19 : Val) (a21 : Val) (a23 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___init___L308_code k_1 k_4 k_5 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg9)) } = rt1) →
    (9 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead (rt1) f "SharedMemory" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg2])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "shm" (call4)) →
    (ConcreteGlobalRead (rt6) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_list_len" (call9)) →
    (ConcreteGlobalRead (rt11) f "list" (g12)) →
    (ConcreteGlobalRead (rt11) f "struct" (g14)) →
    (ConcreteAttrRead2 (rt11) (g14) "unpack_from" (a17)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_format_size_metainfo" (a19)) →
    (ConcreteAttrRead2 (rt11) (arg0) "shm" (a21)) →
    (ConcreteAttrRead2 (rt11) (a21) "buf" (a23)) →
    (ConcreteExtCall2 ext (a17) ((withSelf (.null) [a19, a23, Val.int 8])) ([]) (rt11) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "_allocated_offsets" (call26)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt1 rt5 rt6 rt10 rt11 rt25 rt27 rt28 k_1 k_4 k_5 k_6 k_7 arg9 arg2 arg1 g2 call4 arg0 g7 call9 g12 g14 a17 a19 a21 a23 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hcall_0 hp_12 hsa_13 hlg_14 hcall_1 hp_18 hsa_19 hlg_20 hlg_21 hga_22 hga_23 hga_24 hga_25 hcall_2 hp_29 hcall_3 hp_33 hsa_34
  let rt3 := rt1
  let rt8 := rt6
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___init___L308_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt10 rt11 rt13 rt15 rt16 rt18 rt20 rt22 rt25 rt27 rt28 k_1 k_4 k_5 k_6 k_7 arg9 arg2 arg1 g2 call4 arg0 g7 call9 g12 g14 a17 a19 a21 a23 call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt23 : Rt) (rt31 : Rt) (rt38 : Rt) (rt48 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (res5 : Val) (a8 : Val) (res9 : Val) (m12 : Val) (call14 : Val) (g16 : Val) (arg2 : Val) (g18 : Val) (g20 : Val) (call22 : Val) (a27 : Val) (g28 : Val) (call30 : Val) (res32 : Val) (m35 : Val) (call37 : Val) (g39 : Val) (a42 : Val) (a44 : Val) (a46 : Val) (call47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___setitem___L451_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool true)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_allocated_offsets" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (arg1) (res5)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset_data_start" (a8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a8) (res5) (res9)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_packing_format" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "isinstance" (g16)) →
    (ConcreteGlobalRead (rt15) f "str" (g18)) →
    (ConcreteGlobalRead (rt15) f "bytes" (g20)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg2, .ref (rt15).heap.size])) ([]) ({ rt15 with heap := (rt15).heap.push (.tuple ([g18, g20] : List Val).toArray) }) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteAttrRead2 (rt23) (arg0) "_types_mapping" (a27)) →
    (ConcreteGlobalRead (rt23) f "type" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [arg2])) ([]) (rt23) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteBinOp2 (rt31) 26 (a27) (call30) (res32)) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt31) (arg0) "_set_packing_format_and_transform" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [arg1, res32, arg2])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteGlobalRead (rt38) f "struct" (g39)) →
    (ConcreteAttrRead2 (rt38) (g39) "pack_into" (a42)) →
    (ConcreteAttrRead2 (rt38) (arg0) "shm" (a44)) →
    (ConcreteAttrRead2 (rt38) (a44) "buf" (a46)) →
    (ConcreteExtCall2 ext (a42) ((withSelf (.null) [res32, a46, res9, arg2])) ([]) (rt38) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt15 rt23 rt31 rt38 rt48 arg1 arg0 a4 res5 a8 res9 m12 call14 g16 arg2 g18 g20 call22 a27 g28 call30 res32 m35 call37 g39 a42 a44 a46 call47 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hp_4 hga_5 hbo_6 hp_7 hga_8 hbo_9 hp_10 hgm_11 hcall_0 hp_15 hp_16 hlg_17 hlg_18 hlg_19 hcall_1 hp_23 htr_24 hga_25 hlg_26 hcall_2 hp_30 hbo_31 hp_32 hp_33 hgm_34 hcall_3 hp_38 hlg_39 hga_40 hga_41 hga_42 hcall_4 hp_46
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt23
  let rt26 := rt25
  let rt29 := rt26
  let rt33 := rt31
  let rt34 := rt33
  let rt40 := rt38
  let rt41 := rt40
  let rt43 := rt41
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList___setitem___L451_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt15 rt17 rt19 rt21 rt23 rt25 rt26 rt29 rt31 rt33 rt34 rt38 rt40 rt41 rt43 rt45 rt48 arg1 arg0 a4 res5 a8 res9 m12 .null call14 g16 arg2 g18 g20 call22 a27 g28 call30 res32 m35 .null call37 g39 a42 a44 a46 call47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) hp_32 hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_46

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g9 : Val) (a12 : Val) (a14 : Val) (a16 : Val) (a18 : Val) (res19 : Val) (call21 : Val) (res23 : Val) (a26 : Val) (res27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__get_back_transform_L397_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a2)) →
    (ConcreteCompare 188 (arg1) (a2) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a6)) →
    (ConcreteCompare 18 (a6) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "struct" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "unpack_from" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "shm" (a14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a14) "buf" (a16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset_back_transform_codes" (a18)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a18) (arg1) (res19)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "b", a16, res19])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 26 (call21) (Val.int 0) (res23)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt22) (arg0) "_back_transforms_mapping" (a26)) →
    (ConcreteBinOp2 (rt22) 26 (a26) (res23) (res27)) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (res27) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt22 arg1 arg0 a2 a6 g9 a12 a14 a16 a18 res19 call21 res23 a26 res27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hcm_5 hlg_6 hga_7 hga_8 hga_9 hga_10 hbo_11 hcall_0 hp_15 hbo_16 hp_17 hga_18 hbo_19 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt17
  let rt24 := rt22
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__get_back_transform_L397_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt13 rt15 rt17 rt20 rt22 rt24 rt25 rt28 arg1 arg0 a2 a6 g9 a12 a14 a16 a18 res19 call21 res23 a26 res27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt26 : Rt) (rt33 : Rt) (rt40 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (a16 : Val) (a18 : Val) (a20 : Val) (res21 : Val) (res23 : Val) (call25 : Val) (res27 : Val) (m30 : Val) (call32 : Val) (m35 : Val) (g37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__get_packing_format_L381_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool true)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a4)) →
    (ConcreteCompare 188 (arg1) (a4) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a8)) →
    (ConcreteCompare 18 (a8) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "struct" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "unpack_from" (a14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "shm" (a16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a16) "buf" (a18)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset_packing_formats" (a20)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (arg1) (Val.int 8) (res21)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a20) (res21) (res23)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [.str "8s", a18, res23])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteBinOp2 (rt26) 26 (call25) (Val.int 0) (res27)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt26) (res27) "rstrip" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [.bytes [0]])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt33) (call32) "decode" (m35)) →
    (ConcreteGlobalRead (rt33) f "_encoding" (g37)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [g37])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt26 rt33 rt40 arg1 arg0 a4 a8 g11 a14 a16 a18 a20 res21 res23 call25 res27 m30 call32 m35 g37 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hp_3 hga_4 hcm_5 hga_6 hcm_7 hlg_8 hga_9 hga_10 hga_11 hga_12 hbo_13 hbo_14 hcall_0 hp_18 hbo_19 hp_20 hgm_21 hcall_1 hp_25 hp_26 hgm_27 hlg_28 hcall_2 hp_32 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt22 := rt19
  let rt24 := rt22
  let rt28 := rt26
  let rt29 := rt28
  let rt34 := rt33
  let rt38 := rt34
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__get_packing_format_L381_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt12 rt13 rt15 rt17 rt19 rt22 rt24 rt26 rt28 rt29 rt33 rt34 rt38 rt40 arg1 arg0 a4 a8 g11 a14 a16 a18 a20 res21 res23 call25 res27 m30 .null call32 m35 .null g37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32 hp_33

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt29 : Rt) (rt31 : Rt) (rt36 : Rt) (rt50 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g9 : Val) (a12 : Val) (a14 : Val) (a16 : Val) (a18 : Val) (res19 : Val) (res21 : Val) (arg2 : Val) (m24 : Val) (g26 : Val) (call28 : Val) (call30 : Val) (m33 : Val) (arg3 : Val) (call35 : Val) (g37 : Val) (a40 : Val) (a42 : Val) (a44 : Val) (a46 : Val) (res47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__set_packing_format_and_transform_L412_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a2)) →
    (ConcreteCompare 188 (arg1) (a2) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_list_len" (a6)) →
    (ConcreteCompare 18 (a6) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "struct" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "pack_into" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "shm" (a14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a14) "buf" (a16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset_packing_formats" (a18)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (arg1) (Val.int 8) (res19)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a18) (res19) (res21)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "encode" (m24)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_encoding" (g26)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [g26])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "8s", a16, res21, call28])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (arg0) "_extract_recreation_code" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [arg3])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt36) f "struct" (g37)) →
    (ConcreteAttrRead2 (rt36) (g37) "pack_into" (a40)) →
    (ConcreteAttrRead2 (rt36) (arg0) "shm" (a42)) →
    (ConcreteAttrRead2 (rt36) (a42) "buf" (a44)) →
    (ConcreteAttrRead2 (rt36) (arg0) "_offset_back_transform_codes" (a46)) →
    (ConcreteBinOp2 (rt36) 0 (a46) (arg1) (res47)) →
    (ConcreteExtCall2 ext (a40) ((withSelf (.null) [.str "b", a44, res47, call35])) ([]) (rt36) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt29 rt31 rt36 rt50 arg1 arg0 a2 a6 g9 a12 a14 a16 a18 res19 res21 arg2 m24 g26 call28 call30 m33 arg3 call35 g37 a40 a42 a44 a46 res47 call49 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hcm_5 hga_6 hcm_7 hlg_8 hga_9 hga_10 hga_11 hga_12 hbo_13 hbo_14 hgm_15 hlg_16 hcall_0 hp_20 hcall_1 hp_24 hgm_25 hcall_2 hp_29 hp_30 hlg_31 hga_32 hga_33 hga_34 hga_35 hbo_36 hcall_3 hp_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt17
  let rt22 := rt20
  let rt23 := rt22
  let rt27 := rt23
  let rt32 := rt31
  let rt38 := rt36
  let rt39 := rt38
  let rt41 := rt39
  let rt43 := rt41
  let rt45 := rt43
  let rt48 := rt45
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList__set_packing_format_and_transform_L412_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt13 rt15 rt17 rt20 rt22 rt23 rt27 rt29 rt31 rt32 rt36 rt38 rt39 rt41 rt43 rt45 rt48 rt50 arg1 arg0 a2 a6 g9 a12 a14 a16 a18 res19 res21 arg2 m24 .null g26 call28 call30 m33 .null arg3 call35 g37 a40 a42 a44 a46 res47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList_index_L534_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py_ShareableList_index_L534_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt22 : Rt) (rt28 : Rt) (g1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (res9 : Val) (res11 : Val) (g15 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (res23 : Val) (g25 : Val) (call27 : Val) (g29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py__make_filename_L40_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SHM_SAFE_NAME_LENGTH" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SHM_NAME_PREFIX" (g5)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 10 (g1) (call7) (res9)) →
    (ConcreteBinOp2 (rt8) 2 (res9) (Val.int 2) (res11)) →
    (0 < f.fast.size) →
    (ConcreteCompare 188 (res11) (Val.int 2) (.bool true)) →
    (ConcreteGlobalRead (rt8) f "_SHM_NAME_PREFIX" (g15)) →
    (ConcreteGlobalRead (rt8) f "secrets" (g17)) →
    (ConcreteAttrRead2 (rt8) (g17) "token_hex" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [res11])) ([]) (rt8) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 0 (g15) (call21) (res23)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "len" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [res23])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "_SHM_SAFE_NAME_LENGTH" (g29)) →
    (ConcreteCompare 58 (call27) (g29) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (res23) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt8 rt22 rt28 g1 g3 g5 call7 res9 res11 g15 g17 a20 call21 res23 g25 call27 g29 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hlg_2 hcall_0 hp_6 hbo_7 hbo_8 hp_9 hcm_10 hlg_11 hlg_12 hga_13 hcall_1 hp_17 hbo_18 hp_19 hlg_20 hcall_2 hp_24 hlg_25 hcm_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt19 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_shared_memory_py__make_filename_L40_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt30 rt31 g1 g3 g5 call7 res9 res11 g15 g17 a20 call21 res23 g25 call27 g29
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt14 : Rt) (arg0 : Val) (sm1 : Val) (sself2 : Val) (sm4 : Val) (sself5 : Val) (call7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___getitem___L226_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (some (sm1, sself2))) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 0) (rt3) (rt6) (some (sm4, sself5))) →
    (ConcreteExtCall2 ext (sm4) ((withSelf (sself5) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "_obj" (a10)) →
    (ConcreteBinOp2 (rt8) 26 (a10) (arg1) (res11)) →
    (ConcreteExtCall2 ext (sm1) ((withSelf (sself2) [.none, .none, .none])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (res11) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt3 rt6 rt8 rt14 arg0 sm1 sself2 sm4 sself5 call7 a10 arg1 res11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hls_2 hls_3 hcall_0 hp_7 hga_8 hbo_9 hcall_1 hp_13
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___getitem___L226_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt9 rt12 rt14 arg0 sm1 sself2 sm4 sself5 call7 a10 arg1 res11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt14 : Rt) (arg0 : Val) (sm1 : Val) (sself2 : Val) (sm4 : Val) (sself5 : Val) (call7 : Val) (a10 : Val) (arg1 : Val) (arg2 : Val) (sl11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___getslice___L234_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (some (sm1, sself2))) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 0) (rt3) (rt6) (some (sm4, sself5))) →
    (ConcreteExtCall2 ext (sm4) ((withSelf (sself5) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "_obj" (a10)) →
    (ConcreteGetItem ({ rt8 with heap := (rt8).heap.push (.slice (arg1) (arg2) .none) }) (a10) (.ref (rt8).heap.size) (sl11)) →
    (ConcreteExtCall2 ext (sm1) ((withSelf (sself2) [.none, .none, .none])) ([]) ({ rt8 with heap := (rt8).heap.push (.slice (arg1) (arg2) .none) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (sl11) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt3 rt6 rt8 rt14 arg0 sm1 sself2 sm4 sself5 call7 a10 arg1 arg2 sl11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hgi_10 hcall_1 hp_14
  let rt9 := rt8
  let rt12 := { rt9 with heap := (rt9).heap.push (.slice (arg1) (arg2) .none) }
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___getslice___L234_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt9 rt12 rt14 arg0 sm1 sself2 sm4 sself5 call7 a10 arg1 arg2 sl11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (arg0 : Val) (sm1 : Val) (sself2 : Val) (sm4 : Val) (sself5 : Val) (call7 : Val) (arg2 : Val) (a10 : Val) (arg1 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___setitem___L230_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (some (sm1, sself2))) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 0) (rt3) (rt6) (some (sm4, sself5))) →
    (ConcreteExtCall2 ext (sm4) ((withSelf (sself5) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "_obj" (a10)) →
    (ConcreteSetItem (rt8) (rt11) (a10) (arg1) (arg2)) →
    (ConcreteExtCall2 ext (sm1) ((withSelf (sself2) [.none, .none, .none])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt3 rt6 rt8 rt11 rt13 arg0 sm1 sself2 sm4 sself5 call7 arg2 a10 arg1 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hsi_10 hcall_1 hp_14
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___setitem___L230_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt9 rt11 rt13 arg0 sm1 sself2 sm4 sself5 call7 arg2 a10 arg1 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (arg0 : Val) (sm1 : Val) (sself2 : Val) (sm4 : Val) (sself5 : Val) (call7 : Val) (arg3 : Val) (a10 : Val) (arg1 : Val) (arg2 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___setslice___L238_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (some (sm1, sself2))) →
    (ConcreteExtLookupSpecial ext (arg0) (specialName 0) (rt3) (rt6) (some (sm4, sself5))) →
    (ConcreteExtCall2 ext (sm4) ((withSelf (sself5) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "_obj" (a10)) →
    (ConcreteSetItem ({ rt8 with heap := (rt8).heap.push (.slice (arg1) (arg2) .none) }) (rt11) (a10) (.ref (rt8).heap.size) (arg3)) →
    (ConcreteExtCall2 ext (sm1) ((withSelf (sself2) [.none, .none, .none])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt3 rt6 rt8 rt11 rt13 arg0 sm1 sself2 sm4 sself5 call7 arg3 a10 arg1 arg2 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hls_4 hls_5 hcall_0 hp_9 hga_10 hsi_11 hcall_1 hp_15
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py_SynchronizedArray___setslice___L238_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt9 rt11 rt13 arg0 sm1 sself2 sm4 sself5 call7 arg3 a10 arg1 arg2 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py__new_value_L39_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ctypes" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "sizeof" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "heap" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "BufferWrapper" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [call5])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "rebuild_ctype" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, call11, .none])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 rt12 rt16 g1 a4 arg0 call5 g7 a10 call11 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 hp_14 hlg_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_sharedctypes_py__new_value_L39_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 g1 a4 arg0 call5 g7 a10 call11 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (g1 : Val) (a4 : Val) (res5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__fixup_main_from_name_L250_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "modules" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (.str "__main__") (res5)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (arg0) (.str "__main__") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt k_4 g1 a4 res5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hbo_3 hp_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__fixup_main_from_name_L250_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt7 k_4 g1 a4 res5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (rt24 : Rt) (k_4 : Val) (g1 : Val) (a4 : Val) (res5 : Val) (g7 : Val) (a10 : Val) (m12 : Val) (g14 : Val) (a17 : Val) (m19 : Val) (arg0 : Val) (call21 : Val) (call23 : Val) (res25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__fixup_main_from_path_L275_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "modules" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (.str "__main__") (res5)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "path" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "splitext" (m12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g14) "path" (a17)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a17) "basename" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteBinOp2 (rt24) 26 (call23) (Val.int 0) (res25)) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (res25) (.str "ipython") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt22 rt24 k_4 g1 a4 res5 g7 a10 m12 g14 a17 m19 arg0 call21 call23 res25 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hbo_3 hp_4 hlg_5 hga_6 hgm_7 hlg_8 hga_9 hgm_10 hcall_0 hp_14 hcall_1 hp_18 hbo_19 hp_20 hcm_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt15 := rt11
  let rt16 := rt15
  let rt18 := rt16
  let rt26 := rt24
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__fixup_main_from_path_L275_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt11 rt15 rt16 rt18 rt22 rt24 rt26 rt27 k_4 g1 a4 res5 g7 a10 m12 .null g14 a17 m19 .null arg0 call21 call23 res25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt21 : Rt) (rt22 : Rt) (rt31 : Rt) (rt35 : Rt) (rt44 : Rt) (rt50 : Rt) (rt51 : Rt) (rt53 : Rt) (rt58 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (callkw6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (g23 : Val) (a26 : Val) (m28 : Val) (call30 : Val) (g32 : Val) (call34 : Val) (g36 : Val) (a39 : Val) (m41 : Val) (call43 : Val) (g45 : Val) (a48 : Val) (call49 : Val) (call52 : Val) (m55 : Val) (arg1 : Val) (call57 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__main_L126_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fdopen" (a4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0, .str "rb", .bool true])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (callkw6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "process" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "current_process" (a19)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (call20) "_inheriting" (.bool true)) →
    (ConcreteGlobalRead (rt22) f "reduction" (g23)) →
    (ConcreteAttrRead2 (rt22) (g23) "pickle" (a26)) →
    (ConcreteMethodRead (rt22) (a26) "load" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [call14])) ([]) (rt22) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt31) f "prepare" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [call30])) ([]) (rt31) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "reduction" (g36)) →
    (ConcreteAttrRead2 (rt35) (g36) "pickle" (a39)) →
    (ConcreteMethodRead (rt35) (a39) "load" (m41)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [call14])) ([]) (rt35) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt44) f "process" (g45)) →
    (ConcreteAttrRead2 (rt44) (g45) "current_process" (a48)) →
    (ConcreteExtCall2 ext (a48) ((withSelf (.null) [])) ([]) (rt44) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteExtDelAttr ext (call49) "_inheriting" (rt50) (rt51)) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt51) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (((call43 : Val) == Val.null) = false) →
    (ConcreteMethodRead (rt53) (call43) "_bootstrap" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [arg1])) ([]) (rt53) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (call57) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 rt10 rt13 rt15 rt21 rt22 rt31 rt35 rt44 rt50 rt51 rt53 rt58 k_1 g1 a4 arg0 callkw6 sm8 sself9 sm11 sself12 call14 g16 a19 call20 g23 a26 m28 call30 g32 call34 g36 a39 m41 call43 g45 a48 call49 call52 m55 arg1 call57 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hp_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hp_15 hlg_16 hga_17 hcall_2 hp_21 hsa_22 hlg_23 hga_24 hgm_25 hcall_3 hp_29 hp_30 hlg_31 hcall_4 hp_35 hlg_36 hga_37 hgm_38 hcall_5 hp_42 hp_43 hlg_44 hga_45 hcall_6 hp_49 hda_50 hcall_7 hp_54 hp_55 hgm_56 hcall_8 hp_60
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt17 := rt15
  let rt18 := rt17
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt33 := rt31
  let rt37 := rt35
  let rt38 := rt37
  let rt40 := rt38
  let rt46 := rt44
  let rt47 := rt46
  let rt54 := rt53
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py__main_L126_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt13 rt15 rt17 rt18 rt21 rt22 rt24 rt25 rt27 rt31 rt33 rt35 rt37 rt38 rt40 rt44 rt46 rt47 rt50 rt51 rt53 rt54 rt58 k_1 g1 a4 arg0 callkw6 sm8 sself9 sm11 sself12 call14 g16 a19 call20 g23 a26 m28 .null call30 g32 call34 g36 a39 m41 .null call43 g45 a48 call49 call52 m55 .null arg1 call57 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_50) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_54 hp_55 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_60

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt16 : Rt) (rt21 : Rt) (rt34 : Rt) (rt39 : Rt) (rt44 : Rt) (rt61 : Rt) (rt66 : Rt) (rt69 : Rt) (rt81 : Rt) (rt82 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (callkw20 : Val) (g22 : Val) (a25 : Val) (g26 : Val) (a29 : Val) (m31 : Val) (call33 : Val) (m36 : Val) (call38 : Val) (g40 : Val) (a43 : Val) (m46 : Val) (arg0 : Val) (g48 : Val) (a51 : Val) (g52 : Val) (a55 : Val) (g56 : Val) (a59 : Val) (call60 : Val) (g62 : Val) (callkw65 : Val) (callkw68 : Val) (g70 : Val) (a73 : Val) (res74 : Val) (g76 : Val) (a79 : Val) (call80 : Val) (kw19 : List String) (kw64 : List String) (kw67 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_get_preparation_data_L160_code k_1 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_check_not_importing_main" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "dict" (g5)) →
    (ConcreteGlobalRead (rt4) f "util" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "_log_to_stderr" (a10)) →
    (ConcreteGlobalRead (rt4) f "process" (g11)) →
    (ConcreteAttrRead2 (rt4) (g11) "current_process" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [])) ([]) (rt4) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead2 (rt16) (call15) "authkey" (a18)) →
    (kwNames (k_1) (rt16) = .ok kw19 (rt16)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a10, a18])) (kw19) (rt16) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "util" (g22)) →
    (ConcreteAttrRead2 (rt21) (g22) "_logger" (a25)) →
    ((a25 : Val) = Val.none) →
    (ConcreteGlobalRead (rt21) f "sys" (g26)) →
    (ConcreteAttrRead2 (rt21) (g26) "path" (a29)) →
    (ConcreteMethodRead (rt21) (a29) "copy" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt21) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt34) (call33) "index" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [.str ""])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt39) f "process" (g40)) →
    (ConcreteAttrRead2 (rt39) (g40) "ORIGINAL_DIR" (a43)) →
    (ConcreteSetItem (rt39) (rt44) (call33) (call38) (a43)) →
    (ConcreteMethodRead (rt44) (callkw20) "update" (m46)) →
    (ConcreteGlobalRead (rt44) f "sys" (g48)) →
    (ConcreteAttrRead2 (rt44) (g48) "argv" (a51)) →
    (ConcreteGlobalRead (rt44) f "process" (g52)) →
    (ConcreteAttrRead2 (rt44) (g52) "ORIGINAL_DIR" (a55)) →
    (ConcreteGlobalRead (rt44) f "os" (g56)) →
    (ConcreteAttrRead2 (rt44) (g56) "getcwd" (a59)) →
    (ConcreteExtCall2 ext (a59) ((withSelf (.null) [])) ([]) (rt44) (rt61) (call60)) →
    (rt61.pendingExc = .null) →
    (ConcreteGlobalRead (rt61) f "get_start_method" (g62)) →
    (kwNames (k_3) (rt61) = .ok kw64 (rt61)) →
    (ConcreteExtCall2 ext (g62) ((withSelf (.null) [.bool true])) (kw64) (rt61) (rt66) (callkw65)) →
    (rt66.pendingExc = .null) →
    (kwNames (k_4) (rt66) = .ok kw67 (rt66)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [arg0, call33, a51, a55, call60, callkw65])) (kw67) (rt66) (rt69) (callkw68)) →
    (rt69.pendingExc = .null) →
    (ConcreteGlobalRead (rt69) f "sys" (g70)) →
    (ConcreteAttrRead2 (rt69) (g70) "modules" (a73)) →
    (ConcreteBinOp2 (rt69) 26 (a73) (.str "__main__") (res74)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt69) f "getattr" (g76)) →
    (ConcreteAttrRead2 (rt69) (res74) "__spec__" (a79)) →
    (ConcreteExtCall2 ext (g76) ((withSelf (.null) [a79, .str "name", .none])) ([]) (rt69) (rt81) (call80)) →
    (rt81.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call80 : Val) ≠ Val.none) →
    (ConcreteSetItem (rt81) (rt82) (callkw20) (.str "init_main_from_name") (call80)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 72) f none rt = .ok (callkw20) { rt82 with pyRecursionRemaining := (rt82).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt4 rt16 rt21 rt34 rt39 rt44 rt61 rt66 rt69 rt81 rt82 k_1 k_3 k_4 g1 call3 g5 g7 a10 g11 a14 call15 a18 callkw20 g22 a25 g26 a29 m31 call33 m36 call38 g40 a43 m46 arg0 g48 a51 g52 a55 g56 a59 call60 g62 callkw65 callkw68 g70 a73 res74 g76 a79 call80 kw19 kw64 kw67 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hlg_7 hga_8 hlg_9 hga_10 hcall_1 hp_14 hga_15 hp_16 hcall_2 hp_20 hp_21 hlg_22 hga_23 hp_24 hlg_25 hga_26 hgm_27 hcall_3 hp_31 hp_32 hgm_33 hcall_4 hp_37 hp_38 hlg_39 hga_40 hsi_41 hgm_42 hlg_43 hga_44 hlg_45 hga_46 hlg_47 hga_48 hcall_5 hp_52 hlg_53 hp_54 hcall_6 hp_58 hp_59 hcall_7 hp_63 hlg_64 hga_65 hbo_66 hp_67 hlg_68 hga_69 hcall_8 hp_73 hp_74 hp_75 hsi_76
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt17 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  let rt28 := rt27
  let rt30 := rt28
  let rt35 := rt34
  let rt41 := rt39
  let rt42 := rt41
  let rt45 := rt44
  let rt49 := rt45
  let rt50 := rt49
  let rt53 := rt50
  let rt54 := rt53
  let rt57 := rt54
  let rt58 := rt57
  let rt63 := rt61
  let rt71 := rt69
  let rt72 := rt71
  let rt75 := rt72
  let rt77 := rt75
  let rt78 := rt77
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_get_preparation_data_L160_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt21 rt23 rt24 rt27 rt28 rt30 rt34 rt35 rt39 rt41 rt42 rt44 rt45 rt49 rt50 rt53 rt54 rt57 rt58 rt61 rt63 rt66 rt69 rt71 rt72 rt75 rt77 rt78 rt81 rt82 k_1 k_3 k_4 g1 call3 g5 g7 a10 g11 a14 call15 a18 callkw20 g22 a25 g26 a29 m31 .null call33 m36 .null call38 g40 a43 m46 .null arg0 g48 a51 g52 a55 g56 a59 call60 g62 callkw65 callkw68 g70 a73 res74 g76 a79 call80 kw19 kw64 kw67
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_52 (concrete_loadGlobal_of_read _ _ _ _ hlg_53) hp_54 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_58 hp_59 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_63 (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_66) hp_67 (concrete_loadGlobal_of_read _ _ _ _ hlg_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_73 hp_74 hp_75 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_76)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_is_forking_L57_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 188 (call3) (Val.int 2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_is_forking_L57_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt26 : Rt) (k_10 : Val) (arg0 : Val) (g21 : Val) (res23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_prepare_L212_code k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "name") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "authkey") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "log_to_stderr") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "log_level") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "sys_path") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "sys_argv") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "dir") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "orig_dir") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "start_method") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "init_main_from_name") true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_fixup_main_from_name" (g21)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (.str "init_main_from_name") (res23)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [res23])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt26 k_10 arg0 g21 res23 call25 h0 hc hip hst hown hrec hexc hp_0 hct_1 hct_2 hct_3 hct_4 hct_5 hct_6 hct_7 hct_8 hct_9 hct_10 hlg_11 hbo_12 hcall_0 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_prepare_L212_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 k_10 arg0 g21 res23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_1) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt18 : Rt) (rt20 : Rt) (rt23 : Rt) (rt29 : Rt) (rt33 : Rt) (rt39 : Rt) (k_3 : Val) (k_4 : Val) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (mod17 : Val) (impv19 : Val) (arg2 : Val) (a22 : Val) (arg0 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (g30 : Val) (call32 : Val) (g34 : Val) (a37 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_spawn_main_L98_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "is_forking" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "argv" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "sys" (g11)) →
    (ConcreteAttrRead2 (rt8) (g11) "platform" (a14)) →
    (ConcreteCompare 88 (a14) (.str "win32") (.bool false)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "" (k_4) (Val.int 1) (rt8) (rt18) (mod17)) →
    (ConcreteExtIsLazyImport ext (mod17) (rt18) (rt18) false) →
    (ConcreteExtImportFrom ext (mod17) "resource_tracker" (rt18) (rt20) (impv19)) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt20) (impv19) "_resource_tracker" (a22)) →
    (ConcreteAttrWrite (rt20) (rt23) (a22) "_fd" (arg2)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt23) f "os" (g24)) →
    (ConcreteAttrRead2 (rt23) (g24) "dup" (a27)) →
    (ConcreteExtCall2 ext (a27) ((withSelf (.null) [arg0])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt29) f "_main" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [arg0, call28])) ([]) (rt29) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt33) f "sys" (g34)) →
    (ConcreteAttrRead2 (rt33) (g34) "exit" (a37)) →
    (ConcreteExtCall2 ext (a37) ((withSelf (.null) [call32])) ([]) (rt33) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt8 rt18 rt20 rt23 rt29 rt33 rt39 k_3 k_4 g1 g3 a6 call7 g11 a14 mod17 impv19 arg2 a22 arg0 g24 a27 call28 g30 call32 g34 a37 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 htr_9 hlg_10 hga_11 hcm_12 him_13 hlz_14 hif_15 hp_16 hga_17 hsa_18 hp_19 hlg_20 hga_21 hcall_1 hp_25 hp_26 hlg_27 hcall_2 hp_31 hp_32 hlg_33 hga_34 hcall_3 hp_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt21 := rt20
  let rt25 := rt23
  let rt26 := rt25
  let rt31 := rt29
  let rt35 := rt33
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_spawn_py_spawn_main_L98_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt18 rt20 rt21 rt23 rt25 rt26 rt29 rt31 rt33 rt35 rt36 rt39 k_3 k_4 g1 g3 a6 call7 g11 a14 mod17 impv19 arg2 a22 arg0 g24 a27 call28 g30 call32 g34 a37 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_13 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_14) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt18 : Rt) (rt27 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (a13 : Val) (m15 : Val) (call17 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_Condition_notify_L284_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_semlock" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "_is_mine" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteAttrRead2 (rt9) (arg0) "_wait_semaphore" (a13)) →
    (ConcreteMethodRead (rt9) (a13) "acquire" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.bool false])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteAttrRead2 (rt18) (arg0) "_woken_count" (a22)) →
    (ConcreteMethodRead (rt18) (a22) "acquire" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.bool false])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) false) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (Val.int 0) (arg1) (.bool false)) →
    (ConcreteTruthy (rt27) (Val.int 0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt9 rt18 rt27 arg0 a2 a4 m6 call8 a13 m15 call17 a22 m24 call26 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hgm_4 hcall_0 hp_8 htr_9 hga_10 hgm_11 hcall_1 hp_15 htr_16 hga_17 hgm_18 hcall_2 hp_22 htr_23 hp_24 hcm_25 htr_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt29 := rt27
  let rt30 := rt29
  let rt33 := rt30
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_Condition_notify_L284_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 rt21 rt23 rt27 rt29 rt30 rt33 arg0 a2 a4 m6 .null call8 a13 m15 .null call17 a22 m24 .null call26 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (a16 : Val) (a20 : Val) (a22 : Val) (a24 : Val) (a26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_SemLock___getstate___L102_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "context" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "assert_spawning" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_semlock" (a8)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "sys" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "platform" (a12)) →
    (ConcreteCompare 88 (a12) (.str "win32") (.bool false)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_is_fork_ctx" (a16)) →
    (ConcreteTruthy (rt6) (a16) false) →
    (ConcreteAttrRead2 (rt6) (a8) "handle" (a20)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (a8) "kind" (a22)) →
    (ConcreteAttrRead2 (rt6) (a8) "maxvalue" (a24)) →
    (ConcreteAttrRead2 (rt6) (a8) "name" (a26)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.ref (rt6).heap.size) { { rt6 with heap := (rt6).heap.push (.tuple ([a20, a22, a24, a26] : List Val).toArray) } with pyRecursionRemaining := ({ rt6 with heap := (rt6).heap.push (.tuple ([a20, a22, a24, a26] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 a8 g9 a12 a16 a20 a22 a24 a26 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hga_7 hp_8 hlg_9 hga_10 hcm_11 hga_12 htr_13 hga_14 hp_15 hga_16 hga_17 hga_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_SemLock___getstate___L102_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt18 rt19 rt21 rt23 rt25 g1 a4 arg0 call5 a8 g9 a12 a16 a20 a22 a24 a26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_6 : Val) (k_8 : Val) (arg4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_SemLock___init___L49_code k_5 k_6 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    ((arg4 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "context" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 k_5 k_6 k_8 arg4 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_synchronize_py_SemLock___init___L49_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_6 k_8 arg4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (g1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py__get_base_temp_dir_L192_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "name" (a4)) →
    (ConcreteCompare 88 (a4) (.str "nt") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt k_4 g1 a4 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py__get_base_temp_dir_L192_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_4 g1 a4
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (arg0 : Val) (arg1 : Val) (call1 : Val) (g3 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py__remove_temp_dir_L182_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteGlobalRead (rt2) f "process" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "current_process" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call7 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt2 rt8 arg0 arg1 call1 g3 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11 hp_12 hp_13
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py__remove_temp_dir_L182_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 arg0 arg1 call1 g3 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 hp_13

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt13 : Rt) (rt18 : Rt) (rt23 : Rt) (rt28 : Rt) (rt31 : Rt) (mod1 : Val) (g3 : Val) (call5 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (m20 : Val) (call22 : Val) (m25 : Val) (call27 : Val) (arg0 : Val) (g32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py_log_to_stderr_L88_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "logging" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "get_logger" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (mod1) "Formatter" (m8)) →
    (ConcreteGlobalRead (rt6) f "DEFAULT_LOGGING_FORMAT" (g10)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [g10])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt13) (mod1) "StreamHandler" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "setFormatter" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call12])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (call5) "addHandler" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call17])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteTruthy (rt28) (arg0) false) →
    ((dictSetStr f.globals "_log_to_stderr" (.bool true) : RM Unit) (rt28) = .ok () rt31) →
    (ConcreteGlobalRead (rt31) f "_logger" (g32)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (g32) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt6 rt13 rt18 rt23 rt28 rt31 mod1 g3 call5 m8 g10 call12 m15 call17 m20 call22 m25 call27 arg0 g32 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hgm_9 hlg_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 hp_21 hgm_22 hcall_3 hp_26 hgm_27 hcall_4 hp_31 htr_32 hp_33 hlg_34
  let rt4 := rt2
  let rt7 := rt6
  let rt11 := rt7
  let rt14 := rt13
  let rt19 := rt18
  let rt24 := rt23
  let rt30 := rt28
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave22ao.w22ao_Lib_multiprocessing_util_py_log_to_stderr_L88_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt18 rt19 rt23 rt24 rt28 rt30 rt31 rt33 mod1 g3 call5 m8 .null g10 call12 m15 .null call17 m20 .null call22 m25 .null call27 arg0 g32
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (g5 : Val) (a11 : Val) (a13 : Val) (res14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_Finalize___repr___L377_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_weakref" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "TypeError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)) (arg0) "__class__" (a11)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)) (a11) "__name__" (a13)) →
    (ConcreteBinOp2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)) 6 (.str "<%s object, dead>") (a13) (res14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (res14) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 rt7 rt9 arg0 ev1 g3 g5 a11 a13 res14 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hlg_3 hp_4 hp_5 hp_6 hga_7 hga_8 hbo_9
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt6 := rt4
  let rt10 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)
  let rt12 := rt10
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_Finalize___repr___L377_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 rt9 rt10 rt12 rt15 arg0 ev1 g3 g5 a11 a13 res14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_Finalize_cancel_L359_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_finalizer_registry" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_Finalize_cancel_L359_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt10 : Rt) (rt12 : Rt) (rt14 : Rt) (rt21 : Rt) (rt23 : Rt) (rt25 : Rt) (rt32 : Rt) (rt36 : Rt) (rt41 : Rt) (rt46 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (mod1 : Val) (impv3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (mod11 : Val) (impv13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (mod22 : Val) (impv24 : Val) (a27 : Val) (m29 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (m38 : Val) (call40 : Val) (m43 : Val) (call45 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py__cleanup_tests_L597_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "test" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "support" (rt2) (rt4) (impv3)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "process" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "_cleanup" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "multiprocessing" (k_2) (Val.int 0) (rt10) (rt12) (mod11)) →
    (ConcreteExtIsLazyImport ext (mod11) (rt12) (rt12) false) →
    (ConcreteExtImportFrom ext (mod11) "forkserver" (rt12) (rt14) (impv13)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (impv13) "_forkserver" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "_stop" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "multiprocessing" (k_3) (Val.int 0) (rt21) (rt23) (mod22)) →
    (ConcreteExtIsLazyImport ext (mod22) (rt23) (rt23) false) →
    (ConcreteExtImportFrom ext (mod22) "resource_tracker" (rt23) (rt25) (impv24)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt25) (impv24) "_resource_tracker" (a27)) →
    (ConcreteMethodRead (rt25) (a27) "_stop" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt25) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "_run_finalizers" (g33)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteMethodRead (rt36) (impv3) "gc_collect" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteMethodRead (rt41) (impv3) "reap_children" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [])) ([]) (rt41) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt2 rt4 rt10 rt12 rt14 rt21 rt23 rt25 rt32 rt36 rt41 rt46 k_1 k_2 k_3 mod1 impv3 g5 a8 call9 mod11 impv13 a16 m18 call20 mod22 impv24 a27 m29 call31 g33 call35 m38 call40 m43 call45 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 him_10 hlz_11 hif_12 hp_13 hga_14 hgm_15 hcall_1 hp_19 him_20 hlz_21 hif_22 hp_23 hga_24 hgm_25 hcall_2 hp_29 hlg_30 hcall_3 hp_34 hgm_35 hcall_4 hp_39 hgm_40 hcall_5 hp_44
  let rt6 := rt4
  let rt7 := rt6
  let rt15 := rt14
  let rt17 := rt15
  let rt26 := rt25
  let rt28 := rt26
  let rt34 := rt32
  let rt37 := rt36
  let rt42 := rt41
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py__cleanup_tests_L597_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt14 rt15 rt17 rt21 rt23 rt25 rt26 rt28 rt32 rt34 rt36 rt37 rt41 rt42 rt46 k_1 k_2 k_3 mod1 impv3 g5 a8 call9 mod11 impv13 a16 m18 .null call20 mod22 impv24 a27 m29 .null call31 g33 call35 m38 .null call40 m43 .null call45
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_10 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_11) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_12) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_20 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_21) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_22) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt18 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val) (g10 : Val) (a13 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py__flush_std_streams_L563_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) f "sys" (g10)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) (g10) "stderr" (a13)) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) (a13) "flush" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt2 rt7 rt9 rt18 ev1 g3 g5 g10 a13 m15 call17 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hp_3 hp_4 hlg_5 hga_6 hgm_7 hcall_0 hp_11
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  let rt11 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py__flush_std_streams_L563_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 rt12 rt14 rt18 ev1 g3 g5 g10 a13 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_close_all_fds_except_L530_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_close_all_fds_except_L530_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_spawnv_passfds_L577_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "_posixsubprocess" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_multiprocessing_util_py_spawnv_passfds_L577_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val) (arg0 : Val) (fmt10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__getpwuid_L15_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "pwd" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "ImportError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "LookupError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt9) (rt11) (fmt10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.str (String.join (([Val.str "uid ", fmt10] : List Val).map fun | Val.str sv => sv | _ => ""))) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt2 rt7 rt9 rt11 ev1 g3 g5 arg0 fmt10 h0 hc hip hst hown hrec hexc hp_0 hime_1 hlg_2 hlg_3 hp_4 hp_5 hp_6 hfm_7
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__getpwuid_L15_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 ev1 g3 g5 arg0 fmt10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_1 fr)) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_7)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__netrclex__read_char_L42_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "instream" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "read" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call6) (.str "\n") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__netrclex__read_char_L42_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__netrclex_push_token_L76_code)) →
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
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py__netrclex_push_token_L76_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc___repr___L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "hosts" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc___repr___L188_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt15 : Rt) (k_15 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc__parse_L94_code k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_netrclex" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (call3) "lineno" (a6)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "get_token" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (6 < f.fast.size) →
    ((call10 : Val) = Val.none) →
    (ConcreteGlobalRead (rt11) f "_can_security_check" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt4 rt11 rt15 k_15 g1 arg2 call3 a6 m8 call10 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hga_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hp_15 hlg_16 hcall_2 hp_20 htr_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc__parse_L94_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt17 k_15 g1 arg2 call3 a6 m8 .null call10 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt17 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (a19 : Val) (a23 : Val) (g24 : Val) (a27 : Val) (g28 : Val) (a31 : Val) (res32 : Val) (res34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc__security_check_L164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fstat" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "fileno" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "os" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "getuid" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (call10) "st_uid" (a19)) →
    (ConcreteCompare 119 (a19) (call16) (.bool false)) →
    (ConcreteAttrRead2 (rt17) (call10) "st_mode" (a23)) →
    (ConcreteGlobalRead (rt17) f "stat" (g24)) →
    (ConcreteAttrRead2 (rt17) (g24) "S_IRWXG" (a27)) →
    (ConcreteGlobalRead (rt17) f "stat" (g28)) →
    (ConcreteAttrRead2 (rt17) (g28) "S_IRWXO" (a31)) →
    (ConcreteBinOp2 (rt17) 7 (a27) (a31) (res32)) →
    (ConcreteBinOp2 (rt17) 1 (a23) (res32) (res34)) →
    (ConcreteTruthy (rt17) (res34) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt9 rt11 rt17 g1 a4 arg1 m6 call8 call10 g12 a15 call16 a19 a23 g24 a27 g28 a31 res32 res34 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hlg_13 hga_14 hcall_2 hp_18 hp_19 hga_20 hcm_21 hga_22 hlg_23 hga_24 hlg_25 hga_26 hbo_27 hbo_28 htr_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt13 := rt11
  let rt14 := rt13
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt22
  let rt26 := rt25
  let rt29 := rt26
  let rt30 := rt29
  let rt33 := rt30
  let rt35 := rt33
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_netrc_py_netrc__security_check_L164_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt17 rt18 rt20 rt22 rt25 rt26 rt29 rt30 rt33 rt35 rt37 g1 a4 arg1 m6 .null call8 call10 g12 a15 call16 a19 a23 g24 a27 g28 a31 res32 res34
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt13 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (arg9 : Val) (g2 : Val) (arg0 : Val) (g4 : Val) (call6 : Val) (fn11 : Val) (res14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py__getfinalpathname_nonstrict_L607_code k_3 k_4 k_5 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg9)) } = rt1) →
    (9 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g2)) →
    (ConcreteGlobalRead (rt1) f "bytes" (g4)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg0, g4])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.str "\\") (rt7) = .ok () rt10) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt10 with heap := (rt10).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn11 rt12) →
    ((setFuncAttrBody 8 (.ref (rt10).heap.size) (fn11) : RM Unit) (rt12) = .ok () rt13) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 26 (arg0) (k_4) (res14)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt13) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (res14) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt1 rt7 rt10 rt12 rt13 k_3 k_4 k_5 k_6 k_7 arg9 g2 arg0 g4 call6 fn11 res14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hp_12 hp_13 hp_14 hp_15 hbo_16 hp_17 htr_18
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt7
  let rt15 := rt13
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py__getfinalpathname_nonstrict_L607_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt12 rt13 rt15 rt17 k_3 k_4 k_5 k_6 k_7 arg9 g2 arg0 g4 call6 fn11 res14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) hp_12 hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (k_1 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py__readlink_deep_L565_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "set" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "normcase" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteContains (rt8) (call3) (call7) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (arg0) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt4 rt8 k_1 g1 call3 g5 arg0 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hct_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py__readlink_deep_L565_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 k_1 g1 call3 g5 arg0 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_13)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_commonpath_L820_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tuple" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_commonpath_L820_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt11 : Rt) (rt17 : Rt) (k_10 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (g6 : Val) (a9 : Val) (arg0 : Val) (call10 : Val) (g12 : Val) (g14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_expandvars_L409_code k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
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
    (ConcreteGlobalRead (rt5) f "os" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "fspath" (a9)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [arg0])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt11) f "bytes" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call10, g14])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    (ConcreteContains (rt17) (call10) (.bytes [36]) false) →
    (ConcreteContains (rt17) (call10) (.bytes [37]) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call10) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt11 rt17 k_10 arg4 arg5 arg6 arg7 arg8 g6 a9 arg0 call10 g12 g14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hlg_16 hga_17 hcall_0 hp_21 hp_22 hlg_23 hlg_24 hcall_1 hp_28 htr_29 hct_30 hct_31
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_expandvars_L409_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt23 k_10 arg4 arg5 arg6 arg7 arg8 g6 a9 arg0 call10 g12 g14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_30) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_31)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_isabs_L80_code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_9 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_isabs_L80_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_ismount_L282_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_ismount_L282_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt16 : Rt) (k_12 : Val) (k_13 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_realpath_L674_code k_12 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "normpath" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt4) f "bytes" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3, g7])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "normcase" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call3])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 88 (call15) (.bytes [110, 117, 108]) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.bytes [92, 92, 46, 92, 78, 85, 76]) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt4 rt10 rt16 k_12 k_13 g1 arg0 call3 g5 g7 call9 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hlg_8 hcall_1 hp_12 htr_13 hp_14 hp_15 hp_16 hp_17 hp_18 hlg_19 hcall_2 hp_23 hcm_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_realpath_L674_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 k_12 k_13 g1 arg0 call3 g5 g7 call9 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 hp_15 hp_16 hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_split_L224_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ap.w22ap_Lib_ntpath_py_split_L224_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard164_bridge_count : Nat := 75
def shard164_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard164_bridge_thm : shard164_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-164"
    pyFile := "Lib/multiprocessing/popen_spawn_posix.py"
    pyFns := ["libBridgesExt_shard_164"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (56 ok, 19 err; 21 pure, 54 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt164.lean"
    status := .proven
    prop := ``shard164_bridge_spec
    thm := some ``shard164_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt164
