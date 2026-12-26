import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave19d
import PyLean.Bytecode.Wave19e
import PyLean.Bytecode.Wave19f
import PyLean.Bytecode.Wave19g

/-!
PyLean.Tier2.LibBridgesExt109 — Auto-generated ConcreteBridgeExt2 Shards (Shard 109, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt109

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt13 : Rt) (rt20 : Rt) (rt25 : Rt) (rt28 : Rt) (rt31 : Rt) (rt33 : Rt) (rt37 : Rt) (rt46 : Rt) (rt48 : Rt) (k_0 : Val) (fn1 : Val) (arg0 : Val) (m4 : Val) (g6 : Val) (a9 : Val) (arg1 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (a18 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (sm26 : Val) (sself27 : Val) (sm29 : Val) (sself30 : Val) (call32 : Val) (a35 : Val) (call36 : Val) (m41 : Val) (a44 : Val) (call45 : Val) (call47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Subscript_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt2) (arg0) "set_precedence" (m4)) →
    (ConcreteGlobalRead (rt2) f "_Precedence" (g6)) →
    (ConcreteAttrRead2 (rt2) (g6) "ATOM" (a9)) →
    (ConcreteAttrRead2 (rt2) (arg1) "value" (a11)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a9, a11])) ([]) (rt2) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "traverse" (m15)) →
    (ConcreteAttrRead2 (rt13) (arg1) "value" (a18)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [a18])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (arg0) "delimit" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.str "[", .str "]"])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call24) (specialName 1) (rt25) (rt28) (some (sm26, sself27))) →
    (ConcreteExtLookupSpecial ext (call24) (specialName 0) (rt28) (rt31) (some (sm29, sself30))) →
    (ConcreteExtCall2 ext (sm29) ((withSelf (sself30) [])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrRead2 (rt33) (arg1) "slice" (a35)) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (.null) [a35])) ([]) (rt33) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteTruthy (rt37) (call36) false) →
    (ConcreteMethodRead (rt37) (arg0) "traverse" (m41)) →
    (ConcreteAttrRead2 (rt37) (arg1) "slice" (a44)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [a44])) ([]) (rt37) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm26) ((withSelf (sself27) [.none, .none, .none])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt2 rt13 rt20 rt25 rt28 rt31 rt33 rt37 rt46 rt48 k_0 fn1 arg0 m4 g6 a9 arg1 a11 call12 m15 a18 call19 m22 call24 sm26 sself27 sm29 sself30 call32 a35 call36 m41 a44 call45 call47 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hlg_5 hga_6 hga_7 hcall_0 hp_11 hgm_12 hga_13 hcall_1 hp_17 hgm_18 hcall_2 hp_22 hls_23 hls_24 hcall_3 hp_28 hga_29 hcall_4 hp_33 htr_34 hgm_35 hga_36 hcall_5 hp_40 hcall_6 hp_44
  let rt3 := rt2
  let rt7 := rt3
  let rt8 := rt7
  let rt10 := rt8
  let rt14 := rt13
  let rt17 := rt14
  let rt21 := rt20
  let rt34 := rt33
  let rt39 := rt37
  let rt40 := rt39
  let rt43 := rt40
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Subscript_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt13 rt14 rt17 rt20 rt21 rt25 rt28 rt31 rt33 rt34 rt37 rt39 rt40 rt43 rt46 rt48 k_0 fn1 arg0 m4 .null g6 a9 arg1 a11 call12 m15 .null a18 call19 m22 .null call24 sm26 sself27 sm29 sself30 call32 a35 call36 m41 .null a44 call45 call47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_23) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt16 : Rt) (rt18 : Rt) (rt24 : Rt) (rt26 : Rt) (rt31 : Rt) (rt36 : Rt) (rt39 : Rt) (rt42 : Rt) (rt45 : Rt) (rt47 : Rt) (rt49 : Rt) (rt56 : Rt) (rt58 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (callkw7 : Val) (dv9 : Val) (m12 : Val) (fn14 : Val) (dv17 : Val) (a20 : Val) (arg1 : Val) (a22 : Val) (call23 : Val) (dv25 : Val) (m28 : Val) (dv30 : Val) (m33 : Val) (call35 : Val) (callkw38 : Val) (sm40 : Val) (sself41 : Val) (sm43 : Val) (sself44 : Val) (call46 : Val) (dv48 : Val) (m51 : Val) (a54 : Val) (call55 : Val) (call57 : Val) (kw6 : List String) (kw37 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_With_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (kwNames (k_1) (rt2) = .ok kw6 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "with ", .bool false])) (kw6) (rt2) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt8) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt10) (dv9) "interleave" (m12)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt10 with heap := (rt10).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn14 rt15) →
    ((setFuncAttrBody 8 (.ref (rt10).heap.size) (fn14) : RM Unit) (rt15) = .ok () rt16) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt16) = .ok dv17 rt18) →
    ((dv17 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt18) (dv17) "traverse" (a20)) →
    (ConcreteAttrRead2 (rt18) (arg1) "items" (a22)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [fn14, a20, a22])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt24) = .ok dv25 rt26) →
    ((dv25 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt26) (dv25) "block" (m28)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt26) = .ok dv30 rt31) →
    ((dv30 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt31) (dv30) "get_type_comment" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [arg1])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (kwNames (k_3) (rt36) = .ok kw37 (rt36)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [call35])) (kw37) (rt36) (rt39) (callkw38)) →
    (rt39.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw38) (specialName 1) (rt39) (rt42) (some (sm40, sself41))) →
    (ConcreteExtLookupSpecial ext (callkw38) (specialName 0) (rt42) (rt45) (some (sm43, sself44))) →
    (ConcreteExtCall2 ext (sm43) ((withSelf (sself44) [])) ([]) (rt45) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt47) = .ok dv48 rt49) →
    ((dv48 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt49) (dv48) "traverse" (m51)) →
    (ConcreteAttrRead2 (rt49) (arg1) "body" (a54)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [a54])) ([]) (rt49) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm40) ((withSelf (sself41) [.none, .none, .none])) ([]) (rt56) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt2 rt8 rt10 rt15 rt16 rt18 rt24 rt26 rt31 rt36 rt39 rt42 rt45 rt47 rt49 rt56 rt58 k_1 k_2 k_3 arg0 dv1 m4 callkw7 dv9 m12 fn14 dv17 a20 arg1 a22 call23 dv25 m28 dv30 m33 call35 callkw38 sm40 sself41 sm43 sself44 call46 dv48 m51 a54 call55 call57 kw6 kw37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hp_6 hcall_0 hp_10 hp_11 hp_12 hgm_13 hp_14 hp_15 hp_16 hp_17 hga_18 hga_19 hcall_1 hp_23 hp_24 hp_25 hgm_26 hp_27 hp_28 hgm_29 hcall_2 hp_33 hp_34 hcall_3 hp_38 hls_39 hls_40 hcall_4 hp_44 hp_45 hp_46 hgm_47 hga_48 hcall_5 hp_52 hcall_6 hp_56
  let rt3 := rt2
  let rt11 := rt10
  let rt19 := rt18
  let rt21 := rt19
  let rt27 := rt26
  let rt32 := rt31
  let rt50 := rt49
  let rt53 := rt50
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_With_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt10 rt11 rt15 rt16 rt18 rt19 rt21 rt24 rt26 rt27 rt31 rt32 rt36 rt39 rt42 rt45 rt47 rt49 rt50 rt53 rt56 rt58 k_1 k_2 k_3 arg0 dv1 m4 .null callkw7 dv9 m12 .null fn14 dv17 a20 arg1 a22 call23 dv25 m28 .null dv30 m33 .null call35 callkw38 sm40 sself41 sm43 sself44 call46 dv48 m51 .null a54 call55 call57 kw6 kw37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) hp_14 hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) hp_27 hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 hp_34 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_39) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 hp_45 hp_46 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_52 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_56

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_YieldFrom_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "require_parens" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_YieldFrom_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_comprehension_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "is_async" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_comprehension_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__colorize_py_ThemeSection_no_colors_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "__dataclass_fields__" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 rt5 k_1 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgae_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__colorize_py_ThemeSection_no_colors_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt16 : Rt) (k_1 : Val) (k_2 : Val) (k_13 : Val) (fn1 : Val) (fn3 : Val) (arg0 : Val) (g7 : Val) (a10 : Val) (a12 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__colorize_py_can_colorize_code k_1 k_2 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt2) = .ok fn3 rt4) →
    ((setFuncAttrBody 16 (fn1) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    ((setFuncAttrBody 1 (k_13) (fn3) : RM Unit) (rt5) = .ok () rt6) →
    (1 < f.fast.size) →
    ((arg0 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt6) f "sys" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "flags" (a10)) →
    (ConcreteAttrRead2 (rt6) (a10) "ignore_environment" (a12)) →
    (ConcreteTruthy (rt6) (a12) true) →
    (ConcreteExtCall2 ext (fn3) ((withSelf (.null) [.str "NO_COLOR"])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.bool false) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt4 rt5 rt6 rt16 k_1 k_2 k_13 fn1 fn3 arg0 g7 a10 a12 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hga_8 hga_9 htr_10 hcall_0 hp_14 htr_15
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__colorize_py_can_colorize_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt14 rt16 rt18 k_1 k_2 k_13 fn1 fn3 arg0 g7 a10 a12 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__pydecimal_py_localcontext_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((arg0 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ContextManager" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 16 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__pydecimal_py_localcontext_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (k_0 : Val) (g1 : Val) (call3 : Val) (arg0 : Val) (g6 : Val) (call8 : Val) (fn10 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__weakrefset_py_WeakSet___init___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "set" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "data" (call3)) →
    (ConcreteGlobalRead (rt5) f "ref" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg0])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([call8] : List Val).toArray) }) = .ok fn10 rt11) →
    ((setFuncAttrBody 1 (.ref (rt9).heap.size) (fn10) : RM Unit) (rt11) = .ok () rt12) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_remove" (fn10)) →
    ((arg1 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt4 rt5 rt9 rt11 rt12 rt13 k_0 g1 call3 arg0 g6 call8 fn10 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hsa_7 hlg_8 hcall_1 hp_12 hp_13 hp_14 hp_15 hsa_16 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__weakrefset_py_WeakSet___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt12 rt13 k_0 g1 call3 arg0 g6 call8 fn10 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) hp_17

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "log" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_log_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_log_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (arg2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_process_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "merge_extra" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "extra" (a6)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg2) (.str "extra") (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.ref (rt7).heap.size) { { rt7 with heap := (rt7).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ rt7 with heap := (rt7).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt7 arg0 a2 a6 arg2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 hsi_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_process_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 a6 arg2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_6)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_warn_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "warnings" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_LoggerAdapter_warn_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_Logger_log_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "raiseExceptions" (g9)) →
    (ConcreteTruthy (rt6) (g9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 g9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 htr_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_Logger_log_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 arg1 g3 call5 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "error" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_warn_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "warnings" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging___init___py_warn_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py_BaseConfigurator_resolve_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py_BaseConfigurator_resolve_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt14 : Rt) (k_1 : Val) (k_4 : Val) (arg0 : Val) (g1 : Val) (dv3 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py__is_queue_like_object_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) f "isinstance" (g1)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteGlobalRead (rt4) f "queue" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "Queue" (a8)) →
    (ConcreteGlobalRead (rt4) f "queue" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "SimpleQueue" (a12)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [dv3, .ref (rt4).heap.size])) ([]) ({ rt4 with heap := (rt4).heap.push (.tuple ([a8, a12] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.bool true) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt4 rt14 k_1 k_4 arg0 g1 dv3 g5 a8 g9 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hp_4 hlg_5 hga_6 hlg_7 hga_8 hcall_0 hp_12 htr_13
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py__is_queue_like_object_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 k_1 k_4 arg0 g1 dv3 g5 a8 g9 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py__resolve_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib_logging_config_py__resolve_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_0 : Val) (arg0 : Val) (arg1 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib__weakrefset_py_WeakSet___isub___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (arg1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "clear" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (arg0) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt7 k_0 arg0 arg1 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib__weakrefset_py_WeakSet___isub___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 k_0 arg0 arg1 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (rt13 : Rt) (k_0 : Val) (arg0 : Val) (dv1 : Val) (arg1 : Val) (dv3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (dv12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib__weakrefset_py_WeakSet___ixor___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (((((if pyIs (rt2) (dv1) (arg1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt4) (dv3) "data" (a6)) →
    (ConcreteMethodRead (rt4) (a6) "clear" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (dv12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt2 rt4 rt11 rt13 k_0 arg0 dv1 arg1 dv3 a6 m8 call10 dv12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hga_8 hgm_9 hcall_0 hp_13 hp_14 hp_15
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib__weakrefset_py_WeakSet___ixor___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 k_0 arg0 dv1 arg1 dv3 a6 m8 .null call10 dv12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 hp_15

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_annotationlib_py_ForwardRef___resolved_str___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__resolved_str_cache__" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__resolved_str_cache__" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt k_2 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_annotationlib_py_ForwardRef___resolved_str___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_annotationlib_py__template_to_ast_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "any" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_annotationlib_py__template_to_ast_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt13 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (callkw7 : Val) (m10 : Val) (call12 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop__do_shutdown_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_default_executor" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "shutdown" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bool true])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (arg0) "is_closed" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt8 rt13 k_1 arg0 a2 m4 callkw7 m10 call12 kw6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hp_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 htr_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt8
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop__do_shutdown_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt8 rt9 rt13 rt15 k_1 arg0 a2 m4 .null callkw7 m10 .null call12 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_call_later_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TypeError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_call_later_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_create_task_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_closed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_create_task_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_run_in_executor_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_closed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_BaseEventLoop_run_in_executor_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_Server_sockets_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sockets" (a2)) →
    ((a2 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (k_2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt k_1 k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_events_py_Server_sockets_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__call_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_calls" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_calls" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "append" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 hgm_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__call_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_format_helpers_py__format_args_and_kwargs_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.str "()") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt k_2 k_3 arg2 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_format_helpers_py__format_args_and_kwargs_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_futures_py__copy_future_state_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "cancelled" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt5 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_futures_py__copy_future_state_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt14 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg5 : Val) (fn1 : Val) (fn3 : Val) (g8 : Val) (arg0 : Val) (arg1 : Val) (res10 : Val) (arg2 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_graph_py_format_call_graph_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[5]? = some arg5) →
    (5 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }) = .ok fn1 rt2) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    ((setFuncAttrBody 16 (fn1) (fn3) : RM Unit) (rt5) = .ok () rt6) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (fn3) (rt6) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "capture_call_graph" (g8)) →
    (ConcreteBinOp2 (rt7) 0 (arg1) (Val.int 1) (res10)) →
    (kwNames (k_3) (rt7) = .ok kw12 (rt7)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg0, res10, arg2])) (kw12) (rt7) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    ((callkw13 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.str "") { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt2 rt4 rt5 rt6 rt7 rt14 k_1 k_2 k_3 arg5 fn1 fn3 g8 arg0 arg1 res10 arg2 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hbo_11 hp_12 hcall_0 hp_16 hp_17 hp_18
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_graph_py_format_call_graph_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt6 rt7 rt9 rt11 rt14 k_1 k_2 k_3 arg5 fn1 fn3 g8 arg0 arg1 res10 arg2 callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 hp_18

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_proactor_events_py__ProactorWritePipeTransport___init___code)) →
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
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_proactor_events_py__ProactorWritePipeTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_selector_events_py__SelectorTransport__add_reader_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_reading" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_selector_events_py__SelectorTransport__add_reader_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (dv1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_sslproto_py_SSLProtocol__resume_reading_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt2) (dv1) "_app_reading_paused" (a4)) →
    (ConcreteTruthy (rt2) (a4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 k_1 arg0 dv1 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_sslproto_py_SSLProtocol__resume_reading_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 k_1 arg0 dv1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_tools_py__print_cycle_exception_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt2) f "print" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_1 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_tools_py__print_cycle_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt8 : Rt) (k_0 : Val) (arg0 : Val) (arg2 : Val) (fn1 : Val) (arg1 : Val) (m5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__sock_add_cancellation_callback_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (0 < f.fast.size) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) } with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt3) (arg1) "add_done_callback" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [fn1])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt3 rt8 k_0 arg0 arg2 fn1 arg1 m5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgm_8 hcall_0 hp_12
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__sock_add_cancellation_callback_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt8 k_0 arg0 arg2 fn1 arg1 m5 .null call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val) (res10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_clear_all_file_breaks_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canonic" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "breaks" (a7)) →
    (ConcreteContains (rt5) (a7) (call4) false) →
    (ConcreteBinOp2 (rt5) 6 (.str "There are no breakpoints in %s") (call4) (res10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (res10) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 k_2 arg0 m2 arg1 call4 a7 res10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hct_9 hbo_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_clear_all_file_breaks_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 k_2 arg0 m2 .null arg1 call4 a7 res10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (rt22 : Rt) (rt23 : Rt) (rt28 : Rt) (arg2 : Val) (arg3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg1 : Val) (g8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_run_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg2 : Val) ≠ Val.none) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reset" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "isinstance" (g6)) →
    (ConcreteGlobalRead (rt5) f "str" (g8)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg1, g8])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteMethodRead (rt11) (arg0) "start_trace" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "exec" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "quitting" (.bool true)) →
    (ConcreteMethodRead (rt23) (arg0) "stop_trace" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt5 rt11 rt18 rt22 rt23 rt28 arg2 arg3 arg0 m2 call4 g6 arg1 g8 call10 m15 call17 g19 call21 m25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hlg_11 hlg_12 hcall_1 hp_16 htr_17 hgm_18 hcall_2 hp_22 hlg_23 hcall_3 hp_27 hsa_28 hgm_29 hcall_4 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_run_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt14 rt18 rt20 rt22 rt23 rt24 rt28 arg2 arg3 arg0 m2 .null call4 g6 arg1 g8 call10 m15 .null call17 g19 call21 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_runcall_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "reset" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_runcall_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (mod6 : Val) (m9 : Val) (arg2 : Val) (call11 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_set_break_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canonic" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "linecache" (.none) (Val.int 0) (rt5) (rt7) (mod6)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt7) (mod6) "getline" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [call4, arg2])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteBinOp2 ({ rt12 with heap := (rt12).heap.push (.tuple ([call4, arg2] : List Val).toArray) }) 6 (.str "Line %s:%d does not exist") (.ref (rt12).heap.size) (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (res15) { { rt12 with heap := (rt12).heap.push (.tuple ([call4, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call4, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt5 rt7 rt12 arg0 m2 arg1 call4 mod6 m9 arg2 call11 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 him_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 htr_17 hbo_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt7
  let rt14 := rt12
  let rt16 := { rt14 with heap := (rt14).heap.push (.tuple ([call4, arg2] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_bdb_py_Bdb_set_break_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt16 arg0 m2 .null arg1 call4 mod6 m9 .null arg2 call11 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_9 fr)) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_cmd_py_Cmd_completenames_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 0 (.str "do_") (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_cmd_py_Cmd_completenames_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_compression__common__streams_py_DecompressReader___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fp" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_1 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_compression__common__streams_py_DecompressReader___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_compression__common__streams_py_DecompressReader__rewind_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fp" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_compression__common__streams_py_DecompressReader__rewind_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures__base_py_Future_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_condition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures__base_py_Future_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures_process_py__python_exit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((dictSetStr f.globals "_global_shutdown" (.bool true) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (ConcreteGlobalMiss (rt1) (rt3) f "list" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 4 } (ev2) (rt3))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt1 rt3 ev2 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures_process_py__python_exit_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures_thread_py__python_exit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_global_shutdown_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19e.w19e_Lib_concurrent_futures_thread_py__python_exit_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_add_reader_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_ensure_fd_no_transport" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_add_reader_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_add_writer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_ensure_fd_no_transport" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_add_writer_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_tasks_py_create_task_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "events" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_tasks_py_create_task_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_trsock_py_TransportSocket_getsockopt_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_trsock_py_TransportSocket_getsockopt_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_trsock_py_TransportSocket_setsockopt_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_asyncio_trsock_py_TransportSocket_setsockopt_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt11 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (g8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_bdb_py_Bdb_clear_bpbynumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_bpbynumber" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "ValueError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "str" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [ev1])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call10) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt2 rt5 rt7 rt11 arg0 ev1 g3 g8 call10 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hp_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hp_12 hp_13
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_bdb_py_Bdb_clear_bpbynumber_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 arg0 ev1 g3 g8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 hp_13

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_futures_thread_py_ThreadPoolExecutor_submit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_shutdown_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_futures_thread_py_ThreadPoolExecutor_submit_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (arg2 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_interpreters___init___py_Interpreter_prepare_main_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_interpreters" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "set___main___attrs" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_id" (a6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6, arg2, .bool true])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt9 k_1 arg1 arg2 g1 a4 arg0 a6 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_interpreters___init___py_Interpreter_prepare_main_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 k_1 arg1 arg2 g1 a4 arg0 a6 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_interpreters__queues_py_list_all_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "_queues" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_concurrent_interpreters__queues_py_list_all_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_copyreg_py___newobj___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__new__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_copyreg_py___newobj___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt12 : Rt) (k_0 : Val) (k_1 : Val) (arg1 : Val) (fn1 : Val) (g4 : Val) (g6 : Val) (arg0 : Val) (call8 : Val) (callkw11 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes__aix_py__last_version_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "max" (g4)) →
    (ConcreteGlobalRead (rt3) f "reversed" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg0])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (kwNames (k_1) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call8, fn1])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt2 rt3 rt9 rt12 k_0 k_1 arg1 fn1 g4 g6 arg0 call8 callkw11 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hlg_7 hcall_0 hp_11 hp_12 hcall_1 hp_16
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes__aix_py__last_version_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt12 k_0 k_1 arg1 fn1 g4 g6 arg0 call8 callkw11 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes__aix_py_get_libpaths_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "environ" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes__aix_py_get_libpaths_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes_macholib_dyld_py_dyld_image_suffix_search_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dyld_image_suffix" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call3 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt4 k_1 g1 arg1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_ctypes_macholib_dyld_py_dyld_image_suffix_search_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 k_1 g1 arg1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt21 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (arg1 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (a17 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dbm_sqlite3_py__Database___delitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_execute" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DELETE_KEY" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt15) (call14) "rowcount" (a17)) →
    (ConcreteTruthy (rt15) (a17) true) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt7 rt10 rt13 rt15 rt21 arg0 m2 g4 arg1 call6 sm8 sself9 sm11 sself12 call14 a17 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hlg_3 hcall_0 hp_7 hls_8 hls_9 hcall_1 hp_13 hp_14 hga_15 htr_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt16 := rt15
  let rt19 := rt16
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dbm_sqlite3_py__Database___delitem___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt10 rt13 rt15 rt16 rt19 rt21 arg0 m2 .null g4 arg1 call6 sm8 sself9 sm11 sself12 call14 a17 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dbm_sqlite3_py__Database__execute_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_cx" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dbm_sqlite3_py__Database__execute_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg2 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_ArgResolver_offset_from_jump_arg_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_deoptop" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "hasjabs" (g5)) →
    (ConcreteContains (rt4) (g5) (call3) true) →
    (ConcreteBinOp2 (rt4) 5 (arg2) (Val.int 2) (res9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (res9) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt4 g1 arg1 call3 g5 arg2 res9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hct_9 hbo_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_ArgResolver_offset_from_jump_arg_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg1 call3 g5 arg2 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_Formatter_print_exception_table_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a2)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt k_1 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_Formatter_print_exception_table_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 k_1 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__disassemble_str_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_disassemble_recursive" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__disassemble_str_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (res9 : Val) (call11 : Val) (g13 : Val) (g17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_jump_target_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_deoptop" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_get_cache_size" (g5)) →
    (ConcreteGlobalRead (rt4) f "_all_opname" (g7)) →
    (ConcreteBinOp2 (rt4) 26 (g7) (call3) (res9)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [res9])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "hasjrel" (g13)) →
    (ConcreteContains (rt12) (g13) (call3) false) →
    (ConcreteGlobalRead (rt12) f "hasjabs" (g17)) →
    (ConcreteContains (rt12) (g17) (call3) false) →
    (5 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt4 rt12 g1 arg0 call3 g5 g7 res9 call11 g13 g17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hlg_8 hbo_9 hcall_1 hp_13 hp_14 hlg_15 hct_16 hlg_17 hct_18 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_jump_target_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 g1 arg0 call3 g5 g7 res9 call11 g13 g17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_18) hp_19

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_name_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNKNOWN" (g1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, .str ""] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, .str ""] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg1 g1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_name_info_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_positions_width_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "co_positions" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py__get_positions_width_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_3)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_pretty_flags_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_dis_py_pretty_flags_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_DocFileSuite_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_DocTestSuite" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_DocFileSuite_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_DocTestParser_get_examples_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parse" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_DocTestParser_get_examples_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py__DocTestCaseRunner___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py__DocTestCaseRunner___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt11 : Rt) (rt13 : Rt) (rt25 : Rt) (rt27 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg4 : Val) (res4 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val) (res8 : Val) (intr12 : Val) (a15 : Val) (m17 : Val) (a20 : Val) (m22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py__DocTestCaseRunner_report_unexpected_exception_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_add_traceback" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg4) (Val.int 2) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) 26 (arg4) (k_1) (res8)) →
    (ConcreteExtListExtend ext (.ref (rt7).heap.size) (res8) ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) (rt10)) →
    ((listAppend (.ref (rt7).heap.size) (call6) : RM Unit) (rt10) = .ok () rt11) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (6) (.ref (rt7).heap.size) (rt11) (rt13) (intr12)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "_test_result" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "addSubTest" (m17)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_test_case" (a20)) →
    (ConcreteMethodRead (rt13) (arg0) "_subTest" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt13) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [a20, call24, intr12])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt7 rt10 rt11 rt13 rt25 rt27 k_1 arg0 m2 arg4 res4 arg2 arg3 call6 res8 intr12 a15 m17 a20 m22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hbo_5 hcall_0 hp_9 hp_10 hbo_11 hle_12 hp_13 hin_14 hp_15 hga_16 hgm_17 hga_18 hgm_19 hcall_1 hp_23 hcall_2 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := { rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }
  let rt14 := rt13
  let rt16 := rt14
  let rt19 := rt16
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py__DocTestCaseRunner_report_unexpected_exception_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt11 rt13 rt14 rt16 rt19 rt21 rt25 rt27 k_1 arg0 m2 .null arg4 res4 arg2 arg3 call6 res8 intr12 a15 m17 .null a20 m22 .null call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_12) hp_13 (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_14 fr)) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_script_from_examples_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "DocTestParser" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_doctest_py_script_from_examples_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19f.w19f_Lib_encodings_punycode_py_generate_integers_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "bytearray" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19f.w19f_Lib_encodings_punycode_py_generate_integers_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19g.w19g_Lib_copyreg_py___newobj_ex___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__new__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19g.w19g_Lib_copyreg_py___newobj_ex___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard109_bridge_count : Nat := 75
def shard109_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard109_bridge_thm : shard109_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-109"
    pyFile := "Lib/_ast_unparse.py"
    pyFns := ["libBridgesExt_shard_109"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (33 ok, 42 err; 49 pure, 26 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt109.lean"
    status := .proven
    prop := ``shard109_bridge_spec
    thm := some ``shard109_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt109
