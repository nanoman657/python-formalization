import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpchannelsmodule.c:1344-1359` (`_channelref_find`). -/
def c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel : Nat) : CFunc :=
  { name := "_channelref_find"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1344
    lineEnd := 1359
    params := ["first", "cid", "pprev"]
    body := (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "ref" (.var "first")) (.seq (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "ref") "cid") (.var "cid")) .nop .nop) (.seq (.assignLocal "prev" (.var "ref")) (.assignLocal "ref" (.field (.var "ref") "next"))))) (.seq (.ifElse (.binop .ne (.var "pprev") (.int 0)) (.exprStmt (.var "prev")) .nop) (.ret (.var "ref")))))) }

def c_Modules__interpchannelsmodule_c__channelref_find_L1344_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_first : Nat) (a_cid : CVal) (a_pprev : CVal),
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "cid") a_cid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "cid") a_cid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "cid") a_cid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "cid") a_cid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn (fuel + 2)) [(CVal.ptr o_first), a_cid, a_pprev] h = (h.fields o_first "next")))

theorem c_Modules__interpchannelsmodule_c__channelref_find_L1344_thm : c_Modules__interpchannelsmodule_c__channelref_find_L1344_spec := by unfold c_Modules__interpchannelsmodule_c__channelref_find_L1344_spec c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1447-1473` (`_channels_add`). -/
def c_Modules__interpchannelsmodule_c__channels_add_L1447_fn : CFunc :=
  { name := "_channels_add"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1447
    lineEnd := 1473
    params := ["channels", "chan"]
    body := (.seq (.assignLocal "cid" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.callAssign "_cid" "_channels_next_id" [(.var "channels")]) (.seq (.ifElse (.binop .lt (.var "_cid") (.int 0)) (.assignLocal "cid" (.unop .neg (.int 9))) .nop) (.seq (.callAssign "ref" "_channelref_new" [(.var "_cid"), (.var "chan")]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) .nop .nop) (.seq (.assignField (.var "ref") "next" (.field (.var "channels") "head")) (.seq (.assignField (.var "channels") "head" (.var "ref")) (.seq (.assignField (.var "channels") "numopen" (.binop .add (.field (.var "channels") "numopen") (.int 1))) (.seq (.assignLocal "cid" (.var "_cid")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "cid"))))))))))))) }

def c_Modules__interpchannelsmodule_c__channels_add_L1447_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_chan : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channels_next_id" [(CVal.ptr o_channels)] s_1.2; let s_3 := defaultCEnv "_channelref_new" [s_2.1, a_chan] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_L1447_fn [(CVal.ptr o_channels), a_chan] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channels_next_id" [(CVal.ptr o_channels)] s_1.2; let s_3 := defaultCEnv "_channelref_new" [s_2.1, a_chan] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_L1447_fn [(CVal.ptr o_channels), a_chan] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channels_next_id" [(CVal.ptr o_channels)] s_1.2; let s_3 := defaultCEnv "_channelref_new" [s_2.1, a_chan] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_L1447_fn [(CVal.ptr o_channels), a_chan] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channels_next_id" [(CVal.ptr o_channels)] s_1.2; let s_3 := defaultCEnv "_channelref_new" [s_2.1, a_chan] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_L1447_fn [(CVal.ptr o_channels), a_chan] h = s_2.1)))

theorem c_Modules__interpchannelsmodule_c__channels_add_L1447_thm : c_Modules__interpchannelsmodule_c__channels_add_L1447_spec := by unfold c_Modules__interpchannelsmodule_c__channels_add_L1447_spec c_Modules__interpchannelsmodule_c__channels_add_L1447_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1562-1584` (`_channels_remove`). -/
def c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn : CFunc :=
  { name := "_channels_remove"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1562
    lineEnd := 1584
    params := ["channels", "cid", "pchan"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.ifElse (.binop .ne (.var "pchan") (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.assignLocal "prev" (.int 0)) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "res" (.unop .neg (.int 2))) .nop) (.seq (.exprStmt (.call "_channels_remove_ref" [(.var "channels"), (.var "ref"), (.var "prev"), (.var "pchan")])) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "res"))))))))))) }

def c_Modules__interpchannelsmodule_c__channels_remove_L1562_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_cid : CVal) (a_pchan : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn [(CVal.ptr o_channels), a_cid, a_pchan] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn [(CVal.ptr o_channels), a_cid, a_pchan] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn [(CVal.ptr o_channels), a_cid, a_pchan] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn [(CVal.ptr o_channels), a_cid, a_pchan] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channels_remove_L1562_thm : c_Modules__interpchannelsmodule_c__channels_remove_L1562_spec := by unfold c_Modules__interpchannelsmodule_c__channels_remove_L1562_spec c_Modules__interpchannelsmodule_c__channels_remove_L1562_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1587-1603` (`_channels_add_id_object`). -/
def c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_fn : CFunc :=
  { name := "_channels_add_id_object"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1587
    lineEnd := 1603
    params := ["channels", "cid"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "res" (.unop .neg (.int 2))) .nop) (.seq (.assignField (.var "ref") "objcount" (.binop .add (.field (.var "ref") "objcount") (.int 1))) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "res"))))))))) }

