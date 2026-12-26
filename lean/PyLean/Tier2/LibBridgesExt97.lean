import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17h
import PyLean.Bytecode.Wave17i
import PyLean.Bytecode.Wave17j
import PyLean.Bytecode.Wave17k
import PyLean.Bytecode.Wave17l

/-!
PyLean.Tier2.LibBridgesExt97 — Auto-generated ConcreteBridgeExt2 Shards (Shard 97, 71 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt97

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_gzip_py__GzipReader__rewind_code)) →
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
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_rewind" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_new_member" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt6 rt8 rt12 rt13 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hsa_13
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_gzip_py__GzipReader__rewind_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_lzma_py_LZMAFile___init___code k_3 k_9 k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fp" (.none) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 k_3 k_9 k_10 k_11 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_lzma_py_LZMAFile___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_9 k_10 k_11 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt19 : Rt) (rt26 : Rt) (rt33 : Rt) (rt38 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg1 : Val) (g8 : Val) (g10 : Val) (call12 : Val) (g16 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (call32 : Val) (a35 : Val) (res36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_lzma_py_LZMAFile_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_can_write" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "isinstance" (g6)) →
    (ConcreteGlobalRead (rt5) f "bytes" (g8)) →
    (ConcreteGlobalRead (rt5) f "bytearray" (g10)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg1, .ref (rt5).heap.size])) ([]) ({ rt5 with heap := (rt5).heap.push (.tuple ([g8, g10] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteGlobalRead (rt13) f "len" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg1])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt19) (arg0) "_compressor" (a21)) →
    (ConcreteMethodRead (rt19) (a21) "compress" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg1])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt26) (arg0) "_fp" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "write" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [call25])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrRead2 (rt33) (arg0) "_pos" (a35)) →
    (ConcreteBinOp2 (rt33) 13 (a35) (call18) (res36)) →
    (ConcreteAttrWrite (rt33) (rt38) (arg0) "_pos" (res36)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (call18) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 rt13 rt19 rt26 rt33 rt38 arg0 m2 call4 g6 arg1 g8 g10 call12 g16 call18 a21 m23 call25 a28 m30 call32 a35 res36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hlg_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15 hcall_2 hp_19 hp_20 hga_21 hgm_22 hcall_3 hp_26 hp_27 hga_28 hgm_29 hcall_4 hp_33 hga_34 hbo_35 hsa_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  let rt29 := rt27
  let rt34 := rt33
  let rt37 := rt34
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_lzma_py_LZMAFile_write_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt26 rt27 rt29 rt33 rt34 rt37 rt38 arg0 m2 .null call4 g6 arg1 g8 g10 call12 g16 call18 a21 m23 .null call25 a28 m30 .null call32 a35 res36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt16 : Rt) (rt26 : Rt) (k_1 : Val) (k_8 : Val) (mod1 : Val) (mod3 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (a18 : Val) (arg0 : Val) (m22 : Val) (arg2 : Val) (callkw25 : Val) (kw24 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_guess_type_code k_1 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "os" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.parse" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt4) (mod1) "fspath" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (mod3) "parse" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "urlparse" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [call8])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (call15) "scheme" (a18)) →
    (ConcreteTruthy (rt16) (a18) false) →
    (ConcreteMethodRead (rt16) (arg0) "guess_file_type" (m22)) →
    (kwNames (k_1) (rt16) = .ok kw24 (rt16)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call8, arg2])) (kw24) (rt16) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (callkw25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt2 rt4 rt9 rt16 rt26 k_1 k_8 mod1 mod3 m6 arg1 call8 a11 m13 call15 a18 arg0 m22 arg2 callkw25 kw24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 him_5 hp_6 hgm_7 hcall_0 hp_11 hp_12 hga_13 hgm_14 hcall_1 hp_18 hp_19 hga_20 htr_21 hgm_22 hp_23 hcall_2 hp_27
  let rt5 := rt4
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_guess_type_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt12 rt16 rt17 rt20 rt21 rt26 k_1 k_8 mod1 mod3 m6 .null arg1 call8 a11 m13 .null call15 a18 arg0 m22 .null arg2 callkw25 kw24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_validate_tzfile_path" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_zoneinfo__tzpath_py_find_tzfile_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val) (mp8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Babyl___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_singlefileMailbox" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (mkDict (rt7) = .ok mp8 rt9) →
    (ConcreteAttrWrite (rt9) (rt11) (arg0) "_labels" (mp8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt9 rt11 g1 m4 arg0 arg1 arg2 arg3 call6 mp8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hp_10 hsa_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Babyl___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt11 g1 m4 .null arg0 arg1 arg2 arg3 call6 mp8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Babyl_remove_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_singlefileMailbox" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "remove" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "_labels" (a9)) →
    (ConcreteContains (rt7) (a9) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt7 g1 m4 arg0 arg1 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hga_8 hct_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Babyl_remove_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 m4 .null arg0 arg1 call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (rt21 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Mailbox" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "os" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "path" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "exists" (m13)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_path" (a16)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [a16])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteAttrWrite (rt18) (rt21) (arg0) "_locked" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 rt18 rt21 g1 m4 arg0 arg1 arg2 arg3 call6 g8 a11 m13 a16 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hlg_10 hga_11 hgm_12 hga_13 hcall_1 hp_17 htr_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt12 rt15 rt18 rt20 rt21 g1 m4 .null arg0 arg1 arg2 arg3 call6 g8 a11 m13 .null a16 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt19 : Rt) (rt21 : Rt) (rt23 : Rt) (rt26 : Rt) (rt29 : Rt) (rt31 : Rt) (rt40 : Rt) (rt47 : Rt) (rt53 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (g16 : Val) (arg1 : Val) (call18 : Val) (call20 : Val) (call22 : Val) (sm24 : Val) (sself25 : Val) (sm27 : Val) (sself28 : Val) (call30 : Val) (a33 : Val) (m37 : Val) (call39 : Val) (m42 : Val) (g44 : Val) (call46 : Val) (a49 : Val) (call52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_get_bytes_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_locked" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "open" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "path" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "join" (m12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_path" (a15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call20, .str "rb+"])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 1) (rt23) (rt26) (some (sm24, sself25))) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 0) (rt26) (rt29) (some (sm27, sself28))) →
    (ConcreteExtCall2 ext (sm27) ((withSelf (sself28) [])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrRead2 (rt31) (arg0) "_locked" (a33)) →
    (ConcreteTruthy (rt31) (a33) false) →
    (ConcreteMethodRead (rt31) (call22) "read" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [])) ([]) (rt31) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteMethodRead (rt40) (call39) "replace" (m42)) →
    (ConcreteGlobalRead (rt40) f "linesep" (g44)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [g44, .bytes [10]])) ([]) (rt40) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteAttrRead2 (rt47) (arg0) "_locked" (a49)) →
    (ConcreteTruthy (rt47) (a49) false) →
    (ConcreteExtCall2 ext (sm24) ((withSelf (sself25) [.none, .none, .none])) ([]) (rt47) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 54) f none rt = .ok (call46) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt19 rt21 rt23 rt26 rt29 rt31 rt40 rt47 rt53 arg0 a2 g5 g7 a10 m12 a15 g16 arg1 call18 call20 call22 sm24 sself25 sm27 sself28 call30 a33 m37 call39 m42 g44 call46 a49 call52 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hlg_5 hga_6 hgm_7 hga_8 hlg_9 hcall_0 hp_13 hcall_1 hp_17 hcall_2 hp_21 hp_22 hls_23 hls_24 hcall_3 hp_28 hga_29 htr_30 hgm_31 hcall_4 hp_35 hgm_36 hlg_37 hcall_5 hp_41 hga_42 htr_43 hcall_6 hp_47
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt17 := rt14
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  let rt41 := rt40
  let rt45 := rt41
  let rt48 := rt47
  let rt51 := rt48
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_get_bytes_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt19 rt21 rt23 rt26 rt29 rt31 rt32 rt35 rt36 rt40 rt41 rt45 rt47 rt48 rt51 rt53 arg0 a2 g5 g7 a10 m12 .null a15 g16 arg1 call18 call20 call22 sm24 sself25 sm27 sself28 call30 a33 m37 .null call39 m42 .null g44 call46 a49 call52
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_23) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (k_4 : Val) (k_6 : Val) (mp1 : Val) (ev4 : Val) (g6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_get_sequences_code k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "open" (ev4)) →
    (ConcreteGlobalRead (setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))) f "FileNotFoundError" (g6)) →
    (checkExceptTypeValid (g6) (setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))) = .ok () rt8) →
    (givenMatches (ev4) 8 (g6) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (mp1) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 rt5 rt8 rt10 k_4 k_6 mp1 ev4 g6 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3 hlg_4 hp_5 hp_6
  let rt3 := rt2
  let rt7 := setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_get_sequences_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 rt8 rt10 k_4 k_6 mp1 ev4 g6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_list_folders_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_list_folders_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_set_sequences_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_open_mh_sequences_file" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_MH_set_sequences_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Mailbox_popitem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "iterkeys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Mailbox_popitem_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Mailbox" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir_clean_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir_clean_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir_list_folders_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Maildir_list_folders_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Message__become_message_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py_Message__become_message_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py__singlefileMailbox_remove_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lookup" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_toc" (a7)) →
    (ConcreteDelItem (rt5) (rt8) (a7) (arg1)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_pending" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt5 rt8 rt9 arg0 m2 arg1 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hdi_8 hsa_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mailbox_py__singlefileMailbox_remove_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt9 arg0 m2 .null arg1 call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_2 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_mimetypes_py_read_mime_types_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "open" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 rt5 rt7 k_2 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_mimetypes_py_read_mime_types_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_2 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_netrc_py__netrclex___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "lineno" (Val.int 1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "instream" (arg1)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "whitespace" (.str "\n\t\r ")) →
    (ConcreteAttrWrite ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) (rt4) (arg0) "pushback" (.ref (rt3).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hsa_5
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_netrc_py__netrclex___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt13 : Rt) (rt16 : Rt) (rt19 : Rt) (rt21 : Rt) (rt26 : Rt) (rt28 : Rt) (k_4 : Val) (arg1 : Val) (mp1 : Val) (arg0 : Val) (mp5 : Val) (g9 : Val) (callkw12 : Val) (sm14 : Val) (sself15 : Val) (sm17 : Val) (sself18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (call27 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17i.w17i_Lib_netrc_py_netrc___init___code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "hosts" (mp1)) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (ConcreteAttrWrite (rt6) (rt8) (arg0) "macros" (mp5)) →
    (ConcreteGlobalRead (rt8) f "open" (g9)) →
    (kwNames (k_4) (rt8) = .ok kw11 (rt8)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, .str "utf-8"])) (kw11) (rt8) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw12) (specialName 1) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtLookupSpecial ext (callkw12) (specialName 0) (rt16) (rt19) (some (sm17, sself18))) →
    (ConcreteExtCall2 ext (sm17) ((withSelf (sself18) [])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt21) (arg0) "_parse" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg1, call20, .bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.none) then 1 else 0) ^^^ 0) != 0)])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [.none, .none, .none])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 rt13 rt16 rt19 rt21 rt26 rt28 k_4 arg1 mp1 arg0 mp5 g9 callkw12 sm14 sself15 sm17 sself18 call20 m23 call25 call27 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_6 hp_7 hsa_9 hlg_10 hp_11 hcall_0 hp_15 hls_16 hls_17 hcall_1 hp_21 hp_22 hgm_23 hcall_2 hp_27 hcall_3 hp_31
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt8
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave17i.w17i_Lib_netrc_py_netrc___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt6 rt7 rt8 rt10 rt13 rt16 rt19 rt21 rt22 rt26 rt28 k_4 arg1 mp1 arg0 mp5 g9 callkw12 sm14 sself15 sm17 sself18 call20 m23 .null call25 call27 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) hp_7 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_BlockFinder___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "indent" (Val.int 0)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "singleline" (.bool false)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "started" (.bool false)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "passline" (.bool false)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "indecorator" (.bool false)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "last" (Val.int 1)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "body_col0" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 25) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_BlockFinder___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt23 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (arg1 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (a16 : Val) (g17 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_BlockFinder_tokeneater_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "started" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "indecorator" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tokenize" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "INDENT" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tokenize" (g13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "COMMENT" (a16)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tokenize" (g17)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g17) "NL" (a20)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a12, a16, a20] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (arg1) true) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a12, a16, a20] : List Val).toArray) }) (rt23) (arg0) "passline" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 29) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt23 k_2 arg0 a2 a6 arg1 g9 a12 g13 a16 g17 a20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 htr_5 hlg_6 hga_7 hlg_8 hga_9 hlg_10 hga_11 hct_12 hsa_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := { rt19 with heap := (rt19).heap.push (.tuple ([a12, a16, a20] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_BlockFinder_tokeneater_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt14 rt15 rt18 rt19 rt22 rt23 k_2 arg0 a2 a6 arg1 g9 a12 g13 a16 g17 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt41 : Rt) (k_2 : Val) (k_4 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (call10 : Val) (res14 : Val) (a17 : Val) (g18 : Val) (g20 : Val) (res24 : Val) (a27 : Val) (g28 : Val) (g30 : Val) (res34 : Val) (m37 : Val) (callkw40 : Val) (kw39 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py__signature_bound_method_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "parameters" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "values" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteBinOp2 (rt11) 26 (call10) (Val.int 0) (res14)) →
    (ConcreteAttrRead2 (rt11) (res14) "kind" (a17)) →
    (ConcreteGlobalRead (rt11) f "_VAR_KEYWORD" (g18)) →
    (ConcreteGlobalRead (rt11) f "_KEYWORD_ONLY" (g20)) →
    (ConcreteContains ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }) (.ref (rt11).heap.size) (a17) false) →
    (ConcreteBinOp2 ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }) 26 (call10) (Val.int 0) (res24)) →
    (ConcreteAttrRead2 ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }) (res24) "kind" (a27)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }) f "_POSITIONAL_OR_KEYWORD" (g28)) →
    (ConcreteGlobalRead ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }) f "_POSITIONAL_ONLY" (g30)) →
    (ConcreteContains ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) }) (.ref ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.size) (a27) true) →
    (ConcreteBinOp2 ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) }) 26 (call10) (k_2) (res34)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) }) (arg0) "replace" (m37)) →
    (kwNames (k_4) ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) }) = .ok kw39 ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [res34])) (kw39) ({ { rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([g18, g20] : List Val).toArray) }).heap.push (.tuple ([g28, g30] : List Val).toArray) }) (rt41) (callkw40)) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (callkw40) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt9 rt11 rt41 k_2 k_4 g1 arg0 a4 m6 call8 call10 res14 a17 g18 g20 res24 a27 g28 g30 res34 m37 callkw40 kw39 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 htr_13 hbo_14 hga_15 hlg_16 hlg_17 hct_18 hbo_19 hga_20 hp_21 hlg_22 hlg_23 hct_24 hbo_25 hp_26 hgm_27 hp_28 hcall_2 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt21 := rt19
  let rt23 := { rt21 with heap := (rt21).heap.push (.tuple ([g18, g20] : List Val).toArray) }
  let rt25 := rt23
  let rt26 := rt25
  let rt29 := rt26
  let rt31 := rt29
  let rt33 := { rt31 with heap := (rt31).heap.push (.tuple ([g28, g30] : List Val).toArray) }
  let rt35 := rt33
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py__signature_bound_method_wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt26 rt29 rt31 rt33 rt35 rt36 rt41 k_2 k_4 g1 arg0 a4 m6 .null call8 call10 res14 a17 g18 g20 res24 a27 g28 g30 res34 m37 .null callkw40 kw39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (k_1 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_getcomments_code k_1 k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "findsource" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "TypeError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 rt7 rt9 k_1 k_4 k_5 k_6 ev1 g3 g5 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_getcomments_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 rt9 k_1 k_4 k_5 k_6 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_walktree_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (3 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "sort" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_inspect_py_walktree_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_BabylMessage_update_visible_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_visible" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_BabylMessage_update_visible_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt17 : Rt) (rt24 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (m12 : Val) (call14 : Val) (call16 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MHMessage__explain_to_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MaildirMessage" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "set" (g9)) →
    (ConcreteMethodRead (rt6) (arg0) "get_sequences" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteContains (rt17) (call16) (.str "unseen") true) →
    (ConcreteMethodRead (rt17) (arg1) "set_subdir" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "cur"])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteContains (rt24) (call16) (.str "flagged") false) →
    (ConcreteContains (rt24) (call16) (.str "replied") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt6 rt15 rt17 rt24 g1 arg1 g3 call5 g9 arg0 m12 call14 call16 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18 hp_19 hct_20 hgm_21 hcall_3 hp_25 hct_26 hct_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt19 := rt17
  let rt20 := rt19
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MHMessage__explain_to_wp.2.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt24 rt26 rt28 g1 arg1 g3 call5 g9 arg0 m12 .null call14 call16 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_26) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_27)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MHMessage_add_sequence_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg0) "_sequences" (a10)) →
    (ConcreteContains (rt6) (a10) (arg1) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hct_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MHMessage_add_sequence_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt9 : Rt) (rt16 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g10 : Val) (m13 : Val) (arg1 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MaildirMessage___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_subdir" (.str "new")) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_info" (.str "")) →
    (ConcreteGlobalRead (rt2) f "time" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "time" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_date" (call7)) →
    (ConcreteGlobalRead (rt9) f "Message" (g10)) →
    (ConcreteMethodRead (rt9) (g10) "__init__" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg0, arg1])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt1 rt2 rt8 rt9 rt16 arg0 g3 a6 call7 g10 m13 arg1 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hlg_11 hgm_12 hcall_1 hp_16
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt9
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py_MaildirMessage___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt9 rt11 rt12 rt16 arg0 g3 a6 call7 g10 m13 .null arg1 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__ProxyFile___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_file" (arg1)) →
    (arg2 ≠ .none) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_pos" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hp_4 hsa_5
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__ProxyFile___init___wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt14 : Rt) (rt16 : Rt) (rt22 : Rt) (rt24 : Rt) (rt30 : Rt) (rt32 : Rt) (rt34 : Rt) (g1 : Val) (arg0 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (g25 : Val) (a28 : Val) (call29 : Val) (call33 : Val) (cv3 : String) (cv15 : String) (cv23 : String) (cv31 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__create_temporary_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_create_carefully" (g1)) →
    (ConcreteExtStr ext (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (ConcreteGlobalRead (rt4) f "int" (g5)) →
    (ConcreteGlobalRead (rt4) f "time" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "time" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtStr ext (call13) (rt14) (rt16) (.str cv15)) →
    (ConcreteGlobalRead (rt16) f "socket" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "gethostname" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtStr ext (call21) (rt22) (rt24) (.str cv23)) →
    (ConcreteGlobalRead (rt24) f "os" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "getpid" (a28)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtStr ext (call29) (rt30) (rt32) (.str cv31)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str (String.join (([Val.str cv3, Val.str ".", Val.str cv15, Val.str ".", Val.str cv23, Val.str ".", Val.str cv31] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt4 rt12 rt14 rt16 rt22 rt24 rt30 rt32 rt34 g1 arg0 g5 g7 a10 call11 call13 g17 a20 call21 g25 a28 call29 call33 cv3 cv15 cv23 cv31 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hst_2 hlg_3 hlg_4 hga_5 hcall_0 hp_9 hcall_1 hp_13 hst_14 hlg_15 hga_16 hcall_2 hp_20 hst_21 hlg_22 hga_23 hcall_3 hp_27 hst_28 hcall_4 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt18 := rt16
  let rt19 := rt18
  let rt26 := rt24
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__create_temporary_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt27 rt30 rt32 rt34 g1 arg0 g5 g7 a10 call11 call13 g17 a20 call21 g25 a28 call29 call33 cv3 cv15 cv23 cv31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg2 : Val) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__mboxMMDFMessage_set_from_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_from" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt1 arg2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4
  have hw := (PyLean.Bytecode.Wave17j.w17j_Lib_mailbox_py__mboxMMDFMessage_set_from_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments___getstate___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_signature" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments___getstate___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "arguments" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments___repr___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments_args_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_signature" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_BoundArguments_args_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_6 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Parameter___init___code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ParameterKind" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 rt5 rt7 k_6 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Parameter___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_6 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Parameter___reduce___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Parameter___reduce___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Signature___reduce___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_inspect_py_Signature___reduce___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt21 : Rt) (rt22 : Rt) (rt25 : Rt) (rt34 : Rt) (rt35 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (arg4 : Val) (g23 : Val) (g28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_FileHandler___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fspath" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "os" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "path" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "abspath" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call5])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "baseFilename" (call14)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "mode" (arg2)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "encoding" (arg3)) →
    (ConcreteContains (rt18) (arg2) (.str "b") true) →
    (ConcreteAttrWrite (rt18) (rt21) (arg0) "errors" (arg5)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "delay" (arg4)) →
    (ConcreteGlobalRead (rt22) f "open" (g23)) →
    (ConcreteAttrWrite (rt22) (rt25) (arg0) "_builtin_open" (g23)) →
    (ConcreteTruthy (rt25) (arg4) true) →
    (ConcreteGlobalRead (rt25) f "Handler" (g28)) →
    (ConcreteMethodRead (rt25) (g28) "__init__" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [arg0])) ([]) (rt25) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteAttrWrite (rt34) (rt35) (arg0) "stream" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt15 rt16 rt17 rt18 rt21 rt22 rt25 rt34 rt35 g1 a4 arg1 call5 g7 a10 m12 call14 arg0 arg2 arg3 arg5 arg4 g23 g28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hga_7 hcall_0 hp_11 hp_12 hlg_13 hga_14 hgm_15 hcall_1 hp_19 hsa_20 hsa_21 hsa_22 hct_23 hsa_24 hsa_25 hlg_26 hsa_27 htr_28 hlg_29 hgm_30 hcall_2 hp_34 hsa_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt20 := rt18
  let rt24 := rt22
  let rt27 := rt25
  let rt29 := rt27
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_FileHandler___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt11 rt15 rt16 rt17 rt18 rt20 rt21 rt22 rt24 rt25 rt27 rt29 rt30 rt34 rt35 g1 a4 arg1 call5 g7 a10 m12 .null call14 arg0 arg2 arg3 arg5 arg4 g23 g28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Filter___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (ConcreteGlobalRead (rt1) f "len" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "nlen" (call4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt1 rt5 rt6 arg1 arg0 g2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hcall_0 hp_7 hsa_8
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Filter___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 arg1 arg0 g2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Filterer_filter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "filters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Filterer_filter_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt14 : Rt) (rt21 : Rt) (rt22 : Rt) (k_3 : Val) (arg3 : Val) (g1 : Val) (g5 : Val) (res7 : Val) (res9 : Val) (arg1 : Val) (arg5 : Val) (callkw12 : Val) (arg0 : Val) (arg4 : Val) (a18 : Val) (a20 : Val) (arg2 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Formatter___init___code k_3)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_STYLES" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg3) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_STYLES" (g5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (g5) (arg3) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (res7) (Val.int 0) (res9)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw11 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (res9) ((withSelf (.null) [arg1, arg5])) (kw11) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_style" (callkw12)) →
    (ConcreteTruthy (rt14) (arg4) false) →
    (ConcreteAttrRead2 (rt14) (arg0) "_style" (a18)) →
    (ConcreteAttrRead2 (rt14) (a18) "_fmt" (a20)) →
    (ConcreteAttrWrite (rt14) (rt21) (arg0) "_fmt" (a20)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "datefmt" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt13 rt14 rt21 rt22 k_3 arg3 g1 g5 res7 res9 arg1 arg5 callkw12 arg0 arg4 a18 a20 arg2 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hct_7 hlg_8 hbo_9 hbo_10 hp_11 hcall_0 hp_15 hsa_16 htr_17 hga_18 hga_19 hsa_20 hsa_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Formatter___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt13 rt14 rt16 rt17 rt19 rt21 rt22 k_3 arg3 g1 g5 res7 res9 arg1 arg5 callkw12 arg0 arg4 a18 a20 arg2 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt17 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg0 : Val) (a13 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Handler_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_closed" (.bool true)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_name" (a13)) →
    (ConcreteTruthy (rt11) (a13) false) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt8 rt10 rt11 rt17 g1 sm3 sself4 sm6 sself7 call9 arg0 a13 call16 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hls_2 hls_3 hcall_0 hp_7 hsa_8 hga_9 htr_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt11
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Handler_close_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt11 rt12 rt15 rt17 g1 sm3 sself4 sm6 sself7 call9 arg0 a13 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt21 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg0 : Val) (a12 : Val) (g13 : Val) (arg1 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Handler_set_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_name" (a12)) →
    (ConcreteGlobalRead (rt10) f "_handlers" (g13)) →
    (ConcreteContains (rt10) (g13) (a12) false) →
    (ConcreteAttrWrite (rt10) (rt17) (arg0) "_name" (arg1)) →
    (ConcreteTruthy (rt17) (arg1) false) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 rt8 rt10 rt17 rt21 g1 sm3 sself4 sm6 sself7 call9 arg0 a12 g13 arg1 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hls_3 hls_4 hcall_0 hp_8 hga_9 hlg_10 hct_11 hsa_12 htr_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Handler_set_name_wp.2.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt11 rt14 rt16 rt17 rt19 rt21 g1 sm3 sself4 sm6 sself7 call9 arg0 a12 g13 arg1 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_LoggerAdapter___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "logger" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "extra" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "merge_extra" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_LoggerAdapter___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt19 : Rt) (rt21 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (arg1 : Val) (g9 : Val) (arg2 : Val) (call11 : Val) (mp18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Logger___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Filterer" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "name" (arg1)) →
    (ConcreteGlobalRead (rt8) f "_checkLevel" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg2])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "level" (call11)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "parent" (.none)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "propagate" (.bool true)) →
    (ConcreteAttrWrite ({ rt15 with heap := (rt15).heap.push (.list ([] : List Val).toArray) }) (rt16) (arg0) "handlers" (.ref (rt15).heap.size)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "disabled" (.bool false)) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (ConcreteAttrWrite (rt19) (rt21) (arg0) "_cache" (mp18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt7 rt8 rt12 rt13 rt14 rt15 rt16 rt17 rt19 rt21 g1 m4 arg0 call6 arg1 g9 arg2 call11 mp18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8 hsa_9 hlg_10 hcall_1 hp_14 hsa_15 hsa_16 hsa_17 hsa_18 hsa_19 hp_20 hsa_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt8
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Logger___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt12 rt13 rt14 rt15 rt16 rt17 rt19 rt20 rt21 g1 m4 .null arg0 call6 arg1 g9 arg2 call11 mp18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) hp_20 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (mp4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Manager___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "root" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "disable" (Val.int 0)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "emittedNoHandlerWarning" (.bool false)) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (ConcreteAttrWrite (rt5) (rt7) (arg0) "loggerDict" (mp4)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "loggerClass" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "logRecordFactory" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt1 rt2 rt3 rt5 rt7 rt8 rt9 arg1 arg0 mp4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hp_5 hsa_7 hsa_8 hsa_9
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Manager___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt8 rt9 arg1 arg0 mp4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) hp_5 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Manager__fixupChildren_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "name" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_Manager__fixupChildren_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_shutdown_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "reversed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_logging___init___py_shutdown_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py_Function___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py_Function___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (mp7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py__Object___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "module" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "name" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "file" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "lineno" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "end_lineno" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "parent" (arg6)) →
    (mkDict (rt6) = .ok mp7 rt8) →
    (ConcreteAttrWrite (rt8) (rt10) (arg0) "children" (mp7)) →
    (arg6 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 rt10 arg1 arg0 arg2 arg3 arg4 arg5 arg6 mp7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hp_13 hsa_15 hp_16
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py__Object___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 rt9 rt10 arg1 arg0 arg2 arg3 arg4 arg5 arg6 mp7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) hp_13 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_15) hp_16

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_5 : Val) (arg2 : Val) (arg0 : Val) (g1 : Val) (g5 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py__readmodule_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_modules" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg0) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_modules" (g5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (g5) (arg0) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt k_5 arg2 arg0 g1 g5 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hct_5 hlg_6 hbo_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py__readmodule_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 k_5 arg2 arg0 g1 g5 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py_readmodule_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "_readmodule" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 rt5 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17k.w17k_Lib_pyclbr_py_readmodule_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (arg0 : Val) (mp2 : Val) (mp6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "_source" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (mkDict (rt1) = .ok mp2 rt3) →
    (ConcreteAttrWrite (rt3) (rt5) (arg0) "_precedences" (mp2)) →
    (mkDict (rt5) = .ok mp6 rt7) →
    (ConcreteAttrWrite (rt7) (rt9) (arg0) "_type_ignores" (mp6)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_indent" (Val.int 0)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_in_try_star" (.bool false)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_in_interactive" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 22) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt1 rt3 rt5 rt7 rt9 rt10 rt11 rt12 arg0 mp2 mp6 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hp_2 hsa_4 hp_5 hsa_7 hsa_8 hsa_9 hsa_10
  let rt4 := rt3
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt5 rt7 rt8 rt9 rt10 rt11 rt12 arg0 mp2 mp6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) hp_2 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) hp_5 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_items_view_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_items_view_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_AnnAssign_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "fill" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_AnnAssign_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_Assign_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "fill" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_Assign_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt7 : Rt) (arg0 : Val) (m3 : Val) (arg1 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_Interactive_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_in_interactive" (.bool true)) →
    (ConcreteMethodRead (rt1) (arg0) "_write_docstring_and_traverse_body" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [arg1])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_in_interactive" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt1 rt6 rt7 arg0 m3 arg1 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_Interactive_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 arg0 m3 .null arg1 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt13 : Rt) (arg0 : Val) (m3 : Val) (arg1 : Val) (call5 : Val) (m8 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "_source" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteMethodRead (rt1) (arg0) "traverse" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [arg1])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (.str "") "join" (m8)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_source" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt1 rt6 rt13 arg0 m3 arg1 call5 m8 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hgm_8 hga_9 hcall_1 hp_13
  let rt2 := rt1
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib__ast_unparse_py_Unparser_visit_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt10 rt13 arg0 m3 .null arg1 call5 m8 .null a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_config_py__handle_existing_loggers_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "logging" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_config_py__handle_existing_loggers_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (arg3 : Val) (m11 : Val) (call13 : Val) (arg4 : Val) (arg1 : Val) (arg2 : Val) (arg5 : Val) (arg6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler___init___code k_3)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Handler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg3) "upper" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteContains (rt14) (k_3) (call13) true) →
    (ConcreteTruthy (rt14) (arg4) true) →
    (ConcreteAttrWrite (rt14) (rt19) (arg0) "host" (arg1)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "url" (arg2)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "method" (call13)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "secure" (arg4)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "credentials" (arg5)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "context" (arg6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt9 rt14 rt19 rt20 rt21 rt22 rt23 rt24 k_3 g1 a4 m6 arg0 call8 arg3 m11 call13 arg4 arg1 arg2 arg5 arg6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hga_8 hgm_9 hcall_0 hp_13 hgm_14 hcall_1 hp_18 hp_19 hct_20 htr_21 hsa_22 hsa_23 hsa_24 hsa_25 hsa_26 hsa_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler___init___wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt14 rt16 rt18 rt19 rt20 rt21 rt22 rt23 rt24 k_3 g1 a4 m6 .null arg0 call8 arg3 m11 .null call13 arg4 arg1 arg2 arg5 arg6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt9 : Rt) (rt14 : Rt) (mod1 : Val) (arg0 : Val) (ev3 : Val) (g5 : Val) (m11 : Val) (arg1 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler_emit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.parse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt4) (arg0) "host" (ev3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 8 } (ev3) (rt4))) f "Exception" (g5)) →
    (checkExceptTypeValid (g5) (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 8 } (ev3) (rt4))) = .ok () rt7) →
    (givenMatches (ev3) 8 (g5) (rt7) = .ok true rt9) →
    (ConcreteMethodRead (rt9) (arg0) "handleError" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 8 } (ev3) (rt4)))) (rt14) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 8 } (ev3) (rt4)))) (rt14)).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt2 rt4 rt7 rt9 rt14 mod1 arg0 ev3 g5 m11 arg1 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgae_4 hlg_5 hp_6 hp_7 hgm_8 hcall_0 hp_12
  let rt6 := setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 8 } (ev3) (rt4))
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler_emit_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt10 rt14 mod1 arg0 ev3 g5 m11 .null arg1 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (k_1 : Val) (mod1 : Val) (arg2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler_getConnection_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "http.client" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt2) (arg2) false) →
    (ConcreteAttrRead2 (rt2) (mod1) "client" (a6)) →
    (ConcreteMethodRead (rt2) (a6) "HTTPConnection" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) (rt2) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt2 rt11 k_1 mod1 arg2 a6 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 htr_4 hga_5 hgm_6 hcall_0 hp_10 hp_11
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_HTTPHandler_getConnection_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 k_1 mod1 arg2 a6 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt22 : Rt) (rt24 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g16 : Val) (m19 : Val) (call21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_MemoryHandler_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "flushOnClose" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lock" (a6)) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (a6) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "target" (.none)) →
    (ConcreteGlobalRead (rt15) f "BufferingHandler" (g16)) →
    (ConcreteMethodRead (rt15) (g16) "close" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg0])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt9 rt12 rt14 rt15 rt22 rt24 arg0 a2 a6 sm7 sself8 sm10 sself11 call13 g16 m19 call21 call23 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hls_4 hls_5 hcall_0 hp_9 hsa_10 hlg_11 hgm_12 hcall_1 hp_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_MemoryHandler_close_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt18 rt22 rt24 arg0 a2 a6 sm7 sself8 sm10 sself11 call13 g16 m19 .null call21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg1 : Val) (arg0 : Val) (arg3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "queue" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "handlers" (arg3)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_thread" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "respect_handler_level" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg1 arg0 arg3 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 hsa_7
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg1 arg0 arg3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener_handle_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "prepare" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener_handle_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt18 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (callkw10 : Val) (m15 : Val) (call17 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener_start_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_thread" (a2)) →
    (a2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "threading" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "Thread" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_monitor" (a8)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [a8])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_thread" (callkw10)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (callkw10) "daemon" (.bool true)) →
    (ConcreteMethodRead (rt13) (callkw10) "start" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt11 rt12 rt13 rt18 k_2 arg0 a2 g3 a6 a8 callkw10 m15 call17 kw9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hsa_11 hp_12 hsa_13 hgm_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_QueueListener_start_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt13 rt14 rt18 k_2 arg0 a2 g3 a6 a8 callkw10 m15 .null call17 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt17 : Rt) (rt20 : Rt) (rt21 : Rt) (rt29 : Rt) (rt32 : Rt) (rt33 : Rt) (rt39 : Rt) (rt42 : Rt) (rt43 : Rt) (rt44 : Rt) (rt45 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g10 : Val) (arg1 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (g22 : Val) (arg5 : Val) (g24 : Val) (g26 : Val) (call28 : Val) (arg2 : Val) (g34 : Val) (arg3 : Val) (g36 : Val) (call38 : Val) (arg4 : Val) (arg6 : Val) (arg7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_SMTPHandler___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Handler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g10)) →
    (ConcreteGlobalRead (rt9) f "list" (g12)) →
    (ConcreteGlobalRead (rt9) f "tuple" (g14)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1, .ref (rt9).heap.size])) ([]) ({ rt9 with heap := (rt9).heap.push (.tuple ([g12, g14] : List Val).toArray) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteAttrWrite (rt17) (rt20) (arg0) "mailhost" (arg1)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "mailport" (.none)) →
    (ConcreteGlobalRead (rt21) f "isinstance" (g22)) →
    (ConcreteGlobalRead (rt21) f "list" (g24)) →
    (ConcreteGlobalRead (rt21) f "tuple" (g26)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg5, .ref (rt21).heap.size])) ([]) ({ rt21 with heap := (rt21).heap.push (.tuple ([g24, g26] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteTruthy (rt29) (call28) false) →
    (ConcreteAttrWrite (rt29) (rt32) (arg0) "username" (.none)) →
    (ConcreteAttrWrite (rt32) (rt33) (arg0) "fromaddr" (arg2)) →
    (ConcreteGlobalRead (rt33) f "isinstance" (g34)) →
    (ConcreteGlobalRead (rt33) f "str" (g36)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [arg3, g36])) ([]) (rt33) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteTruthy (rt39) (call38) false) →
    (ConcreteAttrWrite (rt39) (rt42) (arg0) "toaddrs" (arg3)) →
    (ConcreteAttrWrite (rt42) (rt43) (arg0) "subject" (arg4)) →
    (ConcreteAttrWrite (rt43) (rt44) (arg0) "secure" (arg6)) →
    (ConcreteAttrWrite (rt44) (rt45) (arg0) "timeout" (arg7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt9 rt17 rt20 rt21 rt29 rt32 rt33 rt39 rt42 rt43 rt44 rt45 g1 a4 m6 arg0 call8 g10 arg1 g12 g14 call16 g22 arg5 g24 g26 call28 arg2 g34 arg3 g36 call38 arg4 arg6 arg7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hga_9 hgm_10 hcall_0 hp_14 hlg_15 hlg_16 hlg_17 hcall_1 hp_21 htr_22 hsa_23 hsa_24 hlg_25 hlg_26 hlg_27 hcall_2 hp_31 htr_32 hsa_33 hsa_34 hlg_35 hlg_36 hcall_3 hp_40 htr_41 hsa_42 hsa_43 hsa_44 hsa_45
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt31 := rt29
  let rt35 := rt33
  let rt37 := rt35
  let rt41 := rt39
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_SMTPHandler___init___wp.2.2.2.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt33 rt35 rt37 rt39 rt41 rt42 rt43 rt44 rt45 g1 a4 m6 .null arg0 call8 g10 arg1 g12 g14 call16 g22 arg5 g24 g26 call28 arg2 g34 arg3 g36 call38 arg4 arg6 arg7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_41) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_43) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_44) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg2 : Val) (g11 : Val) (call13 : Val) (res17 : Val) (res19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_SysLogHandler_encodePriority_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "str" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg2, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteBinOp2 (rt14) 3 (arg1) (Val.int 3) (res17)) →
    (ConcreteBinOp2 (rt14) 7 (res17) (arg2) (res19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (res19) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt6 rt14 g1 arg1 g3 call5 g9 arg2 g11 call13 res17 res19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hbo_16 hbo_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_SysLogHandler_encodePriority_wp.2.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 g1 arg1 g3 call5 g9 arg2 g11 call13 res17 res19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt26 : Rt) (rt41 : Rt) (rt45 : Rt) (rt50 : Rt) (rt51 : Rt) (rt60 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (call9 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (res15 : Val) (a18 : Val) (g21 : Val) (a24 : Val) (call25 : Val) (m28 : Val) (a31 : Val) (res32 : Val) (g34 : Val) (a37 : Val) (a39 : Val) (call40 : Val) (res42 : Val) (call44 : Val) (m47 : Val) (call49 : Val) (g52 : Val) (a55 : Val) (m57 : Val) (call59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_TimedRotatingFileHandler_doRollover_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "time" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "rolloverAt" (a12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "interval" (a14)) →
    (ConcreteBinOp2 (rt10) 10 (a12) (a14) (res15)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "utc" (a18)) →
    (ConcreteTruthy (rt10) (a18) true) →
    (ConcreteGlobalRead (rt10) f "time" (g21)) →
    (ConcreteAttrRead2 (rt10) (g21) "gmtime" (a24)) →
    (ConcreteExtCall2 ext (a24) ((withSelf (.null) [res15])) ([]) (rt10) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt26) (arg0) "rotation_filename" (m28)) →
    (ConcreteAttrRead2 (rt26) (arg0) "baseFilename" (a31)) →
    (ConcreteBinOp2 (rt26) 0 (a31) (.str ".") (res32)) →
    (ConcreteGlobalRead (rt26) f "time" (g34)) →
    (ConcreteAttrRead2 (rt26) (g34) "strftime" (a37)) →
    (ConcreteAttrRead2 (rt26) (arg0) "suffix" (a39)) →
    (ConcreteExtCall2 ext (a37) ((withSelf (.null) [a39, call25])) ([]) (rt26) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteBinOp2 (rt41) 0 (res32) (call40) (res42)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [res42])) ([]) (rt41) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt45) (arg0) "computeRollover" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [call9])) ([]) (rt45) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteAttrWrite (rt50) (rt51) (arg0) "rolloverAt" (call49)) →
    (ConcreteGlobalRead (rt51) f "os" (g52)) →
    (ConcreteAttrRead2 (rt51) (g52) "path" (a55)) →
    (ConcreteMethodRead (rt51) (a55) "exists" (m57)) →
    (ConcreteExtCall2 ext (m57) ((withSelf (.null) [call44])) ([]) (rt51) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteTruthy (rt60) (call59) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt8 rt10 rt26 rt41 rt45 rt50 rt51 rt60 g1 g3 a6 call7 call9 arg0 a12 a14 res15 a18 g21 a24 call25 m28 a31 res32 g34 a37 a39 call40 res42 call44 m47 call49 g52 a55 m57 call59 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hga_13 hga_14 hbo_15 hp_16 hga_17 htr_18 hlg_19 hga_20 hcall_2 hp_24 hp_25 hgm_26 hga_27 hbo_28 hlg_29 hga_30 hga_31 hcall_3 hp_35 hbo_36 hcall_4 hp_40 hp_41 hgm_42 hcall_5 hp_46 hsa_47 hlg_48 hga_49 hgm_50 hcall_6 hp_54 htr_55
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt22 := rt20
  let rt23 := rt22
  let rt27 := rt26
  let rt30 := rt27
  let rt33 := rt30
  let rt35 := rt33
  let rt36 := rt35
  let rt38 := rt36
  let rt43 := rt41
  let rt46 := rt45
  let rt53 := rt51
  let rt54 := rt53
  let rt56 := rt54
  let rt62 := rt60
  have hw := (PyLean.Bytecode.Wave17l.w17l_Lib_logging_handlers_py_TimedRotatingFileHandler_doRollover_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt27 rt30 rt33 rt35 rt36 rt38 rt41 rt43 rt45 rt46 rt50 rt51 rt53 rt54 rt56 rt60 rt62 g1 g3 a6 call7 call9 arg0 a12 a14 res15 a18 g21 a24 call25 m28 .null a31 res32 g34 a37 a39 call40 res42 call44 m47 .null call49 g52 a55 m57 .null call59
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_54 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, b_70_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard97_bridge_count : Nat := 71
def shard97_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard97_bridge_thm : shard97_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-97"
    pyFile := "Lib/gzip.py"
    pyFns := ["libBridgesExt_shard_97"]
    statement := "ConcreteBridgeExt2 bridges for 71 real Lib functions (44 ok, 27 err; 41 pure, 30 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt97.lean"
    status := .proven
    prop := ``shard97_bridge_spec
    thm := some ``shard97_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt97
