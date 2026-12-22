import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17x
import PyLean.Bytecode.Wave17y
import PyLean.Bytecode.Wave17z
import PyLean.Bytecode.Wave18a
import PyLean.Bytecode.Wave18aa

/-!
PyLean.Tier2.LibBridgesExt43 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 43, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt43

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_iso2022_kr_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_kr", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_iso2022_kr_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_johab_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "johab", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_johab_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (callkw22 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_latin_1_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "encode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "decode" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g19)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso8859-1", a8, a12, g13, g15, g17, g19])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hlg_7 hlg_8 hlg_9 hp_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_latin_1_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "punycode", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_punycode_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_quopri_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "quopri_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "quopri_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "quopri", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_quopri_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (callkw22 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_raw_unicode_escape_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "encode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "decode" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g19)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "raw-unicode-escape", a8, a12, g13, g15, g17, g19])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hlg_7 hlg_8 hlg_9 hp_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_raw_unicode_escape_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_rot_13_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "rot-13", a10, a16, g17, g19, g21, g23, .bool false])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_rot_13_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jis_2004_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "shift_jis_2004", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jis_2004_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jis_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "shift_jis", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jis_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jisx0213_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "shift_jisx0213", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_shift_jisx0213_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_undefined_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "undefined", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_undefined_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (callkw22 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_unicode_escape_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "encode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "decode" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g19)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "unicode-escape", a8, a12, g13, g15, g17, g19])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hlg_7 hlg_8 hlg_9 hp_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_unicode_escape_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_be_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-16-be", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_be_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_le_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-16-le", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_le_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-16", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_16_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_be_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-32-be", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_be_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_le_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-32-le", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_le_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-32", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_32_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_7_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-7", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_7_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-8", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_sig_py_IncrementalDecoder__buffer_decode_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "first" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "utf_8_decode" (a8)) →
    (ConcreteExtCall ext (a8) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt10 k_1 k_2 k_3 arg0 a2 g5 a8 arg1 arg2 arg3 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hlg_6 hga_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_sig_py_IncrementalDecoder__buffer_decode_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt10 k_1 k_2 k_3 arg0 a2 g5 a8 arg1 arg2 arg3 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_sig_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "utf-8-sig", g5, g7, g9, g11, g13, g15])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_utf_8_sig_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_uu_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "uu_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "uu_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "uu", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17x.w17x_Lib_encodings_uu_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_encodings_zlib_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "zlib", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_encodings_zlib_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (0 < f.fast.size) →
    ((dictSetStr f.globals "_state" (.none) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (ConcreteTruthy (rt3) (g1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt3 g1 h0 hc hip hst hown hrec hexc hlg_0 hp_1 hp_2 htr_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_close_wp.2.2) P (concreteOM P) f rt rt2 rt3 rt5 g1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) hp_1 hp_2 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_filelineno_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "filelineno" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_filelineno_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_filename_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "filename" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_filename_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_fileno_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "fileno" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_fileno_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (k_2 : Val) (g1 : Val) (g5 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (callkw8 : Val) (g11 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_input_code k_2)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FileInput" (g5)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5, arg6])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ((dictSetStr f.globals "_state" (callkw8) : RM Unit) (rt9) = .ok () rt10) →
    (ConcreteGlobalRead (rt10) f "_state" (g11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (g11) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt9 rt10 k_2 g1 g5 arg0 arg1 arg2 arg3 arg4 arg5 arg6 callkw8 g11 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 htr_8 hlg_9 hp_10 hcall_0 hp_14 hp_15 hlg_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_input_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt9 rt10 rt12 k_2 g1 g5 arg0 arg1 arg2 arg3 arg4 arg5 arg6 callkw8 g11 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_isfirstline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "isfirstline" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_isfirstline_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_isstdin_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "isstdin" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_isstdin_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_lineno_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "lineno" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_lineno_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (g1 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_nextfile_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_state" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "nextfile" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt11 g1 g5 m8 call10 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_fileinput_py_nextfile_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 g1 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (cf2 : Val) (arg4 : Val) (g5 : Val) (dv7 : Val) (arg0 : Val) (sup9 : Val) (sa11 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call13 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_login_code)) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g5)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv7 rt8) →
    (dv7 ≠ .null) →
    (ConcreteExtCall ext (g5) ((if (25 &&& 2 != 0) || (g5 == .cls "super") then [dv7, arg0] else [])) ([]) (rt8) (rt10) (sup9)) →
    (ConcreteAttrRead (rt10) (sup9) "login" (sa11)) →
    (ConcreteExtCall ext (sa11) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt8 rt10 rt14 cf2 arg4 g5 dv7 arg0 sup9 sa11 arg1 arg2 arg3 call13 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 htr_8 hlg_9 hp_10 hp_11 hcall_0 hga_13 hcall_1 hp_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17y.w17y_Lib_ftplib_py_FTP_TLS_login_wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 cf2 arg4 g5 dv7 arg0 sup9 sa11 arg1 arg2 arg3 call13 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 hp_11 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_getpass_py__check_echo_char_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_getpass_py__check_echo_char_wp.1) P (concreteOM P) f rt arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_GNUTranslations_gettext_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt4) (arg0) "_catalog" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "get" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg1, call3])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (((((if pyIs (rt11) (call10) (call3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs (rt11) (call10) (call3) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt11 g1 call3 arg0 a6 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13 hp_14 hp_15 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_GNUTranslations_gettext_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 rt11 g1 call3 arg0 a6 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15 hp_16

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (m4 : Val) (arg3 : Val) (call6 : Val) (res8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_GNUTranslations_ngettext_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_catalog" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "plural" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteBinOp ({ rt7 with heap := (rt7).heap.push (.tuple ([arg1, call6] : List Val).toArray) }) 26 ((a2)) ((.ref (rt7).heap.size)) (res8)) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (res8) { { rt7 with heap := (rt7).heap.push (.tuple ([arg1, call6] : List Val).toArray) } with pyRecursionRemaining := ({ rt7 with heap := (rt7).heap.push (.tuple ([arg1, call6] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt7 arg0 a2 arg1 m4 arg3 call6 res8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hbo_9 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := { rt7 with heap := (rt7).heap.push (.tuple ([arg1, call6] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_GNUTranslations_ngettext_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 arg0 a2 arg1 m4 .null arg3 call6 res8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py__as_int2_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "operator" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "index" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py__as_int2_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (m6 : Val) (call8 : Val) (call10 : Val) (m13 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_dngettext_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "translation" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_localedirs" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "get" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt11) (call10) "ngettext" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt9 rt11 rt16 g1 arg0 g3 m6 call8 call10 m13 arg1 arg2 arg3 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hgm_6 hcall_0 hp_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_dngettext_wp.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt11 rt12 rt16 g1 arg0 g3 m6 .null call8 call10 m13 .null arg1 arg2 arg3 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (m6 : Val) (call8 : Val) (call10 : Val) (m13 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_dnpgettext_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "translation" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_localedirs" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "get" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt11) (call10) "npgettext" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [arg1, arg2, arg3, arg4])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt9 rt11 rt16 g1 arg0 g3 m6 call8 call10 m13 arg1 arg2 arg3 arg4 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hgm_7 hcall_0 hp_11 hcall_1 hp_15 hp_16 hgm_17 hcall_2 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_gettext_py_dnpgettext_wp.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt11 rt12 rt16 g1 arg0 g3 m6 .null call8 call10 m13 .null arg1 arg2 arg3 arg4 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_21

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__GlobberBase_selector_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "select_exists" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__GlobberBase_selector_wp.2.1) P (concreteOM P) f rt rt2 rt3 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__isdir_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "isdir" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt9 k_1 arg1 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__isdir_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 k_1 arg1 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__lexists_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "lexists" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt9 k_1 arg1 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py__lexists_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 k_1 arg1 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py_has_magic_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "magic_check_bytes" (g9)) →
    (ConcreteMethodRead (rt6) (g9) "search" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [arg0])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.bool (((if pyIs (rt15) (call14) (.none) then 1 else 0) ^^^ 1) != 0)) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 rt15 g1 arg0 g3 call5 g9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hgm_9 hcall_1 hp_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_glob_py_has_magic_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 g1 arg0 g3 call5 g9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_5 : Val) (k_12 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_begin_code k_5 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "headers" (a2)) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt k_5 k_12 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_begin_wp.2.2) P (concreteOM P) f rt rt1 k_5 k_12 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (a14 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "close" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg0) "fp" (a14)) →
    (ConcreteTruthy (rt12) (a14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hga_13 htr_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_close_wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (a14 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_flush_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "flush" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg0) "fp" (a14)) →
    (ConcreteTruthy (rt12) (a14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hga_13 htr_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_flush_wp.2.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (g12 : Val) (g14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_getheader_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "headers" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "headers" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "get_all" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt9) f "str" (g14)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [call8, g14])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (call8) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt9 rt17 arg0 a2 a4 m6 arg1 call8 g12 g14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 htr_10 hp_11 hlg_12 hlg_13 hcall_1 hp_17 htr_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_getheader_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 arg0 a2 a4 m6 .null arg1 call8 g12 g14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_readline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a4)) →
    (a4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt cf2 arg0 a4 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17z.w17z_Lib_http_client_py_HTTPResponse_readline_wp.2) P (concreteOM P) f rt rt3 cf2 arg0 a4 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_4) hp_5

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (call3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_events_py_new_event_loop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_event_loop_policy" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (call3) "new_event_loop" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt4 rt9 g1 call3 m6 call8 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hgm_5 hcall_1 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_events_py_new_event_loop_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 g1 call3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_4 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_9

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (call3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_events_py_set_event_loop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_event_loop_policy" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (call3) "set_event_loop" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 rt9 g1 call3 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_events_py_set_event_loop_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 g1 call3 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_10

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_exceptions_py_IncompleteReadError___reduce___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead (rt4) (arg0) "partial" (a6)) →
    (ConcreteAttrRead (rt4) (arg0) "expected" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.ref ({ rt4 with heap := (rt4).heap.push (.tuple ([a6, a8] : List Val).toArray) }).heap.size) { { { rt4 with heap := (rt4).heap.push (.tuple ([a6, a8] : List Val).toArray) } with heap := ({ rt4 with heap := (rt4).heap.push (.tuple ([a6, a8] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt4).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt4 with heap := (rt4).heap.push (.tuple ([a6, a8] : List Val).toArray) } with heap := ({ rt4 with heap := (rt4).heap.push (.tuple ([a6, a8] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt4).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 g1 arg0 call3 a6 a8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hga_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_exceptions_py_IncompleteReadError___reduce___wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 g1 arg0 call3 a6 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (a7 : Val) (call8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_locks_py_Condition_notify_all_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "notify" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_waiters" (a7)) →
    (ConcreteExtCall ext (g4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt9 rt11 arg0 m2 g4 a7 call8 call10 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_locks_py_Condition_notify_all_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt11 arg0 m2 .null g4 a7 call8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_LifoQueue__get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pop" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_LifoQueue__get_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_LifoQueue__put_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_LifoQueue__put_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_PriorityQueue__get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a2)) →
    (ConcreteExtCall ext (arg1) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 arg1 arg0 a2 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_PriorityQueue__get_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 arg1 arg0 a2 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (arg2 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_PriorityQueue__put_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a2)) →
    (ConcreteExtCall ext (arg2) ((withSelf (.null) [a2, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt4 arg2 arg0 a2 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_PriorityQueue__put_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 arg2 arg0 a2 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_Queue__put_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_Queue__put_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_Queue_qsize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_queue" (a4)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_queues_py_Queue_qsize_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner___enter___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lazy_init" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner___enter___wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner___exit___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "close" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner___exit___wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner_get_loop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lazy_init" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg0) "_loop" (a7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (a7) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_runners_py_Runner_get_loop_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 arg0 m2 .null call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_datagram_transport_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ensure_fd_no_transport" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "_SelectorDatagramTransport" (g6)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt9 arg0 m2 arg1 call4 g6 arg2 arg3 arg4 arg5 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hlg_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_datagram_transport_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null arg1 call4 g6 arg2 arg3 arg4 arg5 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_0 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (callkw9 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_socket_transport_code k_0)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ensure_fd_no_transport" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "_SelectorSocketTransport" (g6)) →
    (kwNames (k_0) (rt5) = .ok kw8 (rt5)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5, arg6])) (kw8) (rt5) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (callkw9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 rt10 k_0 arg0 m2 arg1 call4 g6 arg2 arg3 arg4 arg5 arg6 callkw9 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 hlg_12 hp_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__make_socket_transport_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt10 k_0 arg0 m2 .null arg1 call4 g6 arg2 arg3 arg4 arg5 arg6 callkw9 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_remove_reader_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ensure_fd_no_transport" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_remove_reader" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 arg1 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_remove_reader_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 arg0 m2 .null arg1 call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_remove_writer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ensure_fd_no_transport" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_remove_writer" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 arg1 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_remove_writer_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 arg0 m2 .null arg1 call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py__SelectorTransport_abort_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_force_close" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_selector_events_py__SelectorTransport_abort_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_get_extra_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_protocol" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_get_extra_info" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_get_extra_info_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_pause_reading_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_protocol" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_pause_reading" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_pause_reading_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_set_protocol_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ssl_protocol" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_set_app_protocol" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18a.w18a_Lib_asyncio_sslproto_py__SSLProtocolTransport_set_protocol_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_character_data_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cont_handler" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "characters" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_character_data_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_end_element_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cont_handler" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "endElement" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_end_element_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_end_namespace_decl_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cont_handler" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "endPrefixMapping" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_end_namespace_decl_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (arg4 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_notation_decl_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dtd_handler" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "notationDecl" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, arg4, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 arg4 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_notation_decl_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 arg4 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_processing_instruction_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cont_handler" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "processingInstruction" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave18aa.w18aa_Lib_xml_sax_expatreader_py_ExpatParser_processing_instruction_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard43_bridge_count : Nat := 75
def shard43_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard43_bridge_thm : shard43_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-43"
    pyFile := "Lib/encodings/iso2022_kr.py"
    pyFns := ["libBridgesExt_shard_43"]
    statement := "Concrete ObjModel bridges for 75 real Lib functions (5 pure concreteOM, 70 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt43.lean"
    status := .proven
    prop := ``shard43_bridge_spec
    thm := some ``shard43_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt43