def c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_cid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_fn [(CVal.ptr o_channels), a_cid] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_fn [(CVal.ptr o_channels), a_cid] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_thm : c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_spec := by unfold c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_spec c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1606-1629` (`_channels_release_cid_object`). -/
def c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn : CFunc :=
  { name := "_channels_release_cid_object"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1606
    lineEnd := 1629
    params := ["channels", "cid"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.assignLocal "prev" (.int 0)) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) .nop .nop) (.seq (.assignField (.var "ref") "objcount" (.binop .sub (.field (.var "ref") "objcount") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "ref") "objcount") (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.exprStmt (.call "_channels_remove_ref" [(.var "channels"), (.var "ref"), (.var "prev"), (.unop .addr (.var "chan"))])) (.ifElse (.binop .ne (.var "chan") (.int 0)) (.exprStmt (.call "_channel_free" [(.var "chan")])) .nop))) .nop) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])))))))) }

def c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_cid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_channels_remove_ref" [(CVal.ptr o_channels), s_2.1, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))); let s_4 := defaultCEnv "PyThread_release_lock" [(s_3.2.fields o_channels "mutex")] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))) s_2.1 "objcount") (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [((setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))).fields o_channels "mutex")] (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))) s_2.1 "objcount") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_channels_remove_ref" [(CVal.ptr o_channels), s_2.1, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))); let s_4 := defaultCEnv "PyThread_release_lock" [(s_3.2.fields o_channels "mutex")] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))) s_2.1 "objcount") (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [((setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))).fields o_channels "mutex")] (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "objcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "objcount") (CVal.int 1))) s_2.1 "objcount") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn [(CVal.ptr o_channels), a_cid] h).exc = (s_3.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_thm : c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_spec := by unfold c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_spec c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1664-1676` (`_channels_clear_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel : Nat) : CFunc :=
  { name := "_channels_clear_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1664
    lineEnd := 1676
    params := ["channels", "interpid"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.assignLocal "ref" (.field (.var "channels") "head")) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "ref") "chan") (.int 0)) (.exprStmt (.call "_channel_clear_interpreter" [(.field (.var "ref") "chan"), (.var "interpid")])) .nop) (.assignLocal "ref" (.field (.var "ref") "next"))))) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")]))))) }

def c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_channels : Nat) (a_interpid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyThread_release_lock" [(s_1.2.fields o_channels "mutex")] s_1.2; (((evalBinOp .ne (s_1.2.fields o_channels "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channel_clear_interpreter" [(fieldVal s_1.2 (s_1.2.fields o_channels "head") "chan"), a_interpid] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [(s_2.2.fields o_channels "mutex")] s_2.2; (((evalBinOp .ne (s_1.2.fields o_channels "head") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_channels "head") "chan") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (s_1.2.fields o_channels "head") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyThread_release_lock" [(s_1.2.fields o_channels "mutex")] s_1.2; (((evalBinOp .ne (s_1.2.fields o_channels "head") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_channels "head") "chan") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_channels "head") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn (fuel + 2)) [(CVal.ptr o_channels), a_interpid] h).exc = (s_2.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_thm : c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_spec := by unfold c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_spec c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:519-528` (`_waiting_finish_releasing`). -/
def c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn (fuel : Nat) : CFunc :=
  { name := "_waiting_finish_releasing"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 519
    lineEnd := 528
    params := ["waiting"]
    body := (.whileLoop fuel (.binop .eq (.field (.var "waiting") "status") (.int 2)) (.exprStmt (.call "sched_yield" []))) }

def c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_waiting : Nat),
    (((evalBinOp .eq (h.fields o_waiting "status") (CVal.int 2))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn (fuel + 2)) [(CVal.ptr o_waiting)] h) = h)) ∧
    (let s_1 := defaultCEnv "sched_yield" [] h; (((evalBinOp .eq (h.fields o_waiting "status") (CVal.int 2))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_waiting "status") (CVal.int 2))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn (fuel + 2)) [(CVal.ptr o_waiting)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn (fuel + 2)) [(CVal.ptr o_waiting)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_thm : c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_spec c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:575-589` (`_channelitem_clear_data`). -/
def c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn : CFunc :=
  { name := "_channelitem_clear_data"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 575
    lineEnd := 589
    params := ["item", "removed"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "item") "data") (.int 0)) (.seq (.exprStmt (.call "_release_xid_data" [(.field (.var "item") "data"), (.binop .bor (.int 1) (.int 2))])) (.assignField (.var "item") "data" (.int 0))) .nop) (.ifElse (.binop .and (.binop .ne (.field (.var "item") "waiting") (.int 0)) (.var "removed")) (.seq (.ifElse (.binop .eq (.field (.field (.var "item") "waiting") "status") (.int 1)) (.exprStmt (.call "_waiting_release" [(.field (.var "item") "waiting"), (.int 0)])) .nop) (.assignField (.var "item") "waiting" (.int 0))) .nop)) }

def c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_removed : CVal),
    (let s_1 := defaultCEnv "_release_xid_data" [(h.fields o_item "data"), (evalBinOp .bor (CVal.int 1) (CVal.int 2))] h; let s_2 := defaultCEnv "_waiting_release" [((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting"), (CVal.int 0)] (s_1.2.setField o_item "data" (CVal.int 0)); (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne ((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = true → ((evalBinOp .eq (fieldVal (s_1.2.setField o_item "data" (CVal.int 0)) ((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting") "status") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields = ((s_2.2.setField o_item "waiting" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).exc = ((s_2.2.setField o_item "waiting" (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "_release_xid_data" [(h.fields o_item "data"), (evalBinOp .bor (CVal.int 1) (CVal.int 2))] h; (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne ((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = true → ((evalBinOp .eq (fieldVal (s_1.2.setField o_item "data" (CVal.int 0)) ((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting") "status") (CVal.int 1))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields = (((s_1.2.setField o_item "data" (CVal.int 0)).setField o_item "waiting" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).exc = (((s_1.2.setField o_item "data" (CVal.int 0)).setField o_item "waiting" (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "_release_xid_data" [(h.fields o_item "data"), (evalBinOp .bor (CVal.int 1) (CVal.int 2))] h; (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne ((s_1.2.setField o_item "data" (CVal.int 0)).fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields = ((s_1.2.setField o_item "data" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).exc = ((s_1.2.setField o_item "data" (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "_waiting_release" [(h.fields o_item "waiting"), (CVal.int 0)] h; (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (h.fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = true → ((evalBinOp .eq (fieldVal h (h.fields o_item "waiting") "status") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields = ((s_1.2.setField o_item "waiting" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).exc = ((s_1.2.setField o_item "waiting" (CVal.int 0))).exc))) ∧
    (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (h.fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = true → ((evalBinOp .eq (fieldVal h (h.fields o_item "waiting") "status") (CVal.int 1))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields o_item "waiting" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "waiting" → (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h).fields o_item f' = h.fields o_item f'))) ∧
    (((evalBinOp .ne (h.fields o_item "data") (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (h.fields o_item "waiting") (CVal.int 0)) a_removed)).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn [(CVal.ptr o_item), a_removed] h) = h))

theorem c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_thm : c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_spec c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:619-626` (`_channelitem_free_all`). -/
def c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn (fuel : Nat) : CFunc :=
  { name := "_channelitem_free_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 619
    lineEnd := 626
    params := ["item"]
    body := (.whileLoop fuel (.binop .ne (.var "item") (.int 0)) (.seq (.assignLocal "last" (.var "item")) (.seq (.assignLocal "item" (.field (.var "item") "next")) (.exprStmt (.call "_channelitem_free" [(.var "last")]))))) }

def c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_item : Nat),
    (((evalBinOp .ne (CVal.ptr o_item) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn (fuel + 2)) [(CVal.ptr o_item)] h) = h)) ∧
    (let s_1 := defaultCEnv "_channelitem_free" [(CVal.ptr o_item)] h; (((evalBinOp .ne (CVal.ptr o_item) (CVal.int 0))).truthy = true → ((evalBinOp .ne (h.fields o_item "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn (fuel + 2)) [(CVal.ptr o_item)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn (fuel + 2)) [(CVal.ptr o_item)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_thm : c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_spec c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:644-669` (`_channelitem_clear_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn : CFunc :=
  { name := "_channelitem_clear_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 644
    lineEnd := 669
    params := ["item"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "item") "interpid") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "item") "data") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "item") "unboundop") (.int 1))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "item") "data") "interpid") (.field (.var "item") "interpid"))])) (.switch (.field (.var "item") "unboundop") [(1, (.ret (.int 1))), (2, (.ret (.int 0)))] (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "not reachable")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn [(CVal.ptr o_item)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (h.fields o_item "unboundop") = CVal.int 1 → (callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn [(CVal.ptr o_item)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (h.fields o_item "unboundop") = CVal.int 2 → (callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn [(CVal.ptr o_item)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (∀ k ∈ [1, 2], (h.fields o_item "unboundop") ≠ CVal.int k) → (callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn [(CVal.ptr o_item)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_thm : c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_spec c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:709-732` (`_channelqueue_put`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn : CFunc :=
  { name := "_channelqueue_put"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 709
    lineEnd := 732
    params := ["queue", "interpid", "data", "waiting", "unboundop"]
    body := (.seq (.callAssign "item" "_channelitem_new" [(.var "interpid"), (.var "data"), (.var "waiting"), (.var "unboundop")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "queue") "count" (.binop .add (.field (.var "queue") "count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "queue") "first") (.int 0)) (.assignField (.var "queue") "first" (.var "item")) (.assignField (.field (.var "queue") "last") "next" (.var "item"))) (.seq (.assignField (.var "queue") "last" (.var "item")) (.seq (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.exprStmt (.call "_waiting_acquire" [(.var "waiting")])) .nop) (.ret (.int 0)))))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_put_L709_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_interpid : CVal) (a_data : CVal) (a_waiting : CVal) (a_unboundop : CVal),
    (let s_1 := defaultCEnv "_channelitem_new" [a_interpid, a_data, a_waiting, a_unboundop] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn [(CVal.ptr o_queue), a_interpid, a_data, a_waiting, a_unboundop] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_channelitem_new" [a_interpid, a_data, a_waiting, a_unboundop] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_1.2.setField o_queue "count" (evalBinOp .add (s_1.2.fields o_queue "count") (CVal.int 1))).fields o_queue "first") (CVal.int 0))).truthy = true → ((evalBinOp .ne a_waiting (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn [(CVal.ptr o_queue), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_channelitem_new" [a_interpid, a_data, a_waiting, a_unboundop] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_1.2.setField o_queue "count" (evalBinOp .add (s_1.2.fields o_queue "count") (CVal.int 1))).fields o_queue "first") (CVal.int 0))).truthy = true → ((evalBinOp .ne a_waiting (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn [(CVal.ptr o_queue), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_channelitem_new" [a_interpid, a_data, a_waiting, a_unboundop] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_1.2.setField o_queue "count" (evalBinOp .add (s_1.2.fields o_queue "count") (CVal.int 1))).fields o_queue "first") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_waiting (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn [(CVal.ptr o_queue), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_channelitem_new" [a_interpid, a_data, a_waiting, a_unboundop] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_1.2.setField o_queue "count" (evalBinOp .add (s_1.2.fields o_queue "count") (CVal.int 1))).fields o_queue "first") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_waiting (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn [(CVal.ptr o_queue), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channelqueue_put_L709_thm : c_Modules__interpchannelsmodule_c__channelqueue_put_L709_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_put_L709_spec c_Modules__interpchannelsmodule_c__channelqueue_put_L709_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:878-885` (`_channelend_free_all`). -/
def c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn (fuel : Nat) : CFunc :=
  { name := "_channelend_free_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 878
    lineEnd := 885
    params := ["end"]
    body := (.whileLoop fuel (.binop .ne (.var "end") (.int 0)) (.seq (.assignLocal "last" (.var "end")) (.seq (.assignLocal "end" (.field (.var "end") "next")) (.exprStmt (.call "_channelend_free" [(.var "last")]))))) }

def c_Modules__interpchannelsmodule_c__channelend_free_all_L878_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_end : Nat),
    (((evalBinOp .ne (CVal.ptr o_end) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn (fuel + 2)) [(CVal.ptr o_end)] h) = h)) ∧
    (let s_1 := defaultCEnv "_channelend_free" [(CVal.ptr o_end)] h; (((evalBinOp .ne (CVal.ptr o_end) (CVal.int 0))).truthy = true → ((evalBinOp .ne (h.fields o_end "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn (fuel + 2)) [(CVal.ptr o_end)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn (fuel + 2)) [(CVal.ptr o_end)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channelend_free_all_L878_thm : c_Modules__interpchannelsmodule_c__channelend_free_all_L878_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_free_all_L878_spec c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1739-1756` (`channel_create`). -/
def c_Modules__interpchannelsmodule_c_channel_create_L1739_fn : CFunc :=
  { name := "channel_create"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1739
    lineEnd := 1756
    params := ["channels", "defaults"]
    body := (.seq (.callAssign "mutex" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "mutex") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "chan" "_channel_new" [(.var "mutex"), (.var "defaults")]) (.seq (.ifElse (.binop .eq (.var "chan") (.int 0)) (.seq (.exprStmt (.call "PyThread_free_lock" [(.var "mutex")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "cid" "_channels_add" [(.var "channels"), (.var "chan")]) (.seq (.ifElse (.binop .lt (.var "cid") (.int 0)) (.exprStmt (.call "_channel_free" [(.var "chan")])) .nop) (.ret (.var "cid")))))))) }

def c_Modules__interpchannelsmodule_c_channel_create_L1739_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_defaults : CVal),
    (let s_1 := defaultCEnv "PyThread_allocate_lock" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channel_create_L1739_fn [a_channels, a_defaults] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_channel_create_L1739_fn [a_channels, a_defaults] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyThread_allocate_lock" [] h; let s_2 := defaultCEnv "_channel_new" [s_1.1, a_defaults] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_create_L1739_fn [a_channels, a_defaults] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyThread_allocate_lock" [] h; let s_2 := defaultCEnv "_channel_new" [s_1.1, a_defaults] s_1.2; let s_3 := defaultCEnv "_channels_add" [a_channels, s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_create_L1739_fn [a_channels, a_defaults] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyThread_allocate_lock" [] h; let s_2 := defaultCEnv "_channel_new" [s_1.1, a_defaults] s_1.2; let s_3 := defaultCEnv "_channels_add" [a_channels, s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_create_L1739_fn [a_channels, a_defaults] h = s_3.1)))

theorem c_Modules__interpchannelsmodule_c_channel_create_L1739_thm : c_Modules__interpchannelsmodule_c_channel_create_L1739_spec := by unfold c_Modules__interpchannelsmodule_c_channel_create_L1739_spec c_Modules__interpchannelsmodule_c_channel_create_L1739_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2014-2030` (`channel_is_associated`). -/
def c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_fn : CFunc :=
  { name := "channel_is_associated"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2014
    lineEnd := 2030
    params := ["channels", "cid", "interpid", "send"]
    body := (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.int 0), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) (.ifElse (.binop .and (.var "send") (.binop .ne (.field (.var "chan") "closing") (.int 0))) (.ret (.unop .neg (.int 3))) .nop)) (.seq (.callAssign "end" "_channelend_find" [(.ite (.var "send") (.field (.field (.var "chan") "ends") "send") (.field (.field (.var "chan") "ends") "recv")), (.var "interpid"), (.int 0)]) (.ret (.binop .and (.binop .ne (.var "end") (.int 0)) (.field (.var "end") "open"))))))) }

def c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_interpid : CVal) (a_send : CVal),
    (let s_1 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_fn [a_channels, a_cid, a_interpid, a_send] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_send (evalBinOp .ne (fieldVal s_1.2 (CVal.int 0) "closing") (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_fn [a_channels, a_cid, a_interpid, a_send] h = (evalUnOp .neg (CVal.int 3))))) ∧
    (let s_1 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_channelend_find" [(if (a_send).truthy then ((fieldVal s_1.2 (fieldVal s_1.2 (CVal.int 0) "ends") "send"), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (CVal.int 0) "ends") "recv"), s_1.2)).1, a_interpid, (CVal.int 0)] (if (a_send).truthy then ((fieldVal s_1.2 (fieldVal s_1.2 (CVal.int 0) "ends") "send"), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (CVal.int 0) "ends") "recv"), s_1.2)).2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_send (evalBinOp .ne (fieldVal s_1.2 (CVal.int 0) "closing") (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_fn [a_channels, a_cid, a_interpid, a_send] h = (evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (fieldVal s_2.2 s_2.1 "open")))))

theorem c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_thm : c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_spec := by unfold c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_spec c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2313-2344` (`channel_id_converter`). -/
def c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn : CFunc :=
  { name := "channel_id_converter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2313
    lineEnd := 2344
    params := ["arg", "ptr"]
    body := (.seq (.assignLocal "end" (.int 0)) (.seq (.assignLocal "data" (.var "ptr")) (.seq (.callAssign "state" "get_module_state" [(.field (.var "data") "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "arg"), (.field (.var "state") "ChannelIDType")]) (.seq (.assignLocal "cid" (.field (.var "arg") "cid")) (.assignLocal "end" (.field (.var "arg") "end"))) (.ifElse (.call "PyIndex_Check" [(.var "arg")]) (.seq (.callAssign "cid" "PyLong_AsLongLong" [(.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "cid") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ifElse (.binop .lt (.var "cid") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "channel ID must be a non-negative int, got %R"), (.var "arg")])) (.ret (.int 0))) .nop))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "channel ID must be an int, got %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_name")])) (.ret (.int 0))))) (.seq (.assignField (.var "data") "cid" (.var "cid")) (.seq (.assignField (.var "data") "end" (.var "end")) (.ret (.int 1))))))))) }

def c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat) (o_ptr : Nat),
    (let s_1 := defaultCEnv "get_module_state" [(h.fields o_ptr "module")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_arg), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [(h.fields o_ptr "module")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_arg), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] s_2.2; let s_4 := defaultCEnv "PyLong_AsLongLong" [(CVal.ptr o_arg)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [(h.fields o_ptr "module")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_arg), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] s_2.2; let s_4 := defaultCEnv "PyLong_AsLongLong" [(CVal.ptr o_arg)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [(h.fields o_ptr "module")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_arg), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] s_2.2; let s_4 := defaultCEnv "PyLong_AsLongLong" [(CVal.ptr o_arg)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [(h.fields o_ptr "module")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_arg), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] s_2.2; ((s_2.1).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_thm : c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_spec := by unfold c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_spec c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2347-2374` (`newchannelid`). -/
def c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn : CFunc :=
  { name := "newchannelid"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2347
    lineEnd := 2374
    params := ["cls", "cid", "end", "channels", "force", "resolve", "res"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.callAssign "self" "_PyObject_New" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "cid" (.var "cid")) (.seq (.assignField (.var "self") "end" (.var "end")) (.seq (.assignField (.var "self") "resolve" (.var "resolve")) (.seq (.assignField (.var "self") "channels" (.var "channels")) (.seq (.callAssign "err" "_channels_add_id_object" [(.var "channels"), (.var "cid")]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ifElse (.binop .and (.var "force") (.binop .eq (.var "err") (.unop .neg (.int 2)))) (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.var "err")))) .nop) (.seq (.exprStmt (.var "self")) (.ret (.int 0)))))))))))) }

def c_Modules__interpchannelsmodule_c_newchannelid_L2347_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_cid : CVal) (a_end : CVal) (a_channels : CVal) (a_force : CVal) (a_resolve : CVal) (a_res : CVal),
    (let s_1 := defaultCEnv "_PyObject_New" [a_cls] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn [a_cls, a_cid, a_end, a_channels, a_force, a_resolve, a_res] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_New" [a_cls] h; let s_2 := defaultCEnv "_channels_add_id_object" [a_channels, a_cid] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "cid" a_cid) s_1.1 "end" a_end) s_1.1 "resolve" a_resolve) s_1.1 "channels" a_channels); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and a_force (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 2))))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn [a_cls, a_cid, a_end, a_channels, a_force, a_resolve, a_res] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_New" [a_cls] h; let s_2 := defaultCEnv "_channels_add_id_object" [a_channels, a_cid] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "cid" a_cid) s_1.1 "end" a_end) s_1.1 "resolve" a_resolve) s_1.1 "channels" a_channels); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and a_force (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 2))))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn [a_cls, a_cid, a_end, a_channels, a_force, a_resolve, a_res] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_New" [a_cls] h; let s_2 := defaultCEnv "_channels_add_id_object" [a_channels, a_cid] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "cid" a_cid) s_1.1 "end" a_end) s_1.1 "resolve" a_resolve) s_1.1 "channels" a_channels); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn [a_cls, a_cid, a_end, a_channels, a_force, a_resolve, a_res] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_newchannelid_L2347_thm : c_Modules__interpchannelsmodule_c_newchannelid_L2347_spec := by unfold c_Modules__interpchannelsmodule_c_newchannelid_L2347_spec c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2635-2661` (`_channelid_shared`). -/
def c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn : CFunc :=
  { name := "_channelid_shared"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2635
    lineEnd := 2661
    params := ["tstate", "obj", "data"]
    body := (.seq (.callAssign "st" "_get_current_module_state" []) (.seq (.ifElse (.binop .eq (.var "st") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_IsInstance" [(.var "obj"), (.field (.var "st") "ChannelIDType")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'_id' attribute must be an %N object, not %T"), (.field (.var "st") "ChannelIDType"), (.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyXIData_InitWithSize" [(.var "data"), (.field (.var "tstate") "interp"), (.opaque "sizeof_struct__channelid_xid" []), (.var "obj"), (.var "_channelid_from_xid")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "xid" (.field (.var "data") "data")) (.seq (.assignLocal "cidobj" (.var "obj")) (.seq (.assignField (.var "xid") "cid" (.field (.var "cidobj") "cid")) (.seq (.assignField (.var "xid") "end" (.field (.var "cidobj") "end")) (.seq (.assignField (.var "xid") "resolve" (.field (.var "cidobj") "resolve")) (.ret (.int 0))))))))))) }

def c_Modules__interpchannelsmodule_c__channelid_shared_L2635_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_obj : Nat) (o_data : Nat),
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "PyObject_IsInstance" [(CVal.ptr o_obj), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), (CVal.ptr o_data)] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "PyObject_IsInstance" [(CVal.ptr o_obj), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "_PyXIData_InitWithSize" [(CVal.ptr o_data), (s_2.2.fields o_tstate "interp"), (CVal.opaque "sizeof_struct__channelid_xid" []), (CVal.ptr o_obj), CVal.null] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "PyObject_IsInstance" [(CVal.ptr o_obj), (fieldVal s_1.2 s_1.1 "ChannelIDType")] s_1.2; let s_3 := defaultCEnv "_PyXIData_InitWithSize" [(CVal.ptr o_data), (s_2.2.fields o_tstate "interp"), (CVal.opaque "sizeof_struct__channelid_xid" []), (CVal.ptr o_obj), CVal.null] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channelid_shared_L2635_thm : c_Modules__interpchannelsmodule_c__channelid_shared_L2635_spec := by unfold c_Modules__interpchannelsmodule_c__channelid_shared_L2635_spec c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2664-2694` (`channelid_end`). -/
def c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn : CFunc :=
  { name := "channelid_end"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2664
    lineEnd := 2694
    params := ["self", "end"]
    body := (.seq (.assignLocal "force" (.int 1)) (.seq (.assignLocal "cidobj" (.var "self")) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.seq (.assignLocal "obj" (.int 0)) (.seq (.callAssign "err" "newchannelid" [(.call "__cwp_Py_TYPE" [(.var "self")]), (.field (.var "cidobj") "cid"), (.unop .deref (.var "end")), (.field (.var "cidobj") "channels"), (.var "force"), (.field (.var "cidobj") "resolve"), (.unop .addr (.var "obj"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "obj") (.int 0))])) (.seq (.callAssign "mod" "get_module_from_type" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "handle_channel_error" [(.var "err"), (.var "mod"), (.field (.var "cidobj") "cid")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0))))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "obj") (.int 0))])) (.ret (.var "obj")))))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "cidobj") "end") (.int 1)) (.ret (.call "PyUnicode_InternFromString" [(.str "send")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "cidobj") "end") (.unop .neg (.int 1))) (.ret (.call "PyUnicode_InternFromString" [(.str "recv")])) .nop) (.ret (.call "PyUnicode_InternFromString" [(.str "both")]))))))) }

def c_Modules__interpchannelsmodule_c_channelid_end_L2664_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_end : CVal),
    (let s_1 := defaultCEnv "newchannelid" [(h.fields o_self "__type__"), (h.fields o_self "cid"), (evalUnOp .deref a_end), (h.fields o_self "channels"), (CVal.int 1), (h.fields o_self "resolve"), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "get_module_from_type" [(s_1.2.fields o_self "__type__")] s_1.2; (((evalBinOp .ne a_end (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "newchannelid" [(h.fields o_self "__type__"), (h.fields o_self "cid"), (evalUnOp .deref a_end), (h.fields o_self "channels"), (CVal.int 1), (h.fields o_self "resolve"), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "get_module_from_type" [(s_1.2.fields o_self "__type__")] s_1.2; (((evalBinOp .ne a_end (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "newchannelid" [(h.fields o_self "__type__"), (h.fields o_self "cid"), (evalUnOp .deref a_end), (h.fields o_self "channels"), (CVal.int 1), (h.fields o_self "resolve"), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .ne a_end (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_InternFromString" [(CVal.str "send")] h; (((evalBinOp .ne a_end (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "end") (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_InternFromString" [(CVal.str "recv")] h; (((evalBinOp .ne a_end (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "end") (CVal.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_self "end") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_InternFromString" [(CVal.str "both")] h; (((evalBinOp .ne a_end (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "end") (CVal.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_self "end") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn [(CVal.ptr o_self), a_end] h = s_1.1)))

theorem c_Modules__interpchannelsmodule_c_channelid_end_L2664_thm : c_Modules__interpchannelsmodule_c_channelid_end_L2664_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_end_L2664_spec c_Modules__interpchannelsmodule_c_channelid_end_L2664_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2759-2787` (`_get_current_channelend_type`). -/
def c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn : CFunc :=
  { name := "_get_current_channelend_type"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2759
    lineEnd := 2787
    params := ["end"]
    body := (.seq (.callAssign "state" "_get_current_module_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "end") (.int 1)) (.assignLocal "cls" (.field (.var "state") "send_channel_type")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "end") (.unop .neg (.int 1)))])) (.assignLocal "cls" (.field (.var "state") "recv_channel_type")))) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.seq (.ifElse (.binop .lt (.call "ensure_highlevel_module_loaded" []) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "end") (.int 1)) (.assignLocal "cls" (.field (.var "state") "send_channel_type")) (.assignLocal "cls" (.field (.var "state") "recv_channel_type"))) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cls") (.int 0))])))) .nop) (.ret (.var "cls")))))) }

def c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_spec : Prop :=
  ∀ (h : CHeap) (a_end : CVal),
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "ensure_highlevel_module_loaded" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "send_channel_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "ensure_highlevel_module_loaded" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "send_channel_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (fieldVal s_2.2 s_1.1 "send_channel_type")))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "send_channel_type") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (fieldVal s_1.2 s_1.1 "send_channel_type")))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "ensure_highlevel_module_loaded" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "recv_channel_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; let s_2 := defaultCEnv "ensure_highlevel_module_loaded" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "recv_channel_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (fieldVal s_2.2 s_1.1 "recv_channel_type")))) ∧
    (let s_1 := defaultCEnv "_get_current_module_state" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_end (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "recv_channel_type") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn [a_end] h = (fieldVal s_1.2 s_1.1 "recv_channel_type"))))

theorem c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_thm : c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_spec := by unfold c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_spec c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3360-3391` (`channelsmod_release`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_fn : CFunc :=
  { name := "channelsmod_release"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3360
    lineEnd := 3391
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "send"), (.str "recv"), (.str "force")])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "send" (.int 0)) (.seq (.assignLocal "recv" (.int 0)) (.seq (.assignLocal "force" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&|$ppp:channel_release"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "send"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.ifElse (.binop .and (.binop .eq (.var "send") (.int 0)) (.binop .eq (.var "recv") (.int 0))) (.seq (.assignLocal "send" (.int 1)) (.assignLocal "recv" (.int 1))) .nop) (.seq (.callAssign "err" "channel_release" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "send"), (.var "recv")]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_release"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_release"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "channel_release" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (CVal.int 1), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_release"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "channel_release" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (CVal.int 1), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_fn [a_self, a_args, a_kwds] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_thm : c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_spec c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3401-3421` (`channelsmod_get_count`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_fn : CFunc :=
  { name := "channelsmod_get_count"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3401
    lineEnd := 3421
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&:get_count"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.assignLocal "count" (.unop .neg (.int 1))) (.seq (.callAssign "err" "_channel_get_count" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "count"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "count") (.int 0))])) (.ret (.call "PyLong_FromSsize_t" [(.var "count")])))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_count"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_count"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "_channel_get_count" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_count"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "_channel_get_count" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; let s_4 := defaultCEnv "PyLong_FromSsize_t" [(evalUnOp .neg (CVal.int 1))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_fn [a_self, a_args, a_kwds] h = s_4.1)))

theorem c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_thm : c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_spec c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3429-3448` (`channelsmod_get_info`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_fn : CFunc :=
  { name := "channelsmod_get_info"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3429
    lineEnd := 3448
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&:_get_info"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.callAssign "err" "_channel_get_info" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "new_channel_info" [(.var "self"), (.unop .addr (.var "info"))])))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:_get_info"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:_get_info"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "_channel_get_info" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:_get_info"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "_channel_get_info" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; let s_4 := defaultCEnv "new_channel_info" [a_self, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_fn [a_self, a_args, a_kwds] h = s_4.1)))

theorem c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_thm : c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_spec c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3456-3477` (`channelsmod_get_channel_defaults`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_fn : CFunc :=
  { name := "channelsmod_get_channel_defaults"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3456
    lineEnd := 3477
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&:get_channel_defaults"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.assignLocal "defaults" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "err" "channel_get_defaults" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "defaults"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "Py_BuildValue" [(.str "ii"), (.field (.var "defaults") "unboundop"), (.field (.var "defaults") "fallback")]) (.ret (.var "res")))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_channel_defaults"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_channel_defaults"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "channel_get_defaults" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:get_channel_defaults"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "channel_get_defaults" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; let s_4 := defaultCEnv "Py_BuildValue" [(CVal.str "ii"), (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "unboundop"), (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "fallback")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_fn [a_self, a_args, a_kwds] h = s_4.1)))

theorem c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_thm : c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_spec c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3501-3527` (`channelsmod__register_end_types`). -/
def c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn : CFunc :=
  { name := "channelsmod__register_end_types"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3501
    lineEnd := 3527
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "send"), (.str "recv"), (.int 0)])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "OO:_register_end_types"), (.var "kwlist"), (.unop .addr (.var "send")), (.unop .addr (.var "recv"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "send")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected a type for 'send'")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "recv")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected a type for 'recv'")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "cls_send" (.var "send")) (.seq (.assignLocal "cls_recv" (.var "recv")) (.seq (.ifElse (.binop .lt (.call "set_channelend_types" [(.var "self"), (.var "cls_send"), (.var "cls_recv")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "OO:_register_end_types"), (CVal.opaque "init_list" [(CVal.str "send"), (CVal.str "recv"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "OO:_register_end_types"), (CVal.opaque "init_list" [(CVal.str "send"), (CVal.str "recv"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyType_Check" [CVal.null] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "OO:_register_end_types"), (CVal.opaque "init_list" [(CVal.str "send"), (CVal.str "recv"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyType_Check" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_Check" [CVal.null] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "OO:_register_end_types"), (CVal.opaque "init_list" [(CVal.str "send"), (CVal.str "recv"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyType_Check" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_Check" [CVal.null] s_2.2; let s_4 := defaultCEnv "set_channelend_types" [a_self, CVal.null, CVal.null] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "OO:_register_end_types"), (CVal.opaque "init_list" [(CVal.str "send"), (CVal.str "recv"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyType_Check" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_Check" [CVal.null] s_2.2; let s_4 := defaultCEnv "set_channelend_types" [a_self, CVal.null, CVal.null] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn [a_self, a_args, a_kwds] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_thm : c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_spec c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2790-2804` (`_channelend_from_xid`). -/
def c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_fn : CFunc :=
  { name := "_channelend_from_xid"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2790
    lineEnd := 2804
    params := ["data"]
    body := (.seq (.callAssign "cidobj" "_channelid_from_xid" [(.var "data")]) (.seq (.ifElse (.binop .eq (.var "cidobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "cls" "_get_current_channelend_type" [(.field (.var "cidobj") "end")]) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cidobj")])) (.ret (.int 0))) .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.var "cls"), (.var "cidobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cidobj")])) (.ret (.var "obj")))))))) }

