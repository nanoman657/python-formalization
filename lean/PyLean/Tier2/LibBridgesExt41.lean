import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17n
import PyLean.Bytecode.Wave17o
import PyLean.Bytecode.Wave17p
import PyLean.Bytecode.Wave17q
import PyLean.Bytecode.Wave17r

/-!
PyLean.Tier2.LibBridgesExt41 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 41, 64 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt41

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt18 : Rt) (rt25 : Rt) (k_3 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (callkw12 : Val) (m15 : Val) (call17 : Val) (m22 : Val) (call24 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context_create_decimal_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "Decimal" (g9)) →
    (kwNames (k_3) (rt6) = .ok kw11 (rt6)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg1, arg0])) (kw11) (rt6) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (callkw12) "_isnan" (m15)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteMethodRead (rt18) (callkw12) "_fix" (m22)) →
    (ConcreteExtCall ext (m22) ((withSelf (.null) [arg0])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt6 rt13 rt18 rt25 k_3 g1 arg1 g3 call5 g9 arg0 callkw12 m15 call17 m22 call24 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hp_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 htr_21 hgm_22 hcall_3 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt13
  let rt20 := rt18
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context_create_decimal_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt13 rt14 rt18 rt20 rt21 rt25 k_3 g1 arg1 g3 call5 g9 arg0 callkw12 m15 .null call17 m22 .null call24 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_26

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (m7 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (callkw10 : Val) (g12 : Val) (kw3 : List String) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context_power_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_convert_other" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "__pow__" (m7)) →
    (kwNames (k_2) (rt5) = .ok kw9 (rt5)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg2, arg3, arg0])) (kw9) (rt5) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "NotImplemented" (g12)) →
    (((((if pyIs (rt11) (callkw10) (g12) then 1 else 0) ^^^ 0) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt5 rt11 k_1 k_2 g1 arg1 callkw4 m7 arg2 arg3 arg0 callkw10 g12 kw3 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hcall_0 hp_9 hp_10 hgm_11 hp_12 hcall_1 hp_16 hp_17 hlg_18 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context_power_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt11 rt13 k_1 k_2 g1 arg1 callkw4 m7 .null arg2 arg3 arg0 callkw10 g12 kw3 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_FileIO_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt cf2 arg0 a4 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_FileIO_close_wp.2.1) P (concreteOM P) f rt rt3 rt6 cf2 arg0 a4 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_4) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_5)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_IOBase___del___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (1 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_IOBase___del___wp.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (g8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_RawIOBase_readall_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "read" (m6)) →
    (ConcreteGlobalRead (rt4) f "DEFAULT_BUFFER_SIZE" (g8)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [g8])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteTruthy (rt11) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt11 g1 call3 arg0 m6 g8 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hlg_8 hcall_1 hp_12 hp_13 htr_14 htr_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt5
  let rt13 := rt11
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_RawIOBase_readall_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 g1 call3 arg0 m6 .null g8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (rt20 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (a22 : Val) (a24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper_tell_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_seekable" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_telling" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "flush" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead (rt13) (arg0) "buffer" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "tell" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt20) (arg0) "_decoder" (a22)) →
    (2 < f.fast.size) →
    (a22 = .none) →
    (ConcreteAttrRead (rt20) (arg0) "_decoded_chars" (a24)) →
    (ConcreteTruthy (rt20) (a24) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 30) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt13 rt20 k_4 arg0 a2 a6 m10 call12 a15 m17 call19 a22 a24 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 htr_4 hgm_5 hcall_0 hp_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 hp_18 hp_19 hga_20 htr_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt14 := rt13
  let rt16 := rt14
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper_tell_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt8 rt9 rt13 rt14 rt16 rt20 rt21 rt23 rt26 k_4 arg0 a2 a6 m10 .null call12 a15 m17 .null call19 a22 a24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 hp_19 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_21)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py__patch_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_GeneratorContextManager" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [dv5, arg0, arg1])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py__patch_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__get_and_call_annotate_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "__annotate__", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (call3 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt4 k_2 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__get_and_call_annotate_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 k_2 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__stringify_single_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (k_0) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.str "...") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt k_0 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__stringify_single_wp.1) P (concreteOM P) f rt k_0 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_get_annotate_from_class_namespace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg0)) ((.str "__annotate__")) (res1)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (res1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt arg0 res1 h0 hc hip hst hown hrec hexc hp_0 hbo_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_get_annotate_from_class_namespace_wp.1) P (concreteOM P) f rt rt2 arg0 res1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_1)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt22 : Rt) (k_4 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g17 : Val) (g19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_type_repr_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "types" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "FunctionType" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "types" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "BuiltinFunctionType" (a12)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, a8, a12] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "isinstance" (g17)) →
    (ConcreteGlobalRead (rt14) f "_Template" (g19)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [arg0, g19])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (((((if pyIs (rt22) (arg0) (k_4) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (.str "...") { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt14 rt22 k_4 g1 arg0 g3 g5 a8 g9 a12 call13 g17 g19 call21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hga_4 hlg_5 hga_6 hcall_0 hp_10 htr_11 hlg_12 hlg_13 hcall_1 hp_17 htr_18 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_type_repr_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 k_4 g1 arg0 g3 g5 a8 g9 a12 call13 g17 g19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18) hp_19

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_0 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (a7 : Val) (g8 : Val) (call10 : Val) (g12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_annotationlib_py__ExtraNameFixer_visit_Name_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "extra_names" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "id" (a7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sentinel" (g8)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, g8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_sentinel" (g12)) →
    (((((if pyIs (rt11) (call10) (g12) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (arg1) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt11 k_0 arg0 a2 m4 arg1 a7 g8 call10 g12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hlg_5 hcall_0 hp_9 hp_10 hlg_11 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := rt6
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_annotationlib_py__ExtraNameFixer_visit_Name_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 rt13 k_0 arg0 a2 m4 .null arg1 a7 g8 call10 g12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_annotationlib_py__get_dunder_annotations_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "getattr" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, .str "__annotations__", .none])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (call11 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 rt12 g1 arg0 g3 call5 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hcall_1 hp_12 hp_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_annotationlib_py__get_dunder_annotations_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 arg0 g3 call5 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 hp_14

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio___main___py_REPLThread_interrupt_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "CAN_USE_PYREPL" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P f rt k_1 g1 h0 hc hip hst hown hrec hexc hlg_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio___main___py_REPLThread_interrupt_wp.2.1) P (concreteOM P) f rt rt2 rt4 k_1 g1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop___del___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_closed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 k_1 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop___del___wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__asyncgen_firstiter_hook_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_asyncgens_shutdown_called" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_asyncgens" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "add" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt11 k_2 arg0 a2 a6 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__asyncgen_firstiter_hook_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 k_2 arg0 a2 a6 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (arg2 : Val) (arg0 : Val) (arg3 : Val) (call5 : Val) (a8 : Val) (a12 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__call_soon_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Handle" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg1, arg2, arg0, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead (rt6) (call5) "_source_traceback" (a8)) →
    (ConcreteTruthy (rt6) (a8) false) →
    (ConcreteAttrRead (rt6) (arg0) "_ready" (a12)) →
    (ConcreteMethodRead (rt6) (a12) "append" (m14)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [call5])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call5) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt6 rt17 g1 a4 arg1 arg2 arg0 arg3 call5 a8 a12 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hga_11 htr_12 hga_13 hgm_14 hcall_1 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__call_soon_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt17 g1 a4 arg1 arg2 arg0 arg3 call5 a8 a12 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt20 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__check_callback_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "coroutines" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "iscoroutine" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "coroutines" (g9)) →
    (ConcreteAttrRead (rt6) (g9) "_iscoroutinefunction" (a12)) →
    (ConcreteExtCall ext (a12) ((withSelf (.null) [arg1])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "callable" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [arg1])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt6 rt14 rt20 g1 a4 arg1 call5 g9 a12 call13 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 htr_7 hlg_8 hga_9 hcall_1 hp_13 htr_14 hlg_15 hcall_2 hp_19 htr_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__check_callback_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 g1 a4 arg1 call5 g9 a12 call13 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_20)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__log_subprocess_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (5 < f.fast.size) →
    (arg2 = .none) →
    (arg3 = .none) →
    (arg4 = .none) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1] : List Val).toArray) }) f "logger" (g1)) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1] : List Val).toArray) }) (g1) "debug" (a4)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1] : List Val).toArray) }) (.str " ") "join" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt9 rt11 arg1 arg2 arg3 arg4 g1 a4 m6 call8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hga_9 hgm_10 hcall_0 hp_14 hcall_1 hp_18
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1] : List Val).toArray) }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__log_subprocess_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt11 arg1 arg2 arg3 arg4 g1 a4 m6 .null call8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (m11 : Val) (arg1 : Val) (arg3 : Val) (arg2 : Val) (call13 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_soon_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg0) "_debug" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteMethodRead (rt5) (arg0) "_call_soon" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [arg1, arg3, arg2])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead (rt14) (call13) "_source_traceback" (a16)) →
    (ConcreteTruthy (rt14) (a16) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt5 rt14 arg0 m2 call4 a7 m11 arg1 arg3 arg2 call13 a16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hga_9 htr_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 htr_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_soon_wp.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt10 rt14 rt15 rt18 arg0 m2 .null call4 a7 m11 .null arg1 arg3 arg2 call13 a16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (rt22 : Rt) (rt35 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g10 : Val) (a13 : Val) (arg1 : Val) (arg3 : Val) (arg2 : Val) (call14 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (a24 : Val) (a28 : Val) (m32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_soon_threadsafe_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg0) "_debug" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteGlobalRead (rt5) f "events" (g10)) →
    (ConcreteAttrRead (rt5) (g10) "_ThreadSafeHandle" (a13)) →
    (ConcreteExtCall ext (a13) ((withSelf (.null) [arg1, arg3, arg0, arg2])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead (rt15) (arg0) "_ready" (a17)) →
    (ConcreteMethodRead (rt15) (a17) "append" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [call14])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead (rt22) (call14) "_source_traceback" (a24)) →
    (ConcreteTruthy (rt22) (a24) false) →
    (ConcreteAttrRead (rt22) (call14) "_source_traceback" (a28)) →
    (ConcreteTruthy (rt22) (a28) false) →
    (ConcreteMethodRead (rt22) (arg0) "_write_to_self" (m32)) →
    (ConcreteExtCall ext (m32) ((withSelf (.null) [])) ([]) (rt22) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 37) f none rt = .ok (call14) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt15 rt22 rt35 arg0 m2 call4 a7 g10 a13 arg1 arg3 arg2 call14 a17 m19 call21 a24 a28 m32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hga_9 htr_10 hlg_11 hga_12 hcall_1 hp_16 hp_17 hga_18 hgm_19 hcall_2 hp_23 hga_24 htr_25 hga_26 htr_27 hgm_28 hcall_3 hp_32
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt15
  let rt18 := rt16
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_soon_threadsafe_wp.2.2.2.2.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt15 rt16 rt18 rt22 rt23 rt26 rt27 rt30 rt31 rt35 arg0 m2 .null call4 a7 g10 a13 arg1 arg3 arg2 call14 a17 m19 .null call21 a24 a28 m32 .null call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_25) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_32

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_close_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_running" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteAttrRead (rt5) (arg0) "_closed" (a9)) →
    (ConcreteTruthy (rt5) (a9) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt5 k_3 arg0 m2 call4 a9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6 hga_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_close_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 k_3 arg0 m2 .null call4 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt19 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_run_forever_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_run_forever_setup" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_run_once" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead (rt10) (arg0) "_stopping" (a12)) →
    (ConcreteTruthy (rt10) (a12) true) →
    (ConcreteMethodRead (rt10) (arg0) "_run_forever_cleanup" (m16)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt5 rt10 rt19 arg0 m2 call4 m7 call9 a12 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hga_11 htr_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_run_forever_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt15 rt19 arg0 m2 .null call4 m7 .null call9 a12 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server__start_serving_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_serving" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server__start_serving_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__check_ssl_socket_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ssl" (g1)) →
    (g1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 6) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt g1 h0 hc hip hst hown hrec hexc hlg_0 hp_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__check_ssl_socket_wp.2.1) P (concreteOM P) f rt rt2 g1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) hp_1

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__format_handle_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_callback" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [a2, .str "__self__", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "tasks" (g9)) →
    (ConcreteAttrRead (rt8) (g9) "Task" (a12)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [call7, a12])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "str" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [arg0])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt8 rt14 rt20 arg0 a2 g3 g5 call7 g9 a12 call13 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 hlg_9 hga_10 hcall_1 hp_14 htr_15 hlg_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__format_handle_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 arg0 a2 g3 g5 call7 g9 a12 call13 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt18 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__run_until_complete_cb_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cancelled" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    (ConcreteGlobalRead (rt5) f "futures" (g8)) →
    (ConcreteAttrRead (rt5) (g8) "_get_loop" (a11)) →
    (ConcreteExtCall ext (a11) ((withSelf (.null) [arg0])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (call12) "stop" (m15)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt13 rt18 arg0 m2 call4 g8 a11 call12 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6 hlg_7 hga_8 hcall_1 hp_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__run_until_complete_cb_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt14 rt18 arg0 m2 .null call4 g8 a11 call12 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___del___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___del___wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_close_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (dv9 : Val) (sup11 : Val) (sa13 : Val) (call15 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle_cancel_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cancelled" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g7)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (ConcreteExtCall ext (g7) ((if (17 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else [])) ([]) (rt10) (rt12) (sup11)) →
    (ConcreteAttrRead (rt12) (sup11) "cancel" (sa13)) →
    (ConcreteExtCall ext (sa13) ((withSelf (.null) [])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt10 rt12 rt16 cf2 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt8 := rt6
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle_cancel_wp.2.1) P (concreteOMExt P ext) f rt rt3 rt6 rt8 rt10 rt12 rt14 rt16 cf2 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__set_event_loop_policy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    ((dictSetStr f.globals "_event_loop_policy" (arg0) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__set_event_loop_policy_wp.1) P (concreteOM P) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_on_fork_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_event_loop_policy" (g1)) →
    (g1 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_set_running_loop" (g3)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [.none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "signal" (g7)) →
    (ConcreteAttrRead (rt6) (g7) "set_wakeup_fd" (a10)) →
    (ConcreteExtCall ext (a10) ((withSelf (.null) [.int (-1)])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt6 rt12 g1 g3 call5 g7 a10 call11 h0 hc hip hst hown hrec hexc hlg_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_on_fork_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 g3 call5 g7 a10 call11
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (callkw4 : Val) (g6 : Val) (call8 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py__format_callback_source_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_format_callback" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1, .none, arg2])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "_get_function_source" (g6)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg0])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt9) (call8) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (callkw4) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt5 rt9 k_1 g1 arg0 arg1 arg2 callkw4 g6 call8 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hp_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hp_15 htr_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py__format_callback_source_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt5 rt7 rt9 rt11 k_1 g1 arg0 arg1 arg2 callkw4 g6 call8 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_16)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (a16 : Val) (a18 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py__get_function_source_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "inspect" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "unwrap" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "inspect" (g7)) →
    (ConcreteAttrRead (rt6) (g7) "isfunction" (a10)) →
    (ConcreteExtCall ext (a10) ((withSelf (.null) [call5])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteAttrRead (rt12) (call5) "__code__" (a16)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt12) (a16) "co_filename" (a18)) →
    (ConcreteAttrRead (rt12) (a16) "co_firstlineno" (a20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([a18, a20] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([a18, a20] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt12 g1 a4 arg0 call5 g7 a10 call11 a16 a18 a20 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 htr_14 hga_15 hp_16 hga_17 hga_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py__get_function_source_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt17 rt19 g1 a4 arg0 call5 g7 a10 call11 a16 a18 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (rt16 : Rt) (rt21 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (callkw15 : Val) (m18 : Val) (call20 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg0 ≠ .none) →
    (arg1 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "traceback" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "StackSummary" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "extract" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "traceback" (g8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g8) "walk_stack" (a11)) →
    (ConcreteExtCall ext (a11) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (kwNames (k_1) (rt13) = .ok kw14 (rt13)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [call12, arg1, .bool false])) (kw14) (rt13) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt16) (callkw15) "reverse" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (callkw15) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt13 rt16 rt21 k_1 arg0 arg1 g1 a4 m6 g8 a11 call12 callkw15 m18 call20 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hgm_6 hlg_7 hga_8 hcall_0 hp_12 hp_13 hcall_1 hp_17 hp_18 hgm_19 hcall_2 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt10 := rt9
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_format_helpers_py_extract_stack_wp.2.2.2.2.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt10 rt13 rt16 rt17 rt21 k_1 arg0 arg1 g1 a4 m6 .null g8 a11 call12 callkw15 m18 .null call20 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_futures_py__convert_future_exc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "concurrent" (g5)) →
    (ConcreteAttrRead (rt4) (g5) "futures" (a8)) →
    (ConcreteAttrRead (rt4) (a8) "CancelledError" (a10)) →
    (((((if pyIs (rt4) (call3) (a10) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead (rt4) f "concurrent" (g11)) →
    (ConcreteAttrRead (rt4) (g11) "futures" (a14)) →
    (ConcreteAttrRead (rt4) (a14) "InvalidStateError" (a16)) →
    (((((if pyIs (rt4) (call3) (a16) then 1 else 0) ^^^ 0) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 a8 a10 g11 a14 a16 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hga_8 hga_9 hp_10 hlg_11 hga_12 hga_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_futures_py__convert_future_exc_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 g1 arg0 call3 g5 a8 a10 g11 a14 a16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_futures_py_wrap_future_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isfuture" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_futures_py_wrap_future_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (g7 : Val) (arg2 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_get_running_loop" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 ≠ .none) →
    (call5 = .none) →
    (ConcreteGlobalRead (rt6) f "_build_graph_for_future" (g7)) →
    (kwNames (k_2) (rt6) = .ok kw9 (rt6)) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [arg0, arg2])) (kw9) (rt6) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt6 rt11 k_1 k_2 g1 a4 call5 arg0 g7 arg2 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hp_9 hp_10 hlg_11 hp_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_graph_py_capture_call_graph_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt11 k_1 k_2 g1 a4 call5 arg0 g7 arg2 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_get_running_loop" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt6) (arg0) "_loop" (a8)) →
    (a8 ≠ .none) →
    (ConcreteAttrRead (rt6) (arg0) "_loop" (a10)) →
    (((((if pyIs (rt6) (call5) (a10) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 g1 a4 call5 arg0 a8 a10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hga_8 hp_9 hga_10 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt9 g1 a4 call5 arg0 a8 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sock" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___wp.2.1) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt22 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead (rt6) (arg0) "_loop" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get_debug" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    (ConcreteMethodRead (rt15) (arg0) "_force_close" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [arg1])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt6 rt15 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 call14 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hcall_1 hp_14 htr_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 .null call14 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_empty_waiter" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closing" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_called_connection_lost" (a8)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 17) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt arg0 a2 a4 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 htr_4 hga_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_wp.2.1) P (concreteOM P) f rt rt1 rt3 rt6 rt7 rt10 arg0 a2 a4 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_6)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (k_4 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (arg0 : Val) (a14 : Val) (a18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead (rt10) (arg0) "_eof_written" (a14)) →
    (ConcreteTruthy (rt10) (a14) false) →
    (ConcreteAttrRead (rt10) (arg0) "_empty_waiter" (a18)) →
    (a18 = .none) →
    (ConcreteTruthy (rt10) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt10 k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hga_11 htr_12 hga_13 hp_14 htr_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_csock" (a2)) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt k_3 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_wp.2.1) P (concreteOM P) f rt rt1 k_3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 hp_3

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (cf2 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (m11 : Val) (call13 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_running" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteMethodRead (rt7) (arg0) "is_closed" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 rt14 cf2 arg0 m4 call6 m11 call13 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 htr_15
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_wp.2.2.1) P (concreteOMExt P ext) f rt rt3 rt7 rt9 rt10 rt14 rt16 cf2 arg0 m4 .null call6 m11 .null call13 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (g9 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_Runner__lazy_init_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "CLOSED" (a6)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "INITIALIZED" (a12)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 17) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt arg0 a2 g3 a6 a8 g9 a12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hp_4 hga_5 hlg_6 hga_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_Runner__lazy_init_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt7 rt10 rt11 arg0 a2 g3 a6 a8 g9 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_7) hp_8

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_Runner_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_State" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "INITIALIZED" (a6)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (a6) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt arg0 a2 g3 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hp_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_Runner_close_wp.2.1) P (concreteOM P) f rt rt1 rt4 rt5 arg0 a2 g3 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) hp_4

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py__cancel_all_tasks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tasks" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "all_tasks" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 htr_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py__cancel_all_tasks_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (arg1 : Val) (g1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead (rt6) (arg0) "_transports" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [arg1])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt15) (call14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 rt15 arg1 g1 g3 call5 arg0 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 htr_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 arg1 g1 g3 call5 arg0 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssock" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "recv" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.int (4096)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "done" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt5 k_1 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_csock" (a2)) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt k_3 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_wp.2.1) P (concreteOM P) f rt rt1 k_3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 hp_3

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (cf2 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (m11 : Val) (call13 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_running" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteMethodRead (rt7) (arg0) "is_closed" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt7 rt14 cf2 arg0 m4 call6 m11 call13 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 htr_15
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_wp.2.2.1) P (concreteOMExt P ext) f rt rt3 rt7 rt9 rt10 rt14 rt16 cf2 arg0 m4 .null call6 m11 .null call13 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_eof" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_empty_waiter" (a6)) →
    (a6 = .none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 15) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt arg0 a2 a6 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_wp.2.2.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt8 arg0 a2 a6 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_6)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sock" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___wp.2.1) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt22 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead (rt6) (arg0) "_loop" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get_debug" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    (ConcreteMethodRead (rt15) (arg0) "_force_close" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [arg1])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt6 rt15 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 call14 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hcall_1 hp_14 htr_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 .null call14 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (arg2 : Val) (res10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__test_selector_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_key" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "bool" (g6)) →
    (ConcreteAttrRead (rt5) (call4) "events" (a9)) →
    (ConcreteBinOp (rt5) 1 ((a9)) ((arg2)) (res10)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [res10])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt5 rt13 arg0 m2 arg1 call4 g6 a9 arg2 res10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hbo_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__test_selector_event_wp.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt13 arg0 m2 .null arg1 call4 g6 a9 arg2 res10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteTruthy (rt10) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt10 g1 arg1 g3 g5 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 htr_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 g1 arg1 g3 g5 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__do_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_backlog" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_process_outgoing" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__do_write_wp.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt9 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt19 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (a14 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__fatal_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_transport" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g7)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg1, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead (rt10) (arg0) "_loop" (a14)) →
    (ConcreteMethodRead (rt10) (a14) "get_debug" (m16)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteTruthy (rt19) (call18) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt10 rt19 k_1 arg0 a2 g5 arg1 g7 call9 a14 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hga_11 hgm_12 hcall_1 hp_16 htr_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_sslproto_py_SSLProtocol__fatal_error_wp.2.2.2.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt19 rt21 k_1 arg0 a2 g5 arg1 g7 call9 a14 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol___del___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a2)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "done" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hgm_3 hcall_0 hp_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_streams_py_StreamReaderProtocol___del___wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tasks_py__GatheringFuture_cancel_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "done" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.bool false) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 k_1 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tasks_py__GatheringFuture_cancel_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_timeouts_py_Timeout__insert_timeout_error_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__context__" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_timeouts_py_Timeout__insert_timeout_error_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py__format_stack_entry_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt6 k_3 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17r.w17r_Lib_asyncio_tools_py__format_stack_entry_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 k_3 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec)))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, b_63_thm⟩⟩⟩

def shard41_bridge_count : Nat := 64
def shard41_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard41_bridge_thm : shard41_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-41"
    pyFile := "Lib/_pydecimal.py"
    pyFns := ["libBridgesExt_shard_41"]
    statement := "Concrete ObjModel bridges for 64 real Lib functions (19 pure concreteOM, 45 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt41.lean"
    status := .proven
    prop := ``shard41_bridge_spec
    thm := some ``shard41_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt41
