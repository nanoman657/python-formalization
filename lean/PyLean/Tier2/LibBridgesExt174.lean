import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bi
import PyLean.Bytecode.Wave22bj
import PyLean.Bytecode.Wave22bk

/-!
PyLean.Tier2.LibBridgesExt174 — Auto-generated ConcreteBridgeExt2 Shards (Shard 174, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt174

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_5 : Val) (k_7 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_zstopen_L2140_code k_3 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_7) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_3 k_5 k_7 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_zstopen_L2140_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_5 k_7 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__block_L1736_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__block_L1736_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__create_pax_generic_header_L1292_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__create_pax_generic_header_L1292_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__create_payload_L1265_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "divmod" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__create_payload_L1265_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt21 : Rt) (rt31 : Rt) (rt35 : Rt) (rt39 : Rt) (rt45 : Rt) (rt46 : Rt) (rt52 : Rt) (rt53 : Rt) (rt59 : Rt) (rt60 : Rt) (rt66 : Rt) (rt67 : Rt) (rt73 : Rt) (rt74 : Rt) (rt80 : Rt) (rt81 : Rt) (rt82 : Rt) (rt85 : Rt) (rt91 : Rt) (rt92 : Rt) (rt98 : Rt) (rt99 : Rt) (rt105 : Rt) (rt106 : Rt) (rt112 : Rt) (rt113 : Rt) (rt119 : Rt) (rt120 : Rt) (rt126 : Rt) (rt139 : Rt) (k_4 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_12 : Val) (k_13 : Val) (k_14 : Val) (k_15 : Val) (k_16 : Val) (k_17 : Val) (k_18 : Val) (k_22 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (m16 : Val) (g18 : Val) (call20 : Val) (g22 : Val) (g26 : Val) (res28 : Val) (call30 : Val) (g32 : Val) (call34 : Val) (arg0 : Val) (call38 : Val) (g40 : Val) (res42 : Val) (arg2 : Val) (arg3 : Val) (call44 : Val) (g47 : Val) (res49 : Val) (call51 : Val) (g54 : Val) (res56 : Val) (call58 : Val) (g61 : Val) (res63 : Val) (call65 : Val) (g68 : Val) (res70 : Val) (call72 : Val) (g75 : Val) (res77 : Val) (call79 : Val) (res83 : Val) (g86 : Val) (res88 : Val) (call90 : Val) (g93 : Val) (res95 : Val) (call97 : Val) (g100 : Val) (res102 : Val) (call104 : Val) (g107 : Val) (res109 : Val) (call111 : Val) (g114 : Val) (res116 : Val) (call118 : Val) (g121 : Val) (res123 : Val) (call125 : Val) (arg4 : Val) (a130 : Val) (g131 : Val) (m136 : Val) (call138 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__frombuf_L1352_code k_4 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15 k_16 k_17 k_18 k_22)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "BLOCKSIZE" (g11)) →
    (ConcreteCompare 119 (call9) (g11) (.bool false)) →
    (ConcreteMethodRead (rt10) (arg1) "count" (m16)) →
    (ConcreteGlobalRead (rt10) f "NUL" (g18)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [g18])) ([]) (rt10) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "BLOCKSIZE" (g22)) →
    (ConcreteCompare 88 (call20) (g22) (.bool false)) →
    (ConcreteGlobalRead (rt21) f "nti" (g26)) →
    (ConcreteBinOp2 (rt21) 26 (arg1) (k_4) (res28)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [res28])) ([]) (rt21) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt31) f "calc_chksums" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [arg1])) ([]) (rt31) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteContains (rt35) (call34) (call30) true) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt39) f "nts" (g40)) →
    (ConcreteBinOp2 (rt39) 26 (arg1) (k_6) (res42)) →
    (ConcreteExtCall2 ext (g40) ((withSelf (.null) [res42, arg2, arg3])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteAttrWrite (rt45) (rt46) (call38) "name" (call44)) →
    (ConcreteGlobalRead (rt46) f "nti" (g47)) →
    (ConcreteBinOp2 (rt46) 26 (arg1) (k_7) (res49)) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [res49])) ([]) (rt46) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteAttrWrite (rt52) (rt53) (call38) "mode" (call51)) →
    (ConcreteGlobalRead (rt53) f "nti" (g54)) →
    (ConcreteBinOp2 (rt53) 26 (arg1) (k_8) (res56)) →
    (ConcreteExtCall2 ext (g54) ((withSelf (.null) [res56])) ([]) (rt53) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    (ConcreteAttrWrite (rt59) (rt60) (call38) "uid" (call58)) →
    (ConcreteGlobalRead (rt60) f "nti" (g61)) →
    (ConcreteBinOp2 (rt60) 26 (arg1) (k_9) (res63)) →
    (ConcreteExtCall2 ext (g61) ((withSelf (.null) [res63])) ([]) (rt60) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    (ConcreteAttrWrite (rt66) (rt67) (call38) "gid" (call65)) →
    (ConcreteGlobalRead (rt67) f "nti" (g68)) →
    (ConcreteBinOp2 (rt67) 26 (arg1) (k_10) (res70)) →
    (ConcreteExtCall2 ext (g68) ((withSelf (.null) [res70])) ([]) (rt67) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteAttrWrite (rt73) (rt74) (call38) "size" (call72)) →
    (ConcreteGlobalRead (rt74) f "nti" (g75)) →
    (ConcreteBinOp2 (rt74) 26 (arg1) (k_11) (res77)) →
    (ConcreteExtCall2 ext (g75) ((withSelf (.null) [res77])) ([]) (rt74) (rt80) (call79)) →
    (rt80.pendingExc = .null) →
    (ConcreteAttrWrite (rt80) (rt81) (call38) "mtime" (call79)) →
    (ConcreteAttrWrite (rt81) (rt82) (call38) "chksum" (call30)) →
    (ConcreteBinOp2 (rt82) 26 (arg1) (k_12) (res83)) →
    (ConcreteAttrWrite (rt82) (rt85) (call38) "type" (res83)) →
    (ConcreteGlobalRead (rt85) f "nts" (g86)) →
    (ConcreteBinOp2 (rt85) 26 (arg1) (k_13) (res88)) →
    (ConcreteExtCall2 ext (g86) ((withSelf (.null) [res88, arg2, arg3])) ([]) (rt85) (rt91) (call90)) →
    (rt91.pendingExc = .null) →
    (ConcreteAttrWrite (rt91) (rt92) (call38) "linkname" (call90)) →
    (ConcreteGlobalRead (rt92) f "nts" (g93)) →
    (ConcreteBinOp2 (rt92) 26 (arg1) (k_14) (res95)) →
    (ConcreteExtCall2 ext (g93) ((withSelf (.null) [res95, arg2, arg3])) ([]) (rt92) (rt98) (call97)) →
    (rt98.pendingExc = .null) →
    (ConcreteAttrWrite (rt98) (rt99) (call38) "uname" (call97)) →
    (ConcreteGlobalRead (rt99) f "nts" (g100)) →
    (ConcreteBinOp2 (rt99) 26 (arg1) (k_15) (res102)) →
    (ConcreteExtCall2 ext (g100) ((withSelf (.null) [res102, arg2, arg3])) ([]) (rt99) (rt105) (call104)) →
    (rt105.pendingExc = .null) →
    (ConcreteAttrWrite (rt105) (rt106) (call38) "gname" (call104)) →
    (ConcreteGlobalRead (rt106) f "nti" (g107)) →
    (ConcreteBinOp2 (rt106) 26 (arg1) (k_16) (res109)) →
    (ConcreteExtCall2 ext (g107) ((withSelf (.null) [res109])) ([]) (rt106) (rt112) (call111)) →
    (rt112.pendingExc = .null) →
    (ConcreteAttrWrite (rt112) (rt113) (call38) "devmajor" (call111)) →
    (ConcreteGlobalRead (rt113) f "nti" (g114)) →
    (ConcreteBinOp2 (rt113) 26 (arg1) (k_17) (res116)) →
    (ConcreteExtCall2 ext (g114) ((withSelf (.null) [res116])) ([]) (rt113) (rt119) (call118)) →
    (rt119.pendingExc = .null) →
    (ConcreteAttrWrite (rt119) (rt120) (call38) "devminor" (call118)) →
    (ConcreteGlobalRead (rt120) f "nts" (g121)) →
    (ConcreteBinOp2 (rt120) 26 (arg1) (k_18) (res123)) →
    (ConcreteExtCall2 ext (g121) ((withSelf (.null) [res123, arg2, arg3])) ([]) (rt120) (rt126) (call125)) →
    (rt126.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt126) (arg4) false) →
    (ConcreteAttrRead2 (rt126) (call38) "type" (a130)) →
    (ConcreteGlobalRead (rt126) f "GNUTYPE_SPARSE" (g131)) →
    (ConcreteCompare 88 (a130) (g131) (.bool false)) →
    (ConcreteMethodRead (rt126) (call38) "isdir" (m136)) →
    (ConcreteExtCall2 ext (m136) ((withSelf (.null) [])) ([]) (rt126) (rt139) (call138)) →
    (rt139.pendingExc = .null) →
    (ConcreteTruthy (rt139) (call138) false) →
    (ConcreteTruthy (rt139) (call125) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 150) f none rt = .ok (call38) { rt139 with pyRecursionRemaining := (rt139).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt10 rt21 rt31 rt35 rt39 rt45 rt46 rt52 rt53 rt59 rt60 rt66 rt67 rt73 rt74 rt80 rt81 rt82 rt85 rt91 rt92 rt98 rt99 rt105 rt106 rt112 rt113 rt119 rt120 rt126 rt139 k_4 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15 k_16 k_17 k_18 k_22 g1 arg1 call3 g7 call9 g11 m16 g18 call20 g22 g26 res28 call30 g32 call34 arg0 call38 g40 res42 arg2 arg3 call44 g47 res49 call51 g54 res56 call58 g61 res63 call65 g68 res70 call72 g75 res77 call79 res83 g86 res88 call90 g93 res95 call97 g100 res102 call104 g107 res109 call111 g114 res116 call118 g121 res123 call125 arg4 a130 g131 m136 call138 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hcm_10 hlg_11 hcall_1 hp_15 hlg_16 hcm_17 hgm_18 hlg_19 hcall_2 hp_23 hlg_24 hcm_25 hlg_26 hbo_27 hcall_3 hp_31 hp_32 hlg_33 hcall_4 hp_37 hct_38 hcall_5 hp_42 hp_43 hlg_44 hbo_45 hcall_6 hp_49 hsa_50 hlg_51 hbo_52 hcall_7 hp_56 hsa_57 hlg_58 hbo_59 hcall_8 hp_63 hsa_64 hlg_65 hbo_66 hcall_9 hp_70 hsa_71 hlg_72 hbo_73 hcall_10 hp_77 hsa_78 hlg_79 hbo_80 hcall_11 hp_84 hsa_85 hsa_86 hbo_87 hsa_88 hlg_89 hbo_90 hcall_12 hp_94 hsa_95 hlg_96 hbo_97 hcall_13 hp_101 hsa_102 hlg_103 hbo_104 hcall_14 hp_108 hsa_109 hlg_110 hbo_111 hcall_15 hp_115 hsa_116 hlg_117 hbo_118 hcall_16 hp_122 hsa_123 hlg_124 hbo_125 hcall_17 hp_129 hp_130 htr_131 hga_132 hlg_133 hcm_134 hgm_135 hcall_18 hp_139 htr_140 htr_141
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt19 := rt15
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  let rt29 := rt27
  let rt33 := rt31
  let rt37 := rt35
  let rt41 := rt39
  let rt43 := rt41
  let rt48 := rt46
  let rt50 := rt48
  let rt55 := rt53
  let rt57 := rt55
  let rt62 := rt60
  let rt64 := rt62
  let rt69 := rt67
  let rt71 := rt69
  let rt76 := rt74
  let rt78 := rt76
  let rt84 := rt82
  let rt87 := rt85
  let rt89 := rt87
  let rt94 := rt92
  let rt96 := rt94
  let rt101 := rt99
  let rt103 := rt101
  let rt108 := rt106
  let rt110 := rt108
  let rt115 := rt113
  let rt117 := rt115
  let rt122 := rt120
  let rt124 := rt122
  let rt128 := rt126
  let rt129 := rt128
  let rt132 := rt129
  let rt133 := rt132
  let rt135 := rt133
  let rt141 := rt139
  let rt143 := rt141
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__frombuf_L1352_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt45 rt46 rt48 rt50 rt52 rt53 rt55 rt57 rt59 rt60 rt62 rt64 rt66 rt67 rt69 rt71 rt73 rt74 rt76 rt78 rt80 rt81 rt82 rt84 rt85 rt87 rt89 rt91 rt92 rt94 rt96 rt98 rt99 rt101 rt103 rt105 rt106 rt108 rt110 rt112 rt113 rt115 rt117 rt119 rt120 rt122 rt124 rt126 rt128 rt129 rt132 rt133 rt135 rt139 rt141 rt143 k_4 k_6 k_7 k_8 k_9 k_10 k_11 k_12 k_13 k_14 k_15 k_16 k_17 k_18 k_22 g1 arg1 call3 g7 call9 g11 m16 .null g18 call20 g22 g26 res28 call30 g32 call34 arg0 call38 g40 res42 arg2 arg3 call44 g47 res49 call51 g54 res56 call58 g61 res63 call65 g68 res70 call72 g75 res77 call79 res83 g86 res88 call90 g93 res95 call97 g100 res102 call104 g107 res109 call111 g114 res116 call118 g121 res123 call125 arg4 a130 g131 m136 .null call138
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50) (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_52) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_57) (concrete_loadGlobal_of_read _ _ _ _ hlg_58) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_59) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_63 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_64) (concrete_loadGlobal_of_read _ _ _ _ hlg_65) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_66) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_70 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_71) (concrete_loadGlobal_of_read _ _ _ _ hlg_72) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_73) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_77 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_78) (concrete_loadGlobal_of_read _ _ _ _ hlg_79) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_80) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_84 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_85) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_86) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_87) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_88) (concrete_loadGlobal_of_read _ _ _ _ hlg_89) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_90) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_94 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_95) (concrete_loadGlobal_of_read _ _ _ _ hlg_96) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_97) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_101 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_102) (concrete_loadGlobal_of_read _ _ _ _ hlg_103) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_104) (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_108 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_109) (concrete_loadGlobal_of_read _ _ _ _ hlg_110) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_111) (concreteExtCall2_methodParts hcall_15 _) (concreteExtCall2_isFunction hcall_15 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_15) hp_115 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_116) (concrete_loadGlobal_of_read _ _ _ _ hlg_117) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_118) (concreteExtCall2_methodParts hcall_16 _) (concreteExtCall2_isFunction hcall_16 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_16) hp_122 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_123) (concrete_loadGlobal_of_read _ _ _ _ hlg_124) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_125) (concreteExtCall2_methodParts hcall_17 _) (concreteExtCall2_isFunction hcall_17 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_17) hp_129 hp_130 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_131) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_132) (concrete_loadGlobal_of_read _ _ _ _ hlg_133) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_134) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_135) (concreteExtCall2_methodParts hcall_18 _) (concreteExtCall2_isFunction hcall_18 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_18) hp_139 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_140) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_141)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (rt19 : Rt) (rt22 : Rt) (rt39 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (a4 : Val) (arg0 : Val) (m6 : Val) (a9 : Val) (call10 : Val) (call12 : Val) (m15 : Val) (callkw18 : Val) (a21 : Val) (a24 : Val) (g25 : Val) (a30 : Val) (g31 : Val) (m36 : Val) (call38 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnulong_L1482_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_safe_read" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "fileobj" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_block" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "size" (a9)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (arg0) "_fromtarfile" (m15)) →
    (kwNames (k_1) (rt13) = .ok kw17 (rt13)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg1, .bool false])) (kw17) (rt13) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt19) (arg0) "offset" (a21)) →
    (ConcreteAttrWrite (rt19) (rt22) (callkw18) "offset" (a21)) →
    (ConcreteAttrRead2 (rt22) (arg0) "type" (a24)) →
    (ConcreteGlobalRead (rt22) f "GNUTYPE_LONGNAME" (g25)) →
    (ConcreteCompare 88 (a24) (g25) (.bool false)) →
    (ConcreteAttrRead2 (rt22) (arg0) "type" (a30)) →
    (ConcreteGlobalRead (rt22) f "GNUTYPE_LONGLINK" (g31)) →
    (ConcreteCompare 88 (a30) (g31) (.bool false)) →
    (ConcreteMethodRead (rt22) (callkw18) "isdir" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [])) ([]) (rt22) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteTruthy (rt39) (call38) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (callkw18) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt11 rt13 rt19 rt22 rt39 k_1 g1 arg1 a4 arg0 m6 a9 call10 call12 m15 callkw18 a21 a24 g25 a30 g31 m36 call38 kw17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hgm_15 hp_16 hcall_2 hp_20 hp_21 hga_22 hsa_23 hga_24 hlg_25 hcm_26 hga_27 hlg_28 hcm_29 hgm_30 hcall_3 hp_34 htr_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt14 := rt13
  let rt20 := rt19
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt29 := rt27
  let rt32 := rt29
  let rt33 := rt32
  let rt35 := rt33
  let rt41 := rt39
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnulong_L1482_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt13 rt14 rt19 rt20 rt22 rt23 rt26 rt27 rt29 rt32 rt33 rt35 rt39 rt41 k_1 g1 arg1 a4 arg0 m6 .null a9 call10 call12 m15 .null callkw18 a21 a24 g25 a30 g31 m36 .null call38 kw17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnusparse_01_L1683_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg2) (.str "GNU.sparse.map") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 k_3 k_4 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnusparse_01_L1683_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnusparse_10_L1689_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg3) "fileobj" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_2 k_3 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgae_3
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_gnusparse_10_L1689_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_3)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_sparse_L1509_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sparse_structs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarInfo__proc_sparse_L1509_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py___getattr___L3249_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "version") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "version", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.9.0") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py___getattr___L3249_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (arg0 : Val) (call9 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__RandomNameSequence_rng_L145_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "getpid" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "getattr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, .str "_rng_pid", .none])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 119 (call5) (call9) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_rng" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (a14) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt6 rt10 g1 a4 call5 g7 arg0 call9 a14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hga_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__RandomNameSequence_rng_L145_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt13 g1 a4 call5 g7 arg0 call9 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt9 : Rt) (rt13 : Rt) (rt21 : Rt) (k_2 : Val) (arg5 : Val) (arg0 : Val) (a3 : Val) (res4 : Val) (g6 : Val) (arg1 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (g16 : Val) (g18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__TemporaryFileWrapper___getattr___L564_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) } = rt1) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt1) (arg0) "__dict__" (a3)) →
    (ConcreteBinOp2 (rt1) 26 (a3) (.str "file") (res4)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "getattr" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [res4, arg1])) ([]) (rt1) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "hasattr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8, .str "__call__"])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteGlobalRead (rt13) f "isinstance" (g16)) →
    (ConcreteGlobalRead (rt13) f "int" (g18)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [call8, g18])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call8) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt1 rt9 rt13 rt21 k_2 arg5 arg0 a3 res4 g6 arg1 call8 g10 call12 g16 g18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hbo_6 hp_7 hlg_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 htr_19 hlg_20 hlg_21 hcall_2 hp_25 htr_26
  let rt2 := rt1
  let rt5 := rt2
  let rt7 := rt5
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__TemporaryFileWrapper___getattr___L564_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 k_2 arg5 arg0 a3 res4 g6 arg1 call8 g10 call12 g16 g18 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__get_default_tempdir_L185_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_RandomNameSequence" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__get_default_tempdir_L185_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__mkstemp_inner_L243_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py__mkstemp_inner_L243_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mkdtemp_L411_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_sanitize_params" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mkdtemp_L411_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mkstemp_L372_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_sanitize_params" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mkstemp_L372_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mktemp_L455_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "gettempdir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tempfile_py_mktemp_L455_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_3 : Val) (k_4 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg13 : Val) (arg14 : Val) (arg15 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_NamedTemporaryFile_L612_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[13]? = some arg13) →
    (f.fast[14]? = some arg14) →
    (f.fast[15]? = some arg15) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg13)) } = rt4) →
    (13 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg14)) } = rt5) →
    (14 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg15)) } = rt6) →
    (15 < f.fast.size) →
    (ConcreteGlobalMiss (rt6) (rt8) f "_sanitize_params" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 8 } (ev7) (rt8))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_3 k_4 arg4 arg5 arg6 arg13 arg14 arg15 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hlge_18
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_NamedTemporaryFile_L612_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_3 k_4 arg4 arg5 arg6 arg13 arg14 arg15 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_18)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile___init___L767_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (.str "b") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 k_1 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile___init___L767_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile___iter___L822_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__iter__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile___iter___L822_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile_writelines_L925_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_max_size" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "writelines" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_SpooledTemporaryFile_writelines_L925_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 arg0 a2 a6 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt17 : Rt) (rt20 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (dv6 : Val) (fn8 : Val) (g12 : Val) (a15 : Val) (dv16 : Val) (arg4 : Val) (callkw19 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_TemporaryDirectory__rmtree_L970_code k_1 k_2 k_3)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg2)) } = rt3) →
    (2 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg3)) } = rt4) →
    (3 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg5)) } = rt5) →
    (5 < f.fast.size) →
    (cellGet (Val.ref (rt4).heap.size) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    ((dv6 : Val) ≠ Val.none) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt4).heap.size, Val.ref (rt2).heap.size, Val.ref (rt1).heap.size, Val.ref (rt3).heap.size] : List Val).toArray) }) = .ok fn8 rt9) →
    ((setFuncAttrBody 8 (.ref (rt7).heap.size) (fn8) : RM Unit) (rt9) = .ok () rt10) →
    ((setFuncAttrBody 1 (k_3) (fn8) : RM Unit) (rt10) = .ok () rt11) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_shutil" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "rmtree" (a15)) →
    (cellGet (Val.ref (rt1).heap.size) (rt11) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (kwNames (k_2) (rt17) = .ok kw18 (rt17)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [dv16, fn8, arg4, .bool true])) (kw18) (rt17) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt10 rt11 rt17 rt20 k_1 k_2 k_3 arg0 arg1 arg2 arg3 arg5 dv6 fn8 g12 a15 dv16 arg4 callkw19 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hlg_23 hga_24 hp_25 hp_26 hp_27 hcall_0 hp_31
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tempfile_py_TemporaryDirectory__rmtree_L970_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt10 rt11 rt13 rt14 rt17 rt20 k_1 k_2 k_3 arg0 arg1 arg2 arg3 arg5 dv6 fn8 g12 a15 dv16 arg4 callkw19 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 hp_26 hp_27 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_31

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__fix_sentence_endings_L179_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sentence_end_re" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "search" (a4)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 10 (call7) (Val.int 1) (res9)) →
    (ConcreteCompare 18 (Val.int 0) (res9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt8 arg0 a2 a4 g5 arg1 call7 res9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hga_4 hp_5 hlg_6 hcall_0 hp_10 hbo_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__fix_sentence_endings_L179_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt11 arg0 a2 a4 g5 arg1 call7 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__split_L157_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "break_on_hyphens" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__split_L157_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__split_chunks_L341_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_munge_whitespace" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_split" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 arg1 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper__split_chunks_L341_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 arg0 m2 .null arg1 call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper_wrap_L347_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_split_chunks" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "fix_sentence_endings" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteMethodRead (rt5) (arg0) "_wrap_chunks" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call4])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt5 rt14 arg0 m2 arg1 call4 a7 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 htr_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_TextWrapper_wrap_L347_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt14 arg0 m2 .null arg1 call4 a7 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_dedent_L416_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "split" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "TypeError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 rt7 rt9 k_3 arg0 ev1 g3 g5 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hlg_3 hp_4 hp_5
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_textwrap_py_dedent_L416_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 rt9 k_3 arg0 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (call9 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier___init___L689_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 18 (arg1) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Condition" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Lock" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_cond" (call9)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_action" (arg2)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_timeout" (arg3)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_parties" (arg1)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_state" (Val.int 0)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_count" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt8 rt10 rt11 rt12 rt13 rt14 rt15 rt16 arg1 g3 g5 call7 call9 arg0 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hlg_5 hlg_6 hcall_0 hp_10 hcall_1 hp_14 hsa_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier___init___L689_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt12 rt13 rt14 rt15 rt16 arg1 g3 g5 call7 call9 arg0 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__enter_L744_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_1) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a6)) →
    (ConcreteCompare 18 (a6) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a10)) →
    (ConcreteCompare 88 (a10) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt k_1 arg0 a2 a6 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hct_2 hga_3 hcm_4 hga_5 hcm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__enter_L744_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 rt11 k_1 arg0 a2 a6 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__exit_L780_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__exit_L780_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (a7 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__release_L755_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_action" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_state" (Val.int 1)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_cond" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "notify_all" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt5 rt12 arg0 a2 a7 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__release_L755_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt6 rt8 rt12 arg0 a2 a7 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt10 : Rt) (rt11 : Rt) (rt13 : Rt) (rt17 : Rt) (rt23 : Rt) (k_0 : Val) (arg0 : Val) (dv2 : Val) (a5 : Val) (m7 : Val) (fn9 : Val) (arg1 : Val) (call12 : Val) (dv16 : Val) (a19 : Val) (dv22 : Val) (a25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__wait_L769_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt3) (dv2) "_cond" (a5)) →
    (ConcreteMethodRead (rt3) (a5) "wait_for" (m7)) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt3 with heap := (rt3).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt3).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [fn9, arg1])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt13) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "_state" (a19)) →
    (ConcreteCompare 18 (a19) (Val.int 0) (.bool false)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt17) = .ok dv22 rt23) →
    ((dv22 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt23) (dv22) "_state" (a25)) →
    (ConcreteCompare 88 (a25) (Val.int 1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt1 rt3 rt10 rt11 rt13 rt17 rt23 k_0 arg0 dv2 a5 m7 fn9 arg1 call12 dv16 a19 dv22 a25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hga_6 hgm_7 hp_8 hp_9 hcall_0 hp_13 htr_14 hp_15 hp_16 hga_17 hcm_18 hp_19 hp_20 hga_21 hcm_22
  let rt4 := rt3
  let rt6 := rt4
  let rt15 := rt13
  let rt18 := rt17
  let rt20 := rt18
  let rt24 := rt23
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier__wait_L769_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt10 rt11 rt13 rt15 rt17 rt18 rt20 rt23 rt24 rt26 k_0 arg0 dv2 a5 m7 .null fn9 arg1 call12 dv16 a19 dv22 a25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_n_waiting_L829_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (Val.int 0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_n_waiting_L829_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt22 : Rt) (rt24 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_reset_L787_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cond" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_count" (a12)) →
    (ConcreteCompare 148 (a12) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "_state" (Val.int 0)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_cond" (a17)) →
    (ConcreteMethodRead (rt15) (a17) "notify_all" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt5 rt8 rt10 rt15 rt22 rt24 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 a17 m19 call21 call23 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 hcm_9 hsa_10 hga_11 hgm_12 hcall_1 hp_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_reset_L787_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt13 rt15 rt16 rt18 rt22 rt24 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 a17 m19 .null call21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt22 : Rt) (rt33 : Rt) (rt38 : Rt) (rt43 : Rt) (rt45 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (a17 : Val) (a19 : Val) (res20 : Val) (res23 : Val) (a26 : Val) (m30 : Val) (call32 : Val) (a35 : Val) (res36 : Val) (m40 : Val) (call42 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_wait_L714_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cond" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_enter" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "_count" (a17)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt15) (arg0) "_count" (a19)) →
    (ConcreteBinOp2 (rt15) 13 (a19) (Val.int 1) (res20)) →
    (ConcreteAttrWrite (rt15) (rt22) (arg0) "_count" (res20)) →
    (ConcreteBinOp2 (rt22) 0 (a17) (Val.int 1) (res23)) →
    (ConcreteAttrRead2 (rt22) (arg0) "_parties" (a26)) →
    (ConcreteCompare 88 (res23) (a26) (.bool true)) →
    (ConcreteMethodRead (rt22) (arg0) "_release" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt22) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrRead2 (rt33) (arg0) "_count" (a35)) →
    (ConcreteBinOp2 (rt33) 23 (a35) (Val.int 1) (res36)) →
    (ConcreteAttrWrite (rt33) (rt38) (arg0) "_count" (res36)) →
    (ConcreteMethodRead (rt38) (arg0) "_exit" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [])) ([]) (rt38) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (a17) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt5 rt8 rt10 rt15 rt22 rt33 rt38 rt43 rt45 arg1 arg0 a2 sm3 sself4 sm6 sself7 call9 m12 call14 a17 a19 res20 res23 a26 m30 call32 a35 res36 m40 call42 call44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hls_4 hls_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hga_15 hp_16 hga_17 hbo_18 hsa_19 hbo_20 hga_21 hcm_22 hgm_23 hcall_2 hp_27 hga_28 hbo_29 hsa_30 hgm_31 hcall_3 hp_35 hcall_4 hp_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt29 := rt27
  let rt34 := rt33
  let rt37 := rt34
  let rt39 := rt38
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Barrier_wait_L714_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt15 rt16 rt18 rt21 rt22 rt24 rt25 rt27 rt29 rt33 rt34 rt37 rt38 rt39 rt43 rt45 arg1 arg0 a2 sm3 sself4 sm6 sself7 call9 m12 .null call14 a17 a19 res20 res23 a26 m30 .null call32 a35 res36 m40 .null call42 call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt23 : Rt) (rt24 : Rt) (rt28 : Rt) (rt29 : Rt) (rt30 : Rt) (rt35 : Rt) (rt39 : Rt) (rt40 : Rt) (rt47 : Rt) (arg1 : Val) (arg5 : Val) (arg3 : Val) (g3 : Val) (call5 : Val) (arg2 : Val) (arg0 : Val) (arg4 : Val) (arg6 : Val) (arg7 : Val) (g16 : Val) (g20 : Val) (call22 : Val) (g25 : Val) (call27 : Val) (g31 : Val) (a34 : Val) (g36 : Val) (call38 : Val) (g41 : Val) (m44 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread___init___L1017_code)) →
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
    ((arg1 : Val) = Val.none) →
    ((arg5 : Val) ≠ Val.none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_target" (arg2)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_name" (call5)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_args" (arg4)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_kwargs" (arg5)) →
    ((arg6 : Val) ≠ Val.none) →
    (ConcreteTruthy (rt10) (arg6) false) →
    (ConcreteAttrWrite (rt10) (rt13) (arg0) "_daemonic" (arg6)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_context" (arg7)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_ident" (.none)) →
    (ConcreteGlobalRead (rt15) f "_HAVE_THREAD_NATIVE_ID" (g16)) →
    (ConcreteTruthy (rt15) (g16) false) →
    (ConcreteGlobalRead (rt15) f "_ThreadHandle" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [])) ([]) (rt15) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_os_thread_handle" (call22)) →
    (ConcreteGlobalRead (rt24) f "Event" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "_started" (call27)) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "_initialized" (.bool true)) →
    (ConcreteGlobalRead (rt30) f "_sys" (g31)) →
    (ConcreteAttrRead2 (rt30) (g31) "stderr" (a34)) →
    (ConcreteAttrWrite (rt30) (rt35) (arg0) "_stderr" (a34)) →
    (ConcreteGlobalRead (rt35) f "_make_invoke_excepthook" (g36)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "_invoke_excepthook" (call38)) →
    (ConcreteGlobalRead (rt40) f "_dangling" (g41)) →
    (ConcreteMethodRead (rt40) (g41) "add" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [arg0])) ([]) (rt40) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt6 rt7 rt8 rt9 rt10 rt13 rt14 rt15 rt23 rt24 rt28 rt29 rt30 rt35 rt39 rt40 rt47 arg1 arg5 arg3 g3 call5 arg2 arg0 arg4 arg6 arg7 g16 g20 call22 g25 call27 g31 a34 g36 call38 g41 m44 call46 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 htr_10 hlg_11 hcall_0 hp_15 hp_16 hsa_17 hsa_18 hsa_19 hsa_20 hp_21 htr_22 hsa_23 hsa_24 hsa_25 hlg_26 htr_27 hlg_28 hcall_1 hp_32 hsa_33 hlg_34 hcall_2 hp_38 hsa_39 hsa_40 hlg_41 hga_42 hsa_43 hlg_44 hcall_3 hp_48 hsa_49 hlg_50 hgm_51 hcall_4 hp_55
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt12 := rt10
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt26 := rt24
  let rt32 := rt30
  let rt33 := rt32
  let rt37 := rt35
  let rt42 := rt40
  let rt43 := rt42
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread___init___L1017_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt8 rt9 rt10 rt12 rt13 rt14 rt15 rt17 rt19 rt21 rt23 rt24 rt26 rt28 rt29 rt30 rt32 rt33 rt35 rt37 rt39 rt40 rt42 rt43 rt47 arg1 arg5 arg3 g3 call5 arg2 arg0 arg4 arg6 arg7 g16 g20 call22 g25 call27 g31 a34 g36 call38 g41 m44 .null call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_32 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_38 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_48 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_55

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt20 : Rt) (rt34 : Rt) (rt38 : Rt) (rt40 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (a24 : Val) (a28 : Val) (a30 : Val) (a32 : Val) (a36 : Val) (cv33 : String) (cv37 : String) (cv39 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread___repr___L1099_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initialized" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_started" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "is_set" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteAttrRead2 (rt11) (arg0) "_os_thread_handle" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "is_done" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) false) →
    (ConcreteAttrRead2 (rt20) (arg0) "_daemonic" (a24)) →
    (ConcreteTruthy (rt20) (a24) false) →
    (ConcreteAttrRead2 (rt20) (arg0) "_ident" (a28)) →
    ((a28 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt20) (arg0) "__class__" (a30)) →
    (ConcreteAttrRead2 (rt20) (a30) "__name__" (a32)) →
    (ConcreteExtStr ext (a32) (rt20) (rt34) (.str cv33)) →
    (ConcreteAttrRead2 (rt34) (arg0) "_name" (a36)) →
    (ConcreteExtStr ext (a36) (rt34) (rt38) (.str cv37)) →
    (ConcreteExtStr ext (.str "initial") (rt38) (rt40) (.str cv39)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv33, Val.str "(", Val.str cv37, Val.str ", ", Val.str cv39, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt11 rt20 rt34 rt38 rt40 arg0 a2 a6 m8 call10 a15 m17 call19 a24 a28 a30 a32 a36 cv33 cv37 cv39 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 htr_10 hga_11 hgm_12 hcall_1 hp_16 htr_17 hga_18 htr_19 hga_20 hp_21 hga_22 hga_23 hst_24 hga_25 hst_26 hst_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread___repr___L1099_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt13 rt14 rt16 rt20 rt22 rt23 rt26 rt27 rt29 rt31 rt34 rt35 rt38 rt40 arg0 a2 a6 m8 .null call10 a15 m17 .null call19 a24 a28 a30 a32 a36 cv33 cv37 cv39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_26) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_27)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (rt17 : Rt) (rt19 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread__delete_L1225_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_active_limbo_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_active" (g11)) →
    (ConcreteGlobalRead (rt10) f "get_ident" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteDelItem (rt16) (rt17) (g11) (call15)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt5 rt8 rt10 rt16 rt17 rt19 g1 sm3 sself4 sm6 sself7 call9 g11 g13 call15 call18 h0 hc hip hst hown hrec hexc hlg_0 hls_1 hls_2 hcall_0 hp_6 hlg_7 hlg_8 hcall_1 hp_12 hdi_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread__delete_L1225_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt19 g1 sm3 sself4 sm6 sself7 call9 g11 g13 call15 call18
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (g10 : Val) (call12 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread_name_L1284_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initialized" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_name" (call7)) →
    (ConcreteGlobalRead (rt9) f "get_ident" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg0) "_ident" (a15)) →
    (ConcreteCompare 88 (call12) (a15) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt8 rt9 rt13 arg0 a2 g5 arg1 call7 g10 call12 a15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hcall_0 hp_8 hsa_9 hlg_10 hcall_1 hp_14 hga_15 hcm_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt11 := rt9
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_Thread_name_L1284_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt11 rt13 rt14 rt16 arg0 a2 g5 arg1 call7 g10 call12 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt15 : Rt) (rt19 : Rt) (arg1 : Val) (sm1 : Val) (sself2 : Val) (sm4 : Val) (sself5 : Val) (call7 : Val) (arg2 : Val) (m10 : Val) (arg0 : Val) (a13 : Val) (call14 : Val) (a17 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__DeleteDummyThreadOnDel___del___L1562_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtLookupSpecial ext (arg1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (some (sm1, sself2))) →
    (ConcreteExtLookupSpecial ext (arg1) (specialName 0) (rt3) (rt6) (some (sm4, sself5))) →
    (ConcreteExtCall2 ext (sm4) ((withSelf (sself5) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (arg2) "get" (m10)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_tident" (a13)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "_dummy_thread" (a17)) →
    (((((if pyIs (rt15) (call14) (a17) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteExtCall2 ext (sm1) ((withSelf (sself2) [.none, .none, .none])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt3 rt6 rt8 rt15 rt19 arg1 sm1 sself2 sm4 sself5 call7 arg2 m10 arg0 a13 call14 a17 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hls_3 hls_4 hcall_0 hp_8 hgm_9 hga_10 hcall_1 hp_14 hga_15 hp_16 hcall_2 hp_20
  let rt9 := rt8
  let rt12 := rt9
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__DeleteDummyThreadOnDel___del___L1562_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt8 rt9 rt12 rt15 rt16 rt19 arg1 sm1 sself2 sm4 sself5 call7 arg2 m10 .null arg0 a13 call14 a17 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock__recursion_count_L264_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_owner" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "get_ident" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 119 (a2) (call5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (Val.int 0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt6 arg0 a2 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcall_0 hp_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock__recursion_count_L264_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 arg0 a2 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a9 : Val) (a12 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock__release_save_L249_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_count" (a6)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_count" (Val.int 0)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_owner" (a9)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_owner" (.none)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_block" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "release" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.ref (rt17).heap.size) { { rt17 with heap := (rt17).heap.push (.tuple ([a6, a9] : List Val).toArray) } with pyRecursionRemaining := ({ rt17 with heap := (rt17).heap.push (.tuple ([a6, a9] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt7 rt10 rt17 arg0 a2 a6 a9 a12 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hp_4 hsa_5 hga_6 hp_7 hsa_8 hga_9 hgm_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt7
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock__release_save_L249_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 rt10 rt11 rt13 rt17 arg0 a2 a6 a9 a12 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (a6 : Val) (a10 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock_acquire_L175_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "get_ident" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_owner" (a6)) →
    (ConcreteCompare 88 (a6) (call3) (.bool true)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_count" (a10)) →
    (ConcreteBinOp2 (rt4) 13 (a10) (Val.int 1) (res11)) →
    (ConcreteAttrWrite (rt4) (rt13) (arg0) "_count" (res11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (Val.int 1) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt4 rt13 g1 call3 arg0 a6 a10 res11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hga_7 hcm_8 hga_9 hbo_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock_acquire_L175_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt12 rt13 g1 call3 arg0 a6 a10 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (a10 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock_release_L213_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_owner" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "get_ident" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 119 (a2) (call5) (.bool false)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_count" (a10)) →
    (ConcreteBinOp2 (rt6) 10 (a10) (Val.int 1) (res11)) →
    (ConcreteAttrWrite (rt6) (rt13) (arg0) "_count" (res11)) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt13) (res11) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 rt13 arg0 a2 g3 call5 a10 res11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcall_0 hp_6 hcm_7 hga_8 hbo_9 hsa_10 hp_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__RLock_release_L213_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt12 rt13 rt15 arg0 a2 g3 call5 a10 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt8 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt25 : Rt) (rt28 : Rt) (rt30 : Rt) (rt31 : Rt) (k_3 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (g6 : Val) (g9 : Val) (a12 : Val) (dv14 : Val) (dv16 : Val) (g18 : Val) (a21 : Val) (g23 : Val) (g26 : Val) (fn29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__make_invoke_excepthook_L1445_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg4)) } = rt4) →
    (4 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg5)) } = rt5) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "excepthook" (g6)) →
    (cellSet (Val.ref (rt2).heap.size) (g6) (rt5) = .ok () rt8) →
    (ConcreteGlobalRead (rt8) f "_sys" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "excepthook" (a12)) →
    (cellSet (Val.ref (rt3).heap.size) (a12) (rt8) = .ok () rt13) →
    (cellGet (Val.ref (rt2).heap.size) (rt13) = .ok dv14 rt15) →
    ((dv14 : Val) ≠ Val.null) →
    ((dv14 : Val) ≠ Val.none) →
    (cellGet (Val.ref (rt3).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    ((dv16 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt17) f "_sys" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "exc_info" (a21)) →
    (cellSet (Val.ref (rt4).heap.size) (a21) (rt17) = .ok () rt22) →
    (ConcreteGlobalRead (rt22) f "print" (g23)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (g23) (rt22) = .ok () rt25) →
    (ConcreteGlobalRead (rt25) f "_sys" (g26)) →
    (cellSet (Val.ref (rt1).heap.size) (g26) (rt25) = .ok () rt28) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt28 with heap := (rt28).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref (rt3).heap.size, Val.ref (rt4).heap.size] : List Val).toArray) }) = .ok fn29 rt30) →
    ((setFuncAttrBody 8 (.ref (rt28).heap.size) (fn29) : RM Unit) (rt30) = .ok () rt31) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 35) f none rt = .ok (fn29) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt8 rt13 rt15 rt17 rt22 rt25 rt28 rt30 rt31 k_3 arg1 arg2 arg3 arg4 arg5 g6 g9 a12 dv14 dv16 g18 a21 g23 g26 fn29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlg_15 hp_16 hlg_17 hga_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hlg_26 hga_27 hp_28 hlg_29 hp_30 hlg_31 hp_32 hp_33 hp_34 hp_35
  let rt7 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt22
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__make_invoke_excepthook_L1445_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt8 rt10 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt28 rt30 rt31 k_3 arg1 arg2 arg3 arg4 arg5 g6 g9 a12 dv14 dv16 g18 a21 g23 g26 fn29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_18) hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_27) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) hp_32 hp_33 hp_34 hp_35

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (k_2 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (g4 : Val) (g8 : Val) (m11 : Val) (fn13 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__register_atexit_L1672_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg2)) } = rt3) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "_SHUTTING_DOWN" (g4)) →
    (ConcreteTruthy (rt3) (g4) false) →
    (ConcreteGlobalRead (rt3) f "_threading_atexits" (g8)) →
    (ConcreteMethodRead (rt3) (g8) "append" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt3 with heap := (rt3).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt3).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [fn13])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt1 rt2 rt3 rt14 rt15 rt17 k_2 arg0 arg1 arg2 g4 g8 m11 fn13 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 htr_10 hlg_11 hgm_12 hp_13 hp_14 hcall_0 hp_18
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py__register_atexit_L1672_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt9 rt10 rt14 rt15 rt17 k_2 arg0 arg1 arg2 g4 g8 m11 .null fn13 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 hp_14 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_concurrent_tee_L937_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteCompare 88 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (k_2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt k_2 arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_concurrent_tee_L937_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (mod2 : Val) (impv4 : Val) (dv6 : Val) (call8 : Val) (fn10 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_synchronized_iterator_L904_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "functools" (k_1) (Val.int 0) (rt1) (rt3) (mod2)) →
    (ConcreteExtIsLazyImport ext (mod2) (rt3) (rt3) false) →
    (ConcreteExtImportFrom ext (mod2) "wraps" (rt3) (rt5) (impv4)) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (impv4) ((withSelf (.null) [dv6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn10 rt11) →
    ((setFuncAttrBody 8 (.ref (rt9).heap.size) (fn10) : RM Unit) (rt11) = .ok () rt12) →
    (ConcreteExtCall2 ext (call8) ((withSelf (fn10) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt1 rt3 rt5 rt7 rt9 rt11 rt12 rt14 k_1 k_2 arg0 mod2 impv4 dv6 call8 fn10 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hlz_4 hif_5 hp_6 hp_7 hp_8 hcall_0 hp_12 hp_13 hp_14 hcall_1 hp_18 hp_19
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_threading_py_synchronized_iterator_L904_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt12 rt14 k_1 k_2 arg0 mod2 impv4 dv6 call8 fn10 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_4) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_5) hp_6 hp_7 hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt10 : Rt) (rt16 : Rt) (rt19 : Rt) (rt27 : Rt) (rt37 : Rt) (rt41 : Rt) (rt49 : Rt) (rt50 : Rt) (rt56 : Rt) (rt60 : Rt) (rt63 : Rt) (k_11 : Val) (arg3 : Val) (arg0 : Val) (mp2 : Val) (arg4 : Val) (g5 : Val) (arg2 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (call15 : Val) (res20 : Val) (g22 : Val) (arg1 : Val) (g24 : Val) (call26 : Val) (g30 : Val) (res32 : Val) (g34 : Val) (call36 : Val) (g38 : Val) (call40 : Val) (g42 : Val) (m45 : Val) (callkw48 : Val) (g51 : Val) (g53 : Val) (call55 : Val) (g57 : Val) (call59 : Val) (res61 : Val) (kw47 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_timeit_py_Timer___init___L73_code k_11)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "timer" (arg3)) →
    (mkDict (rt1) = .ok mp2 rt3) →
    (5 < f.fast.size) →
    ((arg4 : Val) ≠ Val.none) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt3) f "str" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg2, g7])) ([]) (rt3) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteGlobalRead (rt10) f "callable" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg2])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (ConcreteSetItem (rt16) (rt19) (mp2) (.str "_setup") (arg2)) →
    (ConcreteBinOp2 (rt19) 13 (.str "") (.str ", _setup=_setup") (res20)) →
    (7 < f.fast.size) →
    (8 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt19) f "isinstance" (g22)) →
    (ConcreteGlobalRead (rt19) f "str" (g24)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg1, g24])) ([]) (rt19) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    (ConcreteGlobalRead (rt27) f "compile" (g30)) →
    (ConcreteBinOp2 (rt27) 0 (.str "") (arg1) (res32)) →
    (ConcreteGlobalRead (rt27) f "dummy_src_name" (g34)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [res32, g34, .str "exec"])) ([]) (rt27) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteGlobalRead (rt37) f "reindent" (g38)) →
    (ConcreteExtCall2 ext (g38) ((withSelf (.null) [arg1, Val.int 8])) ([]) (rt37) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt41) f "template" (g42)) →
    (ConcreteMethodRead (rt41) (g42) "format" (m45)) →
    (kwNames (k_11) (rt41) = .ok kw47 (rt41)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [call40, .str "_setup()", res20])) (kw47) (rt41) (rt49) (callkw48)) →
    (rt49.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "src" (callkw48)) →
    (ConcreteGlobalRead (rt50) f "compile" (g51)) →
    (ConcreteGlobalRead (rt50) f "dummy_src_name" (g53)) →
    (ConcreteExtCall2 ext (g51) ((withSelf (.null) [callkw48, g53, .str "exec"])) ([]) (rt50) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt56) f "exec" (g57)) →
    (ConcreteExtCall2 ext (g57) ((withSelf (.null) [call55, arg4, mp2])) ([]) (rt56) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteBinOp2 (rt60) 26 (mp2) (.str "inner") (res61)) →
    (ConcreteAttrWrite (rt60) (rt63) (arg0) "inner" (res61)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 81) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt1 rt3 rt10 rt16 rt19 rt27 rt37 rt41 rt49 rt50 rt56 rt60 rt63 k_11 arg3 arg0 mp2 arg4 g5 arg2 g7 call9 g13 call15 res20 g22 arg1 g24 call26 g30 res32 g34 call36 g38 call40 g42 m45 callkw48 g51 g53 call55 g57 call59 res61 kw47 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hp_6 hp_8 hp_9 hp_10 hp_11 hlg_12 hlg_13 hcall_0 hp_17 htr_18 hlg_19 hcall_1 hp_23 htr_24 hsi_25 hbo_26 hp_27 hp_28 hp_29 hlg_30 hlg_31 hcall_2 hp_35 htr_36 hlg_37 hbo_38 hlg_39 hcall_3 hp_43 hlg_44 hcall_4 hp_48 hp_49 hlg_50 hgm_51 hp_52 hcall_5 hp_56 hp_57 hsa_58 hlg_59 hlg_60 hcall_6 hp_64 hp_65 hlg_66 hcall_7 hp_70 hbo_71 hsa_72
  let rt4 := rt3
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  let rt35 := rt33
  let rt39 := rt37
  let rt43 := rt41
  let rt44 := rt43
  let rt52 := rt50
  let rt54 := rt52
  let rt58 := rt56
  let rt62 := rt60
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_timeit_py_Timer___init___L73_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt44 rt49 rt50 rt52 rt54 rt56 rt58 rt60 rt62 rt63 k_11 arg3 arg0 mp2 arg4 g5 arg2 g7 call9 g13 call15 res20 g22 arg1 g24 call26 g30 res32 g34 call36 g38 call40 g42 m45 .null callkw48 g51 g53 call55 g57 call59 res61 kw47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) hp_6 (fun e => concrete_dictFromItems_nil e _ _) hp_8 hp_9 hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 hp_28 hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_48 hp_49 (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) hp_52 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_56 hp_57 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_58) (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_64 hp_65 (concrete_loadGlobal_of_read _ _ _ _ hlg_66) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_70 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_71) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_72)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (fmt7 : Val) (a10 : Val) (fmt11 : Val) (a14 : Val) (fmt15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bj.w22bj_Lib_tkinter___init___py__VersionInfoType___str___L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "releaselevel" (a2)) →
    (ConcreteCompare 88 (a2) (.str "final") (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "major" (a6)) →
    (∀ sv, (a6 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a6) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (fmt7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "minor" (a10)) →
    (∀ sv, (a10 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a10) (.null) (rt8) (rt12) (fmt11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "micro" (a14)) →
    (∀ sv, (a14 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a14) (.null) (rt12) (rt16) (fmt15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.str (String.join (([fmt7, Val.str ".", fmt11, Val.str ".", fmt15] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt8 rt12 rt16 arg0 a2 a6 fmt7 a10 fmt11 a14 fmt15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hp_4 hfm_5 hga_6 hp_7 hfm_8 hga_9 hp_10 hfm_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bj.w22bj_Lib_tkinter___init___py__VersionInfoType___str___L153_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt12 rt13 rt16 arg0 a2 a6 fmt7 a10 fmt11 a14 fmt15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt9 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt35 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (arg2 : Val) (a11 : Val) (res14 : Val) (mp17 : Val) (a22 : Val) (a24 : Val) (a26 : Val) (a30 : Val) (a32 : Val) (a34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_BaseWidget__setup_L2858_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "master" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg1) "tk" (a3)) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "tk" (a3)) →
    (3 < f.fast.size) →
    (ConcreteContains (rt4) (arg2) (.str "name") false) →
    (ConcreteTruthy (rt4) (.none) true) →
    (ConcreteAttrWrite (rt4) (rt9) (arg0) "_name" (.none)) →
    (ConcreteAttrRead2 (rt9) (arg1) "_w" (a11)) →
    (ConcreteCompare 88 (a11) (.str ".") (.bool true)) →
    (ConcreteBinOp2 (rt9) 0 (.str ".") (.none) (res14)) →
    (ConcreteAttrWrite (rt9) (rt16) (arg0) "_w" (res14)) →
    (mkDict (rt16) = .ok mp17 rt18) →
    (ConcreteAttrWrite (rt18) (rt20) (arg0) "children" (mp17)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_name" (a22)) →
    (ConcreteAttrRead2 (rt20) (arg0) "master" (a24)) →
    (ConcreteAttrRead2 (rt20) (a24) "children" (a26)) →
    (ConcreteContains (rt20) (a26) (a22) false) →
    (ConcreteAttrRead2 (rt20) (arg0) "master" (a30)) →
    (ConcreteAttrRead2 (rt20) (a30) "children" (a32)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_name" (a34)) →
    (ConcreteSetItem (rt20) (rt35) (a32) (a34) (arg0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 50) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt1 rt4 rt9 rt16 rt18 rt20 rt35 arg1 arg0 a3 arg2 a11 res14 mp17 a22 a24 a26 a30 a32 a34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hga_5 hsa_6 hp_7 hct_8 htr_9 hsa_10 hga_11 hcm_12 hbo_13 hsa_14 hp_15 hsa_17 hga_18 hga_19 hga_20 hct_21 hga_22 hga_23 hga_24 hsi_25
  let rt2 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt19 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt25 := rt23
  let rt28 := rt25
  let rt29 := rt28
  let rt31 := rt29
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_BaseWidget__setup_L2858_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 rt8 rt9 rt10 rt12 rt15 rt16 rt18 rt19 rt20 rt21 rt23 rt25 rt28 rt29 rt31 rt33 rt35 arg1 arg0 a3 arg2 a11 res14 mp17 a22 a24 a26 a30 a32 a34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) hp_7 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_21) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_25)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Listbox_index_L3540_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7, .str "index", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.str "none") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 hp_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Listbox_index_L3540_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (arg25 : Val) (g2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (arg0 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc__substitute_L1776_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[25]? = some arg25) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg25)) } = rt1) →
    (25 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "len" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_subst_format" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 119 (call4) (call10) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (arg1) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt1 rt5 rt11 k_1 k_2 arg25 g2 arg1 call4 g6 arg0 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hlg_10 hga_11 hcall_1 hp_15 hcm_16
  let rt3 := rt1
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc__substitute_L1776_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 rt11 rt12 k_1 k_2 arg25 g2 arg1 call4 g6 arg0 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_displayof_L835_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "focus", .str "-displayof", a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.str "none") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 hcm_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_displayof_L835_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_get_L821_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "focus"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call6) (.str "none") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_get_L821_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_lastfor_L847_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "focus", .str "-lastfor", a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.str "none") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 hcm_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_focus_lastfor_L847_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_grab_status_L1101_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "grab", .str "status", a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.str "none") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 hcm_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Misc_grab_status_L1101_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_OptionMenu___getitem___L4400_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "menu") (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_OptionMenu__menu" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_OptionMenu___getitem___L4400_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (arg3 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_PhotoImage_subsample_L4530_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 88 (arg2) (.str "") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "copy" (m4)) →
    (kwNames (k_1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok kw6 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg3])) (kw6) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (callkw7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt8 k_1 arg2 arg0 m4 arg1 arg3 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hgm_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_PhotoImage_subsample_L4530_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt8 k_1 arg2 arg0 m4 .null arg1 arg3 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (arg3 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_PhotoImage_zoom_L4519_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 88 (arg2) (.str "") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "copy" (m4)) →
    (kwNames (k_1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok kw6 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg3])) (kw6) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (callkw7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt8 k_1 arg2 arg0 m4 arg1 arg3 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hgm_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_PhotoImage_zoom_L4519_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt8 k_1 arg2 arg0 m4 .null arg1 arg3 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (k_1 : Val) (arg2 : Val) (res1 : Val) (sl5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (arg1 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_image_cget_L4093_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "-") (.bool false)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "_") (.bool false)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "tk" (a10)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (a10) "call" (m12)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "_w" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, .str "image", .str "cget", arg1, arg2])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt17 k_1 arg2 res1 sl5 arg0 a10 m12 a15 arg1 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hgi_5 hcm_6 hga_7 hgm_8 hga_9 hcall_0 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_image_cget_L4093_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt14 rt17 k_1 arg2 res1 sl5 arg0 a10 m12 .null a15 arg1 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (k_1 : Val) (arg2 : Val) (res1 : Val) (sl5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (arg1 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_tag_cget_L4263_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "-") (.bool false)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "_") (.bool false)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "tk" (a10)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (a10) "call" (m12)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "_w" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, .str "tag", .str "cget", arg1, arg2])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt17 k_1 arg2 res1 sl5 arg0 a10 m12 a15 arg1 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hgi_5 hcm_6 hga_7 hgm_8 hga_9 hcall_0 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_tag_cget_L4263_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt14 rt17 k_1 arg2 res1 sl5 arg0 a10 m12 .null a15 arg1 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (k_1 : Val) (arg2 : Val) (res1 : Val) (sl5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (arg1 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_window_cget_L4324_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg2) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "-") (.bool false)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "_") (.bool false)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "tk" (a10)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (a10) "call" (m12)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg0) "_w" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, .str "window", .str "cget", arg1, arg2])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt17 k_1 arg2 res1 sl5 arg0 a10 m12 a15 arg1 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hgi_5 hcm_6 hga_7 hgm_8 hga_9 hcall_0 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Text_window_cget_L4324_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt14 rt17 k_1 arg2 res1 sl5 arg0 a10 m12 .null a15 arg1 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt19 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val) (a8 : Val) (res9 : Val) (a14 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Wm_wm_colormapwindows_L2293_code)) →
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
    (ConcreteCompare 148 (call3) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_w" (a8)) →
    (ConcreteBinOp2 ({ rt4 with heap := (rt4).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }) 0 (.ref (rt4).heap.size) (arg1) (res9)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt4 with heap := (rt4).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }) (arg1) true) →
    (ConcreteAttrRead2 ({ rt4 with heap := (rt4).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }) (arg0) "tk" (a14)) →
    (ConcreteMethodRead ({ rt4 with heap := (rt4).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }) (a14) "call" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [res9])) ([]) ({ rt4 with heap := (rt4).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt4 rt19 g1 arg1 call3 arg0 a8 res9 a14 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7 hga_8 hbo_9 hp_10 htr_11 hga_12 hgm_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := { rt7 with heap := (rt7).heap.push (.tuple ([.str "wm", .str "colormapwindows", a8] : List Val).toArray) }
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py_Wm_wm_colormapwindows_L2293_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 rt13 rt15 rt19 g1 arg1 call3 arg0 a8 res9 a14 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py__parse_version_L159_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "re" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter___init___py__parse_version_L159_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg2 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_dnd_py_DndHandler___init___L123_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "num" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg2 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_dnd_py_DndHandler___init___L123_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg2 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_filedialog_py_FileDialog_filter_command_L173_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_filter" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_filedialog_py_FileDialog_filter_command_L173_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (rt33 : Rt) (rt42 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (sl17 : Val) (g19 : Val) (a22 : Val) (g25 : Val) (a28 : Val) (m30 : Val) (call32 : Val) (g34 : Val) (a37 : Val) (m39 : Val) (call41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_filedialog_py_FileDialog_get_filter_L201_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "filter" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "os" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "path" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "expanduser" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [call6])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGetItem ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) (call15) (.ref (rt16).heap.size) (sl17)) →
    (ConcreteGlobalRead ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) f "os" (g19)) →
    (ConcreteAttrRead2 ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) (g19) "sep" (a22)) →
    (ConcreteCompare 88 (sl17) (a22) (.bool true)) →
    (ConcreteGlobalRead ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) f "os" (g25)) →
    (ConcreteAttrRead2 ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) (g25) "path" (a28)) →
    (ConcreteMethodRead ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) (a28) "join" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [call15, .str "*"])) ([]) ({ rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt33) f "os" (g34)) →
    (ConcreteAttrRead2 (rt33) (g34) "path" (a37)) →
    (ConcreteMethodRead (rt33) (a37) "split" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [call32])) ([]) (rt33) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call41) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt7 rt16 rt33 rt42 arg0 a2 m4 call6 g8 a11 m13 call15 sl17 g19 a22 g25 a28 m30 call32 g34 a37 m39 call41 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hgm_10 hcall_1 hp_14 hp_15 hgi_16 hlg_17 hga_18 hcm_19 hlg_20 hga_21 hgm_22 hcall_2 hp_26 hp_27 hlg_28 hga_29 hgm_30 hcall_3 hp_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := { rt16 with heap := (rt16).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  let rt27 := rt26
  let rt29 := rt27
  let rt35 := rt33
  let rt36 := rt35
  let rt38 := rt36
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_filedialog_py_FileDialog_get_filter_L201_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt16 rt18 rt20 rt21 rt23 rt26 rt27 rt29 rt33 rt35 rt36 rt38 rt42 arg0 a2 m4 .null call6 g8 a11 m13 .null call15 sl17 g19 a22 g25 a28 m30 .null call32 g34 a37 m39 .null call41
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_font_py___getattr___L218_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.9") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_font_py___getattr___L218_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_messagebox_py_askyesnocancel_L120_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_show" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_messagebox_py_askyesnocancel_L120_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_8 : Val) (k_9 : Val) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_simpledialog_py__setup_dialog_L263_code k_2 k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_windowingsystem" (a2)) →
    (ConcreteCompare 88 (a2) (.str "aqua") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_windowingsystem" (a6)) →
    (ConcreteCompare 88 (a6) (.str "x11") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt k_2 k_8 k_9 arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_simpledialog_py__setup_dialog_L263_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 k_2 k_8 k_9 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt8 : Rt) (rt14 : Rt) (rt18 : Rt) (rt24 : Rt) (rt28 : Rt) (rt35 : Rt) (rt39 : Rt) (rt43 : Rt) (rt44 : Rt) (k_1 : Val) (arg0 : Val) (fn2 : Val) (g5 : Val) (dv7 : Val) (a10 : Val) (res11 : Val) (call13 : Val) (g15 : Val) (dv17 : Val) (a20 : Val) (res21 : Val) (call23 : Val) (dv27 : Val) (a30 : Val) (m32 : Val) (call34 : Val) (dv38 : Val) (a41 : Val) (dv42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_LabeledScale__adjust_L1559_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_to_number" (g5)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv7 rt8) →
    ((dv7 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt8) (dv7) "scale" (a10)) →
    (ConcreteBinOp2 (rt8) 26 (a10) (.str "from") (res11)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [res11])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "_to_number" (g15)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt14) = .ok dv17 rt18) →
    ((dv17 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt18) (dv17) "scale" (a20)) →
    (ConcreteBinOp2 (rt18) 26 (a20) (.str "to") (res21)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [res21])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 18 (call23) (call13) (.bool false)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt24) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt28) (dv27) "_variable" (a30)) →
    (ConcreteMethodRead (rt28) (a30) "get" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteCompare 58 (call13) (call34) (.bool false)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt35) = .ok dv38 rt39) →
    ((dv38 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt39) (dv38) "_last_valid" (a41)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt39) = .ok dv42 rt43) →
    ((dv42 : Val) ≠ Val.null) →
    (ConcreteAttrWrite (rt43) (rt44) (dv42) "value" (a41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt1 rt3 rt4 rt8 rt14 rt18 rt24 rt28 rt35 rt39 rt43 rt44 k_1 arg0 fn2 g5 dv7 a10 res11 call13 g15 dv17 a20 res21 call23 dv27 a30 m32 call34 dv38 a41 dv42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hp_7 hp_8 hga_9 hbo_10 hcall_0 hp_14 hp_15 hlg_16 hp_17 hp_18 hga_19 hbo_20 hcall_1 hp_24 hp_25 hcm_26 hp_27 hp_28 hga_29 hgm_30 hcall_2 hp_34 hp_35 hcm_36 hp_37 hp_38 hga_39 hp_40 hp_41 hsa_42
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt16 := rt14
  let rt19 := rt18
  let rt22 := rt19
  let rt25 := rt24
  let rt29 := rt28
  let rt31 := rt29
  let rt36 := rt35
  let rt40 := rt39
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_LabeledScale__adjust_L1559_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt29 rt31 rt35 rt36 rt39 rt40 rt43 rt44 k_1 arg0 fn2 g5 dv7 a10 res11 call13 g15 dv17 a20 res21 call23 dv27 a30 m32 .null call34 dv38 a41 dv42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 hp_25 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) hp_27 hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 hp_35 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_36) hp_37 hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) hp_40 hp_41 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (g3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_OptionMenu___getitem___L1631_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "menu") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Menubutton" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "__getitem__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt9 arg1 g3 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_OptionMenu___getitem___L1631_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 arg1 g3 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt15 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (a13 : Val) (arg1 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_Treeview__selection_L1423_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "tk" (a8)) →
    (ConcreteMethodRead (rt4) (a8) "call" (m10)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_w" (a13)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13, .str "selection", arg1, arg2])) ([]) (rt4) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt4 rt15 g1 arg2 call3 arg0 a8 m10 a13 arg1 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hcm_8 hga_9 hgm_10 hga_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py_Treeview__selection_L1423_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt12 rt15 g1 arg2 call3 arg0 a8 m10 .null a13 arg1 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py___getattr___L1664_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.3.1") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bk.w22bk_Lib_tkinter_ttk_py___getattr___L1664_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard174_bridge_count : Nat := 75
def shard174_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard174_bridge_thm : shard174_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-174"
    pyFile := "Lib/tarfile.py"
    pyFns := ["libBridgesExt_shard_174"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (56 ok, 19 err; 27 pure, 48 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt174.lean"
    status := .proven
    prop := ``shard174_bridge_spec
    thm := some ``shard174_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt174