def c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal),
    (let s_1 := defaultCEnv "_channelid_from_xid" [a_data] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_fn [a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_channelid_from_xid" [a_data] h; let s_2 := defaultCEnv "_get_current_channelend_type" [(fieldVal s_1.2 s_1.1 "end")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_fn [a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_channelid_from_xid" [a_data] h; let s_2 := defaultCEnv "_get_current_channelend_type" [(fieldVal s_1.2 s_1.1 "end")] s_1.2; let s_3 := defaultCEnv "PyObject_CallOneArg" [s_2.1, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_fn [a_data] h = s_3.1)))

theorem c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_thm : c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_spec c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2807-2820` (`_channelend_shared`). -/
def c_Modules__interpchannelsmodule_c__channelend_shared_L2807_fn : CFunc :=
  { name := "_channelend_shared"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2807
    lineEnd := 2820
    params := ["tstate", "obj", "data"]
    body := (.seq (.callAssign "cidobj" "PyObject_GetAttrString" [(.var "obj"), (.str "_id")]) (.seq (.ifElse (.binop .eq (.var "cidobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "_channelid_shared" [(.var "tstate"), (.var "cidobj"), (.var "data")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cidobj")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "data") "new_object" (.var "_channelend_from_xid")) (.ret (.int 0)))))))) }

def c_Modules__interpchannelsmodule_c__channelend_shared_L2807_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (o_data : Nat),
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_obj, (CVal.str "_id")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_shared_L2807_fn [a_tstate, a_obj, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_obj, (CVal.str "_id")] h; let s_2 := defaultCEnv "_channelid_shared" [a_tstate, s_1.1, (CVal.ptr o_data)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_shared_L2807_fn [a_tstate, a_obj, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_obj, (CVal.str "_id")] h; let s_2 := defaultCEnv "_channelid_shared" [a_tstate, s_1.1, (CVal.ptr o_data)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_shared_L2807_fn [a_tstate, a_obj, (CVal.ptr o_data)] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channelend_shared_L2807_thm : c_Modules__interpchannelsmodule_c__channelend_shared_L2807_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_shared_L2807_spec c_Modules__interpchannelsmodule_c__channelend_shared_L2807_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2871-2888` (`_globals_init`). -/
def c_Modules__interpchannelsmodule_c__globals_init_L2871_fn : CFunc :=
  { name := "_globals_init"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2871
    lineEnd := 2888
    params := []
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "_globals") "module_count") (.int 0))])) (.seq (.assignField (.var "_globals") "module_count" (.binop .add (.field (.var "_globals") "module_count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 1)) (.seq (.callAssign "mutex" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "mutex") (.int 0)) (.seq (.assignField (.var "_globals") "module_count" (.binop .sub (.field (.var "_globals") "module_count") (.int 1))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.ret (.unop .neg (.int 8))))) .nop) (.exprStmt (.call "_channels_init" [(.unop .addr (.field (.var "_globals") "channels")), (.var "mutex")])))) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.ret (.int 0))))))) }

def c_Modules__interpchannelsmodule_c__globals_init_L2871_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__globals_init_L2871_fn [] h = (evalUnOp .neg (CVal.int 8))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__globals_init_L2871_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__globals_init_L2871_fn [] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__globals_init_L2871_thm : c_Modules__interpchannelsmodule_c__globals_init_L2871_spec := by unfold c_Modules__interpchannelsmodule_c__globals_init_L2871_spec c_Modules__interpchannelsmodule_c__globals_init_L2871_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2891-2903` (`_globals_fini`). -/
def c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn : CFunc :=
  { name := "_globals_fini"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2891
    lineEnd := 2903
    params := []
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "_globals") "module_count") (.int 0))])) (.seq (.assignField (.var "_globals") "module_count" (.binop .sub (.field (.var "_globals") "module_count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 0)) (.seq (.exprStmt (.call "_channels_fini" [(.unop .addr (.field (.var "_globals") "channels")), (.unop .addr (.var "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mutex") (.int 0))])) (.exprStmt (.call "PyThread_free_lock" [(.var "mutex")])))) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])))))) }

def c_Modules__interpchannelsmodule_c__globals_fini_L2891_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "_channels_fini" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "channels")), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); let s_3 := defaultCEnv "PyThread_free_lock" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_3.2 CVal.null "mutex"))] s_3.2; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn [] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn [] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "mutex"))] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn [] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn [] h).exc = (s_2.2).exc)))

theorem c_Modules__interpchannelsmodule_c__globals_fini_L2891_thm : c_Modules__interpchannelsmodule_c__globals_fini_L2891_spec := by unfold c_Modules__interpchannelsmodule_c__globals_fini_L2891_spec c_Modules__interpchannelsmodule_c__globals_fini_L2891_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2978-2996` (`channelsmod_destroy`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_fn : CFunc :=
  { name := "channelsmod_destroy"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2978
    lineEnd := 2996
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&:channel_destroy"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.callAssign "err" "channel_destroy" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid")]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:channel_destroy"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:channel_destroy"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "channel_destroy" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&:channel_destroy"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "channel_destroy" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_fn [a_self, a_args, a_kwds] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_thm : c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_spec c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3307-3330` (`channelsmod_close`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_fn : CFunc :=
  { name := "channelsmod_close"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3307
    lineEnd := 3330
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "send"), (.str "recv"), (.str "force")])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "send" (.int 0)) (.seq (.assignLocal "recv" (.int 0)) (.seq (.assignLocal "force" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&|$ppp:channel_close"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "send"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.callAssign "err" "channel_close" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.binop .sub (.var "send") (.var "recv")), (.var "force")]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_close"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_close"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "channel_close" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalBinOp .sub (CVal.int 0) (CVal.int 0)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$ppp:channel_close"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "channel_close" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "channels")), (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid"), (evalBinOp .sub (CVal.int 0) (CVal.int 0)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "handle_channel_error" [s_2.1, a_self, (fieldVal s_1.2 (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]) "cid")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_fn [a_self, a_args, a_kwds] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_thm : c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_spec c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1210-1227` (`context_setstatus_list`). -/
def c_Modules__decimal__decimal_c_context_setstatus_list_L1210_fn : CFunc :=
  { name := "context_setstatus_list"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1210
    lineEnd := 1227
    params := ["self", "value"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.seq (.callAssign "flags" "list_as_flags" [(.var "state"), (.var "value")]) (.seq (.ifElse (.binop .band (.var "flags") (.binop .bor (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.binop .shl (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.int 1)))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.ifElse (.unop .not (.call "mpd_qsetstatus" [(.var "ctx"), (.var "flags")])) (.ret (.call "runtime_error_int" [(.str "internal error in context_setstatus_list")])) .nop) (.ret (.int 0))))))) }

def c_Modules__decimal__decimal_c_context_setstatus_list_L1210_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_list_L1210_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; let s_3 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), s_2.1] s_2.2; let s_4 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_setstatus_list")] s_3.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_list_L1210_fn [(CVal.ptr o_self), a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; let s_3 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), s_2.1] s_2.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_list_L1210_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_context_setstatus_list_L1210_thm : c_Modules__decimal__decimal_c_context_setstatus_list_L1210_spec := by unfold c_Modules__decimal__decimal_c_context_setstatus_list_L1210_spec c_Modules__decimal__decimal_c_context_setstatus_list_L1210_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1230-1252` (`context_setstatus_dict`). -/
def c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn : CFunc :=
  { name := "context_setstatus_dict"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1230
    lineEnd := 1252
    params := ["self", "value"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "value"), (.field (.var "state") "PyDecSignalDict_Type")]) (.assignLocal "flags" (.unop .deref (.field (.var "value") "flags"))) (.seq (.callAssign "flags" "dict_as_flags" [(.var "state"), (.var "value")]) (.ifElse (.binop .band (.var "flags") (.binop .bor (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.binop .shl (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.int 1)))) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.ifElse (.unop .not (.call "mpd_qsetstatus" [(.var "ctx"), (.var "flags")])) (.ret (.call "runtime_error_int" [(.str "internal error in context_setstatus_dict")])) .nop) (.ret (.int 0)))))) }

