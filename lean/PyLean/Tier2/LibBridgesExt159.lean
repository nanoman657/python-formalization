import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ac
import PyLean.Bytecode.Wave22ad
import PyLean.Bytecode.Wave22ae

/-!
PyLean.Tier2.LibBridgesExt159 — Auto-generated ConcreteBridgeExt2 Shards (Shard 159, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt159

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (sl14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_get_base_indent_string_L561_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_study2" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "stmt_start" (a7)) →
    (ConcreteAttrRead2 (rt5) (arg0) "stmt_end" (a9)) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "code" (a11)) →
    (4 < f.fast.size) →
    (ConcreteCompare 18 (a7) (a9) (.bool false)) →
    (ConcreteGetItem ({ rt5 with heap := (rt5).heap.push (.slice (a7) (a7) .none) }) (a11) (.ref (rt5).heap.size) (sl14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (sl14) { { rt5 with heap := (rt5).heap.push (.slice (a7) (a7) .none) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.slice (a7) (a7) .none) }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 a9 a11 sl14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hga_7 hp_8 hp_9 hp_10 hga_11 hp_12 hcm_13 hgi_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := { rt12 with heap := (rt12).heap.push (.slice (a7) (a7) .none) }
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_get_base_indent_string_L561_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt12 rt15 arg0 m2 .null call4 a7 a9 a11 sl14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt8 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_set_code_L136_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (Val.int 0) (.bool true)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "code" (arg1)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "study_level" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt4 rt7 rt8 g1 arg1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7 hsa_8 hsa_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_set_code_L136_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 g1 arg1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_set_lo_L193_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyparse_py_Parser_set_lo_L193_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_ModifiedInterpreter_build_subprocess_arglist_L452_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "port" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_ModifiedInterpreter_build_subprocess_arglist_L452_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt17 : Rt) (rt24 : Rt) (rt31 : Rt) (rt38 : Rt) (rt45 : Rt) (rt50 : Rt) (rt55 : Rt) (rt69 : Rt) (rt73 : Rt) (rt77 : Rt) (rt86 : Rt) (rt93 : Rt) (k_11 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (arg0 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (a26 : Val) (m28 : Val) (call30 : Val) (a33 : Val) (m35 : Val) (call37 : Val) (a40 : Val) (m42 : Val) (call44 : Val) (m47 : Val) (call49 : Val) (m52 : Val) (call54 : Val) (a59 : Val) (m61 : Val) (res63 : Val) (m66 : Val) (call68 : Val) (a71 : Val) (call72 : Val) (g74 : Val) (call76 : Val) (a81 : Val) (m83 : Val) (call85 : Val) (a88 : Val) (m90 : Val) (call92 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_PyShell_recall_L1359_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "sub" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "^\\s*\\n", .str "", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "re" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "sub" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [.str "\\n\\s*$", .str "", call5])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "split" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "\n"])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (arg0) "text" (a19)) →
    (ConcreteMethodRead (rt17) (a19) "undo_block_start" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrRead2 (rt24) (arg0) "text" (a26)) →
    (ConcreteMethodRead (rt24) (a26) "tag_remove" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [.str "sel", .str "1.0", .str "end"])) ([]) (rt24) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrRead2 (rt31) (arg0) "text" (a33)) →
    (ConcreteMethodRead (rt31) (a33) "mark_set" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.str "insert", .str "end-1c"])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg0) "text" (a40)) →
    (ConcreteMethodRead (rt38) (a40) "get" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [.str "insert linestart", .str "insert"])) ([]) (rt38) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt45) (call44) "rstrip" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [])) ([]) (rt45) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteMethodRead (rt50) (call49) "endswith" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.str ":"])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteTruthy (rt55) (call54) false) →
    (ConcreteAttrRead2 (rt55) (arg0) "text" (a59)) →
    (ConcreteMethodRead (rt55) (a59) "insert" (m61)) →
    (ConcreteBinOp2 (rt55) 26 (call16) (Val.int 0) (res63)) →
    (ConcreteMethodRead (rt55) (res63) "strip" (m66)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [])) ([]) (rt55) (rt69) (call68)) →
    (rt69.pendingExc = .null) →
    (ConcreteAttrRead2 (rt69) (arg0) "user_input_insert_tags" (a71)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [.str "insert", call68, a71])) ([]) (rt69) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteGlobalRead (rt73) f "len" (g74)) →
    (ConcreteExtCall2 ext (g74) ((withSelf (.null) [call16])) ([]) (rt73) (rt77) (call76)) →
    (rt77.pendingExc = .null) →
    (ConcreteCompare 148 (call76) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt77) (arg0) "text" (a81)) →
    (ConcreteMethodRead (rt77) (a81) "see" (m83)) →
    (ConcreteExtCall2 ext (m83) ((withSelf (.null) [.str "insert"])) ([]) (rt77) (rt86) (call85)) →
    (rt86.pendingExc = .null) →
    (ConcreteAttrRead2 (rt86) (arg0) "text" (a88)) →
    (ConcreteMethodRead (rt86) (a88) "undo_block_stop" (m90)) →
    (ConcreteExtCall2 ext (m90) ((withSelf (.null) [])) ([]) (rt86) (rt93) (call92)) →
    (rt93.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 91) f none rt = .ok (.none) { rt93 with pyRecursionRemaining := (rt93).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt6 rt12 rt17 rt24 rt31 rt38 rt45 rt50 rt55 rt69 rt73 rt77 rt86 rt93 k_11 g1 a4 arg1 call5 g7 a10 call11 m14 call16 arg0 a19 m21 call23 a26 m28 call30 a33 m35 call37 a40 m42 call44 m47 call49 m52 call54 a59 m61 res63 m66 call68 a71 call72 g74 call76 a81 m83 call85 a88 m90 call92 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 hp_21 hga_22 hgm_23 hcall_3 hp_27 hga_28 hgm_29 hcall_4 hp_33 hga_34 hgm_35 hcall_5 hp_39 hga_40 hgm_41 hcall_6 hp_45 hp_46 hgm_47 hcall_7 hp_51 hgm_52 hcall_8 hp_56 htr_57 hga_58 hgm_59 hbo_60 hgm_61 hcall_9 hp_65 hga_66 hcall_10 hp_70 hlg_71 hcall_11 hp_75 hcm_76 hga_77 hgm_78 hcall_12 hp_82 hga_83 hgm_84 hcall_13 hp_88
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt12
  let rt18 := rt17
  let rt20 := rt18
  let rt25 := rt24
  let rt27 := rt25
  let rt32 := rt31
  let rt34 := rt32
  let rt39 := rt38
  let rt41 := rt39
  let rt46 := rt45
  let rt51 := rt50
  let rt57 := rt55
  let rt58 := rt57
  let rt60 := rt58
  let rt64 := rt60
  let rt65 := rt64
  let rt70 := rt69
  let rt75 := rt73
  let rt78 := rt77
  let rt80 := rt78
  let rt82 := rt80
  let rt87 := rt86
  let rt89 := rt87
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_PyShell_recall_L1359_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt13 rt17 rt18 rt20 rt24 rt25 rt27 rt31 rt32 rt34 rt38 rt39 rt41 rt45 rt46 rt50 rt51 rt55 rt57 rt58 rt60 rt64 rt65 rt69 rt70 rt73 rt75 rt77 rt78 rt80 rt82 rt86 rt87 rt89 rt93 k_11 g1 a4 arg1 call5 g7 a10 call11 m14 .null call16 arg0 a19 m21 .null call23 a26 m28 .null call30 a33 m35 .null call37 a40 m42 .null call44 m47 .null call49 m52 .null call54 a59 m61 .null res63 m66 .null call68 a71 call72 g74 call76 a81 m83 .null call85 a88 m90 .null call92
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45 hp_46 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_56 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_59) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_60) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_61) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_65 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_66) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_70 (concrete_loadGlobal_of_read _ _ _ _ hlg_71) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_75 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_76) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_77) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_78) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_82 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_83) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_84) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_88

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (rt27 : Rt) (rt32 : Rt) (rt39 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (a13 : Val) (m15 : Val) (call17 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (m29 : Val) (call31 : Val) (a34 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_PyShell_resetoutput_L1444_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "iomark", .str "end-1c"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "history" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (ConcreteAttrRead2 (rt7) (arg0) "text" (a13)) →
    (ConcreteMethodRead (rt7) (a13) "get" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "end-2c"])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteCompare 119 (call17) (.str "\n") (.bool false)) →
    (ConcreteAttrRead2 (rt18) (arg0) "text" (a22)) →
    (ConcreteMethodRead (rt18) (a22) "mark_set" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "iomark", .str "end-1c"])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (arg0) "set_line_and_column" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteAttrRead2 (rt32) (arg0) "ctip" (a34)) →
    (ConcreteMethodRead (rt32) (a34) "remove_calltip_window" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [])) ([]) (rt32) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt18 rt27 rt32 rt39 arg0 a2 m4 call6 a9 a13 m15 call17 a22 m24 call26 m29 call31 a34 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 htr_9 hga_10 hgm_11 hcall_1 hp_15 hcm_16 hga_17 hgm_18 hcall_2 hp_22 hgm_23 hcall_3 hp_27 hga_28 hgm_29 hcall_4 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt14 := rt12
  let rt19 := rt18
  let rt21 := rt19
  let rt23 := rt21
  let rt28 := rt27
  let rt33 := rt32
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_pyshell_py_PyShell_resetoutput_L1444_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 rt14 rt18 rt19 rt21 rt23 rt27 rt28 rt32 rt33 rt35 rt39 arg0 a2 m4 .null call6 a9 a13 m15 .null call17 a22 m24 .null call26 m29 .null call31 a34 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (rt22 : Rt) (rt29 : Rt) (rt34 : Rt) (rt39 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (arg2 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (call33 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_replace_py_ReplaceDialog_show_hit_L243_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "mark_set" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "insert", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (a2) "tag_remove" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "sel", .str "1.0", .str "end"])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (a2) "tag_add" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "sel", arg1, arg2])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (a2) "tag_remove" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "hit", .str "1.0", .str "end"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool false)) →
    (ConcreteMethodRead (rt22) (a2) "tag_add" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str "hit", arg1, arg2])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (a2) "see" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.str "insert"])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteMethodRead (rt34) (a2) "update_idletasks" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt7 rt12 rt17 rt22 rt29 rt34 rt39 arg0 a2 m4 arg1 call6 m9 call11 m14 arg2 call16 m19 call21 m26 call28 m31 call33 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hgm_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hgm_15 hcall_2 hp_19 hgm_20 hcall_3 hp_24 hcm_25 hgm_26 hcall_4 hp_30 hgm_31 hcall_5 hp_35 hgm_36 hcall_6 hp_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt13 := rt12
  let rt18 := rt17
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_replace_py_ReplaceDialog_show_hit_L243_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt13 rt17 rt18 rt22 rt23 rt25 rt29 rt30 rt34 rt35 rt39 arg0 a2 m4 .null arg1 call6 m9 .null call11 m14 .null arg2 call16 m19 .null call21 m26 .null call28 m31 .null call33 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_40

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_RPCClient_accept_L544_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "listening_sock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_RPCClient_accept_L544_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO__stage0_L376_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bufstate" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt k_1 k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO__stage0_L376_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO__stage1_L383_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bufstate" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO__stage1_L383_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt22 : Rt) (rt27 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (m17 : Val) (res19 : Val) (call21 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_asynccall_L232_code)) →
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
    (5 < f.fast.size) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "CALL", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (arg0) "newseq" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "CALL", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "threading" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "current_thread" (a9)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "sockthread" (a13)) →
    (ConcreteCompare 119 (call10) (a13) (.bool false)) →
    (ConcreteMethodRead (rt11) (arg0) "debug" (m17)) →
    (ConcreteBinOp2 (rt11) 6 (.str "asynccall:%d:") (call4) (res19)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [res19, arg1, arg2, arg3, arg4])) ([]) (rt11) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (arg0) "putmessage" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.ref (rt22).heap.size])) ([]) ({ rt22 with heap := (rt22).heap.push (.tuple ([call4, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.size] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call4) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt5 rt11 rt22 rt27 arg1 arg2 arg3 arg4 arg0 m2 call4 g6 a9 call10 a13 m17 res19 call21 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hlg_12 hga_13 hcall_1 hp_17 hga_18 hcm_19 hgm_20 hbo_21 hcall_2 hp_25 hgm_26 hcall_3 hp_30
  let rt1 := { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "CALL", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt16
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_asynccall_L232_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt20 rt22 rt23 rt27 arg1 arg2 arg3 arg4 arg0 m2 .null call4 g6 a9 call10 a13 m17 .null res19 call21 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt22 : Rt) (rt27 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (m17 : Val) (res19 : Val) (call21 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_asyncqueue_L242_code)) →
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
    (5 < f.fast.size) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "QUEUE", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (arg0) "newseq" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "QUEUE", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "threading" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "current_thread" (a9)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "sockthread" (a13)) →
    (ConcreteCompare 119 (call10) (a13) (.bool false)) →
    (ConcreteMethodRead (rt11) (arg0) "debug" (m17)) →
    (ConcreteBinOp2 (rt11) 6 (.str "asyncqueue:%d:") (call4) (res19)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [res19, arg1, arg2, arg3, arg4])) ([]) (rt11) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (arg0) "putmessage" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.ref (rt22).heap.size])) ([]) ({ rt22 with heap := (rt22).heap.push (.tuple ([call4, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.size] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call4) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt5 rt11 rt22 rt27 arg1 arg2 arg3 arg4 arg0 m2 call4 g6 a9 call10 a13 m17 res19 call21 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hlg_12 hga_13 hcall_1 hp_17 hga_18 hcm_19 hgm_20 hbo_21 hcall_2 hp_25 hgm_26 hcall_3 hp_30
  let rt1 := { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }).heap.push (.tuple ([.str "QUEUE", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt16
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_asyncqueue_L242_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt20 rt22 rt23 rt27 arg1 arg2 arg3 arg4 arg0 m2 .null call4 g6 a9 call10 a13 m17 .null res19 call21 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_pollpacket_L360_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stage0" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "buff" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "bufneed" (a13)) →
    (ConcreteCompare 18 (call10) (a13) (.bool false)) →
    (ConcreteMethodRead (rt11) (arg0) "_stage1" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt5 rt11 rt20 arg0 m2 call4 g6 a9 call10 a13 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11 hga_12 hcm_13 hgm_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_pollpacket_L360_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt20 arg0 m2 .null call4 g6 a9 call10 a13 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt21 : Rt) (rt23 : Rt) (rt30 : Rt) (rt33 : Rt) (rt35 : Rt) (rt39 : Rt) (rt43 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (res6 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (g14 : Val) (a17 : Val) (g18 : Val) (call20 : Val) (call22 : Val) (res24 : Val) (a27 : Val) (sm28 : Val) (sself29 : Val) (sm31 : Val) (sself32 : Val) (call34 : Val) (g36 : Val) (call38 : Val) (call42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_putmessage_L343_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "putmessage:%d:") (res4) (res6)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "dumps" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "struct" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "pack" (a17)) →
    (ConcreteGlobalRead (rt13) f "len" (g18)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [call12])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (a17) ((withSelf (.null) [.str "<i", call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteBinOp2 (rt23) 0 (call22) (call12) (res24)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt23) (arg0) "sendlock" (a27)) →
    (ConcreteExtLookupSpecial ext (a27) (specialName 1) (rt23) (rt30) (some (sm28, sself29))) →
    (ConcreteExtLookupSpecial ext (a27) (specialName 0) (rt30) (rt33) (some (sm31, sself32))) →
    (ConcreteExtCall2 ext (sm31) ((withSelf (sself32) [])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "len" (g36)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [res24])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteCompare 148 (call38) (Val.int 0) (.bool false)) →
    (ConcreteExtCall2 ext (sm28) ((withSelf (sself29) [.none, .none, .none])) ([]) (rt39) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt9 rt13 rt21 rt23 rt30 rt33 rt35 rt39 rt43 k_2 arg0 m2 arg1 res4 res6 call8 g10 call12 g14 a17 g18 call20 call22 res24 a27 sm28 sself29 sm31 sself32 call34 g36 call38 call42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hbo_3 hbo_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hlg_17 hcall_2 hp_21 hcall_3 hp_25 hbo_26 hp_27 hga_28 hls_29 hls_30 hcall_4 hp_34 hlg_35 hcall_5 hp_39 hcm_40 hcall_6 hp_44
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt7 := rt5
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt25 := rt23
  let rt26 := rt25
  let rt37 := rt35
  let rt40 := rt39
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_rpc_py_SocketIO_putmessage_L343_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt26 rt30 rt33 rt35 rt37 rt39 rt40 rt43 k_2 arg0 m2 .null arg1 res4 res6 call8 g10 call12 g14 a17 g18 call20 call22 res24 a27 sm28 sself29 sm31 sself32 call34 g36 call38 call42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_29) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_40) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_StdInputFile_read_L547_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_line_buffer" (a6)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_line_buffer" (.str "")) →
    (ConcreteCompare 18 (.int (-1)) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 (rt7) (arg0) "shell" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "readline" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt16) (call15) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (a6) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt7 rt16 arg0 a2 arg1 a6 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hp_5 hga_6 hp_7 hsa_8 hcm_9 hga_10 hgm_11 hcall_0 hp_15 hp_16 htr_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt7
  let rt10 := rt8
  let rt12 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_StdInputFile_read_L547_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt8 rt10 rt12 rt16 rt18 arg0 a2 arg1 a6 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (m12 : Val) (call14 : Val) (sl18 : Val) (sl21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_StdInputFile_readline_L568_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_line_buffer" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (.int (-1)) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "find" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "\n", Val.int 0, .int (-1)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 188 (call14) (Val.int 0) (.bool false)) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (.int (-1)) (.none) .none) }) (a6) (.ref (rt15).heap.size) (sl18)) →
    (ConcreteAttrWrite ({ rt15 with heap := (rt15).heap.push (.slice (.int (-1)) (.none) .none) }) (rt20) (arg0) "_line_buffer" (sl18)) →
    (ConcreteGetItem ({ rt20 with heap := (rt20).heap.push (.slice (.none) (.int (-1)) .none) }) (a6) (.ref (rt20).heap.size) (sl21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (sl21) { { rt20 with heap := (rt20).heap.push (.slice (.none) (.int (-1)) .none) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.slice (.none) (.int (-1)) .none) }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt15 rt20 arg0 a2 arg1 a6 m12 call14 sl18 sl21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hp_5 hga_6 htr_7 hp_8 hcm_9 hgm_10 hcall_0 hp_14 hp_15 hcm_16 hgi_17 hsa_18 hgi_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt16 := rt15
  let rt19 := { rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt22 := { rt20 with heap := (rt20).heap.push (.slice (.none) (.int (-1)) .none) }
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_StdInputFile_readline_L568_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt15 rt16 rt19 rt20 rt22 arg0 a2 arg1 a6 m12 .null call14 sl18 sl21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_19)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_cleanup_traceback_L350_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (k_1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_1 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_run_py_cleanup_traceback_L350_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt23 : Rt) (rt32 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (a27 : Val) (m29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_scrolledlist_py_ScrolledList_down_event_L99_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "listbox" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "index" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "active"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "listbox" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "selection_includes" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call6])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "listbox" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "size" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteCompare 188 (Val.int 0) (call22) (.bool true)) →
    (ConcreteAttrRead2 (rt23) (arg0) "listbox" (a27)) →
    (ConcreteMethodRead (rt23) (a27) "bell" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt23) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.str "break") { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt7 rt14 rt23 rt32 arg0 a2 m4 call6 a9 m11 call13 a18 m20 call22 a27 m29 call31 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13 htr_14 hp_15 hga_16 hgm_17 hcall_2 hp_21 hcm_22 hga_23 hgm_24 hcall_3 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt24 := rt23
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_scrolledlist_py_ScrolledList_down_event_L99_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt23 rt24 rt26 rt28 rt32 arg0 a2 m4 .null call6 a9 m11 .null call13 a18 m20 .null call22 a27 m29 .null call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt27 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (res17 : Val) (a22 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_scrolledlist_py_ScrolledList_up_event_L86_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "listbox" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "index" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "active"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "listbox" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "selection_includes" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call6])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteBinOp2 (rt14) 10 (call6) (Val.int 1) (res17)) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (res17) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 (rt14) (arg0) "listbox" (a22)) →
    (ConcreteMethodRead (rt14) (a22) "bell" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.str "break") { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt7 rt14 rt27 arg0 a2 m4 call6 a9 m11 call13 res17 a22 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13 htr_14 hbo_15 hp_16 hcm_17 hga_18 hgm_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_scrolledlist_py_ScrolledList_up_event_L86_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt18 rt19 rt21 rt23 rt27 arg0 a2 m4 .null call6 a9 m11 .null call13 res17 a22 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_sidebar_py_LineNumbers_update_sidebar_text_L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "prev_end" (a2)) →
    (ConcreteCompare 88 (arg1) (a2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_sidebar_py_LineNumbers_update_sidebar_text_L331_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt27 : Rt) (rt32 : Rt) (rt34 : Rt) (rt36 : Rt) (rt51 : Rt) (rt56 : Rt) (rt58 : Rt) (rt60 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (a18 : Val) (a20 : Val) (res21 : Val) (m24 : Val) (call26 : Val) (m29 : Val) (call31 : Val) (call33 : Val) (call35 : Val) (g37 : Val) (g39 : Val) (a42 : Val) (a44 : Val) (res45 : Val) (m48 : Val) (call50 : Val) (m53 : Val) (call55 : Val) (call57 : Val) (call59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_sidebar_py_get_widget_padding_L32_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "winfo_manager" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call4) (.str "pack") (.bool true)) →
    (ConcreteMethodRead (rt5) (arg0) "pack_info" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "sum" (g13)) →
    (ConcreteGlobalRead (rt12) f "map" (g15)) →
    (ConcreteAttrRead2 (rt12) (arg0) "tk" (a18)) →
    (ConcreteAttrRead2 (rt12) (a18) "getint" (a20)) →
    (ConcreteBinOp2 (rt12) 26 (call11) (.str "padx") (res21)) →
    (ConcreteMethodRead (rt12) (arg0) "cget" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "padx"])) ([]) (rt12) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (arg0) "cget" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str "border"])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a20, .ref (rt32).heap.size])) ([]) ({ rt32 with heap := (rt32).heap.push (.list ([res21, call26, call31] : List Val).toArray) }) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call33])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt36) f "sum" (g37)) →
    (ConcreteGlobalRead (rt36) f "map" (g39)) →
    (ConcreteAttrRead2 (rt36) (arg0) "tk" (a42)) →
    (ConcreteAttrRead2 (rt36) (a42) "getint" (a44)) →
    (ConcreteBinOp2 (rt36) 26 (call11) (.str "pady") (res45)) →
    (ConcreteMethodRead (rt36) (arg0) "cget" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.str "pady"])) ([]) (rt36) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteMethodRead (rt51) (arg0) "cget" (m53)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [.str "border"])) ([]) (rt51) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [a44, .ref (rt56).heap.size])) ([]) ({ rt56 with heap := (rt56).heap.push (.list ([res45, call50, call55] : List Val).toArray) }) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [call57])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (.ref (rt60).heap.size) { { rt60 with heap := (rt60).heap.push (.tuple ([call35, call59] : List Val).toArray) } with pyRecursionRemaining := ({ rt60 with heap := (rt60).heap.push (.tuple ([call35, call59] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt12 rt27 rt32 rt34 rt36 rt51 rt56 rt58 rt60 arg0 m2 call4 m9 call11 g13 g15 a18 a20 res21 m24 call26 m29 call31 call33 call35 g37 g39 a42 a44 res45 m48 call50 m53 call55 call57 call59 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hcm_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hlg_15 hga_16 hga_17 hbo_18 hgm_19 hcall_2 hp_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32 hcall_5 hp_36 hp_37 hlg_38 hlg_39 hga_40 hga_41 hbo_42 hgm_43 hcall_6 hp_47 hgm_48 hcall_7 hp_52 hcall_8 hp_56 hcall_9 hp_60 hp_61
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt23 := rt22
  let rt28 := rt27
  let rt38 := rt36
  let rt40 := rt38
  let rt41 := rt40
  let rt43 := rt41
  let rt46 := rt43
  let rt47 := rt46
  let rt52 := rt51
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_sidebar_py_get_widget_padding_L32_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 rt14 rt16 rt17 rt19 rt22 rt23 rt27 rt28 rt32 rt34 rt36 rt38 rt40 rt41 rt43 rt46 rt47 rt51 rt52 rt56 rt58 rt60 arg0 m2 .null call4 m9 .null call11 g13 g15 a18 a20 res21 m24 .null call26 m29 .null call31 call33 call35 g37 g39 a42 a44 res45 m48 .null call50 m53 .null call55 call57 call59
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36 hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_52 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_56 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_60 hp_61

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_squeezer_py_count_lines_with_wrapping_L28_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_squeezer_py_count_lines_with_wrapping_L28_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val) (arg4 : Val) (m12 : Val) (arg2 : Val) (callkw15 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_statusbar_py_MultiStatusBar_set_label_L10_code k_2 k_3 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "labels" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "labels" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (arg1) (res7)) →
    (5 < f.fast.size) →
    (ConcreteCompare 119 (arg4) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res7) "config" (m12)) →
    (kwNames (k_5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw14 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg2])) (kw14) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt16 k_2 k_3 k_4 k_5 arg1 arg0 a2 a6 res7 arg4 m12 arg2 callkw15 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hct_5 hga_6 hbo_7 hp_8 hcm_9 hgm_10 hp_11 hcall_0 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_statusbar_py_MultiStatusBar_set_label_L10_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt16 k_2 k_3 k_4 k_5 arg1 arg0 a2 a6 res7 arg4 m12 .null arg2 callkw15 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) hp_11 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (cf2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (call12 : Val) (g14 : Val) (dv16 : Val) (sup18 : Val) (sa20 : Val) (arg2 : Val) (call22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_textview_py_AutoHideScrollbar_set_L17_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 148 (call5) (.float (UInt64.ofNat 0)) (.bool true)) →
    (ConcreteMethodRead (rt6) (arg0) "grid" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteGlobalRead (rt13) f "super" (g14)) →
    (cellGet (cf2) (rt13) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g14) ((if (17 &&& 2 != 0) || (g14 == .cls "super") then [dv16, arg0] else [])) ([]) (rt17) (rt19) (sup18)) →
    (ConcreteAttrRead2 (rt19) (sup18) "set" (sa20)) →
    (ConcreteExtCall2 ext (sa20) ((withSelf (.null) [arg1, arg2])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt6 rt13 rt17 rt19 rt23 cf2 g3 arg1 call5 arg0 m10 call12 g14 dv16 sup18 sa20 arg2 call22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hcm_11 hgm_12 hcall_1 hp_16 hlg_17 hp_18 hp_19 hcall_2 hga_21 hcall_3 hp_25
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt9 := rt7
  let rt15 := rt13
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_textview_py_AutoHideScrollbar_set_L17_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 rt23 cf2 g3 arg1 call5 arg0 m10 .null call12 g14 dv16 sup18 sa20 arg2 call22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 hp_19 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_tree_py_TreeNode_collapse_L138_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "state" (a2)) →
    (ConcreteCompare 119 (a2) (.str "collapsed") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_tree_py_TreeNode_collapse_L138_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_tree_py_TreeNode_flip_L122_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "state" (a2)) →
    (ConcreteCompare 88 (a2) (.str "expanded") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "expand" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "item" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "OnDoubleClick" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.str "break") { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt9 rt16 arg0 a2 m6 call8 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hgm_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ac.w22ac_Lib_idlelib_tree_py_TreeNode_flip_L122_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt12 rt16 arg0 a2 m6 .null call8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt20 : Rt) (rt29 : Rt) (rt40 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (a9 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (arg1 : Val) (call19 : Val) (g21 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (g30 : Val) (a33 : Val) (m35 : Val) (a38 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_FileTreeItem_SetText_L387_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "dirname" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "path" (a9)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "os" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "path" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "join" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call10, arg1])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "os" (g21)) →
    (ConcreteAttrRead2 (rt20) (g21) "path" (a24)) →
    (ConcreteMethodRead (rt20) (a24) "dirname" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [call19])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGlobalRead (rt29) f "os" (g30)) →
    (ConcreteAttrRead2 (rt29) (g30) "path" (a33)) →
    (ConcreteMethodRead (rt29) (a33) "dirname" (m35)) →
    (ConcreteAttrRead2 (rt29) (arg0) "path" (a38)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [a38])) ([]) (rt29) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteCompare 119 (call28) (call39) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt11 rt20 rt29 rt40 g1 a4 m6 arg0 a9 call10 g12 a15 m17 arg1 call19 g21 a24 m26 call28 g30 a33 m35 a38 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 hlg_19 hga_20 hgm_21 hcall_2 hp_25 hlg_26 hga_27 hgm_28 hga_29 hcall_3 hp_33 hcm_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt25 := rt23
  let rt31 := rt29
  let rt32 := rt31
  let rt34 := rt32
  let rt37 := rt34
  let rt41 := rt40
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_FileTreeItem_SetText_L387_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt13 rt14 rt16 rt20 rt22 rt23 rt25 rt29 rt31 rt32 rt34 rt37 rt40 rt41 g1 a4 m6 .null arg0 a9 call10 g12 a15 m17 .null arg1 call19 g21 a24 m26 .null call28 g30 a33 m35 .null a38 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt12 : Rt) (k_2 : Val) (k_5 : Val) (k_8 : Val) (arg1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (g17 : Val) (a20 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_draw_L179_code k_2 k_5 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "x" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "y" (arg2)) →
    (ConcreteMethodRead (rt2) (arg0) "drawicon" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "drawtext" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "state" (a14)) →
    (ConcreteCompare 119 (a14) (.str "expanded") (.bool true)) →
    (ConcreteGlobalRead (rt12) f "TreeNode" (g17)) →
    (ConcreteAttrRead2 (rt12) (g17) "dy" (a20)) →
    (ConcreteBinOp2 (rt12) 0 (arg2) (a20) (res21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (res21) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt1 rt2 rt7 rt12 k_2 k_5 k_8 arg1 arg2 arg0 m4 call6 m9 call11 a14 g17 a20 res21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hgm_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hga_15 hcm_16 hlg_17 hga_18 hbo_19
  let rt3 := rt2
  let rt8 := rt7
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_draw_L179_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 rt8 rt12 rt13 rt15 rt18 rt19 rt22 k_2 k_5 k_8 arg1 arg2 arg0 m4 .null call6 m9 .null call11 a14 g17 a20 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt11 : Rt) (rt17 : Rt) (rt24 : Rt) (rt28 : Rt) (rt35 : Rt) (rt39 : Rt) (rt43 : Rt) (rt48 : Rt) (rt50 : Rt) (rt58 : Rt) (rt60 : Rt) (rt66 : Rt) (rt77 : Rt) (rt79 : Rt) (rt81 : Rt) (rt88 : Rt) (rt93 : Rt) (rt95 : Rt) (rt102 : Rt) (rt106 : Rt) (rt108 : Rt) (rt115 : Rt) (rt119 : Rt) (rt123 : Rt) (rt127 : Rt) (rt128 : Rt) (rt130 : Rt) (rt132 : Rt) (rt133 : Rt) (k_2 : Val) (k_6 : Val) (k_9 : Val) (k_10 : Val) (arg0 : Val) (dv2 : Val) (a5 : Val) (res6 : Val) (res8 : Val) (dv10 : Val) (a13 : Val) (res14 : Val) (dv16 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (dv27 : Val) (a30 : Val) (m32 : Val) (call34 : Val) (dv38 : Val) (a41 : Val) (dv42 : Val) (m45 : Val) (call47 : Val) (dv49 : Val) (a52 : Val) (g53 : Val) (a56 : Val) (call57 : Val) (dv59 : Val) (a62 : Val) (dv65 : Val) (a68 : Val) (m70 : Val) (g72 : Val) (a75 : Val) (call76 : Val) (call78 : Val) (dv80 : Val) (a83 : Val) (m85 : Val) (dv87 : Val) (a90 : Val) (callkw92 : Val) (dv94 : Val) (a97 : Val) (m99 : Val) (dv101 : Val) (a104 : Val) (call105 : Val) (dv107 : Val) (a110 : Val) (m112 : Val) (dv114 : Val) (a117 : Val) (call118 : Val) (g120 : Val) (dv122 : Val) (a125 : Val) (fn126 : Val) (call129 : Val) (dv131 : Val) (g134 : Val) (a137 : Val) (kw91 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_drawtext_L233_code k_2 k_6 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt3) (dv2) "x" (a5)) →
    (ConcreteBinOp2 (rt3) 0 (a5) (Val.int 20) (res6)) →
    (ConcreteBinOp2 (rt3) 10 (res6) (Val.int 1) (res8)) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt11) (dv10) "y" (a13)) →
    (ConcreteBinOp2 (rt11) 10 (a13) (Val.int 4) (res14)) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "item" (a19)) →
    (ConcreteMethodRead (rt17) (a19) "GetLabelText" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt24) (call23) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt24) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt28) (dv27) "item" (a30)) →
    (ConcreteMethodRead (rt28) (a30) "GetText" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteTruthy (rt35) (call34) true) →
    (9 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt35) = .ok dv38 rt39) →
    ((dv38 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt39) (dv38) "entry" (a41)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt39) = .ok dv42 rt43) →
    ((dv42 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt43) (dv42) "edit_finish" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [])) ([]) (rt43) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt48) = .ok dv49 rt50) →
    ((dv49 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt50) (dv49) "label" (a52)) →
    (ConcreteGlobalRead (rt50) f "idleConf" (g53)) →
    (ConcreteAttrRead2 (rt50) (g53) "CurrentTheme" (a56)) →
    (ConcreteExtCall2 ext (a56) ((withSelf (.null) [])) ([]) (rt50) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (10 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt58) = .ok dv59 rt60) →
    ((dv59 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt60) (dv59) "selected" (a62)) →
    (ConcreteTruthy (rt60) (a62) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt60) = .ok dv65 rt66) →
    ((dv65 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt66) (dv65) "label" (a68)) →
    (ConcreteMethodRead (rt66) (a68) "configure" (m70)) →
    (ConcreteGlobalRead (rt66) f "idleConf" (g72)) →
    (ConcreteAttrRead2 (rt66) (g72) "GetHighlight" (a75)) →
    (ConcreteExtCall2 ext (a75) ((withSelf (.null) [call57, .str "normal"])) ([]) (rt66) (rt77) (call76)) →
    (rt77.pendingExc = .null) →
    (ConcreteExtCall2 ext (m70) ((withSelf (.null) [call76])) ([]) (rt77) (rt79) (call78)) →
    (rt79.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt79) = .ok dv80 rt81) →
    ((dv80 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt81) (dv80) "canvas" (a83)) →
    (ConcreteMethodRead (rt81) (a83) "create_window" (m85)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt81) = .ok dv87 rt88) →
    ((dv87 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt88) (dv87) "label" (a90)) →
    (kwNames (k_9) (rt88) = .ok kw91 (rt88)) →
    (ConcreteExtCall2 ext (m85) ((withSelf (.null) [res8, res14, .str "nw", a90])) (kw91) (rt88) (rt93) (callkw92)) →
    (rt93.pendingExc = .null) →
    (4 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt93) = .ok dv94 rt95) →
    ((dv94 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt95) (dv94) "label" (a97)) →
    (ConcreteMethodRead (rt95) (a97) "bind" (m99)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt95) = .ok dv101 rt102) →
    ((dv101 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt102) (dv101) "select_or_edit" (a104)) →
    (ConcreteExtCall2 ext (m99) ((withSelf (.null) [.str "<1>", a104])) ([]) (rt102) (rt106) (call105)) →
    (rt106.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt106) = .ok dv107 rt108) →
    ((dv107 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt108) (dv107) "label" (a110)) →
    (ConcreteMethodRead (rt108) (a110) "bind" (m112)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt108) = .ok dv114 rt115) →
    ((dv114 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt115) (dv114) "flip" (a117)) →
    (ConcreteExtCall2 ext (m112) ((withSelf (.null) [.str "<Double-1>", a117])) ([]) (rt115) (rt119) (call118)) →
    (rt119.pendingExc = .null) →
    (ConcreteGlobalRead (rt119) f "bind_wheel" (g120)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt119) = .ok dv122 rt123) →
    ((dv122 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt123) (dv122) "label" (a125)) →
    ((makeFuncBody P f.globals f.builtins (k_10) : RM Val) ({ rt123 with heap := (rt123).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn126 rt127) →
    ((setFuncAttrBody 8 (.ref (rt123).heap.size) (fn126) : RM Unit) (rt127) = .ok () rt128) →
    (ConcreteExtCall2 ext (g120) ((withSelf (.null) [a125, fn126])) ([]) (rt128) (rt130) (call129)) →
    (rt130.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt130) = .ok dv131 rt132) →
    ((dv131 : Val) ≠ Val.null) →
    (ConcreteAttrWrite (rt132) (rt133) (dv131) "text_id" (callkw92)) →
    (ConcreteGlobalRead (rt133) f "TreeNode" (g134)) →
    (ConcreteAttrRead2 (rt133) (g134) "dy" (a137)) →
    (ConcreteCompare 88 (a137) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 109) f none rt = .ok (.none) { rt133 with pyRecursionRemaining := (rt133).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt1 rt3 rt11 rt17 rt24 rt28 rt35 rt39 rt43 rt48 rt50 rt58 rt60 rt66 rt77 rt79 rt81 rt88 rt93 rt95 rt102 rt106 rt108 rt115 rt119 rt123 rt127 rt128 rt130 rt132 rt133 k_2 k_6 k_9 k_10 arg0 dv2 a5 res6 res8 dv10 a13 res14 dv16 a19 m21 call23 dv27 a30 m32 call34 dv38 a41 dv42 m45 call47 dv49 a52 g53 a56 call57 dv59 a62 dv65 a68 m70 g72 a75 call76 call78 dv80 a83 m85 dv87 a90 callkw92 dv94 a97 m99 dv101 a104 call105 dv107 a110 m112 dv114 a117 call118 g120 dv122 a125 fn126 call129 dv131 g134 a137 kw91 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hbo_6 hbo_7 hp_8 hp_9 hp_10 hga_11 hbo_12 hp_13 hp_14 hp_15 hga_16 hgm_17 hcall_0 hp_21 hp_22 htr_23 hp_24 hp_25 hga_26 hgm_27 hcall_1 hp_31 htr_32 hp_33 hp_34 hp_35 hga_36 hp_37 hp_38 hgm_39 hcall_2 hp_43 hp_44 hp_45 hga_46 hlg_47 hga_48 hcall_3 hp_52 hp_53 hp_54 hp_55 hga_56 htr_57 hp_58 hp_59 hga_60 hgm_61 hlg_62 hga_63 hcall_4 hp_67 hcall_5 hp_71 hp_72 hp_73 hga_74 hgm_75 hp_76 hp_77 hga_78 hp_79 hcall_6 hp_83 hp_84 hp_85 hp_86 hga_87 hgm_88 hp_89 hp_90 hga_91 hcall_7 hp_95 hp_96 hp_97 hga_98 hgm_99 hp_100 hp_101 hga_102 hcall_8 hp_106 hlg_107 hp_108 hp_109 hga_110 hp_111 hp_112 hcall_9 hp_116 hp_117 hp_118 hsa_119 hlg_120 hga_121 hcm_122
  let rt4 := rt3
  let rt7 := rt4
  let rt9 := rt7
  let rt12 := rt11
  let rt15 := rt12
  let rt18 := rt17
  let rt20 := rt18
  let rt26 := rt24
  let rt29 := rt28
  let rt31 := rt29
  let rt37 := rt35
  let rt40 := rt39
  let rt44 := rt43
  let rt51 := rt50
  let rt54 := rt51
  let rt55 := rt54
  let rt61 := rt60
  let rt64 := rt61
  let rt67 := rt66
  let rt69 := rt67
  let rt73 := rt69
  let rt74 := rt73
  let rt82 := rt81
  let rt84 := rt82
  let rt89 := rt88
  let rt96 := rt95
  let rt98 := rt96
  let rt103 := rt102
  let rt109 := rt108
  let rt111 := rt109
  let rt116 := rt115
  let rt121 := rt119
  let rt124 := rt123
  let rt135 := rt133
  let rt136 := rt135
  let rt138 := rt136
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_drawtext_L233_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt7 rt9 rt11 rt12 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt29 rt31 rt35 rt37 rt39 rt40 rt43 rt44 rt48 rt50 rt51 rt54 rt55 rt58 rt60 rt61 rt64 rt66 rt67 rt69 rt73 rt74 rt77 rt79 rt81 rt82 rt84 rt88 rt89 rt93 rt95 rt96 rt98 rt102 rt103 rt106 rt108 rt109 rt111 rt115 rt116 rt119 rt121 rt123 rt124 rt127 rt128 rt130 rt132 rt133 rt135 rt136 rt138 k_2 k_6 k_9 k_10 arg0 dv2 a5 res6 res8 dv10 a13 res14 dv16 a19 m21 .null call23 dv27 a30 m32 .null call34 dv38 a41 dv42 m45 .null call47 dv49 a52 g53 a56 call57 dv59 a62 dv65 a68 m70 .null g72 a75 call76 call78 dv80 a83 m85 .null dv87 a90 callkw92 dv94 a97 m99 .null dv101 a104 call105 dv107 a110 m112 .null dv114 a117 call118 g120 dv122 a125 fn126 call129 dv131 g134 a137 kw91
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) hp_33 hp_34 hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) hp_37 hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_43 hp_44 hp_45 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_52 hp_53 hp_54 hp_55 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_56) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_57) hp_58 hp_59 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_60) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_67 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_71 hp_72 hp_73 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_75) hp_76 hp_77 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_78) hp_79 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_83 hp_84 hp_85 hp_86 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_87) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_88) hp_89 hp_90 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_91) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_95 hp_96 hp_97 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_98) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_99) hp_100 hp_101 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_102) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_106 (concrete_loadGlobal_of_read _ _ _ _ hlg_107) hp_108 hp_109 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_110) hp_111 hp_112 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_116 hp_117 hp_118 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_119) (concrete_loadGlobal_of_read _ _ _ _ hlg_120) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_121) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_122)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt22 : Rt) (rt29 : Rt) (rt36 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (res12 : Val) (res14 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (a31 : Val) (m33 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_view_L143_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "y" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a2) (Val.int 2) (res3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lastvisiblechild" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (call8) "y" (a11)) →
    (ConcreteBinOp2 (rt9) 0 (a11) (Val.int 17) (res12)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt9) 10 (res12) (res3) (res14)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "canvas" (a17)) →
    (ConcreteMethodRead (rt9) (a17) "canvasy" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [Val.int 0])) ([]) (rt9) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt22) (arg0) "canvas" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "winfo_height" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt29) (arg0) "canvas" (a31)) →
    (ConcreteMethodRead (rt29) (a31) "canvasy" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [call28])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteCompare 58 (call21) (res3) (.bool true)) →
    (ConcreteCompare 58 (res12) (call35) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt9 rt22 rt29 rt36 arg0 a2 res3 m6 call8 a11 res12 res14 a17 m19 call21 a24 m26 call28 a31 m33 call35 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hp_3 hgm_4 hcall_0 hp_8 hga_9 hbo_10 hp_11 hbo_12 hp_13 hga_14 hgm_15 hcall_1 hp_19 hp_20 hga_21 hgm_22 hcall_2 hp_26 hp_27 hga_28 hgm_29 hcall_3 hp_33 hp_34 hcm_35 hcm_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  let rt32 := rt30
  let rt37 := rt36
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_tree_py_TreeNode_view_L143_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt10 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt29 rt30 rt32 rt36 rt37 rt39 arg0 a2 res3 m6 .null call8 a11 res12 res14 a17 m19 .null call21 a24 m26 .null call28 a31 m33 .null call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 hp_34 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_36)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (m10 : Val) (arg1 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_addcmd_L116_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undoblock" (a4)) →
    (ConcreteCompare 119 (a4) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undoblock" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "append" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt13 arg2 arg0 a4 a8 m10 arg1 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hga_4 hcm_5 hga_6 hgm_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_addcmd_L116_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt13 arg2 arg0 a4 a8 m10 .null arg1 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_check_saved_L75_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_saved" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "was_saved" (a7)) →
    (ConcreteCompare 119 (call4) (a7) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_check_saved_L75_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 arg0 m2 .null call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_redo_event_L150_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pointer" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undolist" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (a2) (call7) (.bool true)) →
    (ConcreteMethodRead (rt8) (arg0) "bell" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.str "break") { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt8 rt15 arg0 a2 g3 a6 call7 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcall_0 hp_7 hcm_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_redo_event_L150_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt15 arg0 a2 g3 a6 call7 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_block_start_L99_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undoblock" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undoblock" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "bump_depth" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_block_start_L99_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 arg0 a2 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_block_stop_L104_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undoblock" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "bump_depth" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.int (-1)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteCompare 88 (call6) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_block_stop_L104_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_event_L139_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pointer" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bell" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.str "break") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_undo_py_UndoDelegator_undo_event_L139_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (rt13 : Rt) (k_4 : Val) (mod1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_fix_scaling_L25_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tkinter.font" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "float" (g3)) →
    (ConcreteAttrRead2 (rt2) (arg0) "tk" (a6)) →
    (ConcreteMethodRead (rt2) (a6) "call" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "tk", .str "scaling"])) ([]) (rt2) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (call12) (.float (UInt64.ofNat 4608983858650965606)) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt2 rt11 rt13 k_4 mod1 g3 arg0 a6 m8 call10 call12 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hcm_15
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_fix_scaling_L25_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 rt14 k_4 mod1 g3 arg0 a6 m8 .null call10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_fix_x11_paste_L58_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_windowingsystem" (a2)) →
    (ConcreteCompare 88 (a2) (.str "x11") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt k_4 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_fix_x11_paste_L58_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt13 : Rt) (g1 : Val) (a4 : Val) (mod7 : Val) (m10 : Val) (arg0 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_join_cli_args_L163_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "platform" (a4)) →
    (ConcreteCompare 88 (a4) (.str "win32") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "subprocess" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (mod7)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt8) (mod7) "list2cmdline" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt8 rt13 g1 a4 mod7 m10 arg0 call12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcm_3 him_4 hp_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_join_cli_args_L163_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt9 rt13 g1 a4 mod7 m10 .null arg0 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (g7 : Val) (arg0 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_split_cli_args_L155_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "platform" (a4)) →
    (ConcreteCompare 88 (a4) (.str "win32") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_split_windows" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt10 g1 a4 g7 arg0 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcm_3 hlg_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_util_py_split_cli_args_L155_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 g1 a4 g7 arg0 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_zoomheight_py_ZoomHeight_zoom_height_L33_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "top" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_idlelib_zoomheight_py_ZoomHeight_zoom_height_L33_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4___exit___L297_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "state" (a2)) →
    (ConcreteCompare 88 (a2) (.str "LOGOUT") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4___exit___L297_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt13 : Rt) (arg2 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (a8 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__append_untagged_L1113_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_idle_capture" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "untagged_responses" (a6)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a8)) →
    (ConcreteCompare 188 (a8) (Val.int 5) (.bool false)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) (arg1) false) →
    (ConcreteSetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg2] : List Val).toArray) }) (rt13) (a6) (arg1) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 26) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt13 arg2 arg0 a2 a6 a8 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hga_6 hp_7 hga_8 hcm_9 hct_10 hsi_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__append_untagged_L1113_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 arg2 arg0 a2 a6 a8 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_10) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_11)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_15 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__command_L1151_code k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 k_15 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__command_L1151_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_15 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__connect_L242_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Int2AP" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 k_11 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__connect_L242_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__get_capabilities_L1252_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "capability" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__get_capabilities_L1252_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt23 : Rt) (rt34 : Rt) (rt43 : Rt) (rt44 : Rt) (k_12 : Val) (k_13 : Val) (arg1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m9 : Val) (a12 : Val) (call13 : Val) (m18 : Val) (g20 : Val) (call22 : Val) (a27 : Val) (m29 : Val) (g31 : Val) (call33 : Val) (a38 : Val) (m40 : Val) (call42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__get_response_L1274_code k_12 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool false) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_line" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (call4) (.bytes []) (.bool false)) →
    (ConcreteMethodRead (rt5) (arg0) "_match" (m9)) →
    (ConcreteAttrRead2 (rt5) (arg0) "tagre" (a12)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [a12, call4])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt14) (arg0) "_match" (m18)) →
    (ConcreteGlobalRead (rt14) f "Untagged_response" (g20)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [g20, call4])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) true) →
    (ConcreteAttrRead2 (rt23) (arg0) "mo" (a27)) →
    ((a27 : Val) = Val.none) →
    (ConcreteMethodRead (rt23) (arg0) "_match" (m29)) →
    (ConcreteGlobalRead (rt23) f "Continuation" (g31)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [g31, call4])) ([]) (rt23) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteTruthy (rt34) (call33) true) →
    (ConcreteAttrRead2 (rt34) (arg0) "mo" (a38)) →
    (ConcreteMethodRead (rt34) (a38) "group" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [.str "data"])) ([]) (rt34) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteAttrWrite (rt43) (rt44) (arg0) "continuation_response" (call42)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt5 rt14 rt23 rt34 rt43 rt44 k_12 k_13 arg1 arg0 m2 call4 m9 a12 call13 m18 g20 call22 a27 m29 g31 call33 a38 m40 call42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9 hgm_10 hga_11 hcall_1 hp_15 htr_16 hp_17 hgm_18 hlg_19 hcall_2 hp_23 htr_24 hga_25 hp_26 hgm_27 hlg_28 hcall_3 hp_32 htr_33 hga_34 hgm_35 hcall_4 hp_39 hsa_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt17
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt32 := rt28
  let rt36 := rt34
  let rt37 := rt36
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4__get_response_L1274_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt11 rt14 rt16 rt17 rt21 rt23 rt25 rt26 rt28 rt32 rt34 rt36 rt37 rt39 rt43 rt44 k_12 k_13 arg1 arg0 m2 .null call4 m9 .null a12 call13 m18 .null g20 call22 a27 m29 .null g31 call33 a38 m40 .null call42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt16 : Rt) (rt24 : Rt) (rt26 : Rt) (arg1 : Val) (arg2 : Val) (arg3 : Val) (g7 : Val) (m10 : Val) (g12 : Val) (arg4 : Val) (call14 : Val) (arg0 : Val) (m18 : Val) (m21 : Val) (call23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_append_L502_code)) →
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
    (5 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MapCRLF" (g7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "sub" (m10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "CRLF" (g12)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [g12, arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "literal" (call14)) →
    (ConcreteMethodRead (rt16) (arg0) "_simple_command" (m18)) →
    (ConcreteMethodRead (rt16) (arg0) "_astring" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt16) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.str "APPEND", call23, .none, .none])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt15 rt16 rt24 rt26 arg1 arg2 arg3 g7 m10 g12 arg4 call14 arg0 m18 m21 call23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 htr_6 htr_7 hp_8 htr_9 hp_10 hlg_11 hgm_12 hlg_13 hcall_0 hp_17 hp_18 hsa_19 hgm_20 hgm_21 hcall_1 hp_25 hcall_2 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt9
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_append_L502_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt17 rt20 rt24 rt26 arg1 arg2 arg3 g7 m10 .null g12 arg4 call14 arg0 m18 .null m21 .null call23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_authenticate_L525_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "upper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_authenticate_L525_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_enable_L619_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "capabilities" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_enable_L619_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_getquotaroot_L690_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_simple_command" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_getquotaroot_L690_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_login_L727_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_simple_command" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_login_L727_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_noop_L811_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a2)) →
    (ConcreteCompare 188 (a2) (Val.int 3) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_simple_command" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "NOOP"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_noop_L811_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_read_L361_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.bytes []) "join" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 arg1 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_read_L361_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg1 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (g1 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (g14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_readline_L401_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "_MAXLINE" (g1)) →
    (ConcreteCompare 18 (Val.int 0) (g1) (.bool false)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.bytes []) "join" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteGlobalRead (rt13) f "_MAXLINE" (g14)) →
    (ConcreteCompare 148 (call12) (g14) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call8) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt9 rt13 g1 m6 call8 g10 call12 g14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcm_4 hgm_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15 hlg_16 hcm_17
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_readline_L401_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt16 g1 m6 .null call8 g10 call12 g14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_recent_L471_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_untagged_response" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_recent_L471_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_select_L875_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWriteErr (rt2) (rt5) (arg0) "untagged_responses" (mp1) (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 rt5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_select_L875_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_3)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_sort_L934_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_set_quote" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_sort_L934_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_starttls_L949_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "HAVE_SSL" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_5 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_starttls_L949_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_12 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_uid_L1018_code k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "upper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_12 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ad.w22ad_Lib_imaplib_py_IMAP4_uid_L1018_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_12 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt17 : Rt) (k_0 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (a14 : Val) (callkw16 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4_SSL__create_socket_L1774_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IMAP4" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_create_socket" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "ssl_context" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "wrap_socket" (m11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "host" (a14)) →
    (kwNames (k_0) (rt7) = .ok kw15 (rt7)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call6, a14])) (kw15) (rt7) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 rt17 k_0 g1 m4 arg0 arg1 call6 a9 m11 a14 callkw16 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hgm_10 hga_11 hp_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4_SSL__create_socket_L1774_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt13 rt17 k_0 g1 m4 .null arg0 arg1 call6 a9 m11 .null a14 callkw16 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt27 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m9 : Val) (call11 : Val) (sl15 : Val) (a18 : Val) (m22 : Val) (res24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__get_line_L1414_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt5) (call4) true) →
    (ConcreteMethodRead (rt5) (call4) "endswith" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.bytes [13, 10]])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteGetItem ({ rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-2)) .none) }) (call4) (.ref (rt12).heap.size) (sl15)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-2)) .none) }) (arg0) "debug" (a18)) →
    (ConcreteCompare 188 (a18) (Val.int 4) (.bool true)) →
    (ConcreteMethodRead ({ rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-2)) .none) }) (arg0) "_mesg" (m22)) →
    (ConcreteBinOp2 ({ rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-2)) .none) }) 6 (.str "< %r") (sl15) (res24)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [res24])) ([]) ({ rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-2)) .none) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (sl15) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt12 rt27 arg0 m2 call4 m9 call11 sl15 a18 m22 res24 call26 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 htr_7 hgm_8 hcall_1 hp_12 htr_13 hgi_14 hp_15 hga_16 hcm_17 hgm_18 hbo_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt14 := rt12
  let rt16 := { rt14 with heap := (rt14).heap.push (.slice (.none) (.int (-2)) .none) }
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt21
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__get_line_L1414_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt16 rt17 rt19 rt21 rt25 rt27 arg0 m2 .null call4 m9 .null call11 sl15 a18 m22 .null res24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt16 : Rt) (arg1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (a10 : Val) (a13 : Val) (res14 : Val) (a18 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__log_L1534_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "time" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, call5] : List Val).toArray) }) (arg0) "_cmd_log" (a8)) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, call5] : List Val).toArray) }) (arg0) "_cmd_log_idx" (a10)) →
    (ConcreteSetItem ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, call5] : List Val).toArray) }) (rt11) (a8) (a10) (.ref (rt6).heap.size)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_cmd_log_idx" (a13)) →
    (ConcreteBinOp2 (rt11) 13 (a13) (Val.int 1) (res14)) →
    (ConcreteAttrWrite (rt11) (rt16) (arg0) "_cmd_log_idx" (res14)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_cmd_log_idx" (a18)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_cmd_log_len" (a20)) →
    (ConcreteCompare 188 (a18) (a20) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt6 rt11 rt16 arg1 g1 a4 call5 arg0 a8 a10 a13 res14 a18 a20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hga_9 hsi_10 hga_11 hbo_12 hsa_13 hga_14 hga_15 hcm_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := { rt6 with heap := (rt6).heap.push (.tuple ([arg1, call5] : List Val).toArray) }
  let rt9 := rt7
  let rt12 := rt11
  let rt15 := rt12
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__log_L1534_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt12 rt15 rt16 rt17 rt19 rt21 arg1 g1 a4 call5 arg0 a8 a10 a13 res14 a18 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__untagged_response_L1506_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "NO") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_IMAP4__untagged_response_L1506_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt20 : Rt) (rt21 : Rt) (rt26 : Rt) (rt37 : Rt) (rt38 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a12 : Val) (m17 : Val) (call19 : Val) (m23 : Val) (call25 : Val) (a30 : Val) (a34 : Val) (a36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler___enter___L1575_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_imap" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_idle_responses" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_idle_capture" (a8)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "debug" (a12)) →
    (ConcreteCompare 188 (a12) (Val.int 4) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (a2) "_idle_capture" (.bool true)) →
    (ConcreteMethodRead (rt15) (a2) "_command" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "IDLE"])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "_tag" (call19)) →
    (ConcreteMethodRead (rt21) (a2) "_get_response" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteAttrRead2 (rt26) (a2) "debug" (a30)) →
    (ConcreteCompare 188 (a30) (Val.int 4) (.bool false)) →
    (ConcreteAttrRead2 (rt26) (arg0) "_duration" (a34)) →
    ((a34 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt26) (a2) "state" (a36)) →
    (ConcreteAttrWrite (rt26) (rt37) (arg0) "_saved_state" (a36)) →
    (ConcreteAttrWrite (rt37) (rt38) (a2) "state" (.str "IDLING")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (arg0) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt15 rt20 rt21 rt26 rt37 rt38 arg0 a2 a4 a8 a12 m17 call19 m23 call25 a30 a34 a36 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 htr_4 hga_5 htr_6 hga_7 hcm_8 hsa_9 hgm_10 hcall_0 hp_14 hsa_15 hgm_16 hcall_1 hp_20 hp_21 htr_22 hga_23 hcm_24 hga_25 hp_26 hga_27 hsa_28 hsa_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  let rt22 := rt21
  let rt28 := rt26
  let rt29 := rt28
  let rt31 := rt29
  let rt33 := rt31
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler___enter___L1575_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt20 rt21 rt22 rt26 rt28 rt29 rt31 rt33 rt35 rt37 rt38 arg0 a2 a4 a8 a12 m17 .null call19 m23 .null call25 a30 a34 a36
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler___exit___L1618_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_imap" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler___exit___L1618_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a12 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler__pop_L1659_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_imap" (a2)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "state" (a4)) →
    (ConcreteCompare 119 (a4) (.str "IDLING") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_idle_responses" (a8)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "debug" (a12)) →
    (ConcreteCompare 188 (a12) (Val.int 4) (.bool false)) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteCompare 58 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 27) f none rt = .ok (arg2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt arg0 a2 a4 a8 a12 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 hcm_6 hga_7 htr_8 hga_9 hcm_10 hp_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Idler__pop_L1659_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt13 rt15 arg0 a2 a4 a8 a12 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_12)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Int2AP_L1929_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "abs" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.bytes []) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt6 rt8 g1 g3 arg0 call5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 hcall_1 hp_12 hp_13 htr_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Int2AP_L1929_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 g3 arg0 call5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt20 : Rt) (rt25 : Rt) (rt36 : Rt) (rt41 : Rt) (k_2 : Val) (k_3 : Val) (k_8 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (m27 : Val) (g29 : Val) (a32 : Val) (res33 : Val) (call35 : Val) (m38 : Val) (call40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Time2Internaldate_L1953_code k_2 k_3 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "datetime" (g11)) →
    (ConcreteAttrRead2 (rt8) (g11) "fromtimestamp" (a14)) →
    (ConcreteGlobalRead (rt8) f "timezone" (g15)) →
    (ConcreteAttrRead2 (rt8) (g15) "utc" (a18)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [arg0, a18])) ([]) (rt8) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (call19) "astimezone" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt25) (.str "\"%d-{}-%Y %H:%M:%S %z\"") "format" (m27)) →
    (ConcreteGlobalRead (rt25) f "Months" (g29)) →
    (ConcreteAttrRead2 (rt25) (call24) "month" (a32)) →
    (ConcreteBinOp2 (rt25) 26 (g29) (a32) (res33)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [res33])) ([]) (rt25) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt36) (call24) "strftime" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [call35])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call40) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt8 rt20 rt25 rt36 rt41 k_2 k_3 k_8 g1 arg0 g3 g5 call7 g11 a14 g15 a18 call19 m22 call24 m27 g29 a32 res33 call35 m38 call40 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hlg_11 hga_12 hcall_1 hp_16 hgm_17 hcall_2 hp_21 hp_22 hgm_23 hlg_24 hga_25 hbo_26 hcall_3 hp_30 hp_31 hgm_32 hcall_4 hp_36
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt21 := rt20
  let rt26 := rt25
  let rt30 := rt26
  let rt31 := rt30
  let rt34 := rt31
  let rt37 := rt36
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_Time2Internaldate_L1953_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt25 rt26 rt30 rt31 rt34 rt36 rt37 rt41 k_2 k_3 k_8 g1 arg0 g3 g5 call7 g11 a14 g15 a18 call19 m22 .null call24 m27 .null g29 a32 res33 call35 m38 .null call40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py___getattr___L2100_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "2.60") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py___getattr___L2100_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_run_L2049_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "M" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_imaplib_py_run_L2049_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g8 : Val) (a11 : Val) (sl12 : Val) (arg1 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib___init___py_import_module_L71_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "startswith" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteGlobalRead (rt5) f "_bootstrap" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "_gcd_import" (a11)) →
    (ConcreteGetItem ({ rt5 with heap := (rt5).heap.push (.slice (Val.int 0) (.none) .none) }) (arg0) (.ref (rt5).heap.size) (sl12)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [sl12, arg1, Val.int 0])) ([]) ({ rt5 with heap := (rt5).heap.push (.slice (Val.int 0) (.none) .none) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 rt15 arg0 m2 call4 g8 a11 sl12 arg1 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hgi_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := { rt10 with heap := (rt10).heap.push (.slice (Val.int 0) (.none) .none) }
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib___init___py_import_module_L71_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt15 arg0 m2 .null call4 g8 a11 sl12 arg1 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (g14 : Val) (g18 : Val) (res20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib___init___py_reload_L94_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__spec__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "name" (a4)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "modules" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "get" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (((((if pyIs (rt13) (call12) (arg0) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteGlobalRead (rt13) f "_RELOADING" (g14)) →
    (ConcreteContains (rt13) (g14) (a4) true) →
    (ConcreteGlobalRead (rt13) f "_RELOADING" (g18)) →
    (ConcreteBinOp2 (rt13) 26 (g18) (a4) (res20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (res20) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt13 k_4 arg0 a2 a4 g5 a8 m10 call12 g14 g18 res20 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10 hp_11 hlg_12 hct_13 hlg_14 hbo_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib___init___py_reload_L94_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 k_4 arg0 a2 a4 g5 a8 m10 .null call12 g14 g18 res20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_FileFinder_find_spec_L1356_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (3 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "rpartition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 k_4 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_FileFinder_find_spec_L1356_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_NamespacePath__find_parent_path_names_L1085_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_name" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_NamespacePath__find_parent_path_names_L1085_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard159_bridge_count : Nat := 75
def shard159_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard159_bridge_thm : shard159_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-159"
    pyFile := "Lib/idlelib/pyparse.py"
    pyFns := ["libBridgesExt_shard_159"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (54 ok, 21 err; 31 pure, 44 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt159.lean"
    status := .proven
    prop := ``shard159_bridge_spec
    thm := some ``shard159_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt159
