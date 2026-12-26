import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17bm
import PyLean.Bytecode.Wave17bn
import PyLean.Bytecode.Wave17bo
import PyLean.Bytecode.Wave17c
import PyLean.Bytecode.Wave17d

/-!
PyLean.Tier2.LibBridgesExt95 — Auto-generated ConcreteBridgeExt2 Shards (Shard 95, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt95

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_RawTurtle_setundobuffer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "undobuffer" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_RawTurtle_setundobuffer_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt34 : Rt) (rt55 : Rt) (rt76 : Rt) (rt81 : Rt) (k_1 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (a13 : Val) (neg14 : Val) (res16 : Val) (a19 : Val) (neg20 : Val) (res22 : Val) (a25 : Val) (res26 : Val) (a29 : Val) (res30 : Val) (callkw33 : Val) (a36 : Val) (m38 : Val) (a41 : Val) (a43 : Val) (res44 : Val) (res46 : Val) (res48 : Val) (a51 : Val) (res52 : Val) (call54 : Val) (a57 : Val) (m59 : Val) (a62 : Val) (a64 : Val) (res65 : Val) (res67 : Val) (res69 : Val) (a72 : Val) (res73 : Val) (call75 : Val) (m78 : Val) (call80 : Val) (kw32 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_canvas" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "config" (m10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvwidth" (a13)) →
    (ConcreteNeg (a13) (neg14)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (neg14) (Val.int 2) (res16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvheight" (a19)) →
    (ConcreteNeg (a19) (neg20)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (neg20) (Val.int 2) (res22)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvwidth" (a25)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (a25) (Val.int 2) (res26)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvheight" (a29)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (a29) (Val.int 2) (res30)) →
    (kwNames (k_1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) = .ok kw32 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg3, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) (kw32) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) (rt34) (callkw33)) →
    (rt34.pendingExc = .null) →
    (ConcreteAttrRead2 (rt34) (arg0) "_canvas" (a36)) →
    (ConcreteMethodRead (rt34) (a36) "xview_moveto" (m38)) →
    (ConcreteAttrRead2 (rt34) (arg0) "canvwidth" (a41)) →
    (ConcreteAttrRead2 (rt34) (arg0) "width" (a43)) →
    (ConcreteBinOp2 (rt34) 10 (a41) (a43) (res44)) →
    (ConcreteBinOp2 (rt34) 0 (res44) (Val.int 30) (res46)) →
    (ConcreteBinOp2 (rt34) 5 (.float (UInt64.ofNat 4602678819172646912)) (res46) (res48)) →
    (ConcreteAttrRead2 (rt34) (arg0) "canvwidth" (a51)) →
    (ConcreteBinOp2 (rt34) 11 (res48) (a51) (res52)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [res52])) ([]) (rt34) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteAttrRead2 (rt55) (arg0) "_canvas" (a57)) →
    (ConcreteMethodRead (rt55) (a57) "yview_moveto" (m59)) →
    (ConcreteAttrRead2 (rt55) (arg0) "canvheight" (a62)) →
    (ConcreteAttrRead2 (rt55) (arg0) "height" (a64)) →
    (ConcreteBinOp2 (rt55) 10 (a62) (a64) (res65)) →
    (ConcreteBinOp2 (rt55) 0 (res65) (Val.int 30) (res67)) →
    (ConcreteBinOp2 (rt55) 5 (.float (UInt64.ofNat 4602678819172646912)) (res67) (res69)) →
    (ConcreteAttrRead2 (rt55) (arg0) "canvheight" (a72)) →
    (ConcreteBinOp2 (rt55) 11 (res69) (a72) (res73)) →
    (ConcreteExtCall2 ext (m59) ((withSelf (.null) [res73])) ([]) (rt55) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    (ConcreteMethodRead (rt76) (arg0) "adjustScrolls" (m78)) →
    (ConcreteExtCall2 ext (m78) ((withSelf (.null) [])) ([]) (rt76) (rt81) (call80)) →
    (rt81.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 77) f none rt = .ok (.none) { rt81 with pyRecursionRemaining := (rt81).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt34 rt55 rt76 rt81 k_1 arg1 arg2 arg3 arg0 a8 m10 a13 neg14 res16 a19 neg20 res22 a25 res26 a29 res30 callkw33 a36 m38 a41 a43 res44 res46 res48 a51 res52 call54 a57 m59 a62 a64 res65 res67 res69 a72 res73 call75 m78 call80 kw32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 htr_5 htr_6 hga_7 hgm_8 hga_9 hng_10 hbo_11 hga_12 hng_13 hbo_14 hga_15 hbo_16 hga_17 hbo_18 hp_19 hcall_0 hp_23 hga_24 hgm_25 hga_26 hga_27 hbo_28 hbo_29 hbo_30 hga_31 hbo_32 hcall_1 hp_36 hga_37 hgm_38 hga_39 hga_40 hbo_41 hbo_42 hbo_43 hga_44 hbo_45 hcall_2 hp_49 hgm_50 hcall_3 hp_54
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt15 := rt12
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  let rt28 := rt27
  let rt31 := rt28
  let rt35 := rt34
  let rt37 := rt35
  let rt40 := rt37
  let rt42 := rt40
  let rt45 := rt42
  let rt47 := rt45
  let rt49 := rt47
  let rt50 := rt49
  let rt53 := rt50
  let rt56 := rt55
  let rt58 := rt56
  let rt61 := rt58
  let rt63 := rt61
  let rt66 := rt63
  let rt68 := rt66
  let rt70 := rt68
  let rt71 := rt70
  let rt74 := rt71
  let rt77 := rt76
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_ScrolledCanvas_reset_wp.2.2.2.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt12 rt15 rt17 rt18 rt21 rt23 rt24 rt27 rt28 rt31 rt34 rt35 rt37 rt40 rt42 rt45 rt47 rt49 rt50 rt53 rt55 rt56 rt58 rt61 rt63 rt66 rt68 rt70 rt71 rt74 rt76 rt77 rt81 k_1 arg1 arg2 arg3 arg0 a8 m10 .null a13 neg14 res16 a19 neg20 res22 a25 res26 a29 res30 callkw33 a36 m38 .null a41 a43 res44 res46 res48 a51 res52 call54 a57 m59 .null a62 a64 res65 res67 res69 a72 res73 call75 m78 .null call80 kw32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_49 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_54

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Shape___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_type" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Shape___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fullcircle" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator_heading_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_orient" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator_heading_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen__reset_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_pensize" (Val.int 1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_shown" (.bool true)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_pencolor" (arg1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_fillcolor" (arg2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_drawing" (.bool true)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_speed" (Val.int 3)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_stretchfactor" (k_2)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_shearfactor" (.float (UInt64.ofNat 0))) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_tilt" (.float (UInt64.ofNat 0))) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_shapetrafo" (k_3)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_outlinewidth" (Val.int 1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 35) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 k_2 k_3 arg0 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen__reset_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 k_2 k_3 arg0 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (res2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Tbuffer___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "bufsize" (arg1)) →
    (ConcreteBinOp2 ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) 5 (.ref ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.size) (arg1) (res2)) →
    (ConcreteAttrWrite ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) (rt4) (arg0) "buffer" (res2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "ptr" (.int (-1))) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "cumulate" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt1 rt4 rt5 rt6 arg1 arg0 res2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hbo_3 hsa_4 hsa_5 hsa_6
  let rt3 := { { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Tbuffer___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt5 rt6 arg1 arg0 res2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt5 : Rt) (arg1 : Val) (arg0 : Val) (res2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Tbuffer_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "bufsize" (arg1)) →
    (ConcreteBinOp2 ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) 5 (.ref ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.size) (arg1) (res2)) →
    (ConcreteAttrWrite ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) (rt4) (arg0) "buffer" (res2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "ptr" (.int (-1))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt1 rt4 rt5 arg1 arg0 res2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hbo_4 hsa_5 hsa_6
  let rt3 := { { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Tbuffer_reset_wp.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt5 arg1 arg0 res2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val) (g2 : Val) (g4 : Val) (call6 : Val) (a11 : Val) (a13 : Val) (a15 : Val) (a17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase___init___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "cv" (arg1)) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g2)) →
    (ConcreteGlobalRead (rt1) f "ScrolledCanvas" (g4)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, g4])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteAttrRead2 (rt7) (arg0) "cv" (a11)) →
    (ConcreteAttrRead2 (rt7) (a11) "canvwidth" (a13)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "cv" (a15)) →
    (ConcreteAttrRead2 (rt7) (a15) "canvheight" (a17)) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt7) (rt18) (arg0) "canvwidth" (a13)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "canvheight" (a17)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "xscale" (.float (UInt64.ofNat 4607182418800017408))) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "yscale" (.float (UInt64.ofNat 4607182418800017408))) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "_updating" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt1 rt7 rt18 rt19 rt20 rt21 rt22 k_2 arg1 arg0 g2 g4 call6 a11 a13 a15 a17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hga_10 hga_11 hp_12 hga_13 hga_14 hp_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt12 rt14 rt16 rt18 rt19 rt20 rt21 rt22 k_2 arg1 arg0 g2 g4 call6 a11 a13 a15 a17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_CFG" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 k_6 k_7 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_clear_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt12 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_register_shape_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Shape" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_image" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "image", call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_shapes" (a11)) →
    (ConcreteSetItem (rt9) (rt12) (a11) (arg1) (call8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt7 rt9 rt12 arg2 g1 arg0 m4 arg1 call6 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hga_15 hsi_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_register_shape_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt12 arg2 g1 arg0 m4 .null arg1 call6 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_16)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt26 : Rt) (rt31 : Rt) (k_7 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (arg2 : Val) (a17 : Val) (arg0 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_save_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Path" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (call3) "parent" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "exists" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteTruthy (rt11) (arg2) true) →
    (ConcreteAttrRead2 (rt11) (call3) "suffix" (a17)) →
    (3 < f.fast.size) →
    (ConcreteContains (rt11) (k_7) (a17) true) →
    (ConcreteAttrRead2 (rt11) (arg0) "cv" (a21)) →
    (ConcreteMethodRead (rt11) (a21) "postscript" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt11) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt26) (call3) "write_text" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [call25])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 rt11 rt26 rt31 k_7 g1 arg1 call3 a6 m8 call10 arg2 a17 arg0 a21 m23 call25 m28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hga_9 hgm_10 hcall_1 hp_14 htr_15 htr_16 hga_17 hp_18 hct_19 hga_20 hgm_21 hcall_2 hp_25 hp_26 hgm_27 hcall_3 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_save_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt19 rt20 rt22 rt26 rt27 rt31 k_7 g1 arg1 call3 a6 m8 .null call10 arg2 a17 arg0 a21 m23 .null call25 m28 .null call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_update_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_tracing" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_update_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py___methodDict_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py___methodDict_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__clear_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fillitem" (.none) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__clear_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__clearstamp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stampItems" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undobuffer" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg1 arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hct_3 hga_4 htr_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__clearstamp_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 arg1 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__getshapepoly_code k_5)) →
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
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteAttrErr ({ ({ ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }).heap.push (.cell (arg5)) }) with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }).heap.push (.cell (arg5)) }).heap.push (.cell (arg6)) }) with heap := ({ ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }).heap.push (.cell (arg5)) }) with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }).heap.push (.cell (arg5)) }).heap.push (.cell (arg6)) }).heap.push (.cell (arg7)) }) (rt2) (arg0) "_resizemode" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_5 arg4 arg5 arg6 arg7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hgae_9
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__getshapepoly_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 arg4 arg5 arg6 arg7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_9)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_clearstamps_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 188 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 28 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcme_2
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_clearstamps_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_2)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_end_poly_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_creatingPoly" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_end_poly_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shapesize_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 = .none) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_stretchfactor" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 23 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_3 arg1 arg2 arg3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgae_7
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shapesize_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 arg2 arg3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_7)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (k_2 : Val) (arg1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (neg9 : Val) (a12 : Val) (res13 : Val) (a16 : Val) (res17 : Val) (a20 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_tiltangle_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "math" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "degrees" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_tilt" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteNeg (call7) (neg9)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_angleOrient" (a12)) →
    (ConcreteBinOp2 (rt8) 5 (neg9) (a12) (res13)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (arg0) "_degreesPerAU" (a16)) →
    (ConcreteBinOp2 (rt8) 11 (res13) (a16) (res17)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_fullcircle" (a20)) →
    (ConcreteBinOp2 (rt8) 6 (res17) (a20) (res21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (res21) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt8 k_2 arg1 g1 a4 arg0 a6 call7 neg9 a12 res13 a16 res17 a20 res21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hga_5 hcall_0 hp_9 hng_10 hga_11 hbo_12 hp_13 hga_14 hbo_15 hga_16 hbo_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_tiltangle_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt11 rt14 rt15 rt18 rt19 rt22 k_2 arg1 g1 a4 arg0 a6 call7 neg9 a12 res13 a16 res17 a20 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (mod1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py__screen_docrevise_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "re" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt2 mod1 arg0 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hp_3
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py__screen_docrevise_wp.1) P (concreteOMExt2 P ext) f rt rt2 mod1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 hp_3

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (mod1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py__turtle_docrevise_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "re" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt2 mod1 arg0 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hp_3
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py__turtle_docrevise_wp.1) P (concreteOMExt2 P ext) f rt rt2 mod1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 hp_3

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_read_docstrings_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "lower" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_read_docstrings_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_bytedesign_py_Designer_design_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "up" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_bytedesign_py_Designer_design_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_chaos_py_plot_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "pencolor" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_chaos_py_plot_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_clockface_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "reset" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_clockface_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt42 : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (res13 : Val) (call15 : Val) (g17 : Val) (call19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (res39 : Val) (call41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_hand_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "fd" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (arg0) (.float (UInt64.ofNat 4607857958744122982)) (res3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [res3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "rt" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [Val.int 90])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "fd" (g11)) →
    (ConcreteBinOp2 (rt10) 11 (arg1) (.float (UInt64.ofNat 4611686018427387904)) (res13)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [res13])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "lt" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [Val.int 120])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "fd" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg1])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "lt" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [Val.int 120])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "fd" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [arg1])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "lt" (g33)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [Val.int 120])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "fd" (g37)) →
    (ConcreteBinOp2 (rt36) 11 (arg1) (.float (UInt64.ofNat 4611686018427387904)) (res39)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [res39])) ([]) (rt36) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt6 rt10 rt16 rt20 rt24 rt28 rt32 rt36 rt42 g1 arg0 res3 call5 g7 call9 g11 arg1 res13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 res39 call41 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 hcall_0 hp_7 hlg_8 hcall_1 hp_12 hlg_13 hbo_14 hcall_2 hp_18 hlg_19 hcall_3 hp_23 hlg_24 hcall_4 hp_28 hlg_29 hcall_5 hp_33 hlg_34 hcall_6 hp_38 hlg_39 hcall_7 hp_43 hlg_44 hbo_45 hcall_8 hp_49
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt22 := rt20
  let rt26 := rt24
  let rt30 := rt28
  let rt34 := rt32
  let rt38 := rt36
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_hand_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 g1 arg0 res3 call5 g7 call9 g11 arg1 res13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 res39 call41
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_49

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_forest_py_randomfd_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_forest_py_randomfd_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (mod1 : Val) (arg2 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_fractalcurves_py_CurvesTurtle_fractalgon_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "math" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (5 < f.fast.size) →
    (ConcreteBinOpErr (rt2) (rt4) 5 (Val.int 2) (arg2) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 8 } (ev3) (rt4))
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt2 rt4 mod1 arg2 ev3 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hboe_3
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_fractalcurves_py_CurvesTurtle_fractalgon_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 mod1 arg2 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_binaryOp_of_err P ext ctx _ _ _ _ _ _ hboe_3)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_nim_py_NimController___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "game" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_nim_py_NimController___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt29 : Rt) (rt36 : Rt) (rt44 : Rt) (rt51 : Rt) (k_3 : Val) (k_5 : Val) (k_6 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (arg2 : Val) (a16 : Val) (m18 : Val) (g20 : Val) (neg22 : Val) (res24 : Val) (res26 : Val) (call28 : Val) (a31 : Val) (m33 : Val) (call35 : Val) (a38 : Val) (m40 : Val) (arg1 : Val) (callkw43 : Val) (a46 : Val) (m48 : Val) (call50 : Val) (kw42 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_nim_py_NimView_display_code k_3 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "screen" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "tracer" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "writer" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "clear" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (arg2 = .none) →
    (ConcreteAttrRead2 (rt14) (arg0) "writer" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "goto" (m18)) →
    (ConcreteGlobalRead (rt14) f "SCREENHEIGHT" (g20)) →
    (ConcreteNeg (g20) (neg22)) →
    (ConcreteBinOp2 (rt14) 2 (neg22) (Val.int 2) (res24)) →
    (ConcreteBinOp2 (rt14) 0 (res24) (Val.int 20) (res26)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [Val.int 0, res26])) ([]) (rt14) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "writer" (a31)) →
    (ConcreteMethodRead (rt29) (a31) "pencolor" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [.str "black"])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrRead2 (rt36) (arg0) "writer" (a38)) →
    (ConcreteMethodRead (rt36) (a38) "write" (m40)) →
    (kwNames (k_3) (rt36) = .ok kw42 (rt36)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [arg1, .str "center", k_6])) (kw42) (rt36) (rt44) (callkw43)) →
    (rt44.pendingExc = .null) →
    (ConcreteAttrRead2 (rt44) (arg0) "screen" (a46)) →
    (ConcreteMethodRead (rt44) (a46) "tracer" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.bool true])) ([]) (rt44) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt7 rt14 rt29 rt36 rt44 rt51 k_3 k_5 k_6 arg0 a2 m4 call6 a9 m11 call13 arg2 a16 m18 g20 neg22 res24 res26 call28 a31 m33 call35 a38 m40 arg1 callkw43 a46 m48 call50 kw42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hga_9 hgm_10 hcall_1 hp_14 hp_15 hga_16 hgm_17 hlg_18 hng_19 hbo_20 hbo_21 hcall_2 hp_25 hga_26 hgm_27 hcall_3 hp_31 hga_32 hgm_33 hp_34 hcall_4 hp_38 hga_39 hgm_40 hcall_5 hp_44
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt21 := rt17
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt30 := rt29
  let rt32 := rt30
  let rt37 := rt36
  let rt39 := rt37
  let rt45 := rt44
  let rt47 := rt45
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_nim_py_NimView_display_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt36 rt37 rt39 rt44 rt45 rt47 rt51 k_3 k_5 k_6 arg0 a2 m4 .null call6 a9 m11 .null call13 arg2 a16 m18 .null g20 neg22 res24 res26 call28 a31 m33 .null call35 a38 m40 .null arg1 callkw43 a46 m48 .null call50 kw42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_star_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_star_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_sun_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_sun_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_GravSys___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "planets" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "t" (Val.int 0)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "dt" (.float (UInt64.ofNat 4576918229304087675))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt1 rt2 rt3 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_GravSys___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_GravSys_start_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_GravSys_start_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_Star_acc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Vec" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_planet_and_moon_py_Star_acc_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt9 : Rt) (rt14 : Rt) (rt21 : Rt) (rt26 : Rt) (rt31 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (g2 : Val) (m5 : Val) (callkw8 : Val) (m11 : Val) (call13 : Val) (m16 : Val) (res18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_Block___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "size" (arg1)) →
    (ConcreteGlobalRead (rt1) f "Turtle" (g2)) →
    (ConcreteMethodRead (rt1) (g2) "__init__" (m5)) →
    (kwNames (k_1) (rt1) = .ok kw7 (rt1)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [arg0, .str "square", .bool false])) (kw7) (rt1) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "pu" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteMethodRead (rt14) (arg0) "shapesize" (m16)) →
    (ConcreteBinOp2 (rt14) 5 (arg1) (.float (UInt64.ofNat 4609434218613702656)) (res18)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [res18, .float (UInt64.ofNat 4609434218613702656), Val.int 2])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (arg0) "fillcolor" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.str "black"])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (arg0) "st" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt1 rt9 rt14 rt21 rt26 rt31 k_1 arg1 arg0 g2 m5 callkw8 m11 call13 m16 res18 call20 m23 call25 m28 call30 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hgm_4 hp_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hgm_15 hbo_16 hcall_2 hp_20 hgm_21 hcall_3 hp_25 hgm_26 hcall_4 hp_30
  let rt3 := rt1
  let rt4 := rt3
  let rt10 := rt9
  let rt15 := rt14
  let rt19 := rt15
  let rt22 := rt21
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_Block___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt9 rt10 rt14 rt15 rt19 rt21 rt22 rt26 rt27 rt31 k_1 arg1 arg0 g2 m5 .null callkw8 m11 .null call13 m16 .null res18 call20 m23 .null call25 m28 .null call30 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_Shelf___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "y" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "x" (.int (-150))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_Shelf___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_init_shelf_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Shelf" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_init_shelf_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_isort_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_isort_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_partition_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg0 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hboe_2
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_partition_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_2)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_randomize_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "disable_keys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_randomize_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_ssort_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_ssort_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_tree_py_maketree_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Turtle" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_tree_py_maketree_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt18 : Rt) (rt22 : Rt) (rt26 : Rt) (rt34 : Rt) (rt38 : Rt) (rt42 : Rt) (rt46 : Rt) (rt52 : Rt) (rt56 : Rt) (rt60 : Rt) (rt64 : Rt) (rt68 : Rt) (rt74 : Rt) (rt78 : Rt) (rt82 : Rt) (rt86 : Rt) (rt92 : Rt) (rt96 : Rt) (rt100 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (arg0 : Val) (res15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (call25 : Val) (g27 : Val) (neg29 : Val) (res31 : Val) (call33 : Val) (g35 : Val) (call37 : Val) (g39 : Val) (call41 : Val) (g43 : Val) (call45 : Val) (g47 : Val) (res49 : Val) (call51 : Val) (g53 : Val) (call55 : Val) (g57 : Val) (call59 : Val) (g61 : Val) (arg2 : Val) (call63 : Val) (g65 : Val) (call67 : Val) (g69 : Val) (res71 : Val) (call73 : Val) (g75 : Val) (call77 : Val) (g79 : Val) (call81 : Val) (g83 : Val) (call85 : Val) (g87 : Val) (res89 : Val) (call91 : Val) (g93 : Val) (call95 : Val) (g97 : Val) (call99 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_yinyang_py_yin_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "width" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [Val.int 3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "color" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [.str "black", arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "begin_fill" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "circle" (g13)) →
    (ConcreteBinOp2 (rt12) 11 (arg0) (.float (UInt64.ofNat 4611686018427387904)) (res15)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [res15, Val.int 180])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "circle" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0, Val.int 180])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "left" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [Val.int 180])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "circle" (g27)) →
    (ConcreteNeg (arg0) (neg29)) →
    (ConcreteBinOp2 (rt26) 11 (neg29) (.float (UInt64.ofNat 4611686018427387904)) (res31)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [res31, Val.int 180])) ([]) (rt26) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "end_fill" (g35)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [])) ([]) (rt34) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteGlobalRead (rt38) f "left" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [Val.int 90])) ([]) (rt38) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteGlobalRead (rt42) f "up" (g43)) →
    (ConcreteExtCall2 ext (g43) ((withSelf (.null) [])) ([]) (rt42) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteGlobalRead (rt46) f "forward" (g47)) →
    (ConcreteBinOp2 (rt46) 5 (arg0) (.float (UInt64.ofNat 4599976659396224614)) (res49)) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [res49])) ([]) (rt46) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteGlobalRead (rt52) f "right" (g53)) →
    (ConcreteExtCall2 ext (g53) ((withSelf (.null) [Val.int 90])) ([]) (rt52) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteGlobalRead (rt56) f "down" (g57)) →
    (ConcreteExtCall2 ext (g57) ((withSelf (.null) [])) ([]) (rt56) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteGlobalRead (rt60) f "color" (g61)) →
    (ConcreteExtCall2 ext (g61) ((withSelf (.null) [arg1, arg2])) ([]) (rt60) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteGlobalRead (rt64) f "begin_fill" (g65)) →
    (ConcreteExtCall2 ext (g65) ((withSelf (.null) [])) ([]) (rt64) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteGlobalRead (rt68) f "circle" (g69)) →
    (ConcreteBinOp2 (rt68) 5 (arg0) (.float (UInt64.ofNat 4594572339843380019)) (res71)) →
    (ConcreteExtCall2 ext (g69) ((withSelf (.null) [res71])) ([]) (rt68) (rt74) (call73)) →
    (rt74.pendingExc = .null) →
    (ConcreteGlobalRead (rt74) f "end_fill" (g75)) →
    (ConcreteExtCall2 ext (g75) ((withSelf (.null) [])) ([]) (rt74) (rt78) (call77)) →
    (rt78.pendingExc = .null) →
    (ConcreteGlobalRead (rt78) f "left" (g79)) →
    (ConcreteExtCall2 ext (g79) ((withSelf (.null) [Val.int 90])) ([]) (rt78) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    (ConcreteGlobalRead (rt82) f "up" (g83)) →
    (ConcreteExtCall2 ext (g83) ((withSelf (.null) [])) ([]) (rt82) (rt86) (call85)) →
    (rt86.pendingExc = .null) →
    (ConcreteGlobalRead (rt86) f "backward" (g87)) →
    (ConcreteBinOp2 (rt86) 5 (arg0) (.float (UInt64.ofNat 4599976659396224614)) (res89)) →
    (ConcreteExtCall2 ext (g87) ((withSelf (.null) [res89])) ([]) (rt86) (rt92) (call91)) →
    (rt92.pendingExc = .null) →
    (ConcreteGlobalRead (rt92) f "down" (g93)) →
    (ConcreteExtCall2 ext (g93) ((withSelf (.null) [])) ([]) (rt92) (rt96) (call95)) →
    (rt96.pendingExc = .null) →
    (ConcreteGlobalRead (rt96) f "left" (g97)) →
    (ConcreteExtCall2 ext (g97) ((withSelf (.null) [Val.int 90])) ([]) (rt96) (rt100) (call99)) →
    (rt100.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 99) f none rt = .ok (.none) { rt100 with pyRecursionRemaining := (rt100).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt4 rt8 rt12 rt18 rt22 rt26 rt34 rt38 rt42 rt46 rt52 rt56 rt60 rt64 rt68 rt74 rt78 rt82 rt86 rt92 rt96 rt100 g1 call3 g5 arg1 call7 g9 call11 g13 arg0 res15 call17 g19 call21 g23 call25 g27 neg29 res31 call33 g35 call37 g39 call41 g43 call45 g47 res49 call51 g53 call55 g57 call59 g61 arg2 call63 g65 call67 g69 res71 call73 g75 call77 g79 call81 g83 call85 g87 res89 call91 g93 call95 g97 call99 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hlg_8 hcall_1 hp_12 hlg_13 hcall_2 hp_17 hlg_18 hbo_19 hcall_3 hp_23 hlg_24 hcall_4 hp_28 hlg_29 hcall_5 hp_33 hlg_34 hng_35 hbo_36 hcall_6 hp_40 hlg_41 hcall_7 hp_45 hlg_46 hcall_8 hp_50 hlg_51 hcall_9 hp_55 hlg_56 hbo_57 hcall_10 hp_61 hlg_62 hcall_11 hp_66 hlg_67 hcall_12 hp_71 hlg_72 hcall_13 hp_76 hlg_77 hcall_14 hp_81 hlg_82 hbo_83 hcall_15 hp_87 hlg_88 hcall_16 hp_92 hlg_93 hcall_17 hp_97 hlg_98 hcall_18 hp_102 hlg_103 hbo_104 hcall_19 hp_108 hlg_109 hcall_20 hp_113 hlg_114 hcall_21 hp_118
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt24 := rt22
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt36 := rt34
  let rt40 := rt38
  let rt44 := rt42
  let rt48 := rt46
  let rt50 := rt48
  let rt54 := rt52
  let rt58 := rt56
  let rt62 := rt60
  let rt66 := rt64
  let rt70 := rt68
  let rt72 := rt70
  let rt76 := rt74
  let rt80 := rt78
  let rt84 := rt82
  let rt88 := rt86
  let rt90 := rt88
  let rt94 := rt92
  let rt98 := rt96
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_yinyang_py_yin_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 rt62 rt64 rt66 rt68 rt70 rt72 rt74 rt76 rt78 rt80 rt82 rt84 rt86 rt88 rt90 rt92 rt94 rt96 rt98 rt100 g1 call3 g5 arg1 call7 g9 call11 g13 arg0 res15 call17 g19 call21 g23 call25 g27 neg29 res31 call33 g35 call37 g39 call41 g43 call45 g47 res49 call51 g53 call55 g57 call59 g61 arg2 call63 g65 call67 g69 res71 call73 g75 call77 g79 call81 g83 call85 g87 res89 call91 g93 call95 g97 call99
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_40 (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_45 (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_50 (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_55 (concrete_loadGlobal_of_read _ _ _ _ hlg_56) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_57) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_61 (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_66 (concrete_loadGlobal_of_read _ _ _ _ hlg_67) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_71 (concrete_loadGlobal_of_read _ _ _ _ hlg_72) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_76 (concrete_loadGlobal_of_read _ _ _ _ hlg_77) (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_81 (concrete_loadGlobal_of_read _ _ _ _ hlg_82) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_83) (concreteExtCall2_methodParts hcall_15 _) (concreteExtCall2_isFunction hcall_15 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_15) hp_87 (concrete_loadGlobal_of_read _ _ _ _ hlg_88) (concreteExtCall2_methodParts hcall_16 _) (concreteExtCall2_isFunction hcall_16 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_16) hp_92 (concrete_loadGlobal_of_read _ _ _ _ hlg_93) (concreteExtCall2_methodParts hcall_17 _) (concreteExtCall2_isFunction hcall_17 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_17) hp_97 (concrete_loadGlobal_of_read _ _ _ _ hlg_98) (concreteExtCall2_methodParts hcall_18 _) (concreteExtCall2_isFunction hcall_18 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_18) hp_102 (concrete_loadGlobal_of_read _ _ _ _ hlg_103) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_104) (concreteExtCall2_methodParts hcall_19 _) (concreteExtCall2_isFunction hcall_19 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_19) hp_108 (concrete_loadGlobal_of_read _ _ _ _ hlg_109) (concreteExtCall2_methodParts hcall_20 _) (concreteExtCall2_isFunction hcall_20 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_20) hp_113 (concrete_loadGlobal_of_read _ _ _ _ hlg_114) (concreteExtCall2_methodParts hcall_21 _) (concreteExtCall2_isFunction hcall_21 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_21) hp_118

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__header_value_parser_py_get_group_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Group" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__header_value_parser_py_get_group_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt11 : Rt) (rt22 : Rt) (rt29 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (arg0 : Val) (a6 : Val) (a8 : Val) (res9 : Val) (a13 : Val) (a15 : Val) (res16 : Val) (a19 : Val) (res20 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_AddrlistClass___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "specials" (.str "()<>@,:;.\"[]")) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "pos" (Val.int 0)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "LWS" (.str " \t")) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "CR" (.str "\r\n")) →
    (ConcreteAttrRead2 (rt4) (arg0) "LWS" (a6)) →
    (ConcreteAttrRead2 (rt4) (arg0) "CR" (a8)) →
    (ConcreteBinOp2 (rt4) 0 (a6) (a8) (res9)) →
    (ConcreteAttrWrite (rt4) (rt11) (arg0) "FWS" (res9)) →
    (ConcreteAttrRead2 (rt11) (arg0) "specials" (a13)) →
    (ConcreteAttrRead2 (rt11) (arg0) "LWS" (a15)) →
    (ConcreteBinOp2 (rt11) 0 (a13) (a15) (res16)) →
    (ConcreteAttrRead2 (rt11) (arg0) "CR" (a19)) →
    (ConcreteBinOp2 (rt11) 0 (res16) (a19) (res20)) →
    (ConcreteAttrWrite (rt11) (rt22) (arg0) "atomends" (res20)) →
    (ConcreteAttrRead2 (rt22) (arg0) "atomends" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "replace" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str ".", .str ""])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "phraseends" (call28)) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "field" (arg1)) →
    (ConcreteAttrWrite ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) (rt32) (arg0) "commentlist" (.ref (rt31).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt11 rt22 rt29 rt30 rt31 rt32 arg0 a6 a8 res9 a13 a15 res16 a19 res20 a24 m26 call28 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hsa_5 hga_6 hga_7 hbo_8 hsa_9 hga_10 hga_11 hbo_12 hga_13 hbo_14 hsa_15 hga_16 hgm_17 hcall_0 hp_21 hsa_22 hsa_23 hsa_24
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt22
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_AddrlistClass___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt10 rt11 rt12 rt14 rt17 rt18 rt21 rt22 rt23 rt25 rt29 rt30 rt31 rt32 arg0 a6 a8 res9 a13 a15 res16 a19 res20 a24 m26 .null call28 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_AddrlistClass_getaddress_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "commentlist" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_AddrlistClass_getaddress_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt15 : Rt) (rt18 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (mod8 : Val) (impv10 : Val) (g12 : Val) (call14 : Val) (callkw17 : Val) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_as_uri_code k_2 k_3)) →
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
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.request" (k_2) (Val.int 0) (rt5) (rt9) (mod8)) →
    (ConcreteExtIsLazyImport ext (mod8) (rt9) (rt9) false) →
    (ConcreteExtImportFrom ext (mod8) "pathname2url" (rt9) (rt11) (impv10)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "str" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg0])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (kwNames (k_3) (rt15) = .ok kw16 (rt15)) →
    (ConcreteExtCall2 ext (impv10) ((withSelf (.null) [call14, .bool true])) (kw16) (rt15) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (callkw17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt5 rt9 rt11 rt15 rt18 k_2 k_3 arg0 m2 call4 mod8 impv10 g12 call14 callkw17 kw16 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6 him_7 hlz_8 hif_9 hp_10 hlg_11 hcall_1 hp_15 hp_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_as_uri_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt18 k_2 k_3 arg0 m2 .null call4 mod8 impv10 g12 call14 callkw17 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_7 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_8) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_iterdir_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt2) f "str" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 k_2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_iterdir_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt20 : Rt) (rt23 : Rt) (rt26 : Rt) (rt28 : Rt) (rt33 : Rt) (rt35 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (arg2 : Val) (call5 : Val) (g7 : Val) (arg1 : Val) (g9 : Val) (call11 : Val) (arg0 : Val) (m16 : Val) (arg3 : Val) (arg4 : Val) (callkw19 : Val) (sm21 : Val) (sself22 : Val) (sm24 : Val) (sself25 : Val) (call27 : Val) (m30 : Val) (call32 : Val) (call34 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_write_text_code k_3)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "text_encoding" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g7)) →
    (ConcreteGlobalRead (rt6) f "str" (g9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, g9])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteMethodRead (rt12) (arg0) "open" (m16)) →
    (kwNames (k_3) (rt12) = .ok kw18 (rt12)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.str "w", call5, arg3, arg4])) (kw18) (rt12) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw19) (specialName 1) (rt20) (rt23) (some (sm21, sself22))) →
    (ConcreteExtLookupSpecial ext (callkw19) (specialName 0) (rt23) (rt26) (some (sm24, sself25))) →
    (ConcreteExtCall2 ext (sm24) ((withSelf (sself25) [])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt28) (call27) "write" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [arg1])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm21) ((withSelf (sself22) [.none, .none, .none])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (call32) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt6 rt12 rt20 rt23 rt26 rt28 rt33 rt35 k_3 g1 a4 arg2 call5 g7 arg1 g9 call11 arg0 m16 arg3 arg4 callkw19 sm21 sself22 sm24 sself25 call27 m30 call32 call34 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hp_11 hlg_12 hlg_13 hcall_1 hp_17 htr_18 hgm_19 hp_20 hcall_2 hp_24 hls_25 hls_26 hcall_3 hp_30 hp_31 hgm_32 hcall_4 hp_36 hcall_5 hp_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_write_text_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt15 rt20 rt23 rt26 rt28 rt29 rt33 rt35 k_3 g1 a4 arg2 call5 g7 arg1 g9 call11 arg0 m16 .null arg3 arg4 callkw19 sm21 sself22 sm24 sself25 call27 m30 .null call32 call34 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_25) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_3 : Val) (k_7 : Val) (k_10 : Val) (k_11 : Val) (mod1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_as_uri_code k_3 k_7 k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt4) (mod1) "_deprecated" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 9 } (ev3) (rt4))
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt2 rt4 k_3 k_7 k_10 k_11 mod1 ev3 h0 hc hip hst hown hrec hexc him_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_as_uri_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 k_3 k_7 k_10 k_11 mod1 ev3
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_match_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_match_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_relative_to_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_relative_to_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib__os_py_ensure_different_files_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "info" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib__os_py_ensure_different_files_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib_types_py__JoinablePath_parts_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_explode_path" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib_types_py__JoinablePath_parts_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt17 : Rt) (rt20 : Rt) (rt23 : Rt) (rt25 : Rt) (rt30 : Rt) (rt32 : Rt) (k_3 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (arg0 : Val) (arg3 : Val) (arg4 : Val) (callkw16 : Val) (sm18 : Val) (sself19 : Val) (sm21 : Val) (sself22 : Val) (call24 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib_types_py__WritablePath_write_text_code k_3)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "text_encoding" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt4) f "str" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, g7])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteGlobalRead (rt10) f "vfsopen" (g13)) →
    (kwNames (k_3) (rt10) = .ok kw15 (rt10)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, .str "w", call3, arg3, arg4])) (kw15) (rt10) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw16) (specialName 1) (rt17) (rt20) (some (sm18, sself19))) →
    (ConcreteExtLookupSpecial ext (callkw16) (specialName 0) (rt20) (rt23) (some (sm21, sself22))) →
    (ConcreteExtCall2 ext (sm21) ((withSelf (sself22) [])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt25) (call24) "write" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [arg1])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm18) ((withSelf (sself19) [.none, .none, .none])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call29) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt4 rt10 rt17 rt20 rt23 rt25 rt30 rt32 k_3 g1 arg2 call3 g5 arg1 g7 call9 g13 arg0 arg3 arg4 callkw16 sm18 sself19 sm21 sself22 call24 m27 call29 call31 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hp_10 hlg_11 hlg_12 hcall_1 hp_16 htr_17 hlg_18 hp_19 hcall_2 hp_23 hls_24 hls_25 hcall_3 hp_29 hp_30 hgm_31 hcall_4 hp_35 hcall_5 hp_39
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib_types_py__WritablePath_write_text_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt17 rt20 rt23 rt25 rt26 rt30 rt32 k_3 g1 arg2 call3 g5 arg1 g7 call9 g13 arg0 arg3 arg4 callkw16 sm18 sself19 sm21 sself22 call24 m27 .null call29 call31 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_24) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___add___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "AddressList" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___add___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___iadd___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "addresslist" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___iadd___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___isub___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "addresslist" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___isub___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___sub___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "AddressList" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddressList___sub___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (arg1 = .none) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (rt2) (arg0) "atomends" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email__policybase_py__PolicyBase___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) "items" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt4 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email__policybase_py__PolicyBase___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_encoders_py_encode_7or8bit_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_payload" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.bool true])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (callkw5 = .none) →
    (ConcreteSetItem (rt6) (rt7) (arg0) (.str "Content-Transfer-Encoding") (.str "7bit")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt6 rt7 k_1 arg0 m2 callkw5 kw4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hp_2 hcall_0 hp_6 hp_7 hp_8 hsi_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_encoders_py_encode_7or8bit_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 k_1 arg0 m2 .null callkw5 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_9)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_errors_py_MessageDefect___init___code)) →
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
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "line" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt3 cf2 arg1 arg0 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_errors_py_MessageDefect___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt3 cf2 arg1 arg0 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt18 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (k_1 : Val) (k_2 : Val) (arg2 : Val) (arg0 : Val) (arg1 : Val) (a4 : Val) (a6 : Val) (g8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_feedparser_py_FeedParser___init___code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "policy" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_old_style_factory" (.bool false)) →
    (arg1 = .none) →
    (ConcreteAttrRead2 (rt2) (arg2) "message_factory" (a4)) →
    (a4 ≠ .none) →
    (ConcreteAttrRead2 (rt2) (arg2) "message_factory" (a6)) →
    (ConcreteAttrWrite (rt2) (rt7) (arg0) "_factory" (a6)) →
    (ConcreteGlobalRead (rt7) f "BufferedSubFile" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_input" (call10)) →
    (ConcreteAttrWrite ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) (rt13) (arg0) "_msgstack" (.ref (rt12).heap.size)) →
    (ConcreteMethodRead (rt13) (arg0) "_parsegen" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (call17) "__next__" (a20)) →
    (ConcreteAttrWrite (rt18) (rt21) (arg0) "_parse" (a20)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "_cur" (.none)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_last" (.none)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_headersonly" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt1 rt2 rt7 rt11 rt12 rt13 rt18 rt21 rt22 rt23 rt24 k_1 k_2 arg2 arg0 arg1 a4 a6 g8 call10 m15 call17 a20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hp_5 hga_6 hp_7 hga_8 hsa_9 hlg_10 hcall_0 hp_14 hsa_15 hsa_16 hgm_17 hcall_1 hp_21 hga_22 hsa_23 hsa_24 hsa_25 hsa_26
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt7
  let rt14 := rt13
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_feedparser_py_FeedParser___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt12 rt13 rt14 rt18 rt19 rt21 rt22 rt23 rt24 k_1 k_2 arg2 arg0 arg1 a4 a6 g8 call10 m15 .null call17 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (k_1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (callkw7 : Val) (arg4 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_generator_py_DecodedGenerator___init___code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Generator" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg5])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (arg4 ≠ .none) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_fmt" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt8 rt9 k_1 g1 m4 arg0 arg1 arg2 arg3 arg5 callkw7 arg4 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hgm_7 hp_8 hcall_0 hp_12 hp_13 hsa_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_generator_py_DecodedGenerator___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt9 k_1 g1 m4 .null arg0 arg1 arg2 arg3 arg5 callkw7 arg4 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg2 : Val) (arg1 : Val) (arg0 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_generator_py_Generator___init___code)) →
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
    (arg2 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_fp" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_mangle_from_" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "maxheaderlen" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "policy" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg2 arg1 arg0 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_generator_py_Generator___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg2 arg1 arg0 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (arg5 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header___init___code)) →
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
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "USASCII" (g1)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_charset" (g1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_continuation_ws" (arg5)) →
    (ConcreteAttrWrite ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) (rt5) (arg0) "_chunks" (.ref (rt4).heap.size)) →
    (arg1 = .none) →
    (arg3 ≠ .none) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_maxlinelen" (arg3)) →
    (arg4 = .none) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_headerlen" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 29) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt3 rt4 rt5 rt6 rt7 arg2 g1 arg0 arg5 arg1 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hp_8 hsa_9 hsa_10 hsa_11 hp_12 hp_13 hsa_14 hp_15 hsa_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header___init___wp.2.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt5 rt6 rt7 arg2 g1 arg0 arg5 arg1 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) hp_12 hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header___str___code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_normalize" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header___str___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_make_header_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Header" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_make_header_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (rt24 : Rt) (rt27 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (res19 : Val) (a22 : Val) (mp23 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "registry" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "lower" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "default_class" (a12)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call9, a12])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "type" (g15)) →
    (ConcreteAttrRead2 (rt14) (call13) "__name__" (a18)) →
    (ConcreteBinOp2 (rt14) 0 (.str "_") (a18) (res19)) →
    (ConcreteAttrRead2 (rt14) (arg0) "base_class" (a22)) →
    (mkDict ({ rt14 with heap := (rt14).heap.push (.tuple ([call13, a22] : List Val).toArray) }) = .ok mp23 rt24) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [res19, .ref (rt14).heap.size, mp23])) ([]) (rt24) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt10 rt14 rt24 rt27 arg0 a2 m4 arg1 m7 call9 a12 call13 g15 a18 res19 a22 mp23 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hgm_4 hcall_0 hp_8 hga_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hbo_17 hga_18 hp_19 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt10 rt11 rt14 rt16 rt17 rt20 rt21 rt24 rt25 rt27 arg0 a2 m4 .null arg1 m7 .null call9 a12 call13 g15 a18 res19 a22 mp23 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun e => concrete_dictFromItems_nil e _ _) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (mp1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_HeaderRegistry___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "registry" (mp1)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "base_class" (arg1)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "default_class" (arg2)) →
    (ConcreteTruthy (rt6) (arg3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 rt4 rt5 rt6 mp1 arg0 arg1 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_6 hsa_7 hsa_8 htr_9
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_HeaderRegistry___init___wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt5 rt6 rt8 mp1 arg0 arg1 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_9)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_message_py_Message___contains___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "lower" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_message_py_Message___contains___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard95_bridge_count : Nat := 75
def shard95_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard95_bridge_thm : shard95_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-95"
    pyFile := "Lib/turtle.py"
    pyFns := ["libBridgesExt_shard_95"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (31 ok, 44 err; 54 pure, 21 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt95.lean"
    status := .proven
    prop := ``shard95_bridge_spec
    thm := some ``shard95_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt95