def c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_value : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), (evalUnOp .deref (s_2.2.fields o_value "flags"))] s_2.2; let s_4 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_setstatus_dict")] s_3.2; ((s_2.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), (evalUnOp .deref (s_2.2.fields o_value "flags"))] s_2.2; ((s_2.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; let s_4 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_3.2.fields o_self "ctx")), s_3.1] s_3.2; let s_5 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_setstatus_dict")] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; let s_4 := defaultCEnv "mpd_qsetstatus" [(evalUnOp .addr (s_3.2.fields o_self "ctx")), s_3.1] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_thm : c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_spec := by unfold c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_spec c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1297-1313` (`context_getattr`). -/
def c_Modules__decimal__decimal_c_context_getattr_L1297_fn : CFunc :=
  { name := "context_getattr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1297
    lineEnd := 1313
    params := ["self", "name"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "traps")]) (.int 0)) (.seq (.assignLocal "retval" (.field (.var "self") "traps")) (.ret (.call "_Py_NewRef" [(.var "retval")]))) .nop) (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "flags")]) (.int 0)) (.seq (.assignLocal "retval" (.field (.var "self") "flags")) (.ret (.call "_Py_NewRef" [(.var "retval")]))) .nop)) .nop) (.ret (.call "PyObject_GenericGetAttr" [(.var "self"), (.var "name")]))) }

def c_Modules__decimal__decimal_c_context_getattr_L1297_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "traps")] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(s_3.2.fields o_self "traps")] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_getattr_L1297_fn [(CVal.ptr o_self), a_name] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "traps")] s_2.2; let s_4 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "flags")] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(s_4.2.fields o_self "flags")] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_getattr_L1297_fn [(CVal.ptr o_self), a_name] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "traps")] s_2.2; let s_4 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "flags")] s_3.2; let s_5 := defaultCEnv "PyObject_GenericGetAttr" [(CVal.ptr o_self), a_name] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_getattr_L1297_fn [(CVal.ptr o_self), a_name] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetAttr" [(CVal.ptr o_self), a_name] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_getattr_L1297_fn [(CVal.ptr o_self), a_name] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_context_getattr_L1297_thm : c_Modules__decimal__decimal_c_context_getattr_L1297_spec := by unfold c_Modules__decimal__decimal_c_context_getattr_L1297_spec c_Modules__decimal__decimal_c_context_getattr_L1297_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1570-1599` (`context_repr`). -/
def c_Modules__decimal__decimal_c_context_repr_L1570_fn : CFunc :=
  { name := "context_repr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1570
    lineEnd := 1599
    params := ["self"]
    body := (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.assignLocal "mem" (.int 121)) (.seq (.callAssign "n" "mpd_lsnprint_signals" [(.var "flags"), (.var "mem"), (.field (.var "ctx") "status"), (.var "dec_signal_string")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "n") (.int 0)) (.binop .ge (.var "n") (.var "mem"))) (.ret (.call "runtime_error_ptr" [(.str "internal error in context_repr")])) .nop) (.seq (.callAssign "n" "mpd_lsnprint_signals" [(.var "traps"), (.var "mem"), (.field (.var "ctx") "traps"), (.var "dec_signal_string")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "n") (.int 0)) (.binop .ge (.var "n") (.var "mem"))) (.ret (.call "runtime_error_ptr" [(.str "internal error in context_repr")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "Context(prec=%zd, rounding=%s, Emin=%zd, Emax=%zd, capitals=%d, clamp=%d, flags="), (.field (.var "ctx") "prec"), (.index (.var "mpd_round_string") (.field (.var "ctx") "round")), (.field (.var "ctx") "emin"), (.field (.var "ctx") "emax"), (.field (.var "self") "capitals"), (.field (.var "ctx") "clamp")])))))))) }

