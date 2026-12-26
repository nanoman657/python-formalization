import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22br
import PyLean.Bytecode.Wave22bs
import PyLean.Bytecode.Wave22bt

/-!
PyLean.Tier2.LibBridgesExt178 — Auto-generated ConcreteBridgeExt2 Shards (Shard 178, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt178

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (rt46 : Rt) (rt52 : Rt) (rt55 : Rt) (rt60 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (arg0 : Val) (m12 : Val) (g14 : Val) (call16 : Val) (call18 : Val) (g20 : Val) (call22 : Val) (a25 : Val) (a27 : Val) (res28 : Val) (res30 : Val) (a33 : Val) (a37 : Val) (a41 : Val) (m43 : Val) (call45 : Val) (a48 : Val) (g49 : Val) (call51 : Val) (res53 : Val) (a57 : Val) (res58 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_writeframesraw_L592_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteMethodRead (rt8) (arg0) "_ensure_header_written" (m12)) →
    (ConcreteGlobalRead (rt8) f "len" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg1])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteGlobalRead (rt19) f "len" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg1])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrRead2 (rt23) (arg0) "_sampwidth" (a25)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_nchannels" (a27)) →
    (ConcreteBinOp2 (rt23) 5 (a25) (a27) (res28)) →
    (ConcreteBinOp2 (rt23) 2 (call22) (res28) (res30)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt23) (arg0) "_convert" (a33)) →
    (ConcreteTruthy (rt23) (a33) false) →
    (ConcreteAttrRead2 (rt23) (arg0) "_sampwidth" (a37)) →
    (ConcreteCompare 119 (a37) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_file" (a41)) →
    (ConcreteMethodRead (rt23) (a41) "write" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [arg1])) ([]) (rt23) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteAttrRead2 (rt46) (arg0) "_datawritten" (a48)) →
    (ConcreteGlobalRead (rt46) f "len" (g49)) →
    (ConcreteExtCall2 ext (g49) ((withSelf (.null) [arg1])) ([]) (rt46) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteBinOp2 (rt52) 13 (a48) (call51) (res53)) →
    (ConcreteAttrWrite (rt52) (rt55) (arg0) "_datawritten" (res53)) →
    (ConcreteAttrRead2 (rt55) (arg0) "_nframeswritten" (a57)) →
    (ConcreteBinOp2 (rt55) 0 (a57) (res30) (res58)) →
    (ConcreteAttrWrite (rt55) (rt60) (arg0) "_nframeswritten" (res58)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt8 rt17 rt19 rt23 rt46 rt52 rt55 rt60 g1 arg1 g3 g5 call7 arg0 m12 g14 call16 call18 g20 call22 a25 a27 res28 res30 a33 a37 a41 m43 call45 a48 g49 call51 res53 a57 res58 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hgm_10 hlg_11 hcall_1 hp_15 hcall_2 hp_19 hlg_20 hcall_3 hp_24 hga_25 hga_26 hbo_27 hbo_28 hp_29 hga_30 htr_31 hga_32 hcm_33 hga_34 hgm_35 hcall_4 hp_39 hga_40 hlg_41 hcall_5 hp_45 hbo_46 hsa_47 hga_48 hbo_49 hsa_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt15 := rt11
  let rt21 := rt19
  let rt24 := rt23
  let rt26 := rt24
  let rt29 := rt26
  let rt31 := rt29
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt47 := rt46
  let rt50 := rt47
  let rt54 := rt52
  let rt56 := rt55
  let rt59 := rt56
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_writeframesraw_L592_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt21 rt23 rt24 rt26 rt29 rt31 rt32 rt35 rt36 rt38 rt40 rt42 rt46 rt47 rt50 rt52 rt54 rt55 rt56 rt59 rt60 g1 arg1 g3 g5 call7 arg0 m12 .null g14 call16 call18 g20 call22 a25 a27 res28 res30 a33 a37 a41 m43 .null call45 a48 g49 call51 res53 a57 res58
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_45 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_46) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt17 : Rt) (rt30 : Rt) (rt32 : Rt) (rt35 : Rt) (rt38 : Rt) (rt45 : Rt) (rt46 : Rt) (rt47 : Rt) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (g20 : Val) (a23 : Val) (res24 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (res33 : Val) (arg4 : Val) (a40 : Val) (m42 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk___init___L118_code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "closed" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "align" (arg2)) →
    (ConcreteTruthy (rt2) (arg3) false) →
    (5 < f.fast.size) →
    (ConcreteAttrWrite (rt2) (rt5) (arg0) "file" (arg1)) →
    (ConcreteMethodRead (rt5) (arg1) "read" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [Val.int 4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "chunkname" (call9)) →
    (ConcreteGlobalRead (rt11) f "len" (g12)) →
    (ConcreteAttrRead2 (rt11) (arg0) "chunkname" (a15)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [a15])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 18 (call16) (Val.int 4) (.bool false)) →
    (ConcreteGlobalRead (rt17) f "struct" (g20)) →
    (ConcreteAttrRead2 (rt17) (g20) "unpack_from" (a23)) →
    (ConcreteBinOp2 (rt17) 0 (.str "<") (.str "L") (res24)) →
    (ConcreteMethodRead (rt17) (arg1) "read" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [Val.int 4])) ([]) (rt17) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [res24, call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteBinOp2 (rt32) 26 (call31) (Val.int 0) (res33)) →
    (ConcreteAttrWrite (rt32) (rt35) (arg0) "chunksize" (res33)) →
    (ConcreteTruthy (rt35) (arg4) false) →
    (ConcreteAttrWrite (rt35) (rt38) (arg0) "size_read" (Val.int 0)) →
    (ConcreteAttrRead2 (rt38) (arg0) "file" (a40)) →
    (ConcreteMethodRead (rt38) (a40) "tell" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [])) ([]) (rt38) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteAttrWrite (rt45) (rt46) (arg0) "offset" (call44)) →
    (ConcreteAttrWrite (rt46) (rt47) (arg0) "seekable" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt1 rt2 rt5 rt10 rt11 rt17 rt30 rt32 rt35 rt38 rt45 rt46 rt47 arg0 arg2 arg3 arg1 m7 call9 g12 a15 call16 g20 a23 res24 m27 call29 call31 res33 arg4 a40 m42 call44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 htr_7 hp_8 hsa_9 hgm_10 hcall_0 hp_14 hsa_15 hlg_16 hga_17 hcall_1 hp_21 hcm_22 hlg_23 hga_24 hbo_25 hgm_26 hcall_2 hp_30 hcall_3 hp_34 hbo_35 hsa_36 htr_37 hsa_38 hga_39 hgm_40 hcall_4 hp_44 hsa_45 hsa_46
  let rt4 := rt2
  let rt6 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt18 := rt17
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt26 := rt25
  let rt34 := rt32
  let rt37 := rt35
  let rt39 := rt38
  let rt41 := rt39
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk___init___L118_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt6 rt10 rt11 rt13 rt14 rt17 rt18 rt21 rt22 rt25 rt26 rt30 rt32 rt34 rt35 rt37 rt38 rt39 rt41 rt45 rt46 rt47 arg0 arg2 arg3 arg1 m7 .null call9 g12 a15 call16 g20 a23 res24 m27 .null call29 call31 res33 arg4 a40 m42 .null call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk_read_L178_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "size_read" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "chunksize" (a8)) →
    (ConcreteCompare 188 (a6) (a8) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt arg0 a2 a6 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hga_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk_read_L178_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 arg0 a2 a6 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt29 : Rt) (rt30 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (arg2 : Val) (arg1 : Val) (a16 : Val) (a20 : Val) (m22 : Val) (a25 : Val) (res26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk_seek_L154_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "seekable" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteCompare 88 (arg2) (Val.int 1) (.bool false)) →
    (ConcreteCompare 88 (arg2) (Val.int 2) (.bool false)) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "chunksize" (a16)) →
    (ConcreteCompare 148 (arg1) (a16) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a20)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a20) "seek" (m22)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "offset" (a25)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a25) (arg1) (res26)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [res26, Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "size_read" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt29 rt30 arg0 a2 a6 arg2 arg1 a16 a20 m22 a25 res26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 htr_6 hcm_7 hcm_8 hcm_9 hga_10 hcm_11 hga_12 hgm_13 hga_14 hbo_15 hcall_0 hp_19 hsa_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt24 := rt21
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py__Chunk_seek_L154_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt24 rt27 rt29 rt30 arg0 a2 a6 arg2 arg1 a16 a20 m22 .null a25 res26 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_BackgroundBrowser_open_L207_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "name" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 k_2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_BackgroundBrowser_open_L207_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_GenericBrowser_open_L188_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_GenericBrowser_open_L188_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt24 : Rt) (rt29 : Rt) (k_4 : Val) (k_7 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val) (m8 : Val) (call10 : Val) (arg2 : Val) (g14 : Val) (a17 : Val) (g18 : Val) (a21 : Val) (callkw23 : Val) (m26 : Val) (call28 : Val) (kw22 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_Konqueror_open_L369_code k_4 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "audit" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "webbrowser.open", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg0) "_check_url" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 88 (arg2) (Val.int 2) (.bool false)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "subprocess" (g14)) →
    (ConcreteAttrRead2 (rt11) (g14) "DEVNULL" (a17)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "subprocess" (g18)) →
    (ConcreteAttrRead2 (rt11) (g18) "Popen" (a21)) →
    (kwNames (k_4) ({ rt11 with heap := (rt11).heap.push (.list ([.str "kfmclient", .str "openURL", arg1] : List Val).toArray) }) = .ok kw22 ({ rt11 with heap := (rt11).heap.push (.list ([.str "kfmclient", .str "openURL", arg1] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [.ref (rt11).heap.size, .bool true, a17, a17, a17])) (kw22) ({ rt11 with heap := (rt11).heap.push (.list ([.str "kfmclient", .str "openURL", arg1] : List Val).toArray) }) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt24) (callkw23) "wait" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.bool true) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt11 rt24 rt29 k_4 k_7 g1 a4 arg1 call5 arg0 m8 call10 arg2 g14 a17 g18 a21 callkw23 m26 call28 kw22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hcm_14 hp_15 hlg_16 hga_17 hp_18 hlg_19 hga_20 hp_21 hcall_2 hp_25 hp_26 hgm_27 hcall_3 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_Konqueror_open_L369_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 rt12 rt15 rt16 rt19 rt20 rt24 rt25 rt29 k_4 k_7 g1 a4 arg1 call5 arg0 m8 .null call10 arg2 g14 a17 g18 a21 callkw23 m26 .null call28 kw22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_UnixBrowser_open_L276_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_webbrowser_py_UnixBrowser_open_L276_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt21 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (res15 : Val) (m18 : Val) (call20 : Val) (res24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler__validate_status_L252_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_name_disallowed_re" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "search" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteCompare 18 (call11) (Val.int 4) (.bool false)) →
    (ConcreteBinOp2 (rt12) 26 (arg1) (k_2) (res15)) →
    (ConcreteMethodRead (rt12) (res15) "isdigit" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt12) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    (ConcreteBinOp2 (rt21) 26 (arg1) (Val.int 3) (res24)) →
    (ConcreteCompare 119 (res24) (.str " ") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt12 rt21 k_2 g1 a4 arg1 call5 g9 call11 res15 m18 call20 res24 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 htr_7 hlg_8 hcall_1 hp_12 hcm_13 hbo_14 hgm_15 hcall_2 hp_19 htr_20 hbo_21 hcm_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt23 := rt21
  let rt25 := rt23
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler__validate_status_L252_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt21 rt23 rt25 rt26 k_2 g1 a4 arg1 call5 g9 call11 res15 m18 .null call20 res24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler_send_preamble_L270_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "origin_server" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "client_is_modern" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hgm_3 hcall_0 hp_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler_send_preamble_L270_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler_start_response_L226_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_BaseHandler_start_response_L226_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (rt23 : Rt) (rt49 : Rt) (k_3 : Val) (g1 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (call13 : Val) (res15 : Val) (m18 : Val) (res20 : Val) (call22 : Val) (g26 : Val) (m29 : Val) (arg0 : Val) (g31 : Val) (a34 : Val) (a36 : Val) (g37 : Val) (a40 : Val) (a42 : Val) (g43 : Val) (a46 : Val) (callkw48 : Val) (kw47 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_IISCGIHandler___init___L567_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "read_environ" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "get" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "PATH_INFO", .str ""])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt9) (call3) "get" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "SCRIPT_NAME", .str ""])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt14) 0 (call8) (.str "/") (res15)) →
    (ConcreteMethodRead (rt14) (res15) "startswith" (m18)) →
    (ConcreteBinOp2 (rt14) 0 (call13) (.str "/") (res20)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [res20])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteGlobalRead (rt23) f "BaseCGIHandler" (g26)) →
    (ConcreteMethodRead (rt23) (g26) "__init__" (m29)) →
    (ConcreteGlobalRead (rt23) f "sys" (g31)) →
    (ConcreteAttrRead2 (rt23) (g31) "stdin" (a34)) →
    (ConcreteAttrRead2 (rt23) (a34) "buffer" (a36)) →
    (ConcreteGlobalRead (rt23) f "sys" (g37)) →
    (ConcreteAttrRead2 (rt23) (g37) "stdout" (a40)) →
    (ConcreteAttrRead2 (rt23) (a40) "buffer" (a42)) →
    (ConcreteGlobalRead (rt23) f "sys" (g43)) →
    (ConcreteAttrRead2 (rt23) (g43) "stderr" (a46)) →
    (kwNames (k_3) (rt23) = .ok kw47 (rt23)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [arg0, a36, a42, a46, call3, .bool false, .bool true])) (kw47) (rt23) (rt49) (callkw48)) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 rt9 rt14 rt23 rt49 k_3 g1 call3 m6 call8 m11 call13 res15 m18 res20 call22 g26 m29 arg0 g31 a34 a36 g37 a40 a42 g43 a46 callkw48 kw47 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17 hp_18 hbo_19 hgm_20 hbo_21 hcall_3 hp_25 htr_26 hlg_27 hgm_28 hlg_29 hga_30 hga_31 hlg_32 hga_33 hga_34 hlg_35 hga_36 hp_37 hcall_4 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt17
  let rt25 := rt23
  let rt27 := rt25
  let rt28 := rt27
  let rt32 := rt28
  let rt33 := rt32
  let rt35 := rt33
  let rt38 := rt35
  let rt39 := rt38
  let rt41 := rt39
  let rt44 := rt41
  let rt45 := rt44
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_IISCGIHandler___init___L567_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt25 rt27 rt28 rt32 rt33 rt35 rt38 rt39 rt41 rt44 rt45 rt49 k_3 g1 call3 m6 .null call8 m11 .null call13 res15 m18 .null res20 call22 g26 m29 .null arg0 g31 a34 a36 g37 a40 a42 g43 a46 callkw48 kw47
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) hp_37 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_format_date_time_L19_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_format_date_time_L19_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_read_environ_L34_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_handlers_py_read_environ_L34_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg2 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_headers_py_Headers_add_header_L165_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (4 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg3) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 45 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_1 arg2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wsgiref_headers_py_Headers_add_header_L165_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_WSGIRequestHandler_get_environ_L74_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "server" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_WSGIRequestHandler_get_environ_L74_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt14 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt24 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_WSGIRequestHandler_handle_L110_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rfile" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "readline" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.int (65537)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "raw_requestline" (call6)) →
    (ConcreteGlobalRead (rt8) f "len" (g9)) →
    (ConcreteAttrRead2 (rt8) (arg0) "raw_requestline" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 148 (call13) (.int (65536)) (.bool true)) →
    (ConcreteAttrWrite (rt14) (rt17) (arg0) "requestline" (.str "")) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "request_version" (.str "")) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "command" (.str "")) →
    (ConcreteMethodRead (rt19) (arg0) "send_error" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.int (414)])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 rt8 rt14 rt17 rt18 rt19 rt24 k_4 arg0 a2 m4 call6 g9 a12 call13 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hsa_7 hlg_8 hga_9 hcall_1 hp_13 hcm_14 hsa_15 hsa_16 hsa_17 hgm_18 hcall_2 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt8
  let rt11 := rt10
  let rt15 := rt14
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_WSGIRequestHandler_handle_L110_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt11 rt14 rt15 rt17 rt18 rt19 rt20 rt24 k_4 arg0 a2 m4 .null call6 g9 a12 call13 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py___getattr___L154_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "__version__") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "__version__", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.2") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py___getattr___L154_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_demo_app_L133_code k_1 k_3 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "io" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt2 k_1 k_3 k_7 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_simple_server_py_demo_app_L133_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_3 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt13 : Rt) (rt16 : Rt) (rt21 : Rt) (k_1 : Val) (k_5 : Val) (k_7 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (mod5 : Val) (impv7 : Val) (m10 : Val) (call12 : Val) (callkw15 : Val) (m18 : Val) (call20 : Val) (res24 : Val) (arg1 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_util_py_request_uri_L57_code k_1 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "application_uri" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.parse" (k_1) (Val.int 0) (rt4) (rt6) (mod5)) →
    (ConcreteExtIsLazyImport ext (mod5) (rt6) (rt6) false) →
    (ConcreteExtImportFrom ext (mod5) "quote" (rt6) (rt8) (impv7)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt8) (arg0) "get" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str "PATH_INFO", .str ""])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (kwNames (k_5) (rt13) = .ok kw14 (rt13)) →
    (ConcreteExtCall2 ext (impv7) ((withSelf (.null) [call12, .str "/;=,", .str "latin1"])) (kw14) (rt13) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt16) (arg0) "get" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.str "SCRIPT_NAME"])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    (ConcreteBinOp2 (rt21) 13 (call3) (callkw15) (res24)) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt21) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (res24) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt4 rt6 rt8 rt13 rt16 rt21 k_1 k_5 k_7 g1 arg0 call3 mod5 impv7 m10 call12 callkw15 m18 call20 res24 arg1 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 him_8 hlz_9 hif_10 hp_11 hgm_12 hcall_1 hp_16 hp_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 htr_28 hbo_29 hp_30 htr_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt8
  let rt17 := rt16
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_util_py_request_uri_L57_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt16 rt17 rt21 rt23 rt25 rt27 k_1 k_5 k_7 g1 arg0 call3 mod5 impv7 m10 .null call12 callkw15 m18 .null call20 res24 arg1 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_8 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_9) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (rt22 : Rt) (rt29 : Rt) (rt34 : Rt) (rt39 : Rt) (rt44 : Rt) (rt46 : Rt) (rt48 : Rt) (rt50 : Rt) (rt55 : Rt) (rt57 : Rt) (rt62 : Rt) (rt64 : Rt) (rt71 : Rt) (rt73 : Rt) (rt82 : Rt) (k_15 : Val) (k_24 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (res14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (call33 : Val) (m36 : Val) (call38 : Val) (m41 : Val) (call43 : Val) (mod45 : Val) (impv47 : Val) (impv49 : Val) (m52 : Val) (call54 : Val) (call56 : Val) (m59 : Val) (call61 : Val) (call63 : Val) (m66 : Val) (g68 : Val) (call70 : Val) (call72 : Val) (res74 : Val) (m79 : Val) (call81 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_util_py_setup_testing_defaults_L111_code k_15 k_24)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "setdefault" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "SERVER_NAME", .str "127.0.0.1"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "setdefault" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "SERVER_PROTOCOL", .str "HTTP/1.0"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "setdefault" (m12)) →
    (ConcreteBinOp2 (rt10) 26 (arg0) (.str "SERVER_NAME") (res14)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "HTTP_HOST", res14])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (arg0) "setdefault" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "REQUEST_METHOD", .str "GET"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteContains (rt22) (arg0) (.str "SCRIPT_NAME") true) →
    (ConcreteMethodRead (rt22) (arg0) "setdefault" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str "wsgi.version", k_24])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "setdefault" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.str "wsgi.run_once", Val.int 0])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteMethodRead (rt34) (arg0) "setdefault" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [.str "wsgi.multithread", Val.int 0])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteMethodRead (rt39) (arg0) "setdefault" (m41)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [.str "wsgi.multiprocess", Val.int 0])) ([]) (rt39) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "io" (k_15) (Val.int 0) (rt44) (rt46) (mod45)) →
    (ConcreteExtIsLazyImport ext (mod45) (rt46) (rt46) false) →
    (ConcreteExtImportFrom ext (mod45) "StringIO" (rt46) (rt48) (impv47)) →
    (1 < f.fast.size) →
    (ConcreteExtIsLazyImport ext (mod45) (rt48) (rt48) false) →
    (ConcreteExtImportFrom ext (mod45) "BytesIO" (rt48) (rt50) (impv49)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt50) (arg0) "setdefault" (m52)) →
    (ConcreteExtCall2 ext (impv49) ((withSelf (.null) [])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.str "wsgi.input", call54])) ([]) (rt55) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteMethodRead (rt57) (arg0) "setdefault" (m59)) →
    (ConcreteExtCall2 ext (impv47) ((withSelf (.null) [])) ([]) (rt57) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteExtCall2 ext (m59) ((withSelf (.null) [.str "wsgi.errors", call61])) ([]) (rt62) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteMethodRead (rt64) (arg0) "setdefault" (m66)) →
    (ConcreteGlobalRead (rt64) f "guess_scheme" (g68)) →
    (ConcreteExtCall2 ext (g68) ((withSelf (.null) [arg0])) ([]) (rt64) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [.str "wsgi.url_scheme", call70])) ([]) (rt71) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteBinOp2 (rt73) 26 (arg0) (.str "wsgi.url_scheme") (res74)) →
    (ConcreteCompare 88 (res74) (.str "http") (.bool true)) →
    (ConcreteMethodRead (rt73) (arg0) "setdefault" (m79)) →
    (ConcreteExtCall2 ext (m79) ((withSelf (.null) [.str "SERVER_PORT", .str "80"])) ([]) (rt73) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 102) f none rt = .ok (.none) { rt82 with pyRecursionRemaining := (rt82).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt10 rt17 rt22 rt29 rt34 rt39 rt44 rt46 rt48 rt50 rt55 rt57 rt62 rt64 rt71 rt73 rt82 k_15 k_24 arg0 m2 call4 m7 call9 m12 res14 call16 m19 call21 m26 call28 m31 call33 m36 call38 m41 call43 mod45 impv47 impv49 m52 call54 call56 m59 call61 call63 m66 g68 call70 call72 res74 m79 call81 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hgm_11 hbo_12 hcall_2 hp_16 hgm_17 hcall_3 hp_21 hct_22 hgm_23 hcall_4 hp_27 hgm_28 hcall_5 hp_32 hgm_33 hcall_6 hp_37 hgm_38 hcall_7 hp_42 him_43 hlz_44 hif_45 hp_46 hlz_47 hif_48 hp_49 hgm_50 hcall_8 hp_54 hcall_9 hp_58 hgm_59 hcall_10 hp_63 hcall_11 hp_67 hgm_68 hlg_69 hcall_12 hp_73 hcall_13 hp_77 hbo_78 hcm_79 hgm_80 hcall_14 hp_84
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt15 := rt11
  let rt18 := rt17
  let rt24 := rt22
  let rt25 := rt24
  let rt30 := rt29
  let rt35 := rt34
  let rt40 := rt39
  let rt51 := rt50
  let rt58 := rt57
  let rt65 := rt64
  let rt69 := rt65
  let rt75 := rt73
  let rt76 := rt75
  let rt78 := rt76
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_util_py_setup_testing_defaults_L111_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt18 rt22 rt24 rt25 rt29 rt30 rt34 rt35 rt39 rt40 rt44 rt46 rt48 rt50 rt51 rt55 rt57 rt58 rt62 rt64 rt65 rt69 rt71 rt73 rt75 rt76 rt78 rt82 k_15 k_24 arg0 m2 .null call4 m7 .null call9 m12 .null res14 call16 m19 .null call21 m26 .null call28 m31 .null call33 m36 .null call38 m41 .null call43 mod45 impv47 impv49 m52 .null call54 call56 m59 .null call61 call63 m66 .null g68 call70 call72 res74 m79 .null call81
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_37 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_42 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_43 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_44) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_45) hp_46 (concreteOMExt2_isLazyImport_of_ext P ext hlz_47) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_48) hp_49 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_54 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_58 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_59) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_63 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_67 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_68) (concrete_loadGlobal_of_read _ _ _ _ hlg_69) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_73 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_77 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_78) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_79) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_84

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_10 : Val) (k_31 : Val) (k_32 : Val) (k_33 : Val) (k_34 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_environ_L295_code k_10 k_31 k_32 k_33 k_34)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "assert_" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_10 k_31 k_32 k_33 k_34 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_environ_L295_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_10 k_31 k_32 k_33 k_34 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_headers_L386_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "assert_" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_headers_L386_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt17 : Rt) (rt23 : Rt) (rt27 : Rt) (rt35 : Rt) (rt39 : Rt) (rt51 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (res10 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (cmp19 : Val) (res20 : Val) (call22 : Val) (g24 : Val) (call26 : Val) (g28 : Val) (cmp31 : Val) (res32 : Val) (call34 : Val) (g36 : Val) (call38 : Val) (g42 : Val) (a45 : Val) (res46 : Val) (g48 : Val) (call50 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_status_L372_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "check_string_type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "Status"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "split" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.none, Val.int 1])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (call8) (Val.int 0) (res10)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "assert_" (g12)) →
    (ConcreteGlobalRead (rt9) f "len" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [res10])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 72 (call16) (Val.int 3) (cmp19)) →
    (ConcreteBinOp2 (rt17) 6 (.str "Status codes must be three characters: %r") (res10) (res20)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [cmp19, res20])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "int" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [res10])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "assert_" (g28)) →
    (ConcreteCompare 172 (call26) (Val.int 100) (cmp31)) →
    (ConcreteBinOp2 (rt27) 6 (.str "Status code is invalid: %r") (call26) (res32)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [cmp31, res32])) ([]) (rt27) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "len" (g36)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [call3])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteCompare 18 (call38) (Val.int 4) (.bool true)) →
    (ConcreteGlobalRead (rt39) f "warnings" (g42)) →
    (ConcreteAttrRead2 (rt39) (g42) "warn" (a45)) →
    (ConcreteBinOp2 (rt39) 6 (.str "The status string (%r) should be a three-digit integer followed by a single space and a status explanation") (call3) (res46)) →
    (ConcreteGlobalRead (rt39) f "WSGIWarning" (g48)) →
    (ConcreteExtCall2 ext (a45) ((withSelf (.null) [res46, g48])) ([]) (rt39) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt4 rt9 rt17 rt23 rt27 rt35 rt39 rt51 g1 arg0 call3 m6 call8 res10 g12 g14 call16 cmp19 res20 call22 g24 call26 g28 cmp31 res32 call34 g36 call38 g42 a45 res46 g48 call50 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hbo_12 hp_13 hlg_14 hlg_15 hcall_2 hp_19 hcm_20 hbo_21 hcall_3 hp_25 hlg_26 hcall_4 hp_30 hp_31 hlg_32 hcm_33 hbo_34 hcall_5 hp_38 hlg_39 hcall_6 hp_43 hcm_44 hlg_45 hga_46 hbo_47 hlg_48 hcall_7 hp_52
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt17
  let rt21 := rt18
  let rt25 := rt23
  let rt29 := rt27
  let rt30 := rt29
  let rt33 := rt30
  let rt37 := rt35
  let rt40 := rt39
  let rt43 := rt40
  let rt44 := rt43
  let rt47 := rt44
  let rt49 := rt47
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_wsgiref_validate_py_check_status_L372_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 rt30 rt33 rt35 rt37 rt39 rt40 rt43 rt44 rt47 rt49 rt51 g1 arg0 call3 m6 .null call8 res10 g12 g14 call16 cmp19 res20 call22 g24 call26 g28 cmp31 res32 call34 g36 call38 g42 a45 res46 g48 call50
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_43 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_44) (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_52

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_domreg_py__parse_feature_string_L82_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 18 (Val.int 0) (call8) (.bool false)) →
    (ConcreteGlobalRead (rt9) f "tuple" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt9 rt15 arg0 m2 call4 g6 call8 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 hcm_15 hlg_16 hcall_2 hp_20
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt7 := rt5
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_domreg_py__parse_feature_string_L82_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt15 arg0 m2 .null call4 g6 call8 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt19 : Rt) (k_3 : Val) (mod1 : Val) (g3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g14 : Val) (res16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_domreg_py_getDOMImplementation_L39_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "os" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "well_known_implementations" (g3)) →
    (ConcreteMethodRead (rt2) (g3) "get" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt9) (call8) false) →
    (ConcreteTruthy (rt9) (arg0) true) →
    (ConcreteGlobalRead (rt9) f "registered" (g14)) →
    (ConcreteBinOp2 (rt9) 26 (g14) (arg0) (res16)) →
    (ConcreteExtCall2 ext (res16) ((withSelf (.null) [])) ([]) (rt9) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt2 rt9 rt19 k_3 mod1 g3 m6 arg0 call8 g14 res16 call18 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hp_10 htr_11 htr_12 hlg_13 hbo_14 hcall_1 hp_18
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_domreg_py_getDOMImplementation_L39_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt19 k_3 mod1 g3 m6 .null arg0 call8 g14 res16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (rt24 : Rt) (rt25 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (m14 : Val) (call16 : Val) (a19 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseFile_L198_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getParser" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg1) "read" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.int (16384)])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteMethodRead (rt10) (call4) "Parse" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.bytes [], .bool true])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrRead2 (rt17) (arg0) "document" (a19)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt17) (arg0) "reset" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_parser" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (a19) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt10 rt17 rt24 rt25 arg0 m2 call4 arg1 m7 call9 m14 call16 a19 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 htr_15 hgm_16 hcall_2 hp_20 hga_21 hp_22 hgm_23 hcall_3 hp_27 hsa_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseFile_L198_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt13 rt17 rt18 rt20 rt24 rt25 arg0 m2 .null call4 arg1 m7 .null call9 m14 .null call16 a19 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt14 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (arg2 : Val) (a18 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_element_handler_L350_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "document" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "createElement" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_append_child" (g8)) →
    (ConcreteAttrRead2 (rt7) (arg0) "curNode" (a11)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [a11, call6])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "curNode" (call6)) →
    (ConcreteTruthy (rt14) (arg2) false) →
    (ConcreteAttrRead2 (rt14) (arg0) "document" (a18)) →
    (ConcreteAttrRead2 (rt14) (a18) "documentElement" (a20)) →
    (((((if pyIs (rt14) (call6) (a20) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 rt13 rt14 arg0 a2 m4 arg1 call6 g8 a11 call12 arg2 a18 a20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hlg_10 hga_11 hcall_1 hp_15 hsa_16 htr_17 hga_18 hga_19 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_element_handler_L350_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt13 rt14 rt16 rt17 rt19 arg0 a2 m4 .null arg1 call6 g8 a11 call12 arg2 a18 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) hp_20

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (arg2 : Val) (a5 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_xml_decl_handler_L440_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "document" (a2)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) "version" (arg1)) →
    (ConcreteAttrRead2 (rt3) (arg0) "document" (a5)) →
    (ConcreteAttrWrite (rt3) (rt6) (a5) "encoding" (arg2)) →
    (ConcreteCompare 188 (arg3) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt3 rt6 arg1 arg0 a2 arg2 a5 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hsa_5 hga_6 hsa_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_ExpatBuilder_xml_decl_handler_L440_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt6 rt7 arg1 arg0 a2 arg2 a5 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_8)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt15 : Rt) (arg1 : Val) (a2 : Val) (g3 : Val) (arg0 : Val) (g9 : Val) (m12 : Val) (arg2 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder___init___L602_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DOCUMENT_NODE" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "originalDocument" (arg1)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "context" (arg1)) →
    (ConcreteGlobalRead (rt8) f "ExpatBuilder" (g9)) →
    (ConcreteMethodRead (rt8) (g9) "__init__" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg0, arg2])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt7 rt8 rt15 arg1 a2 g3 arg0 g9 m12 arg2 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hlg_4 hcm_5 hsa_6 hsa_7 hlg_8 hgm_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder___init___L602_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt8 rt10 rt11 rt15 arg1 a2 g3 arg0 g9 m12 .null arg2 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg3 : Val) (g1 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg4 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder_external_entity_ref_handler_L687_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_FRAGMENT_BUILDER_INTERNAL_SYSTEM_ID" (g1)) →
    (ConcreteCompare 88 (arg3) (g1) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ExpatBuilder" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "external_entity_ref_handler" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt11 arg3 g1 g5 m8 arg0 arg1 arg2 arg4 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcm_6 hlg_7 hgm_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder_external_entity_ref_handler_L687_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 arg3 g1 g5 m8 .null arg0 arg1 arg2 arg4 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt17 : Rt) (rt26 : Rt) (rt33 : Rt) (arg1 : Val) (arg0 : Val) (m3 : Val) (call5 : Val) (a8 : Val) (a10 : Val) (m14 : Val) (call16 : Val) (g18 : Val) (res20 : Val) (m23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder_parseString_L620_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_source" (arg1)) →
    (ConcreteMethodRead (rt1) (arg0) "getParser" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "originalDocument" (a8)) →
    (ConcreteAttrRead2 (rt6) (a8) "doctype" (a10)) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt6) (a10) false) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "_getNSattrs" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "_FRAGMENT_BUILDER_TEMPLATE" (g18)) →
    (ConcreteBinOp2 ({ rt17 with heap := (rt17).heap.push (.tuple ([.str "", .str "", call16] : List Val).toArray) }) 6 (g18) (.ref (rt17).heap.size) (res20)) →
    (7 < f.fast.size) →
    (ConcreteMethodRead ({ rt17 with heap := (rt17).heap.push (.tuple ([.str "", .str "", call16] : List Val).toArray) }) (call5) "Parse" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [res20, .bool true])) ([]) ({ rt17 with heap := (rt17).heap.push (.tuple ([.str "", .str "", call16] : List Val).toArray) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrRead2 (rt26) (arg0) "fragment" (a28)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt26) (arg0) "reset" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (a28) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt1 rt6 rt17 rt26 rt33 arg1 arg0 m3 call5 a8 a10 m14 call16 g18 res20 m23 call25 a28 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hga_10 hp_11 hp_12 htr_13 hp_14 hgm_15 hcall_1 hp_19 hp_20 hlg_21 hbo_22 hp_23 hgm_24 hcall_2 hp_28 hga_29 hp_30 hgm_31 hcall_3 hp_35
  let rt2 := rt1
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt19 := rt17
  let rt21 := { rt19 with heap := (rt19).heap.push (.tuple ([.str "", .str "", call16] : List Val).toArray) }
  let rt22 := rt21
  let rt27 := rt26
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_FragmentBuilder_parseString_L620_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt9 rt12 rt13 rt17 rt19 rt21 rt22 rt26 rt27 rt29 rt33 arg1 arg0 m3 .null call5 a8 a10 m14 .null call16 g18 res20 m23 .null call25 a28 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (a10 : Val) (g11 : Val) (a16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Namespaces_end_element_handler_L788_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curNode" (a2)) →
    (2 < f.fast.size) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str " ") false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "nodeName" (a6)) →
    (ConcreteCompare 88 (a6) (arg1) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "namespaceURI" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "EMPTY_NAMESPACE" (g11)) →
    (ConcreteCompare 88 (a10) (g11) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "parentNode" (a16)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (arg0) "curNode" (a16)) →
    (ConcreteMethodRead (rt17) (arg0) "_finish_end_element" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [a2])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt17 rt22 arg0 a2 arg1 a6 a10 g11 a16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hct_4 hga_5 hcm_6 hga_7 hlg_8 hcm_9 hga_10 hsa_11 hgm_12 hcall_0 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Namespaces_end_element_handler_L788_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 rt15 rt17 rt18 rt22 arg0 a2 arg1 a6 a10 g11 a16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt15 : Rt) (rt21 : Rt) (rt22 : Rt) (k_3 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (arg0 : Val) (a14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (a24 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Namespaces_start_element_handler_L735_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str " ") false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "EMPTY_NAMESPACE" (g3)) →
    (3 < f.fast.size) →
    (6 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "EMPTY_PREFIX" (g5)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "minidom" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "Element" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [arg1, g3, g5, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "document" (a14)) →
    (ConcreteAttrWrite (rt12) (rt15) (call11) "ownerDocument" (a14)) →
    (ConcreteGlobalRead (rt15) f "_append_child" (g16)) →
    (ConcreteAttrRead2 (rt15) (arg0) "curNode" (a19)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [a19, call11])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "curNode" (call11)) →
    (ConcreteAttrRead2 (rt22) (arg0) "_ns_ordered_prefixes" (a24)) →
    (ConcreteTruthy (rt22) (a24) false) →
    (ConcreteTruthy (rt22) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt12 rt15 rt21 rt22 k_3 arg1 g3 g5 g7 a10 call11 arg0 a14 g16 a19 call20 a24 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hct_3 hlg_4 hp_5 hp_6 hp_7 hlg_8 hp_9 hlg_10 hga_11 hcall_0 hp_15 hp_16 hga_17 hsa_18 hlg_19 hga_20 hcall_1 hp_24 hsa_25 hga_26 htr_27 htr_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt12
  let rt17 := rt15
  let rt18 := rt17
  let rt23 := rt22
  let rt26 := rt23
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Namespaces_start_element_handler_L735_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt17 rt18 rt21 rt22 rt23 rt26 rt28 k_3 arg1 g3 g5 g7 a10 call11 arg0 a14 g16 a19 call20 a24 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Rejecter_end_element_handler_L543_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_level" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_level" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a6) (Val.int 1) (res7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_level" (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt9 arg0 a2 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hbo_4 hsa_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Rejecter_end_element_handler_L543_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 arg0 a2 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Skipper_end_element_handler_L562_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_level" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py_Skipper_end_element_handler_L562_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py__parse_ns_name_L115_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (.str " ") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_expatbuilder_py__parse_ns_name_L115_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minicompat_py_NodeList_item_L53_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minicompat_py_NodeList_item_L53_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Attr__set_prefix_L417_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "namespaceURI" (a2)) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (.str "xmlns") (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_prefix" (arg1)) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt5) (arg0) "localName" (a7)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "ownerElement" (a9)) →
    (ConcreteTruthy (rt5) (a9) false) →
    (ConcreteAttrWrite (rt5) (rt12) (arg0) "name" (a7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 25) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt5 rt12 arg0 a2 arg1 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hcm_4 hsa_5 hp_6 hga_7 hp_8 hga_9 htr_10 hsa_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Attr__set_prefix_L417_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt6 rt8 rt11 rt12 arg0 a2 arg1 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (a10 : Val) (a12 : Val) (res15 : Val) (cv13 : String) (cv17 : String) (cv19 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData___repr___L1052_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 148 (call5) (Val.int 10) (.bool false)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "__class__" (a10)) →
    (ConcreteAttrRead2 (rt6) (a10) "__name__" (a12)) →
    (ConcreteExtStr ext (a12) (rt6) (rt14) (.str cv13)) →
    (ConcreteBinOp2 (rt14) 26 (a2) (k_4) (res15)) →
    (ConcreteExtRepr ext (res15) (rt14) (rt18) (.str cv17)) →
    (ConcreteExtStr ext (.str "") (rt18) (rt20) (.str cv19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.str (String.join (([Val.str "<DOM ", Val.str cv13, Val.str " node \"", Val.str cv17, Val.str cv19, Val.str "\">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt14 rt18 rt20 k_4 arg0 a2 g3 call5 a10 a12 res15 cv13 cv17 cv19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hcall_0 hp_7 hcm_8 hp_9 hga_10 hga_11 hst_12 hbo_13 hrp_14 hst_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData___repr___L1052_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt11 rt14 rt16 rt18 rt20 k_4 arg0 a2 g3 call5 a10 a12 res15 cv13 cv17 cv19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_14) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_15)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_deleteData_L1082_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (call7) (.bool false)) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteTruthy (rt8) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt8 arg1 g3 arg0 a6 call7 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 hcm_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_deleteData_L1082_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt14 arg1 g3 arg0 a6 call7 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_insertData_L1073_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (call7) (.bool false)) →
    (ConcreteTruthy (rt8) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt8 arg1 g3 arg0 a6 call7 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 htr_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_insertData_L1073_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 arg1 g3 arg0 a6 call7 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (arg2 : Val) (a14 : Val) (res15 : Val) (sl17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_substringData_L1061_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (call7) (.bool false)) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt8) (arg0) "data" (a14)) →
    (ConcreteBinOp2 (rt8) 0 (arg1) (arg2) (res15)) →
    (ConcreteGetItem ({ rt8 with heap := (rt8).heap.push (.slice (arg1) (res15) .none) }) (a14) (.ref (rt8).heap.size) (sl17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (sl17) { { rt8 with heap := (rt8).heap.push (.slice (arg1) (res15) .none) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.slice (arg1) (res15) .none) }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt8 arg1 g3 arg0 a6 call7 arg2 a14 res15 sl17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 hcm_11 hga_12 hbo_13 hgi_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt16 := rt13
  let rt18 := { rt16 with heap := (rt16).heap.push (.slice (arg1) (res15) .none) }
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_CharacterData_substringData_L1061_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt13 rt16 rt18 arg1 g3 arg0 a6 call7 arg2 a14 res15 sl17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt18 : Rt) (rt29 : Rt) (rt33 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (call17 : Val) (a20 : Val) (m22 : Val) (a25 : Val) (a27 : Val) (call28 : Val) (g30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Element_setAttributeNode_L800_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "ownerElement" (a2)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.none, arg0] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (a2) true) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.none, arg0] : List Val).toArray) }) (arg0) "_ensure_attributes" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.none, arg0] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "_attrs" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "get" (m13)) →
    (ConcreteAttrRead2 (rt9) (arg1) "name" (a16)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [a16, .none])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call17 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt18) (arg0) "_attrsNS" (a20)) →
    (ConcreteMethodRead (rt18) (a20) "get" (m22)) →
    (ConcreteAttrRead2 (rt18) (arg1) "namespaceURI" (a25)) →
    (ConcreteAttrRead2 (rt18) (arg1) "localName" (a27)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.ref (rt18).heap.size, .none])) ([]) ({ rt18 with heap := (rt18).heap.push (.tuple ([a25, a27] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call28 : Val) = Val.none) →
    (ConcreteGlobalRead (rt29) f "_set_attribute_node" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [arg0, arg1])) ([]) (rt29) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (((((if pyIs (rt33) (call17) (arg1) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (call17) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt9 rt18 rt29 rt33 arg1 a2 arg0 m6 call8 a11 m13 a16 call17 a20 m22 a25 a27 call28 g30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hgm_4 hcall_0 hp_8 hga_9 hgm_10 hga_11 hcall_1 hp_15 hp_16 hp_17 hga_18 hgm_19 hga_20 hga_21 hcall_2 hp_25 hp_26 hp_27 hlg_28 hcall_3 hp_32 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := { rt1 with heap := (rt1).heap.push (.tuple ([.none, arg0] : List Val).toArray) }
  let rt5 := rt4
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt19 := rt18
  let rt21 := rt19
  let rt24 := rt21
  let rt26 := rt24
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Element_setAttributeNode_L800_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt10 rt12 rt15 rt18 rt19 rt21 rt24 rt26 rt29 rt31 rt33 arg1 a2 arg0 m6 .null call8 a11 m13 .null a16 call17 a20 m22 .null a25 a27 call28 g30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 hp_33

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_appendChild_L117_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "nodeType" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_appendChild_L117_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_insertBefore_L85_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "nodeType" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_insertBefore_L85_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_normalize_L182_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "childNodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_normalize_L182_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_replaceChild_L134_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "DOCUMENT_FRAGMENT_NODE" (a4)) →
    (ConcreteCompare 88 (a2) (a4) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_child_node_types" (a10)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) (a8) true) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt arg1 a2 arg0 a4 a8 a10 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hga_4 hcm_5 hga_6 hga_7 hct_8 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_replaceChild_L134_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt9 rt12 arg1 a2 arg0 a4 a8 a10 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) hp_9

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (rt24 : Rt) (k_3 : Val) (arg3 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (m16 : Val) (arg1 : Val) (arg2 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_toprettyxml_L52_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg3 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "StringIO" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "nodeType" (a8)) →
    (ConcreteGlobalRead (rt6) f "Node" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "DOCUMENT_NODE" (a12)) →
    (ConcreteCompare 88 (a8) (a12) (.bool false)) →
    (ConcreteMethodRead (rt6) (arg0) "writexml" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call5, .str "", arg1, arg2])) ([]) (rt6) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call5) "getvalue" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 rt19 rt24 k_3 arg3 g1 a4 call5 arg0 a8 g9 a12 m16 arg1 arg2 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hp_11 hga_12 hlg_13 hga_14 hcm_15 hgm_16 hcall_1 hp_20 hgm_21 hcall_2 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py_Node_toprettyxml_L52_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt19 rt20 rt24 k_3 arg3 g1 a4 call5 arg0 a8 g9 a12 m16 .null arg1 arg2 call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (rt21 : Rt) (rt22 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (arg1 : Val) (a11 : Val) (a13 : Val) (a16 : Val) (a18 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py__set_attribute_node_L954_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_clear_id_cache" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (arg0) "_ensure_attributes" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "_attrs" (a11)) →
    (ConcreteAttrRead2 (rt9) (arg1) "name" (a13)) →
    (ConcreteSetItem (rt9) (rt14) (a11) (a13) (arg1)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_attrsNS" (a16)) →
    (ConcreteAttrRead2 (rt14) (arg1) "namespaceURI" (a18)) →
    (ConcreteAttrRead2 (rt14) (arg1) "localName" (a20)) →
    (ConcreteSetItem ({ rt14 with heap := (rt14).heap.push (.tuple ([a18, a20] : List Val).toArray) }) (rt21) (a16) (.ref (rt14).heap.size) (arg1)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg1) "ownerElement" (arg0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt4 rt9 rt14 rt21 rt22 g1 arg0 call3 m6 call8 arg1 a11 a13 a16 a18 a20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hga_12 hga_13 hsi_14 hga_15 hga_16 hga_17 hsi_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bs.w22bs_Lib_xml_dom_minidom_py__set_attribute_node_L954_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt12 rt14 rt15 rt17 rt19 rt21 rt22 g1 arg0 call3 m6 .null call8 arg1 a11 a13 a16 a18 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (arg1 : Val) (m11 : Val) (a14 : Val) (res15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_CDATASection_writexml_L1235_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "find" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "]]>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteCompare 188 (call6) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt7) (arg1) "write" (m11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "data" (a14)) →
    (ConcreteBinOp2 (rt7) 6 (.str "<![CDATA[%s]]>") (a14) (res15)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [res15])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt7 rt18 arg0 a2 m4 call6 arg1 m11 a14 res15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hcm_8 hgm_9 hga_10 hbo_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_CDATASection_writexml_L1235_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt13 rt16 rt18 arg0 a2 m4 .null call6 arg1 m11 .null a14 res15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_CharacterData_replaceData_L1092_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (call7) (.bool false)) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteTruthy (rt8) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt8 arg1 g3 arg0 a6 call7 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 hcm_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_CharacterData_replaceData_L1092_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt14 arg1 g3 arg0 a6 call7 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_DOMImplementation_createDocument_L1447_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_DOMImplementation_createDocument_L1447_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_DocumentType_cloneNode_L1341_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "ownerDocument" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_DocumentType_cloneNode_L1341_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt23 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (g17 : Val) (m20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_appendChild_L1627_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_child_node_types" (a4)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "parentNode" (a8)) →
    ((a8 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "ELEMENT_NODE" (a14)) →
    (ConcreteCompare 88 (a10) (a14) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g17)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g17) "appendChild" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt23 arg1 a2 arg0 a4 a8 a10 g11 a14 g17 m20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hct_4 hga_5 hp_6 hga_7 hlg_8 hga_9 hcm_10 hlg_11 hgm_12 hcall_0 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_appendChild_L1627_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt15 rt18 rt19 rt23 arg1 a2 arg0 a4 a8 a10 g11 a14 g17 m20 .null call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt20 : Rt) (arg1 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (g17 : Val) (arg2 : Val) (arg0 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_importNode_L1823_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "DOCUMENT_NODE" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "DOCUMENT_TYPE_NODE" (a14)) →
    (ConcreteCompare 88 (a10) (a14) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_clone_node" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1, arg2, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt20 arg1 a2 g3 a6 a10 g11 a14 g17 arg2 arg0 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hlg_4 hga_5 hcm_6 hga_7 hlg_8 hga_9 hcm_10 hlg_11 hcall_0 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_importNode_L1823_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 rt15 rt18 rt20 arg1 a2 g3 a6 a10 g11 a14 g17 arg2 arg0 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt27 : Rt) (rt28 : Rt) (rt29 : Rt) (rt30 : Rt) (rt39 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (arg2 : Val) (g15 : Val) (a20 : Val) (g21 : Val) (a24 : Val) (arg3 : Val) (a32 : Val) (g33 : Val) (a36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_renameNode_L1846_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "ownerDocument" (a2)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg0) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "nodeType" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "ELEMENT_NODE" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "ATTRIBUTE_NODE" (a12)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (a4) true) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) f "EMPTY_NAMESPACE" (g15)) →
    (ConcreteCompare 119 (arg2) (g15) (.bool false)) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) (arg1) "nodeType" (a20)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) f "Node" (g21)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) (g21) "ATTRIBUTE_NODE" (a24)) →
    (ConcreteCompare 88 (a20) (a24) (.bool false)) →
    (6 < f.fast.size) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a12] : List Val).toArray) }) (rt27) (arg1) "prefix" (.none)) →
    (ConcreteAttrWrite (rt27) (rt28) (arg1) "_localName" (.none)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg1) "namespaceURI" (arg2)) →
    (ConcreteAttrWrite (rt29) (rt30) (arg1) "nodeName" (arg3)) →
    (ConcreteAttrRead2 (rt30) (arg1) "nodeType" (a32)) →
    (ConcreteGlobalRead (rt30) f "Node" (g33)) →
    (ConcreteAttrRead2 (rt30) (g33) "ELEMENT_NODE" (a36)) →
    (ConcreteCompare 88 (a32) (a36) (.bool true)) →
    (ConcreteAttrWrite (rt30) (rt39) (arg1) "tagName" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 50) f none rt = .ok (arg1) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt27 rt28 rt29 rt30 rt39 arg1 a2 arg0 a4 g5 a8 g9 a12 arg2 g15 a20 g21 a24 arg3 a32 g33 a36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hga_6 hlg_7 hga_8 hlg_9 hga_10 hct_11 hlg_12 hcm_13 hp_14 hp_15 hga_16 hlg_17 hga_18 hcm_19 hp_20 hsa_21 hsa_22 hsa_23 hsa_24 hga_25 hlg_26 hga_27 hcm_28 hsa_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := { rt11 with heap := (rt11).heap.push (.tuple ([a8, a12] : List Val).toArray) }
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt23 := rt22
  let rt25 := rt23
  let rt31 := rt30
  let rt34 := rt31
  let rt35 := rt34
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Document_renameNode_L1846_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt17 rt19 rt22 rt23 rt25 rt27 rt28 rt29 rt30 rt31 rt34 rt35 rt37 rt39 arg1 a2 arg0 a4 g5 a8 g9 a12 arg2 g15 a20 g21 a24 arg3 a32 g33 a36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_13) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_19) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_29)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_item_L1273_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_item_L1273_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text__get_wholeText_L1133_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }) (arg0) "previousSibling" (a4)) →
    (2 < f.fast.size) →
    ((a4 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }) (arg0) "nextSibling" (a6)) →
    (2 < f.fast.size) →
    ((a6 : Val) = Val.none) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }) (.str "") "join" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt11 arg0 a2 a4 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hp_5 hga_6 hp_7 hp_8 hgm_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := { rt1 with heap := (rt1).heap.push (.list ([a2] : List Val).toArray) }
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text__get_wholeText_L1133_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 arg0 a2 a4 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text_replaceWholeText_L1151_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parentNode" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text_replaceWholeText_L1151_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text_splitText_L1113_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py_Text_splitText_L1113_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__clear_id_cache_L1552_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "nodeType" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "DOCUMENT_NODE" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_id_cache" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "clear" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_id_search_stack" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt15 rt16 arg0 a2 g3 a6 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10 hsa_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__clear_id_cache_L1552_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt11 rt15 rt16 arg0 a2 g3 a6 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt38 : Rt) (rt44 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg2 : Val) (call6 : Val) (g10 : Val) (a13 : Val) (a15 : Val) (a17 : Val) (a19 : Val) (g20 : Val) (a23 : Val) (a27 : Val) (g28 : Val) (a31 : Val) (m35 : Val) (call37 : Val) (arg1 : Val) (g41 : Val) (call43 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__clone_node_L1903_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "ownerDocument" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "isSameNode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteGlobalRead (rt7) f "xml" (g10)) →
    (ConcreteAttrRead2 (rt7) (g10) "dom" (a13)) →
    (ConcreteAttrRead2 (rt7) (a13) "UserDataHandler" (a15)) →
    (ConcreteAttrRead2 (rt7) (a15) "NODE_IMPORTED" (a17)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "nodeType" (a19)) →
    (ConcreteGlobalRead (rt7) f "Node" (g20)) →
    (ConcreteAttrRead2 (rt7) (g20) "ELEMENT_NODE" (a23)) →
    (ConcreteCompare 88 (a19) (a23) (.bool false)) →
    (ConcreteAttrRead2 (rt7) (arg0) "nodeType" (a27)) →
    (ConcreteGlobalRead (rt7) f "Node" (g28)) →
    (ConcreteAttrRead2 (rt7) (g28) "DOCUMENT_FRAGMENT_NODE" (a31)) →
    (ConcreteCompare 88 (a27) (a31) (.bool true)) →
    (ConcreteMethodRead (rt7) (arg2) "createDocumentFragment" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [])) ([]) (rt7) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt38) (arg1) false) →
    (ConcreteGlobalRead (rt38) f "hasattr" (g41)) →
    (ConcreteExtCall2 ext (g41) ((withSelf (.null) [arg0, .str "_call_user_data_handler"])) ([]) (rt38) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteTruthy (rt44) (call43) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call37) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt7 rt38 rt44 arg0 a2 m4 arg2 call6 g10 a13 a15 a17 a19 g20 a23 a27 g28 a31 m35 call37 arg1 g41 call43 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 htr_9 hlg_10 hga_11 hga_12 hga_13 hp_14 hga_15 hlg_16 hga_17 hcm_18 hga_19 hlg_20 hga_21 hcm_22 hgm_23 hcall_1 hp_27 hp_28 htr_29 hlg_30 hcall_2 hp_34 htr_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt21 := rt18
  let rt22 := rt21
  let rt24 := rt22
  let rt26 := rt24
  let rt29 := rt26
  let rt30 := rt29
  let rt32 := rt30
  let rt34 := rt32
  let rt40 := rt38
  let rt42 := rt40
  let rt46 := rt44
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__clone_node_L1903_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt12 rt14 rt16 rt18 rt21 rt22 rt24 rt26 rt29 rt30 rt32 rt34 rt38 rt40 rt42 rt44 rt46 arg0 a2 m4 .null arg2 call6 g10 a13 a15 a17 a19 g20 a23 a27 g28 a31 m35 .null call37 arg1 g41 call43
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27 hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__nssplit_L1985_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str ":", Val.int 1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 88 (call8) (Val.int 2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call4) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 rt9 arg0 m2 call4 g6 call8 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_minidom_py__nssplit_L1985_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 arg0 m2 .null call4 g6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_pulldom_py_PullDOM_startElementNS_L57_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_pulldom_py_PullDOM_startElementNS_L57_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_pulldom_py_PullDOM_startElement_L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "document" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_pulldom_py_PullDOM_startElement_L118_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMBuilder_setFeature_L75_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "supportsFeature" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMBuilder_setFeature_L75_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMEntityResolver_resolveEntity_L215_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "DOMInputSource" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMEntityResolver_resolveEntity_L215_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMImplementationLS_createDOMBuilder_L373_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "MODE_SYNCHRONOUS" (a2)) →
    (ConcreteCompare 88 (arg1) (a2) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DOMBuilder" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt8 arg2 arg1 arg0 a2 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hcm_5 hlg_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_dom_xmlbuilder_py_DOMImplementationLS_createDOMBuilder_L373_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 arg2 arg1 arg0 a2 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementInclude_py__include_L132_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (Val.int 0) (call3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementInclude_py__include_L132_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt12 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt24 : Rt) (k_4 : Val) (arg1 : Val) (arg2 : Val) (g5 : Val) (arg0 : Val) (callkw8 : Val) (sm10 : Val) (sself11 : Val) (sm13 : Val) (sself14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (call23 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementInclude_py_default_loader_L87_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "xml") (.bool false)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "open" (g5)) →
    (kwNames (k_4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, .str "r", arg2])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 1) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 0) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call16) "read" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt9 rt12 rt15 rt17 rt22 rt24 k_4 arg1 arg2 g5 arg0 callkw8 sm10 sself11 sm13 sself14 call16 m19 call21 call23 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 htr_4 hlg_5 hp_6 hcall_0 hp_10 hls_11 hls_12 hcall_1 hp_16 hp_17 hgm_18 hcall_2 hp_22 hp_23 hcall_3 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementInclude_py_default_loader_L87_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt12 rt15 rt17 rt18 rt22 rt24 k_4 arg1 arg2 g5 arg0 callkw8 sm10 sself11 sm13 sself14 call16 m19 .null call21 call23 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt12 : Rt) (rt13 : Rt) (rt15 : Rt) (rt19 : Rt) (rt20 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_10 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (g8 : Val) (g10 : Val) (dv14 : Val) (fn18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementPath_py__prepare_tag_L112_code k_1 k_3 k_4 k_6 k_7 k_8 k_10)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg4)) } = rt4) →
    (4 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg5)) } = rt5) →
    (5 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg6)) } = rt6) →
    (6 < f.fast.size) →
    ({ (rt6) with heap := (rt6).heap.push (.cell (arg7)) } = rt7) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "isinstance" (g8)) →
    (ConcreteGlobalRead (rt7) f "str" (g10)) →
    (cellSet (Val.ref (rt1).heap.size) (g8) (rt7) = .ok () rt12) →
    (cellSet (Val.ref (rt2).heap.size) (g10) (rt12) = .ok () rt13) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt13) = .ok dv14 rt15) →
    ((dv14 : Val) ≠ Val.null) →
    (ConcreteCompare 88 (dv14) (.str "{*}*") (.bool true)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt15 with heap := (rt15).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn18 rt19) →
    ((setFuncAttrBody 8 (.ref (rt15).heap.size) (fn18) : RM Unit) (rt19) = .ok () rt20) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 27) f none rt = .ok (fn18) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt12 rt13 rt15 rt19 rt20 k_1 k_3 k_4 k_6 k_7 k_8 k_10 arg0 arg2 arg3 arg4 arg5 arg6 arg7 g8 g10 dv14 fn18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hlg_21 hlg_22 hp_23 hp_24 hp_25 hp_26 hcm_27 hp_28 hp_29 hp_30
  let rt9 := rt7
  let rt11 := rt9
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementPath_py__prepare_tag_L112_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt11 rt12 rt13 rt15 rt16 rt19 rt20 k_1 k_3 k_4 k_6 k_7 k_8 k_10 arg0 arg2 arg3 arg4 arg5 arg6 arg7 g8 g10 dv14 fn18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) hp_23 hp_24 hp_25 hp_26 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_27) hp_28 hp_29 hp_30

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt9 : Rt) (k_3 : Val) (k_4 : Val) (k_6 : Val) (k_7 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (ev3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementPath_py_prepare_descendant_L183_code k_3 k_4 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    (ConcreteExtCall2Err ext (arg0) ((withSelf (.null) [])) ([]) (rt2) (rt4) (ev3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 7 } (ev3) (rt4))) f "StopIteration" (g5)) →
    (checkExceptTypeValid (g5) (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 7 } (ev3) (rt4))) = .ok () rt7) →
    (givenMatches (ev3) 8 (g5) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 7 } (ev3) (rt4)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 7 } (ev3) (rt4)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt1 rt2 rt4 rt7 rt9 k_3 k_4 k_6 k_7 arg3 arg4 arg0 ev3 g5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hcall_0 hlg_10 hp_11 hp_12
  let rt6 := setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 7 } (ev3) (rt4))
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementPath_py_prepare_descendant_L183_wp) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt7 rt9 k_3 k_4 k_6 k_7 arg3 arg4 arg0 ev3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concreteExtCall2Err_methodParts hcall_0 _) (concreteExtCall2Err_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_err P ext ctx hcall_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (k_5 : Val) (arg1 : Val) (res1 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_find_L600_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (k_1) (res1)) →
    (ConcreteCompare 88 (res1) (.str "/") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "find" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt11 k_1 k_5 arg1 res1 arg0 a6 m8 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_find_L600_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 k_1 k_5 arg1 res1 arg0 a6 m8 .null arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (k_5 : Val) (arg1 : Val) (res1 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_findall_L646_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (k_1) (res1)) →
    (ConcreteCompare 88 (res1) (.str "/") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "findall" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt11 k_1 k_5 arg1 res1 arg0 a6 m8 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_findall_L646_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 k_1 k_5 arg1 res1 arg0 a6 m8 .null arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard178_bridge_count : Nat := 75
def shard178_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard178_bridge_thm : shard178_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-178"
    pyFile := "Lib/wave.py"
    pyFns := ["libBridgesExt_shard_178"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (52 ok, 23 err; 32 pure, 43 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt178.lean"
    status := .proven
    prop := ``shard178_bridge_spec
    thm := some ``shard178_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt178
