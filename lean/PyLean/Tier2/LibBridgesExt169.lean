import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ay
import PyLean.Bytecode.Wave22az
import PyLean.Bytecode.Wave22b

/-!
PyLean.Tier2.LibBridgesExt169 — Auto-generated ConcreteBridgeExt2 Shards (Shard 169, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt169

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt28 : Rt) (rt34 : Rt) (rt41 : Rt) (rt47 : Rt) (rt64 : Rt) (rt66 : Rt) (rt72 : Rt) (arg3 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m10 : Val) (arg1 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (res18 : Val) (m21 : Val) (a24 : Val) (a26 : Val) (fmt27 : Val) (a30 : Val) (res31 : Val) (call33 : Val) (res35 : Val) (m38 : Val) (fmt40 : Val) (g42 : Val) (a45 : Val) (call46 : Val) (res48 : Val) (g50 : Val) (a53 : Val) (a55 : Val) (res56 : Val) (m61 : Val) (call63 : Val) (fmt65 : Val) (arg2 : Val) (res67 : Val) (g69 : Val) (call71 : Val) (res73 : Val) (res75 : Val) (g77 : Val) (res81 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_sample_stats_L246_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 148 (arg3) (Val.int 0) (.bool false)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "collector" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "max_sample_rate" (a6)) →
    (ConcreteCompare 148 (Val.int 0) (a6) (.bool false)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add_str" (m10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "curses" (g12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g12) "A_BOLD" (a15)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg1, Val.int 0, .str "Samples: ", a15])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 13 (Val.int 0) (Val.int 9) (res18)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt17) (arg0) "add_str" (m21)) →
    (ConcreteAttrRead2 (rt17) (arg0) "collector" (a24)) →
    (ConcreteAttrRead2 (rt17) (a24) "total_samples" (a26)) →
    (ConcreteExtFormat ext (a26) (.str ">8") (rt17) (rt28) (fmt27)) →
    (ConcreteAttrRead2 (rt28) (arg0) "colors" (a30)) →
    (ConcreteBinOp2 (rt28) 26 (a30) (.str "cyan") (res31)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1, res18, fmt27, res31])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteBinOp2 (rt34) 13 (res18) (Val.int 8) (res35)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "add_str" (m38)) →
    (ConcreteExtFormat ext (Val.int 0) (.str ">7.1f") (rt34) (rt41) (fmt40)) →
    (ConcreteGlobalRead (rt41) f "curses" (g42)) →
    (ConcreteAttrRead2 (rt41) (g42) "A_NORMAL" (a45)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [arg1, res35, .str (String.join (([Val.str " total (", fmt40, Val.str "/s) "] : List Val).map fun | Val.str sv => sv | _ => "")), a45])) ([]) (rt41) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteBinOp2 (rt47) 13 (res35) (Val.int 23) (res48)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt47) f "MICROSECONDS_PER_SECOND" (g50)) →
    (ConcreteAttrRead2 (rt47) (arg0) "collector" (a53)) →
    (ConcreteAttrRead2 (rt47) (a53) "sample_interval_usec" (a55)) →
    (ConcreteBinOp2 (rt47) 11 (g50) (a55) (res56)) →
    (6 < f.fast.size) →
    (ConcreteCompare 148 (Val.int 0) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt47) (arg0) "format_rate_with_units" (m61)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [res56])) ([]) (rt47) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (9 < f.fast.size) →
    (∀ sv, (call63 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call63) (.null) (rt64) (rt66) (fmt65)) →
    (10 < f.fast.size) →
    (ConcreteBinOp2 (rt66) 10 (arg2) (res48) (res67)) →
    (ConcreteGlobalRead (rt66) f "len" (g69)) →
    (ConcreteExtCall2 ext (g69) ((withSelf (.null) [.str (String.join (([Val.str " target: ", fmt65] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt66) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (ConcreteBinOp2 (rt72) 10 (res67) (call71) (res73)) →
    (ConcreteBinOp2 (rt72) 10 (res73) (Val.int 3) (res75)) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt72) f "MIN_BAR_WIDTH" (g77)) →
    (ConcreteCompare 188 (res75) (g77) (.bool false)) →
    (ConcreteBinOp2 (rt72) 0 (arg1) (Val.int 1) (res81)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 100) f none rt = .ok (res81) { rt72 with pyRecursionRemaining := (rt72).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt17 rt28 rt34 rt41 rt47 rt64 rt66 rt72 arg3 arg0 a4 a6 m10 arg1 g12 a15 call16 res18 m21 a24 a26 fmt27 a30 res31 call33 res35 m38 fmt40 g42 a45 call46 res48 g50 a53 a55 res56 m61 call63 fmt65 arg2 res67 g69 call71 res73 res75 g77 res81 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hp_5 hga_6 hga_7 hcm_8 hp_9 hgm_10 hlg_11 hga_12 hcall_0 hp_16 hbo_17 hp_18 hgm_19 hga_20 hga_21 hfm_22 hga_23 hbo_24 hcall_1 hp_28 hbo_29 hp_30 hgm_31 hfm_32 hlg_33 hga_34 hcall_2 hp_38 hbo_39 hp_40 hlg_41 hga_42 hga_43 hbo_44 hp_45 hcm_46 hgm_47 hcall_3 hp_51 hp_52 hp_53 hfm_54 hp_55 hbo_56 hlg_57 hcall_4 hp_61 hbo_62 hbo_63 hp_64 hlg_65 hcm_66 hbo_67
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt9
  let rt14 := rt13
  let rt19 := rt17
  let rt20 := rt19
  let rt23 := rt20
  let rt25 := rt23
  let rt29 := rt28
  let rt32 := rt29
  let rt36 := rt34
  let rt37 := rt36
  let rt43 := rt41
  let rt44 := rt43
  let rt49 := rt47
  let rt51 := rt49
  let rt52 := rt51
  let rt54 := rt52
  let rt57 := rt54
  let rt58 := rt57
  let rt60 := rt58
  let rt68 := rt66
  let rt70 := rt68
  let rt74 := rt72
  let rt76 := rt74
  let rt78 := rt76
  let rt79 := rt78
  let rt82 := rt79
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_sample_stats_L246_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt13 rt14 rt17 rt19 rt20 rt23 rt25 rt28 rt29 rt32 rt34 rt36 rt37 rt41 rt43 rt44 rt47 rt49 rt51 rt52 rt54 rt57 rt58 rt60 rt64 rt66 rt68 rt70 rt72 rt74 rt76 rt78 rt79 rt82 arg3 arg0 a4 a6 m10 .null arg1 g12 a15 call16 res18 m21 .null a24 a26 fmt27 a30 res31 call33 res35 m38 .null fmt40 g42 a45 call46 res48 g50 a53 a55 res56 m61 .null call63 fmt65 arg2 res67 g69 call71 res73 res75 g77 res81
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) hp_40 (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_44) hp_45 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_51 hp_52 hp_53 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_54) hp_55 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_56) (concrete_loadGlobal_of_read _ _ _ _ hlg_57) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_61 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_62) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_63) hp_64 (concrete_loadGlobal_of_read _ _ _ _ hlg_65) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_66) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_67)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt19 : Rt) (rt38 : Rt) (rt50 : Rt) (rt65 : Rt) (k_11 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a11 : Val) (a13 : Val) (g14 : Val) (res16 : Val) (call18 : Val) (res20 : Val) (res22 : Val) (res24 : Val) (res26 : Val) (res28 : Val) (res30 : Val) (res32 : Val) (m35 : Val) (call37 : Val) (res39 : Val) (res41 : Val) (g45 : Val) (a48 : Val) (call49 : Val) (a52 : Val) (res53 : Val) (res55 : Val) (m58 : Val) (arg1 : Val) (g60 : Val) (a63 : Val) (call64 : Val) (res66 : Val) (a69 : Val) (a71 : Val) (g72 : Val) (a77 : Val) (a79 : Val) (g80 : Val) (arg2 : Val) (res84 : Val) (res88 : Val) (res92 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_thread_status_L372_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "collector" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_get_current_thread_data" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteAttrRead2 (rt7) (arg0) "collector" (a11)) →
    (ConcreteAttrRead2 (rt7) (a11) "thread_status_counts" (a13)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "max" (g14)) →
    (ConcreteBinOp2 (rt7) 26 (a13) (.str "total") (res16)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [Val.int 1, res16])) ([]) (rt7) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt19) 26 (a13) (.str "has_gil") (res20)) →
    (ConcreteBinOp2 (rt19) 11 (res20) (call18) (res22)) →
    (ConcreteBinOp2 (rt19) 5 (res22) (Val.int 100) (res24)) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt19) 10 (.float (UInt64.ofNat 4636737291354636288)) (res24) (res26)) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt19) 26 (a13) (.str "gil_requested") (res28)) →
    (ConcreteBinOp2 (rt19) 11 (res28) (call18) (res30)) →
    (ConcreteBinOp2 (rt19) 5 (res30) (Val.int 100) (res32)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt19) (a13) "get" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.str "has_exception", Val.int 0])) ([]) (rt19) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteBinOp2 (rt38) 11 (call37) (call18) (res39)) →
    (ConcreteBinOp2 (rt38) 5 (res39) (Val.int 100) (res41)) →
    (9 < f.fast.size) →
    (ConcreteTruthy (rt38) (call6) true) →
    (ConcreteGlobalRead (rt38) f "max" (g45)) →
    (ConcreteAttrRead2 (rt38) (call6) "sample_count" (a48)) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [Val.int 1, a48])) ([]) (rt38) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt50) (call6) "gc_frame_samples" (a52)) →
    (ConcreteBinOp2 (rt50) 11 (a52) (call49) (res53)) →
    (ConcreteBinOp2 (rt50) 5 (res53) (Val.int 100) (res55)) →
    (11 < f.fast.size) →
    (12 < f.fast.size) →
    (ConcreteMethodRead (rt50) (arg0) "add_str" (m58)) →
    (ConcreteGlobalRead (rt50) f "curses" (g60)) →
    (ConcreteAttrRead2 (rt50) (g60) "A_BOLD" (a63)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [arg1, Val.int 0, .str "Threads:   ", a63])) ([]) (rt50) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    (ConcreteBinOp2 (rt65) 13 (Val.int 0) (Val.int 11) (res66)) →
    (12 < f.fast.size) →
    (ConcreteAttrRead2 (rt65) (arg0) "collector" (a69)) →
    (ConcreteAttrRead2 (rt65) (a69) "mode" (a71)) →
    (ConcreteGlobalRead (rt65) f "PROFILING_MODE_GIL" (g72)) →
    (ConcreteCompare 119 (a71) (g72) (.bool false)) →
    (ConcreteAttrRead2 (rt65) (arg0) "collector" (a77)) →
    (ConcreteAttrRead2 (rt65) (a77) "mode" (a79)) →
    (ConcreteGlobalRead (rt65) f "PROFILING_MODE_GIL" (g80)) →
    (ConcreteCompare 119 (a79) (g80) (.bool false)) →
    (ConcreteBinOp2 (rt65) 10 (arg2) (Val.int 15) (res84)) →
    (ConcreteCompare 18 (res66) (res84) (.bool false)) →
    (ConcreteBinOp2 (rt65) 10 (arg2) (Val.int 15) (res88)) →
    (ConcreteCompare 18 (res66) (res88) (.bool false)) →
    (ConcreteBinOp2 (rt65) 0 (arg1) (Val.int 1) (res92)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 108) f none rt = .ok (res92) { rt65 with pyRecursionRemaining := (rt65).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt7 rt19 rt38 rt50 rt65 k_11 arg0 a2 m4 call6 a11 a13 g14 res16 call18 res20 res22 res24 res26 res28 res30 res32 m35 call37 res39 res41 g45 a48 call49 a52 res53 res55 m58 arg1 g60 a63 call64 res66 a69 a71 g72 a77 a79 g80 arg2 res84 res88 res92 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 htr_10 hga_11 hga_12 hp_13 hlg_14 hbo_15 hcall_1 hp_19 hp_20 hbo_21 hbo_22 hbo_23 hp_24 hbo_25 hp_26 hbo_27 hbo_28 hbo_29 hp_30 hgm_31 hcall_2 hp_35 hbo_36 hbo_37 hp_38 htr_39 hlg_40 hga_41 hcall_3 hp_45 hp_46 hga_47 hbo_48 hbo_49 hp_50 hp_51 hgm_52 hlg_53 hga_54 hcall_4 hp_58 hbo_59 hp_60 hga_61 hga_62 hlg_63 hcm_64 hga_65 hga_66 hlg_67 hcm_68 hbo_69 hcm_70 hbo_71 hcm_72 hbo_73
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt17 := rt15
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  let rt34 := rt33
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt46 := rt44
  let rt47 := rt46
  let rt51 := rt50
  let rt54 := rt51
  let rt56 := rt54
  let rt57 := rt56
  let rt61 := rt57
  let rt62 := rt61
  let rt67 := rt65
  let rt68 := rt67
  let rt70 := rt68
  let rt73 := rt70
  let rt74 := rt73
  let rt76 := rt74
  let rt78 := rt76
  let rt81 := rt78
  let rt82 := rt81
  let rt85 := rt82
  let rt86 := rt85
  let rt89 := rt86
  let rt90 := rt89
  let rt93 := rt90
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_thread_status_L372_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt34 rt38 rt40 rt42 rt44 rt46 rt47 rt50 rt51 rt54 rt56 rt57 rt61 rt62 rt65 rt67 rt68 rt70 rt73 rt74 rt76 rt78 rt81 rt82 rt85 rt86 rt89 rt90 rt93 k_11 arg0 a2 m4 .null call6 a11 a13 g14 res16 call18 res20 res22 res24 res26 res28 res30 res32 m35 .null call37 res39 res41 g45 a48 call49 a52 res53 res55 m58 .null arg1 g60 a63 call64 res66 a69 a71 g72 a77 a79 g80 arg2 res84 res88 res92
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) hp_38 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_45 hp_46 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) hp_50 hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_58 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_59) hp_60 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (concrete_loadGlobal_of_read _ _ _ _ hlg_63) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_66) (concrete_loadGlobal_of_read _ _ _ _ hlg_67) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_68) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_69) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_70) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_71) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_72) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_73)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (k_20 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_top_functions_L494_code k_3 k_4 k_20)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "add_str" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_3 k_4 k_20 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_top_functions_L494_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 k_20 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (arg1 : Val) (g1 : Val) (g5 : Val) (res7 : Val) (fmt9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_format_rate_with_units_L237_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MICROSECONDS_PER_SECOND" (g1)) →
    (ConcreteCompare 188 (arg1) (g1) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MICROSECONDS_PER_SECOND" (g5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 11 (arg1) (g5) (res7)) →
    (ConcreteExtFormat ext (res7) (.str ".1f") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (fmt9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([fmt9, Val.str "MHz"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt10 arg1 g1 g5 res7 fmt9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcm_2 hlg_3 hbo_4 hfm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_format_rate_with_units_L237_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 arg1 g1 g5 res7 fmt9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_5)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt16 : Rt) (rt18 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (res11 : Val) (fmt15 : Val) (fmt17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_format_uptime_L161_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 2 (call3) (.int (3600)) (res5)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 6 (call3) (.int (3600)) (res7)) →
    (ConcreteBinOp2 (rt4) 2 (res7) (Val.int 60) (res9)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 6 (call3) (Val.int 60) (res11)) →
    (5 < f.fast.size) →
    (ConcreteCompare 148 (res5) (Val.int 0) (.bool false)) →
    (∀ sv, (res9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res9) (.null) (rt4) (rt16) (fmt15)) →
    (ConcreteExtFormat ext (res11) (.str "02d") (rt16) (rt18) (fmt17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.str (String.join (([fmt15, Val.str "m", fmt17, Val.str "s"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt16 rt18 g1 arg1 call3 res5 res7 res9 res11 fmt15 fmt17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hbo_7 hp_8 hbo_9 hbo_10 hp_11 hbo_12 hp_13 hcm_14 hp_15 hfm_16 hfm_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_format_uptime_L161_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 g1 arg1 call3 res5 res7 res9 res11 fmt15 fmt17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) hp_15 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_16) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_17)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (rt22 : Rt) (rt30 : Rt) (rt32 : Rt) (rt40 : Rt) (rt42 : Rt) (rt55 : Rt) (rt68 : Rt) (arg3 : Val) (res1 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (m24 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (m34 : Val) (m37 : Val) (call39 : Val) (call41 : Val) (a44 : Val) (a46 : Val) (a50 : Val) (m52 : Val) (call54 : Val) (res56 : Val) (res58 : Val) (m61 : Val) (res63 : Val) (sl65 : Val) (call67 : Val) (res69 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_render_L124_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg3) (.str "elapsed") (res1)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "draw_header_info" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1, arg2, res1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt7) (arg0) "draw_sample_stats" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [call6, arg2, res1])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt12) (arg0) "draw_efficiency_bar" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call11, arg2])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt17) (arg0) "draw_thread_status" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [call16, arg2])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt22) (arg0) "draw_function_stats" (m24)) →
    (ConcreteMethodRead (rt22) (arg3) "get" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [.str "stats_list", .ref (rt22).heap.size])) ([]) ({ rt22 with heap := (rt22).heap.push (.list ([] : List Val).toArray) }) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [call21, arg2, call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt32) (arg0) "draw_top_functions" (m34)) →
    (ConcreteMethodRead (rt32) (arg3) "get" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [.str "stats_list", .ref (rt32).heap.size])) ([]) ({ rt32 with heap := (rt32).heap.push (.list ([] : List Val).toArray) }) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [call31, arg2, call39])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt42) (arg0) "collector" (a44)) →
    (ConcreteAttrRead2 (rt42) (a44) "finished" (a46)) →
    (ConcreteTruthy (rt42) (a46) false) →
    (ConcreteAttrRead2 (rt42) (arg0) "display" (a50)) →
    (ConcreteMethodRead (rt42) (a50) "get_attr" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.str "A_DIM"])) ([]) (rt42) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt55) 10 (arg2) (Val.int 1) (res56)) →
    (ConcreteBinOp2 (rt55) 5 (.str "─") (res56) (res58)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt55) (arg0) "add_str" (m61)) →
    (ConcreteBinOp2 (rt55) 10 (arg2) (Val.int 1) (res63)) →
    (ConcreteGetItem ({ rt55 with heap := (rt55).heap.push (.slice (.none) (res63) .none) }) (res58) (.ref (rt55).heap.size) (sl65)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [call41, Val.int 0, sl65, call54])) ([]) ({ rt55 with heap := (rt55).heap.push (.slice (.none) (res63) .none) }) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteBinOp2 (rt68) 13 (call41) (Val.int 1) (res69)) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 84) f none rt = .ok (res69) { rt68 with pyRecursionRemaining := (rt68).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt12 rt17 rt22 rt30 rt32 rt40 rt42 rt55 rt68 arg3 res1 arg0 m4 arg1 arg2 call6 m9 call11 m14 call16 m19 call21 m24 m27 call29 call31 m34 m37 call39 call41 a44 a46 a50 m52 call54 res56 res58 m61 res63 sl65 call67 res69 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hbo_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16 hp_17 hgm_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 hp_29 hgm_30 hgm_31 hcall_4 hp_35 hcall_5 hp_39 hp_40 hgm_41 hgm_42 hcall_6 hp_46 hcall_7 hp_50 hp_51 hga_52 hga_53 htr_54 hga_55 hgm_56 hcall_8 hp_60 hp_61 hbo_62 hbo_63 hp_64 hgm_65 hbo_66 hgi_67 hcall_9 hp_71 hbo_72 hp_73
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt13 := rt12
  let rt18 := rt17
  let rt23 := rt22
  let rt26 := rt23
  let rt33 := rt32
  let rt36 := rt33
  let rt43 := rt42
  let rt45 := rt43
  let rt48 := rt45
  let rt49 := rt48
  let rt51 := rt49
  let rt57 := rt55
  let rt59 := rt57
  let rt60 := rt59
  let rt64 := rt60
  let rt66 := { rt64 with heap := (rt64).heap.push (.slice (.none) (res63) .none) }
  let rt70 := rt68
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_render_L124_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt12 rt13 rt17 rt18 rt22 rt23 rt26 rt30 rt32 rt33 rt36 rt40 rt42 rt43 rt45 rt48 rt49 rt51 rt55 rt57 rt59 rt60 rt64 rt66 rt68 rt70 arg3 res1 arg0 m4 .null arg1 arg2 call6 m9 .null call11 m14 .null call16 m19 .null call21 m24 .null m27 .null call29 call31 m34 .null m37 .null call39 call41 a44 a46 a50 m52 .null call54 res56 res58 m61 .null res63 sl65 call67 res69
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 hp_40 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_46 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_50 hp_51 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_54) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_55) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_60 hp_61 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_62) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_63) hp_64 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_65) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_66) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_67) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_71 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_72) hp_73

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt20 : Rt) (rt27 : Rt) (rt34 : Rt) (rt41 : Rt) (rt48 : Rt) (rt55 : Rt) (rt64 : Rt) (k_13 : Val) (k_14 : Val) (arg3 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (a29 : Val) (m31 : Val) (call33 : Val) (a36 : Val) (m38 : Val) (call40 : Val) (a43 : Val) (m45 : Val) (call47 : Val) (a50 : Val) (m52 : Val) (call54 : Val) (res56 : Val) (m61 : Val) (arg1 : Val) (call63 : Val) (res65 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_OpcodePanel_render_L1006_code k_13 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) "get" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "stats_list", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg3) "get" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "height", Val.int 24])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "collector" (a12)) →
    (ConcreteAttrRead2 (rt10) (a12) "selected_row" (a14)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "getattr" (g15)) →
    (ConcreteAttrRead2 (rt10) (arg0) "collector" (a18)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a18, .str "scroll_offset", Val.int 0])) ([]) (rt10) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt20) (arg0) "display" (a22)) →
    (ConcreteMethodRead (rt20) (a22) "get_attr" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "A_BOLD"])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt27) (arg0) "display" (a29)) →
    (ConcreteMethodRead (rt27) (a29) "get_attr" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.str "A_NORMAL"])) ([]) (rt27) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt34) (arg0) "colors" (a36)) →
    (ConcreteMethodRead (rt34) (a36) "get" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.str "color_cyan", call33])) ([]) (rt34) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt41) (arg0) "colors" (a43)) →
    (ConcreteMethodRead (rt41) (a43) "get" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [.str "color_yellow", call33])) ([]) (rt41) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteAttrRead2 (rt48) (arg0) "colors" (a50)) →
    (ConcreteMethodRead (rt48) (a50) "get" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.str "color_magenta", call33])) ([]) (rt48) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (12 < f.fast.size) →
    (ConcreteBinOp2 (rt55) 0 (call19) (a14) (res56)) →
    (13 < f.fast.size) →
    (ConcreteTruthy (rt55) (call4) false) →
    (ConcreteMethodRead (rt55) (arg0) "add_str" (m61)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [arg1, Val.int 0, .str "No function selected (use j/k to select)", call33])) ([]) (rt55) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteBinOp2 (rt64) 0 (arg1) (Val.int 1) (res65)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 76) f none rt = .ok (res65) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt5 rt10 rt20 rt27 rt34 rt41 rt48 rt55 rt64 k_13 k_14 arg3 m2 call4 m7 call9 arg0 a12 a14 g15 a18 call19 a22 m24 call26 a29 m31 call33 a36 m38 call40 a43 m45 call47 a50 m52 call54 res56 m61 arg1 call63 res65 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hga_15 hga_16 hp_17 hlg_18 hga_19 hcall_2 hp_23 hp_24 hga_25 hgm_26 hcall_3 hp_30 hp_31 hga_32 hgm_33 hcall_4 hp_37 hp_38 hga_39 hgm_40 hcall_5 hp_44 hp_45 hga_46 hgm_47 hcall_6 hp_51 hp_52 hga_53 hgm_54 hcall_7 hp_58 hp_59 hbo_60 hp_61 htr_62 hgm_63 hcall_8 hp_67 hbo_68
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt28 := rt27
  let rt30 := rt28
  let rt35 := rt34
  let rt37 := rt35
  let rt42 := rt41
  let rt44 := rt42
  let rt49 := rt48
  let rt51 := rt49
  let rt57 := rt55
  let rt59 := rt57
  let rt60 := rt59
  let rt66 := rt64
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_OpcodePanel_render_L1006_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt23 rt27 rt28 rt30 rt34 rt35 rt37 rt41 rt42 rt44 rt48 rt49 rt51 rt55 rt57 rt59 rt60 rt64 rt66 k_13 k_14 arg3 m2 .null call4 m7 .null call9 arg0 a12 a14 g15 a18 call19 a22 m24 .null call26 a29 m31 .null call33 a36 m38 .null call40 a43 m45 .null call47 a50 m52 .null call54 res56 m61 .null arg1 call63 res65
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 hp_45 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 hp_52 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_54) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 hp_59 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_60) hp_61 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_62) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_63) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_67 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_68)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_ProgressBarWidget_render_bar_L78_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "min" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_ProgressBarWidget_render_bar_L78_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_TableWidget_draw_column_headers_L643_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "WIDTH_THRESHOLD_SAMPLE_PCT" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_TableWidget_draw_column_headers_L643_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_TableWidget_render_L610_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg3) (.str "height") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_TableWidget_render_L610_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_module_utils_py__path_to_module_L87_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_module_utils_py__path_to_module_L87_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (k_5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_pstats_collector_py_PstatsCollector__determine_best_unit_L263_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 188 (arg0) (.float (UInt64.ofNat 4607182418800017408)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (k_4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt k_4 k_5 arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_pstats_collector_py_PstatsCollector__determine_best_unit_L263_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_4 k_5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt12 : Rt) (rt20 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_12 : Val) (k_13 : Val) (k_14 : Val) (k_15 : Val) (arg36 : Val) (g2 : Val) (a5 : Val) (arg0 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (g17 : Val) (call19 : Val) (arg4 : Val) (g21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_print_stats_L91_code k_3 k_4 k_5 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[4]? = some arg4) →
    (f.fast[36]? = some arg36) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg36)) } = rt1) →
    (36 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "pstats" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "SampledStats" (a5)) →
    (ConcreteExtCall2 ext (a5) ((withSelf (.null) [arg0])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (call6) "strip_dirs" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (call11) "stats" (a14)) →
    (ConcreteTruthy (rt12) (a14) false) →
    (ConcreteGlobalRead (rt12) f "print" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [.str "No samples were collected."])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "PROFILING_MODE_CPU" (g21)) →
    (ConcreteCompare 88 (arg4) (g21) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt1 rt7 rt12 rt20 k_3 k_4 k_5 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15 arg36 g2 a5 arg0 call6 m9 call11 a14 g17 call19 arg4 g21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 htr_18 hlg_19 hcall_2 hp_23 hlg_24 hcm_25
  let rt3 := rt1
  let rt4 := rt3
  let rt8 := rt7
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_print_stats_L91_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt7 rt8 rt12 rt13 rt16 rt18 rt20 rt22 rt23 k_3 k_4 k_5 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15 arg36 g2 a5 arg0 call6 m9 .null call11 a14 g17 call19 arg4 g21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt14 : Rt) (rt16 : Rt) (rt25 : Rt) (rt27 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (call7 : Val) (sm9 : Val) (sself10 : Val) (sm12 : Val) (sself13 : Val) (call15 : Val) (arg1 : Val) (a20 : Val) (m22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_SampleProfiler__get_stack_trace_L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_pause_threads" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "unwinder" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "blocking" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 1) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 0) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 88 (arg1) (.str "all") (.bool true)) →
    (ConcreteAttrRead2 (rt16) (arg0) "unwinder" (a20)) →
    (ConcreteMethodRead (rt16) (a20) "get_all_awaited_by" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt16) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [.none, .none, .none])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (call24) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt8 rt11 rt14 rt16 rt25 rt27 g1 arg0 a4 a6 call7 sm9 sself10 sm12 sself13 call15 arg1 a20 m22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hcm_15 hga_16 hgm_17 hcall_2 hp_21 hcall_3 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_SampleProfiler__get_stack_trace_L118_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt14 rt16 rt17 rt19 rt21 rt25 rt27 g1 arg0 a4 a6 call7 sm9 sself10 sm12 sself13 call15 arg1 a20 m22 .null call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_20 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_SampleProfiler__print_realtime_stats_L258_code k_20)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sample_intervals" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 18 (call5) (Val.int 2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 k_20 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_SampleProfiler__print_realtime_stats_L258_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 k_20 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py__is_process_running_L453_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 58 (arg0) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py__is_process_running_L453_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (k_1 : Val) (k_2 : Val) (arg2 : Val) (g1 : Val) (g5 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (callkw8 : Val) (m11 : Val) (arg3 : Val) (callkw14 : Val) (kw7 : List String) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_dump_stack_L540_code k_1 k_2)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PROFILING_MODE_ALL" (g1)) →
    (ConcreteCompare 88 (arg2) (g1) (.bool false)) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SampleProfiler" (g5)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, Val.int 1, arg1, arg2, arg4, arg5, arg6, .bool true, arg7])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt9) (callkw8) "dump_stack" (m11)) →
    (kwNames (k_2) (rt9) = .ok kw13 (rt9)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg3])) (kw13) (rt9) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (callkw14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt9 rt15 k_1 k_2 arg2 g1 g5 arg0 arg1 arg4 arg5 arg6 arg7 callkw8 m11 arg3 callkw14 kw7 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hcm_9 hp_10 hlg_11 hp_12 hcall_0 hp_16 hp_17 hgm_18 hp_19 hcall_1 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_dump_stack_L540_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt10 rt15 k_1 k_2 arg2 g1 g5 arg0 arg1 arg4 arg5 arg6 arg7 callkw8 m11 .null arg3 callkw14 kw7 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt12 : Rt) (rt18 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (a2 : Val) (arg5 : Val) (g3 : Val) (g7 : Val) (arg0 : Val) (arg3 : Val) (arg7 : Val) (arg8 : Val) (arg9 : Val) (arg4 : Val) (arg10 : Val) (callkw10 : Val) (m14 : Val) (arg2 : Val) (arg6 : Val) (callkw17 : Val) (kw9 : List String) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_sample_L475_code k_1 k_2)) →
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
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "sample_interval_usec" (a2)) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PROFILING_MODE_ALL" (g3)) →
    (ConcreteCompare 88 (arg5) (g3) (.bool false)) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SampleProfiler" (g7)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, a2, arg3, arg5, arg7, arg8, arg9, .bool true, arg4, arg10])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (13 < f.fast.size) →
    (ConcreteAttrWrite (rt11) (rt12) (callkw10) "realtime_stats" (arg4)) →
    (ConcreteMethodRead (rt12) (callkw10) "sample" (m14)) →
    (kwNames (k_2) (rt12) = .ok kw16 (rt12)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg1, arg2, arg6])) (kw16) (rt12) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (arg1) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 rt12 rt18 k_1 k_2 arg1 a2 arg5 g3 g7 arg0 arg3 arg7 arg8 arg9 arg4 arg10 callkw10 m14 arg2 arg6 callkw17 kw9 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hga_11 hp_12 hlg_13 hcm_14 hp_15 hlg_16 hp_17 hcall_0 hp_21 hp_22 hsa_23 hgm_24 hp_25 hcall_1 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_sample_L475_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt11 rt12 rt13 rt18 k_1 k_2 arg1 a2 arg5 g3 g7 arg0 arg3 arg7 arg8 arg9 arg4 arg10 callkw10 m14 .null arg2 arg6 callkw17 kw9 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) hp_17 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt10 : Rt) (rt16 : Rt) (rt23 : Rt) (rt25 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (arg2 : Val) (arg6 : Val) (arg15 : Val) (mod5 : Val) (g7 : Val) (arg0 : Val) (call9 : Val) (g13 : Val) (fmt15 : Val) (g17 : Val) (a20 : Val) (callkw22 : Val) (dv24 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_sample_live_L571_code k_3 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[6]? = some arg6) →
    (f.fast[15]? = some arg15) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg15)) } = rt4) →
    (15 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "curses" (.none) (Val.int 0) (rt4) (rt6) (mod5)) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_is_process_running" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteGlobalRead (rt10) f "print" (g13)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt10) (rt16) (fmt15)) →
    (ConcreteGlobalRead (rt16) f "sys" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "stderr" (a20)) →
    (kwNames (k_3) (rt16) = .ok kw21 (rt16)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [.str (String.join (([Val.str "No samples collected - process ", fmt15, Val.str " exited before profiling could begin."] : List Val).map fun | Val.str sv => sv | _ => "")), a20])) (kw21) (rt16) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (dv24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt6 rt10 rt16 rt23 rt25 k_3 k_4 k_5 arg1 arg2 arg6 arg15 mod5 g7 arg0 call9 g13 fmt15 g17 a20 callkw22 dv24 kw21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 him_13 hp_14 hlg_15 hcall_0 hp_19 htr_20 hlg_21 hp_22 hfm_23 hlg_24 hga_25 hp_26 hcall_1 hp_30 hp_31 hp_32
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_sample_py_sample_live_L571_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt23 rt25 k_3 k_4 k_5 arg1 arg2 arg6 arg15 mod5 g7 arg0 call9 g13 fmt15 g17 a20 callkw22 dv24 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_13 fr)) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) hp_22 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 hp_31 hp_32

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_stack_collector_py_CollapsedStackCollector___init___L35_code)) →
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
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_stack_collector_py_CollapsedStackCollector___init___L35_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (k_5 : Val) (k_9 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_stack_collector_py_CollapsedStackCollector_export_L47_code k_4 k_5 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "stack_counter" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 k_4 k_5 k_9 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_stack_collector_py_CollapsedStackCollector_export_L47_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 k_5 k_9 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector___init___L587_code k_0)) →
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
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector___init___L587_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__add_diff_data_to_node_L718_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_extract_func_key" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__add_diff_data_to_node_L718_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__add_elided_flamegraph_L784_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) "keys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__add_elided_flamegraph_L784_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_5 : Val) (arg2 : Val) (mp1 : Val) (arg1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__aggregate_path_samples_L640_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (3 < f.fast.size) →
    (ConcreteBinOpErr (rt2) (rt5) 26 (arg1) (.str "children") (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 12 } (ev4) (rt5))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 rt5 k_5 arg2 mp1 arg1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_5 hboe_6
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__aggregate_path_samples_L640_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_5 arg2 mp1 arg1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun e => concrete_dictFromItems_nil e _ _) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_6)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__annotate_nodes_with_diff_L702_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (.str "stats") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_7 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__annotate_nodes_with_diff_L702_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (rt21 : Rt) (rt30 : Rt) (rt41 : Rt) (rt46 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (dv7 : Val) (sup9 : Val) (sa11 : Val) (call13 : Val) (m16 : Val) (a19 : Val) (call20 : Val) (m23 : Val) (a26 : Val) (a28 : Val) (call29 : Val) (a32 : Val) (a34 : Val) (m38 : Val) (call40 : Val) (m43 : Val) (call45 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_L674_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_baseline_collector" (a4)) →
    ((a4 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g5)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv7 rt8) →
    ((dv7 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g5) ((if (13 &&& 2 != 0) || (g5 == .cls "super") then [dv7, arg0] else [])) ([]) (rt8) (rt10) (sup9)) →
    (ConcreteAttrRead2 (rt10) (sup9) "_convert_to_flamegraph_format" (sa11)) →
    (ConcreteExtCall2 ext (sa11) ((withSelf (.null) [])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt14) (arg0) "_aggregate_path_samples" (m16)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_root" (a19)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [a19])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt21) (arg0) "_aggregate_path_samples" (m23)) →
    (ConcreteAttrRead2 (rt21) (arg0) "_baseline_collector" (a26)) →
    (ConcreteAttrRead2 (rt21) (a26) "_root" (a28)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [a28])) ([]) (rt21) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt30) (arg0) "_baseline_collector" (a32)) →
    (ConcreteAttrRead2 (rt30) (a32) "_total_samples" (a34)) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (a34) (Val.int 0) (.bool false)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt30) (arg0) "_annotate_nodes_with_diff" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [call13, call20, call29, .float (UInt64.ofNat 4607182418800017408)])) ([]) (rt30) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteMethodRead (rt41) (arg0) "_add_elided_flamegraph" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [call13, call20, call29, .float (UInt64.ofNat 4607182418800017408)])) ([]) (rt41) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (call13) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt8 rt10 rt14 rt21 rt30 rt41 rt46 cf2 arg0 a4 g5 dv7 sup9 sa11 call13 m16 a19 call20 m23 a26 a28 call29 a32 a34 m38 call40 m43 call45 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14 hp_15 hgm_16 hga_17 hcall_2 hp_21 hp_22 hgm_23 hga_24 hga_25 hcall_3 hp_29 hp_30 hga_31 hga_32 hp_33 hcm_34 hp_35 hgm_36 hcall_4 hp_40 hgm_41 hcall_5 hp_45
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt12 := rt10
  let rt15 := rt14
  let rt18 := rt15
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt25
  let rt31 := rt30
  let rt33 := rt31
  let rt35 := rt33
  let rt37 := rt35
  let rt42 := rt41
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_L674_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt21 rt22 rt25 rt27 rt30 rt31 rt33 rt35 rt37 rt41 rt42 rt46 cf2 arg0 a4 g5 dv7 sup9 sa11 call13 m16 .null a19 call20 m23 .null a26 a28 call29 a32 a34 m38 .null call40 m43 .null call45 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_45

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt11 : Rt) (rt14 : Rt) (rt16 : Rt) (rt21 : Rt) (rt26 : Rt) (rt31 : Rt) (rt42 : Rt) (rt47 : Rt) (rt49 : Rt) (rt50 : Rt) (k_1 : Val) (k_8 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (sm9 : Val) (sself10 : Val) (sm12 : Val) (sself13 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (g34 : Val) (res36 : Val) (a39 : Val) (callkw41 : Val) (m44 : Val) (call46 : Val) (call48 : Val) (kw40 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__load_baseline_L598_code k_1 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "binary_reader" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "BinaryReader" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "baseline_binary_path" (a6)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [a6])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 1) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 0) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt16) (call15) "get_info" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt21) (call20) "get" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.str "mode"])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call25 : Val) = Val.none) →
    (ConcreteMethodRead (rt26) (call20) "get" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [.str "capture_config"])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call30 : Val) = Val.none) →
    (8 < f.fast.size) →
    (ConcreteTruthy ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) (.ref (rt31).heap.size) false) →
    (ConcreteGlobalRead ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) f "FlamegraphCollector" (g34)) →
    (ConcreteBinOp2 ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) 26 (call20) (.str "sample_interval_us") (res36)) →
    (ConcreteAttrRead2 ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) (arg0) "skip_idle" (a39)) →
    (kwNames (k_8) ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) = .ok kw40 ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [res36, a39])) (kw40) ({ rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }) (rt42) (callkw41)) →
    (rt42.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt42) (call15) "replay_samples" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [callkw41])) ([]) (rt42) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [.none, .none, .none])) ([]) (rt47) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (((callkw41 : Val) == Val.null) = false) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "_baseline_collector" (callkw41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 67) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt2 rt4 rt8 rt11 rt14 rt16 rt21 rt26 rt31 rt42 rt47 rt49 rt50 k_1 k_8 mod1 impv3 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 call20 m23 call25 m28 call30 g34 res36 a39 callkw41 m44 call46 call48 kw40 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hga_5 hcall_0 hp_9 hls_10 hls_11 hcall_1 hp_15 hp_16 hgm_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 hp_28 hp_29 hgm_30 hcall_4 hp_34 hp_35 hp_36 hp_37 htr_38 hlg_39 hbo_40 hga_41 hp_42 hcall_5 hp_46 hp_47 hgm_48 hcall_6 hp_52 hcall_7 hp_56 hp_57 hsa_58
  let rt5 := rt4
  let rt17 := rt16
  let rt22 := rt21
  let rt27 := rt26
  let rt33 := { rt31 with heap := (rt31).heap.push (.list ([] : List Val).toArray) }
  let rt35 := rt33
  let rt37 := rt35
  let rt38 := rt37
  let rt43 := rt42
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__load_baseline_L598_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt11 rt14 rt16 rt17 rt21 rt22 rt26 rt27 rt31 rt33 rt35 rt37 rt38 rt42 rt43 rt47 rt49 rt50 k_1 k_8 mod1 impv3 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 .null call20 m23 .null call25 m28 .null call30 g34 res36 a39 callkw41 m44 .null call46 call48 kw40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 hp_35 hp_36 hp_37 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) hp_42 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_52 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56 hp_57 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_58)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__sample_weight_L773_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 11 (arg0) (arg1) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt arg1 arg0 res3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hbo_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__sample_weight_L773_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg1 arg0 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector___init___L76_code)) →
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
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector___init___L76_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_7 : Val) (arg0 : Val) (arg22 : Val) (dv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector__convert_to_flamegraph_format_L243_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[22]? = some arg22) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg22)) } = rt2) →
    (22 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrErr (rt4) (rt6) (dv3) "_total_samples" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 5 } (ev5) (rt6))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 rt4 rt6 k_7 arg0 arg22 dv3 ev5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgae_8
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector__convert_to_flamegraph_format_L243_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 k_7 arg0 arg22 dv3 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_8)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_collect_L107_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (11 < f.fast.size) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg2) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt4 cf2 arg2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htre_4
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_collect_L107_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_process_frames_L429_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_root" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_process_frames_L429_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_string_table_py_StringTable_get_string_L30_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_sampling_string_table_py_StringTable_get_string_L30_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_tracing___init___py_Profile_snapshot_stats_L71_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "getstats" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_profiling_tracing___init___py_Profile_snapshot_stats_L71_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser___init___L673_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "cmd" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Cmd" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "prompt" (.str "% ")) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "stats" (.none)) →
    (ConcreteGlobalRead (rt11) f "sys" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "stdout" (a15)) →
    (ConcreteAttrWrite (rt11) (rt16) (arg0) "stream" (a15)) →
    ((arg1 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt9 rt10 rt11 rt16 g1 a4 m6 arg0 call8 g12 a15 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hsa_9 hsa_10 hlg_11 hga_12 hsa_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser___init___L673_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt11 rt13 rt14 rt16 g1 a4 m6 .null arg0 call8 g12 a15 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt19 : Rt) (k_2 : Val) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (a12 : Val) (sl13 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_do_read_L748_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "prompt" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 148 (call7) (Val.int 2) (.bool true)) →
    (ConcreteAttrRead2 (rt8) (arg0) "prompt" (a12)) →
    (ConcreteGetItem ({ rt8 with heap := (rt8).heap.push (.slice (.none) (.int (-2)) .none) }) (a12) (.ref (rt8).heap.size) (sl13)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt8 with heap := (rt8).heap.push (.slice (.none) (.int (-2)) .none) }) (arg0) "do_read" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [sl13])) ([]) ({ rt8 with heap := (rt8).heap.push (.slice (.none) (.int (-2)) .none) }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (Val.int 0) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt8 rt19 k_2 arg1 g3 arg0 a6 call7 a12 sl13 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hga_10 hgi_11 hp_12 hgm_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := { rt11 with heap := (rt11).heap.push (.slice (.none) (.int (-2)) .none) }
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_do_read_L748_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt11 rt14 rt15 rt19 k_2 arg1 g3 arg0 a6 call7 a12 sl13 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_11) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_generic_L681_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_generic_L681_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt35 : Rt) (rt42 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (callkw6 : Val) (g8 : Val) (a11 : Val) (callkw13 : Val) (g15 : Val) (a18 : Val) (callkw20 : Val) (g22 : Val) (a25 : Val) (callkw27 : Val) (g29 : Val) (a32 : Val) (callkw34 : Val) (g36 : Val) (a39 : Val) (callkw41 : Val) (kw5 : List String) (kw12 : List String) (kw19 : List String) (kw26 : List String) (kw33 : List String) (kw40 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_generic_help_L705_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stream" (a4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "Arguments may be:", a4])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "print" (g8)) →
    (ConcreteAttrRead2 (rt7) (arg0) "stream" (a11)) →
    (kwNames (k_1) (rt7) = .ok kw12 (rt7)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [.str "* An integer maximum number of entries to print.", a11])) (kw12) (rt7) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "print" (g15)) →
    (ConcreteAttrRead2 (rt14) (arg0) "stream" (a18)) →
    (kwNames (k_1) (rt14) = .ok kw19 (rt14)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [.str "* A decimal fractional number between 0 and 1, controlling", a18])) (kw19) (rt14) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "print" (g22)) →
    (ConcreteAttrRead2 (rt21) (arg0) "stream" (a25)) →
    (kwNames (k_1) (rt21) = .ok kw26 (rt21)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [.str "  what fraction of selected entries to print.", a25])) (kw26) (rt21) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "print" (g29)) →
    (ConcreteAttrRead2 (rt28) (arg0) "stream" (a32)) →
    (kwNames (k_1) (rt28) = .ok kw33 (rt28)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [.str "* A regular expression; only entries with function names", a32])) (kw33) (rt28) (rt35) (callkw34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "print" (g36)) →
    (ConcreteAttrRead2 (rt35) (arg0) "stream" (a39)) →
    (kwNames (k_1) (rt35) = .ok kw40 (rt35)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [.str "  that match it are printed.", a39])) (kw40) (rt35) (rt42) (callkw41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt7 rt14 rt21 rt28 rt35 rt42 k_1 g1 arg0 a4 callkw6 g8 a11 callkw13 g15 a18 callkw20 g22 a25 callkw27 g29 a32 callkw34 g36 a39 callkw41 kw5 kw12 kw19 kw26 kw33 kw40 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hp_3 hcall_0 hp_7 hlg_8 hga_9 hp_10 hcall_1 hp_14 hlg_15 hga_16 hp_17 hcall_2 hp_21 hlg_22 hga_23 hp_24 hcall_3 hp_28 hlg_29 hga_30 hp_31 hcall_4 hp_35 hlg_36 hga_37 hp_38 hcall_5 hp_42
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt30 := rt28
  let rt31 := rt30
  let rt37 := rt35
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_generic_help_L705_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt31 rt35 rt37 rt38 rt42 k_1 g1 arg0 a4 callkw6 g8 a11 callkw13 g15 a18 callkw20 g22 a25 callkw27 g29 a32 callkw34 g36 a39 callkw41 kw5 kw12 kw19 kw26 kw33 kw40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) hp_31 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) hp_38 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (callkw6 : Val) (g8 : Val) (a11 : Val) (callkw13 : Val) (kw5 : List String) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_help_read_L773_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stream" (a4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "Read in profile data from a specified file.", a4])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "print" (g8)) →
    (ConcreteAttrRead2 (rt7) (arg0) "stream" (a11)) →
    (kwNames (k_1) (rt7) = .ok kw12 (rt7)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [.str "Without argument, reload the current file.", a11])) (kw12) (rt7) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt7 rt14 k_1 g1 arg0 a4 callkw6 g8 a11 callkw13 kw5 kw12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hp_3 hcall_0 hp_7 hlg_8 hga_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_ProfileBrowser_help_read_L773_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 k_1 g1 arg0 a4 callkw6 g8 a11 callkw13 kw5 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_14 : Val) (k_15 : Val) (k_16 : Val) (k_17 : Val) (k_18 : Val) (k_19 : Val) (k_20 : Val) (k_21 : Val) (k_22 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_SampledStats___init___L529_code k_14 k_15 k_16 k_17 k_18 k_19 k_20 k_21 k_22)) →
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
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt4 k_14 k_15 k_16 k_17 k_18 k_19 k_20 k_21 k_22 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_SampledStats___init___L529_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_14 k_15 k_16 k_17 k_18 k_19 k_20 k_21 k_22 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_SortKey___new___L47_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_SortKey___new___L47_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_eval_print_amount_L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_eval_print_amount_L331_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_get_print_list_L392_code k_0 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "max_name_len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 k_0 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_get_print_list_L392_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt25 : Rt) (rt30 : Rt) (k_2 : Val) (arg0 : Val) (g8 : Val) (call10 : Val) (mp13 : Val) (mp17 : Val) (m22 : Val) (arg1 : Val) (call24 : Val) (m27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_init_L117_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "all_callees" (.none)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "files" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "fcn_list" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "total_tt" (Val.int 0)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "total_calls" (Val.int 0)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "prim_calls" (Val.int 0)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "max_name_len" (Val.int 0)) →
    (ConcreteGlobalRead (rt7) f "set" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "top_level" (call10)) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (ConcreteAttrWrite (rt14) (rt16) (arg0) "stats" (mp13)) →
    (mkDict (rt16) = .ok mp17 rt18) →
    (ConcreteAttrWrite (rt18) (rt20) (arg0) "sort_arg_dict" (mp17)) →
    (ConcreteMethodRead (rt20) (arg0) "load_stats" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [arg1])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (arg0) "get_top_level_stats" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt11 rt12 rt14 rt16 rt18 rt20 rt25 rt30 k_2 arg0 g8 call10 mp13 mp17 m22 arg1 call24 m27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hlg_9 hcall_0 hp_13 hsa_14 hp_15 hsa_17 hp_18 hsa_20 hgm_21 hcall_1 hp_25 hgm_26 hcall_2 hp_30
  let rt9 := rt7
  let rt15 := rt14
  let rt19 := rt18
  let rt21 := rt20
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_init_L117_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt11 rt12 rt14 rt15 rt16 rt18 rt19 rt20 rt21 rt25 rt26 rt30 k_2 arg0 g8 call10 mp13 mp17 m22 .null arg1 call24 m27 .null call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) hp_18 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt18 : Rt) (rt27 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (g3 : Val) (arg2 : Val) (call5 : Val) (m8 : Val) (arg1 : Val) (call10 : Val) (arg4 : Val) (res12 : Val) (arg0 : Val) (a15 : Val) (callkw17 : Val) (arg3 : Val) (g21 : Val) (a24 : Val) (callkw26 : Val) (kw16 : List String) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_call_line_L480_code k_1 k_2)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "func_std_string" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (call5) "ljust" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteBinOp2 (rt11) 0 (call10) (arg4) (res12)) →
    (ConcreteAttrRead2 (rt11) (arg0) "stream" (a15)) →
    (kwNames (k_1) (rt11) = .ok kw16 (rt11)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [res12, .str " ", a15])) (kw16) (rt11) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (arg3) false) →
    (ConcreteGlobalRead (rt18) f "print" (g21)) →
    (ConcreteAttrRead2 (rt18) (arg0) "stream" (a24)) →
    (kwNames (k_2) (rt18) = .ok kw25 (rt18)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [a24])) (kw25) (rt18) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt6 rt11 rt18 rt27 k_1 k_2 g1 g3 arg2 call5 m8 arg1 call10 arg4 res12 arg0 a15 callkw17 arg3 g21 a24 callkw26 kw16 kw25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15 hbo_16 hga_17 hp_18 hcall_2 hp_22 htr_23 hlg_24 hga_25 hp_26 hcall_3 hp_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_call_line_L480_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt22 rt23 rt27 k_1 k_2 g1 g3 arg2 call5 m8 .null arg1 call10 arg4 res12 arg0 a15 callkw17 arg3 g21 a24 callkw26 kw16 kw25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_line_L509_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stats" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_line_L509_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_stats_L416_code k_0 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "files" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 k_0 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_print_stats_L416_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_strip_dirs_L283_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stats" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_Stats_strip_dirs_L283_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_add_callers_L612_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt5) (arg0) "items" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 rt5 k_1 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgme_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_add_callers_L612_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (k_5 : Val) (arg0 : Val) (res1 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_func_std_string_L588_code k_0 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_0) (res1)) →
    (ConcreteCompare 88 (res1) (k_5) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "%s:%d(%s)") (arg0) (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (res5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt k_0 k_5 arg0 res1 res5 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hcm_2 hbo_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22az.w22az_Lib_pstats_py_func_std_string_L588_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 k_0 k_5 arg0 res1 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt22 : Rt) (rt32 : Rt) (k_2 : Val) (k_6 : Val) (k_7 : Val) (arg2 : Val) (res1 : Val) (fmt3 : Val) (res5 : Val) (fmt7 : Val) (arg3 : Val) (res9 : Val) (res13 : Val) (arg1 : Val) (m18 : Val) (arg0 : Val) (callkw21 : Val) (g23 : Val) (m26 : Val) (g28 : Val) (callkw31 : Val) (kw20 : List String) (kw30 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__py_warnings_py__deprecated_L876_code k_2 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (Val.int 0) (res1)) →
    (∀ sv, (res1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res1) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteBinOp2 (rt4) 26 (arg2) (Val.int 1) (res5)) →
    (∀ sv, (res5 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res5) (.null) (rt4) (rt8) (fmt7)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt8) 26 (arg3) (k_2) (res9)) →
    (ConcreteCompare 148 (res9) (arg2) (.bool false)) →
    (ConcreteBinOp2 (rt8) 26 (arg3) (k_2) (res13)) →
    (ConcreteCompare 88 (res13) (arg2) (.bool false)) →
    (ConcreteMethodRead (rt8) (arg1) "format" (m18)) →
    (kwNames (k_6) (rt8) = .ok kw20 (rt8)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg0, .str (String.join (([fmt3, Val.str ".", fmt7] : List Val).map fun | Val.str sv => sv | _ => ""))])) (kw20) (rt8) (rt22) (callkw21)) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "_wm" (g23)) →
    (ConcreteMethodRead (rt22) (g23) "warn" (m26)) →
    (ConcreteGlobalRead (rt22) f "DeprecationWarning" (g28)) →
    (kwNames (k_7) (rt22) = .ok kw30 (rt22)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [callkw21, g28, Val.int 3])) (kw30) (rt22) (rt32) (callkw31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 rt8 rt22 rt32 k_2 k_6 k_7 arg2 res1 fmt3 res5 fmt7 arg3 res9 res13 arg1 m18 arg0 callkw21 g23 m26 g28 callkw31 kw20 kw30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hbo_4 hp_5 hfm_6 hbo_7 hp_8 hfm_9 hp_10 hbo_11 hcm_12 hbo_13 hcm_14 hgm_15 hp_16 hcall_0 hp_20 hp_21 hlg_22 hgm_23 hlg_24 hp_25 hcall_1 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt24 := rt22
  let rt25 := rt24
  let rt29 := rt25
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__py_warnings_py__deprecated_L876_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt15 rt17 rt22 rt24 rt25 rt29 rt32 k_2 k_6 k_7 arg2 res1 fmt3 res5 fmt7 arg3 res9 res13 arg1 m18 .null arg0 callkw21 g23 m26 .null g28 callkw31 kw20 kw30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_9) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) hp_16 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt22 : Rt) (rt31 : Rt) (rt34 : Rt) (k_2 : Val) (k_5 : Val) (arg0 : Val) (arg5 : Val) (dv3 : Val) (a6 : Val) (fmt7 : Val) (dv9 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (g23 : Val) (m26 : Val) (g28 : Val) (dv30 : Val) (callkw33 : Val) (kw32 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__py_warnings_py__warn_unawaited_coroutine_L896_code k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt4) (dv3) "__qualname__" (a6)) →
    (∀ sv, (a6 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ rt8 with heap := (rt8).heap.push (.list ([.str (String.join (([Val.str "coroutine '", fmt7, Val.str "' was never awaited\n"] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt10) (dv9) "cr_origin" (a12)) →
    ((a12 : Val) = Val.none) →
    (ConcreteMethodRead (rt10) (.str "") "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref (rt8).heap.size])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (call16) "rstrip" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "\n"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "_wm" (g23)) →
    (ConcreteMethodRead (rt22) (g23) "warn" (m26)) →
    (ConcreteGlobalRead (rt22) f "RuntimeWarning" (g28)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt22) = .ok dv30 rt31) →
    ((dv30 : Val) ≠ Val.null) →
    (kwNames (k_5) (rt31) = .ok kw32 (rt31)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [call21, g28, Val.int 2, dv30])) (kw32) (rt31) (rt34) (callkw33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt1 rt2 rt4 rt8 rt10 rt17 rt22 rt31 rt34 k_2 k_5 arg0 arg5 dv3 a6 fmt7 dv9 a12 m14 call16 m19 call21 g23 m26 g28 dv30 callkw33 kw32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hga_8 hp_9 hfm_10 hp_11 hp_12 hp_13 hga_14 hp_15 hgm_16 hcall_0 hp_20 hgm_21 hcall_1 hp_25 hp_26 hlg_27 hgm_28 hlg_29 hp_30 hp_31 hp_32 hcall_2 hp_36
  let rt5 := rt4
  let rt11 := rt10
  let rt13 := rt11
  let rt18 := rt17
  let rt24 := rt22
  let rt25 := rt24
  let rt29 := rt25
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__py_warnings_py__warn_unawaited_coroutine_L896_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt10 rt11 rt13 rt17 rt18 rt22 rt24 rt25 rt29 rt31 rt34 k_2 k_5 arg0 arg5 dv3 a6 fmt7 dv9 a12 m14 .null call16 m19 .null call21 g23 m26 .null g28 dv30 callkw33 kw32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) hp_30 hp_31 hp_32 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_36

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydatetime_py_datetime__fromtimestamp_L1866_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_math" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydatetime_py_datetime__fromtimestamp_L1866_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Context___reduce___L4059_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "flags" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Context___reduce___L4059_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Context___repr___L4066_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Context___repr___L4066_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (rt22 : Rt) (rt24 : Rt) (rt32 : Rt) (k_1 : Val) (arg2 : Val) (g1 : Val) (arg1 : Val) (arg3 : Val) (callkw4 : Val) (arg0 : Val) (a7 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (g16 : Val) (m19 : Val) (call21 : Val) (call23 : Val) (res25 : Val) (g29 : Val) (call31 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal___format___L3825_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_parse_format_specifier" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, arg3])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_is_special" (a7)) →
    (ConcreteTruthy (rt5) (a7) true) →
    (ConcreteGlobalRead (rt5) f "_format_sign" (g10)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_sign" (a13)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a13, callkw4])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "str" (g16)) →
    (ConcreteMethodRead (rt15) (arg0) "copy_abs" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt24) 26 (callkw4) (.str "type") (res25)) →
    (ConcreteCompare 88 (res25) (.str "%") (.bool false)) →
    (ConcreteGlobalRead (rt24) f "_format_align" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [call14, call23, callkw4])) ([]) (rt24) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt5 rt15 rt22 rt24 rt32 k_1 arg2 g1 arg1 arg3 callkw4 arg0 a7 g10 a13 call14 g16 m19 call21 call23 res25 g29 call31 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hcall_0 hp_10 hp_11 hga_12 htr_13 hlg_14 hga_15 hcall_1 hp_19 hp_20 hlg_21 hgm_22 hcall_2 hp_26 hcall_3 hp_30 hp_31 hbo_32 hcm_33 hlg_34 hcall_4 hp_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt12 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt26 := rt24
  let rt27 := rt26
  let rt30 := rt27
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal___format___L3825_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt6 rt9 rt11 rt12 rt15 rt17 rt18 rt22 rt24 rt26 rt27 rt30 rt32 k_1 arg2 g1 arg1 arg3 callkw4 arg0 a7 g10 a13 call14 g16 m19 .null call21 call23 res25 g29 call31 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt21 : Rt) (rt26 : Rt) (rt27 : Rt) (rt33 : Rt) (rt35 : Rt) (rt36 : Rt) (rt37 : Rt) (k_20 : Val) (k_21 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (g8 : Val) (arg1 : Val) (g10 : Val) (call12 : Val) (g16 : Val) (g18 : Val) (call20 : Val) (g28 : Val) (g30 : Val) (call32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal___new___L552_code k_20 k_21)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__new__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "isinstance" (g8)) →
    (ConcreteGlobalRead (rt7) f "str" (g10)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg1, g10])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteGlobalRead (rt13) f "isinstance" (g16)) →
    (ConcreteGlobalRead (rt13) f "int" (g18)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg1, g18])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite (rt21) (rt26) (call6) "_sign" (Val.int 1)) →
    (ConcreteAttrWrite (rt26) (rt27) (call6) "_exp" (Val.int 0)) →
    (ConcreteGlobalRead (rt27) f "str" (g28)) →
    (ConcreteGlobalRead (rt27) f "abs" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [arg1])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrWrite (rt35) (rt36) (call6) "_int" (call34)) →
    (ConcreteAttrWrite (rt36) (rt37) (call6) "_is_special" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (call6) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt7 rt13 rt21 rt26 rt27 rt33 rt35 rt36 rt37 k_20 k_21 g1 m4 arg0 call6 g8 arg1 g10 call12 g16 g18 call20 g28 g30 call32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hlg_16 hlg_17 hcall_2 hp_21 htr_22 hcm_23 hsa_24 hsa_25 hlg_26 hlg_27 hcall_3 hp_31 hcall_4 hp_35 hsa_36 hsa_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt21
  let rt24 := rt23
  let rt29 := rt27
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal___new___L552_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt26 rt27 rt29 rt31 rt33 rt35 rt36 rt37 k_20 k_21 g1 m4 .null arg0 call6 g8 arg1 g10 call12 g16 g18 call20 g28 g30 call32 call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt24 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (res9 : Val) (res11 : Val) (g15 : Val) (g17 : Val) (res19 : Val) (res21 : Val) (call23 : Val) (call25 : Val) (res27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__ln_exp_bound_L3232_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_exp" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_int" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 0 (a2) (call7) (res9)) →
    (ConcreteBinOp2 (rt8) 10 (res9) (Val.int 1) (res11)) →
    (1 < f.fast.size) →
    (ConcreteCompare 188 (res11) (Val.int 1) (.bool true)) →
    (ConcreteGlobalRead (rt8) f "len" (g15)) →
    (ConcreteGlobalRead (rt8) f "str" (g17)) →
    (ConcreteBinOp2 (rt8) 5 (res11) (Val.int 23) (res19)) →
    (ConcreteBinOp2 (rt8) 2 (res19) (Val.int 10) (res21)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [res21])) ([]) (rt8) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteBinOp2 (rt26) 10 (call25) (Val.int 1) (res27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (res27) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt8 rt24 rt26 arg0 a2 g3 a6 call7 res9 res11 g15 g17 res19 res21 call23 call25 res27 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcall_0 hp_7 hbo_8 hbo_9 hp_10 hcm_11 hlg_12 hlg_13 hbo_14 hbo_15 hcall_1 hp_19 hcall_2 hp_23 hbo_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__ln_exp_bound_L3232_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 arg0 a2 g3 a6 call7 res9 res11 g15 g17 res19 res21 call23 call25 res27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (res9 : Val) (res11 : Val) (g15 : Val) (g17 : Val) (call19 : Val) (call21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__log10_exp_bound_L3307_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_exp" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_int" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 0 (a2) (call7) (res9)) →
    (ConcreteBinOp2 (rt8) 10 (res9) (Val.int 1) (res11)) →
    (1 < f.fast.size) →
    (ConcreteCompare 188 (res11) (Val.int 1) (.bool true)) →
    (ConcreteGlobalRead (rt8) f "len" (g15)) →
    (ConcreteGlobalRead (rt8) f "str" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [res11])) ([]) (rt8) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 10 (call21) (Val.int 1) (res23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (res23) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt8 rt20 rt22 arg0 a2 g3 a6 call7 res9 res11 g15 g17 call19 call21 res23 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hcall_0 hp_7 hbo_8 hbo_9 hp_10 hcm_11 hlg_12 hlg_13 hcall_1 hp_17 hcall_2 hp_21 hbo_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__log10_exp_bound_L3307_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 arg0 a2 g3 a6 call7 res9 res11 g15 g17 call19 call21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt16 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (a8 : Val) (res9 : Val) (g13 : Val) (arg1 : Val) (call15 : Val) (a18 : Val) (a20 : Val) (res21 : Val) (res27 : Val) (res29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__power_exact_L2104_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_WorkRep" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (call3) "int" (a6)) →
    (ConcreteAttrRead2 (rt4) (call3) "exp" (a8)) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 6 (a6) (Val.int 10) (res9)) →
    (ConcreteCompare 88 (res9) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "_WorkRep" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg1])) ([]) (rt4) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (call15) "int" (a18)) →
    (ConcreteAttrRead2 (rt16) (call15) "exp" (a20)) →
    (8 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt16) 6 (a18) (Val.int 10) (res21)) →
    (ConcreteCompare 88 (res21) (Val.int 0) (.bool false)) →
    (ConcreteCompare 88 (a6) (Val.int 1) (.bool true)) →
    (ConcreteBinOp2 (rt16) 18 (a8) (a18) (res27)) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt16) 6 (res27) (Val.int 10) (res29)) →
    (ConcreteCompare 88 (res29) (Val.int 0) (.bool false)) →
    (ConcreteCompare 18 (a20) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt4 rt16 k_3 g1 arg0 call3 a6 a8 res9 g13 arg1 call15 a18 a20 res21 res27 res29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hga_8 hga_9 hp_10 hp_11 hbo_12 hcm_13 hlg_14 hcall_1 hp_18 hp_19 hga_20 hga_21 hp_22 hp_23 hbo_24 hcm_25 hcm_26 hbo_27 hp_28 hbo_29 hcm_30 hcm_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt23 := rt22
  let rt25 := rt23
  let rt28 := rt25
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__power_exact_L2104_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt11 rt14 rt16 rt17 rt19 rt22 rt23 rt25 rt28 rt30 rt31 rt33 k_3 g1 arg0 call3 a6 a8 res9 g13 arg1 call15 a18 a20 res21 res27 res29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 hp_23 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_30) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__round_L2710_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_is_special" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Decimal" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt10 arg1 arg0 a4 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hga_3 htr_4 hlg_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py_Decimal__round_L2710_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 arg1 arg0 a4 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__ContextManager___init___L3941_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "copy" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "new_context" (call4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt6 arg1 m2 call4 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hsa_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__ContextManager___init___L3941_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 arg1 m2 .null call4 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt20 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (res15 : Val) (sl17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__Log10Memoize_getdigits_L5940_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "digits" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (call7) (.bool false)) →
    (ConcreteGlobalRead (rt8) f "int" (g11)) →
    (ConcreteAttrRead2 (rt8) (arg0) "digits" (a14)) →
    (ConcreteBinOp2 (rt8) 0 (arg1) (Val.int 1) (res15)) →
    (ConcreteGetItem ({ rt8 with heap := (rt8).heap.push (.slice (.none) (res15) .none) }) (a14) (.ref (rt8).heap.size) (sl17)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [sl17])) ([]) ({ rt8 with heap := (rt8).heap.push (.slice (.none) (res15) .none) }) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt8 rt20 arg1 g3 arg0 a6 call7 g11 a14 res15 sl17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hlg_10 hga_11 hbo_12 hgi_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := { rt16 with heap := (rt16).heap.push (.slice (.none) (res15) .none) }
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__Log10Memoize_getdigits_L5940_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt18 rt20 arg1 g3 arg0 a6 call7 g11 a14 res15 sl17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_5 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (g10 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py___getattr___L6508_code k_1 k_2 k_5)) →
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
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "__version__", k_5])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "SPEC_VERSION" (g10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (g10) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_5 arg0 mod3 impv5 callkw8 g10 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10 hlg_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py___getattr___L6508_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt11 k_1 k_2 k_5 arg0 mod3 impv5 callkw8 g10 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__decimal_lshift_exact_L5755_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (Val.int 0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__decimal_lshift_exact_L5755_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dexp_L6007_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 13 (arg2) (Val.int 2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dexp_L6007_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt28 : Rt) (rt34 : Rt) (arg2 : Val) (res1 : Val) (g3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (arg1 : Val) (res11 : Val) (res13 : Val) (cmp16 : Val) (res17 : Val) (g21 : Val) (neg23 : Val) (res25 : Val) (call27 : Val) (g29 : Val) (res31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dlog10_L5855_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (arg2) (Val.int 2) (res1)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (call9) (res11)) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (call9) (res13)) →
    (ConcreteCompare 172 (res13) (Val.int 1) (cmp16)) →
    (ConcreteBinOp2 (rt10) 10 (res11) (cmp16) (res17)) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (res1) (Val.int 0) (.bool false)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_div_nearest" (g21)) →
    (ConcreteNeg (res1) (neg23)) →
    (ConcreteBinOp2 (rt10) 8 (Val.int 10) (neg23) (res25)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [res17, res25])) ([]) (rt10) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "_div_nearest" (g29)) →
    (ConcreteBinOp2 (rt28) 0 (call27) (Val.int 0) (res31)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [res31, Val.int 100])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt8 rt10 rt28 rt34 arg2 res1 g3 g5 arg0 call7 call9 arg1 res11 res13 cmp16 res17 g21 neg23 res25 call27 g29 res31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 hcall_1 hp_14 hp_15 hbo_16 hbo_17 hcm_18 hbo_19 hp_20 hcm_21 hp_22 hlg_23 hng_24 hbo_25 hcall_2 hp_29 hp_30 hlg_31 hbo_32 hcall_3 hp_36
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dlog10_L5855_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt22 rt24 rt26 rt28 rt30 rt32 rt34 arg2 res1 g3 g5 arg0 call7 call9 arg1 res11 res13 cmp16 res17 g21 neg23 res25 call27 g29 res31 call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt28 : Rt) (arg2 : Val) (res1 : Val) (g3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (arg1 : Val) (res11 : Val) (res13 : Val) (cmp16 : Val) (res17 : Val) (g23 : Val) (res25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dlog_L5889_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (arg2) (Val.int 2) (res1)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (call9) (res11)) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (call9) (res13)) →
    (ConcreteCompare 172 (res13) (Val.int 1) (cmp16)) →
    (ConcreteBinOp2 (rt10) 10 (res11) (cmp16) (res17)) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (res1) (Val.int 0) (.bool false)) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt10) (res17) false) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_div_nearest" (g23)) →
    (ConcreteBinOp2 (rt10) 0 (Val.int 0) (Val.int 0) (res25)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [res25, Val.int 100])) ([]) (rt10) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt8 rt10 rt28 arg2 res1 g3 g5 arg0 call7 call9 arg1 res11 res13 cmp16 res17 g23 res25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 hcall_1 hp_14 hp_15 hbo_16 hbo_17 hcm_18 hbo_19 hp_20 hcm_21 hp_22 htr_23 hp_24 hlg_25 hbo_26 hcall_2 hp_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dlog_L5889_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt22 rt24 rt26 rt28 arg2 res1 g3 g5 arg0 call7 call9 arg1 res11 res13 cmp16 res17 g23 res25 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dpower_L6043_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__dpower_L6043_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (arg2 : Val) (res1 : Val) (res3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (res9 : Val) (g11 : Val) (arg1 : Val) (call13 : Val) (res15 : Val) (res17 : Val) (res19 : Val) (res23 : Val) (res25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__format_align_L6344_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (.str "minimumwidth") (res1)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (.str "fill") (res3)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 10 (res1) (call7) (res9)) →
    (ConcreteGlobalRead (rt8) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteBinOp2 (rt14) 10 (res9) (call13) (res15)) →
    (ConcreteBinOp2 (rt14) 5 (res3) (res15) (res17)) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt14) 26 (arg2) (.str "align") (res19)) →
    (6 < f.fast.size) →
    (ConcreteCompare 88 (res19) (.str "<") (.bool true)) →
    (ConcreteBinOp2 (rt14) 0 (arg0) (arg1) (res23)) →
    (ConcreteBinOp2 (rt14) 0 (res23) (res17) (res25)) →
    (7 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (res25) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt8 rt14 arg2 res1 res3 g5 arg0 call7 res9 g11 arg1 call13 res15 res17 res19 res23 res25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hbo_5 hp_6 hlg_7 hcall_0 hp_11 hbo_12 hlg_13 hcall_1 hp_17 hbo_18 hbo_19 hp_20 hbo_21 hp_22 hcm_23 hbo_24 hbo_25 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt24 := rt21
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__format_align_L6344_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt26 arg2 res1 res3 g5 arg0 call7 res9 g11 arg1 call13 res15 res17 res19 res23 res25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) hp_22 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt9 : Rt) (rt13 : Rt) (rt37 : Rt) (rt41 : Rt) (rt45 : Rt) (k_2 : Val) (arg2 : Val) (g2 : Val) (arg0 : Val) (arg4 : Val) (call4 : Val) (res6 : Val) (dv8 : Val) (dv12 : Val) (res16 : Val) (arg3 : Val) (res22 : Val) (res26 : Val) (res30 : Val) (g34 : Val) (arg1 : Val) (call36 : Val) (g38 : Val) (dv40 : Val) (res42 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__format_number_L6441_code k_2)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "_format_sign" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg0, arg4])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt5) 26 (arg4) (.str "frac_separators") (res6)) →
    (6 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt9) (dv8) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt13) (dv12) false) →
    (ConcreteBinOp2 (rt13) 26 (arg4) (.str "alt") (res16)) →
    (ConcreteTruthy (rt13) (res16) false) →
    (ConcreteCompare 119 (arg3) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 (rt13) 26 (arg4) (.str "type") (res22)) →
    (ConcreteContains (rt13) (.str "eE") (res22) false) →
    (ConcreteBinOp2 (rt13) 26 (arg4) (.str "type") (res26)) →
    (ConcreteCompare 88 (res26) (.str "%") (.bool false)) →
    (ConcreteBinOp2 (rt13) 26 (arg4) (.str "zeropad") (res30)) →
    (ConcreteTruthy (rt13) (res30) false) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_insert_thousands_sep" (g34)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [arg1, arg4, Val.int 0])) ([]) (rt13) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt37) f "_format_align" (g38)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt37) = .ok dv40 rt41) →
    ((dv40 : Val) ≠ Val.null) →
    (ConcreteBinOp2 (rt41) 0 (call36) (dv40) (res42)) →
    (ConcreteExtCall2 ext (g38) ((withSelf (.null) [call4, res42, arg4])) ([]) (rt41) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 57) f none rt = .ok (call44) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt1 rt5 rt9 rt13 rt37 rt41 rt45 k_2 arg2 g2 arg0 arg4 call4 res6 dv8 dv12 res16 arg3 res22 res26 res30 g34 arg1 call36 g38 dv40 res42 call44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hcall_0 hp_11 hp_12 hbo_13 hp_14 hp_15 hp_16 htr_17 hp_18 hp_19 htr_20 hbo_21 htr_22 hcm_23 hbo_24 hct_25 hbo_26 hcm_27 hbo_28 htr_29 hp_30 hlg_31 hcall_1 hp_35 hp_36 hlg_37 hp_38 hp_39 hbo_40 hcall_2 hp_44
  let rt3 := rt1
  let rt7 := rt5
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt20 := rt19
  let rt23 := rt20
  let rt25 := rt23
  let rt27 := rt25
  let rt28 := rt27
  let rt31 := rt28
  let rt33 := rt31
  let rt35 := rt33
  let rt39 := rt37
  let rt43 := rt41
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__format_number_L6441_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt23 rt25 rt27 rt28 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt45 k_2 arg2 g2 arg0 arg4 call4 res6 dv8 dv12 res16 arg3 res22 res26 res30 g34 arg1 call36 g38 dv40 res42 call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_35 hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) hp_38 hp_39 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_44

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__iexp_L5970_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_nbits" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__iexp_L5970_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__ilog_L5807_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 10 (arg0) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 arg0 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hboe_2
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__ilog_L5807_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_2)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__insert_thousands_sep_L6394_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (.str "thousands_sep") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22b.w22b_Lib__pydecimal_py__insert_thousands_sep_L6394_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard169_bridge_count : Nat := 75
def shard169_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard169_bridge_thm : shard169_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-169"
    pyFile := "Lib/profiling/sampling/live_collector/widgets.py"
    pyFns := ["libBridgesExt_shard_169"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (41 ok, 34 err; 40 pure, 35 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt169.lean"
    status := .proven
    prop := ``shard169_bridge_spec
    thm := some ``shard169_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt169