def c_Modules__decimal__decimal_c_context_repr_L1570_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "mpd_lsnprint_signals" [CVal.null, (CVal.int 121), (fieldVal h (evalUnOp .addr (h.fields o_self "ctx")) "status"), CVal.null] h; let s_2 := defaultCEnv "runtime_error_ptr" [(CVal.str "internal error in context_repr")] s_1.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .ge s_1.1 (CVal.int 121)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_repr_L1570_fn [(CVal.ptr o_self)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "mpd_lsnprint_signals" [CVal.null, (CVal.int 121), (fieldVal h (evalUnOp .addr (h.fields o_self "ctx")) "status"), CVal.null] h; let s_2 := defaultCEnv "mpd_lsnprint_signals" [CVal.null, (CVal.int 121), (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "ctx")) "traps"), CVal.null] s_1.2; let s_3 := defaultCEnv "runtime_error_ptr" [(CVal.str "internal error in context_repr")] s_2.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .ge s_1.1 (CVal.int 121)))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .ge s_2.1 (CVal.int 121)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_repr_L1570_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "mpd_lsnprint_signals" [CVal.null, (CVal.int 121), (fieldVal h (evalUnOp .addr (h.fields o_self "ctx")) "status"), CVal.null] h; let s_2 := defaultCEnv "mpd_lsnprint_signals" [CVal.null, (CVal.int 121), (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "ctx")) "traps"), CVal.null] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Context(prec=%zd, rounding=%s, Emin=%zd, Emax=%zd, capitals=%d, clamp=%d, flags="), (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "ctx")) "prec"), (indexVal s_2.2 CVal.null (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "ctx")) "round")), (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "ctx")) "emin"), (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "ctx")) "emax"), (s_2.2.fields o_self "capitals"), (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "ctx")) "clamp")] s_2.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .ge s_1.1 (CVal.int 121)))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .ge s_2.1 (CVal.int 121)))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_repr_L1570_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_context_repr_L1570_thm : c_Modules__decimal__decimal_c_context_repr_L1570_spec := by unfold c_Modules__decimal__decimal_c_context_repr_L1570_spec c_Modules__decimal__decimal_c_context_repr_L1570_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1725-1756` (`_decimal_Context___reduce___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_fn : CFunc :=
  { name := "_decimal_Context___reduce___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1725
    lineEnd := 1756
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.callAssign "flags" "signals_as_list" [(.var "state"), (.field (.var "ctx") "status")]) (.seq (.ifElse (.binop .eq (.var "flags") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "traps" "signals_as_list" [(.var "state"), (.field (.var "ctx") "traps")]) (.seq (.ifElse (.binop .eq (.var "traps") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flags")])) (.ret (.int 0))) .nop) (.seq (.callAssign "ret" "Py_BuildValue" [(.str "O(nsnniiOO)"), (.call "_Py_TYPE_impl" [(.var "self")]), (.field (.var "ctx") "prec"), (.index (.var "mpd_round_string") (.field (.var "ctx") "round")), (.field (.var "ctx") "emin"), (.field (.var "ctx") "emax"), (.field (.var "self") "capitals")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flags")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "traps")])) (.ret (.var "ret"))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "signals_as_list" [s_1.1, (fieldVal s_1.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "status")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "signals_as_list" [s_1.1, (fieldVal s_1.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "status")] s_1.2; let s_3 := defaultCEnv "signals_as_list" [s_1.1, (fieldVal s_2.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "traps")] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "signals_as_list" [s_1.1, (fieldVal s_1.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "status")] s_1.2; let s_3 := defaultCEnv "signals_as_list" [s_1.1, (fieldVal s_2.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "traps")] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "O(nsnniiOO)"), s_4.1, (fieldVal s_4.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "prec"), (indexVal s_4.2 CVal.null (fieldVal s_4.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "round")), (fieldVal s_4.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "emin"), (fieldVal s_4.2 (evalUnOp .addr (s_1.2.fields o_self "ctx")) "emax"), (s_4.2.fields o_self "capitals")] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_fn [(CVal.ptr o_self), a_cls] h = s_5.1)))

theorem c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_thm : c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_spec c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-interpchannelsmodule-c-channelref-find-L1344"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelref_find"]
    statement := "_channelref_find satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:1344-1359"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelref_find_L1344_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelref_find_L1344_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-add-L1447"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_add"]
    statement := "_channels_add satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1447-1473"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_add_L1447_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_add_L1447_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-remove-L1562"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_remove"]
    statement := "_channels_remove satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1562-1584"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_remove_L1562_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_remove_L1562_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-add-id-object-L1587"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_add_id_object"]
    statement := "_channels_add_id_object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1587-1603"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_add_id_object_L1587_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-release-cid-object-L1606"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_release_cid_object"]
    statement := "_channels_release_cid_object satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1606-1629"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_release_cid_object_L1606_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-clear-interpreter-L1664"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_clear_interpreter"]
    statement := "_channels_clear_interpreter satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:1664-1676"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-finish-releasing-L519"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_finish_releasing"]
    statement := "_waiting_finish_releasing satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:519-528"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-clear-data-L575"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_clear_data"]
    statement := "_channelitem_clear_data satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:575-589"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_clear_data_L575_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-free-all-L619"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_free_all"]
    statement := "_channelitem_free_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:619-626"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-clear-interpreter-L644"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_clear_interpreter"]
    statement := "_channelitem_clear_interpreter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:644-669"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_clear_interpreter_L644_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-put-L709"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_put"]
    statement := "_channelqueue_put satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:709-732"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_put_L709_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_put_L709_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-free-all-L878"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_free_all"]
    statement := "_channelend_free_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:878-885"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_free_all_L878_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_free_all_L878_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-create-L1739"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_create"]
    statement := "channel_create satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1739-1756"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_create_L1739_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_create_L1739_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-is-associated-L2014"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_is_associated"]
    statement := "channel_is_associated satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2014-2030"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_is_associated_L2014_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-id-converter-L2313"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_id_converter"]
    statement := "channel_id_converter satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2313-2344"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-newchannelid-L2347"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["newchannelid"]
    statement := "newchannelid satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2347-2374"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_newchannelid_L2347_spec
    thm := some ``c_Modules__interpchannelsmodule_c_newchannelid_L2347_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-shared-L2635"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelid_shared"]
    statement := "_channelid_shared satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2635-2661"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelid_shared_L2635_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelid_shared_L2635_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-end-L2664"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_end"]
    statement := "channelid_end satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2664-2694"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_end_L2664_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_end_L2664_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-current-channelend-type-L2759"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_get_current_channelend_type"]
    statement := "_get_current_channelend_type satisfies exact postconditions on all 7 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2759-2787"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_spec
    thm := some ``c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-release-L3360"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_release"]
    statement := "channelsmod_release satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3360-3391"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_release_L3360_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-get-count-L3401"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_get_count"]
    statement := "channelsmod_get_count satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3401-3421"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_get_count_L3401_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-get-info-L3429"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_get_info"]
    statement := "channelsmod_get_info satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3429-3448"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_get_info_L3429_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-get-channel-defaults-L3456"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_get_channel_defaults"]
    statement := "channelsmod_get_channel_defaults satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3456-3477"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_get_channel_defaults_L3456_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-register-end-types-L3501"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod__register_end_types"]
    statement := "channelsmod__register_end_types satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3501-3527"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-from-xid-L2790"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_from_xid"]
    statement := "_channelend_from_xid satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2790-2804"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_from_xid_L2790_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-shared-L2807"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_shared"]
    statement := "_channelend_shared satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2807-2820"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_shared_L2807_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_shared_L2807_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-globals-init-L2871"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_globals_init"]
    statement := "_globals_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2871-2888"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__globals_init_L2871_spec
    thm := some ``c_Modules__interpchannelsmodule_c__globals_init_L2871_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-globals-fini-L2891"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_globals_fini"]
    statement := "_globals_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2891-2903"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__globals_fini_L2891_spec
    thm := some ``c_Modules__interpchannelsmodule_c__globals_fini_L2891_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-destroy-L2978"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_destroy"]
    statement := "channelsmod_destroy satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2978-2996"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_destroy_L2978_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-close-L3307"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_close"]
    statement := "channelsmod_close satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3307-3330"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_close_L3307_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-setstatus-list-L1210"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_setstatus_list"]
    statement := "context_setstatus_list satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1210-1227"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_setstatus_list_L1210_spec
    thm := some ``c_Modules__decimal__decimal_c_context_setstatus_list_L1210_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-setstatus-dict-L1230"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_setstatus_dict"]
    statement := "context_setstatus_dict satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1230-1252"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_spec
    thm := some ``c_Modules__decimal__decimal_c_context_setstatus_dict_L1230_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-getattr-L1297"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_getattr"]
    statement := "context_getattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1297-1313"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_getattr_L1297_spec
    thm := some ``c_Modules__decimal__decimal_c_context_getattr_L1297_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-repr-L1570"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_repr"]
    statement := "context_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1570-1599"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_repr_L1570_spec
    thm := some ``c_Modules__decimal__decimal_c_context_repr_L1570_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-reduce-impl-L1725"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context___reduce___impl"]
    statement := "_decimal_Context___reduce___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1725-1756"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context___reduce___impl_L1725_thm }
]

end PyLean.CWP.CWave24b
