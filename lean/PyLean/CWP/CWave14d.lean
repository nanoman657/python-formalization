import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave14d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpchannelsmodule.c:932-941` (`_channelends_clear`). -/
def c_Modules__interpchannelsmodule_c__channelends_clear_L932_fn : CFunc :=
  { name := "_channelends_clear"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 932
    lineEnd := 941
    params := ["ends"]
    body := (.seq (.exprStmt (.call "_channelend_free_all" [(.field (.var "ends") "send")])) (.seq (.assignField (.var "ends") "send" (.int 0)) (.seq (.assignField (.var "ends") "numsendopen" (.int 0)) (.seq (.exprStmt (.call "_channelend_free_all" [(.field (.var "ends") "recv")])) (.seq (.assignField (.var "ends") "recv" (.int 0)) (.assignField (.var "ends") "numrecvopen" (.int 0))))))) }

def c_Modules__interpchannelsmodule_c__channelends_clear_L932_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_L932_fn [(.ptr o_ends)] h).fields = ((((defaultCEnv "_channelend_free_all" [((((defaultCEnv "_channelend_free_all" [(h.fields o_ends "send")] h).2.setField o_ends "send" (.int 0)).setField o_ends "numsendopen" (.int 0)).fields o_ends "recv")] (((defaultCEnv "_channelend_free_all" [(h.fields o_ends "send")] h).2.setField o_ends "send" (.int 0)).setField o_ends "numsendopen" (.int 0))).2.setField o_ends "recv" (.int 0)).setField o_ends "numrecvopen" (.int 0))).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_L932_fn [(.ptr o_ends)] h).exc = ((((defaultCEnv "_channelend_free_all" [((((defaultCEnv "_channelend_free_all" [(h.fields o_ends "send")] h).2.setField o_ends "send" (.int 0)).setField o_ends "numsendopen" (.int 0)).fields o_ends "recv")] (((defaultCEnv "_channelend_free_all" [(h.fields o_ends "send")] h).2.setField o_ends "send" (.int 0)).setField o_ends "numsendopen" (.int 0))).2.setField o_ends "recv" (.int 0)).setField o_ends "numrecvopen" (.int 0))).exc

theorem c_Modules__interpchannelsmodule_c__channelends_clear_L932_thm : c_Modules__interpchannelsmodule_c__channelends_clear_L932_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_clear_L932_spec c_Modules__interpchannelsmodule_c__channelends_clear_L932_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:944-948` (`_channelends_free`). -/
def c_Modules__interpchannelsmodule_c__channelends_free_L944_fn : CFunc :=
  { name := "_channelends_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 944
    lineEnd := 948
    params := ["ends"]
    body := (.seq (.exprStmt (.call "_channelends_clear" [(.var "ends")])) (.exprStmt (.call "PyMem_RawFree" [(.var "ends")]))) }

def c_Modules__interpchannelsmodule_c__channelends_free_L944_spec : Prop :=
  ∀ (h : CHeap) (a_ends : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_free_L944_fn [a_ends] h).fields = ((defaultCEnv "PyMem_RawFree" [a_ends] (defaultCEnv "_channelends_clear" [a_ends] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_free_L944_fn [a_ends] h).exc = ((defaultCEnv "PyMem_RawFree" [a_ends] (defaultCEnv "_channelends_clear" [a_ends] h).2).2).exc

theorem c_Modules__interpchannelsmodule_c__channelends_free_L944_thm : c_Modules__interpchannelsmodule_c__channelends_free_L944_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_free_L944_spec c_Modules__interpchannelsmodule_c__channelends_free_L944_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:999-1012` (`_channelends_is_open`). -/
def c_Modules__interpchannelsmodule_c__channelends_is_open_L999_fn : CFunc :=
  { name := "_channelends_is_open"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 999
    lineEnd := 1012
    params := ["ends"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "ends") "numsendopen") (.int 0)) (.binop .ne (.field (.var "ends") "numrecvopen") (.int 0))) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "ends") "send") (.int 0)) (.binop .eq (.field (.var "ends") "recv") (.int 0))) (.ret (.int 1)) .nop) (.ret (.int 0)))) }

def c_Modules__interpchannelsmodule_c__channelends_is_open_L999_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_ends "numsendopen") (.int 0)) (evalBinOp .ne (h.fields o_ends "numrecvopen") (.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_is_open_L999_fn [(.ptr o_ends)] h = (.int 1))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_ends "numsendopen") (.int 0)) (evalBinOp .ne (h.fields o_ends "numrecvopen") (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_ends "send") (.int 0)) (evalBinOp .eq (h.fields o_ends "recv") (.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_is_open_L999_fn [(.ptr o_ends)] h = (.int 1))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_ends "numsendopen") (.int 0)) (evalBinOp .ne (h.fields o_ends "numrecvopen") (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_ends "send") (.int 0)) (evalBinOp .eq (h.fields o_ends "recv") (.int 0)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_is_open_L999_fn [(.ptr o_ends)] h = (.int 0)))

theorem c_Modules__interpchannelsmodule_c__channelends_is_open_L999_thm : c_Modules__interpchannelsmodule_c__channelends_is_open_L999_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_is_open_L999_spec c_Modules__interpchannelsmodule_c__channelends_is_open_L999_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:1334-1341` (`_channelref_free`). -/
def c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn : CFunc :=
  { name := "_channelref_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1334
    lineEnd := 1341
    params := ["ref"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "ref") "chan") (.int 0)) (.exprStmt (.call "_channel_clear_closing" [(.field (.var "ref") "chan")])) .nop) (.exprStmt (.call "PyMem_RawFree" [(.var "ref")]))) }

def c_Modules__interpchannelsmodule_c__channelref_free_L1334_spec : Prop :=
  ∀ (h : CHeap) (o_ref : Nat),
    (((evalBinOp .ne (h.fields o_ref "chan") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn [(.ptr o_ref)] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] (defaultCEnv "_channel_clear_closing" [(h.fields o_ref "chan")] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn [(.ptr o_ref)] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] (defaultCEnv "_channel_clear_closing" [(h.fields o_ref "chan")] h).2).2).exc)) ∧
    (((evalBinOp .ne (h.fields o_ref "chan") (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn [(.ptr o_ref)] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] h).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn [(.ptr o_ref)] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] h).2).exc))

theorem c_Modules__interpchannelsmodule_c__channelref_free_L1334_thm : c_Modules__interpchannelsmodule_c__channelref_free_L1334_spec := by unfold c_Modules__interpchannelsmodule_c__channelref_free_L1334_spec c_Modules__interpchannelsmodule_c__channelref_free_L1334_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:1383-1395` (`_channels_fini`). -/
def c_Modules__interpchannelsmodule_c__channels_fini_L1383_fn : CFunc :=
  { name := "_channels_fini"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1383
    lineEnd := 1395
    params := ["channels", "p_mutex"]
    body := (.seq (.assignLocal "mutex" (.field (.var "channels") "mutex")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mutex") (.int 0))])) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "mutex"), (.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "channels") "numopen") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "channels") "head") (.int 0))])) (.seq (.exprStmt (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.exprStmt (.var "mutex"))))))))) }

def c_Modules__interpchannelsmodule_c__channels_fini_L1383_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_p_mutex : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_fini_L1383_fn [(.ptr o_channels), a_p_mutex] h).fields = ((defaultCEnv "PyThread_release_lock" [(h.fields o_channels "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (.int 1)] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_fini_L1383_fn [(.ptr o_channels), a_p_mutex] h).exc = ((defaultCEnv "PyThread_release_lock" [(h.fields o_channels "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (.int 1)] h).2).2).exc

theorem c_Modules__interpchannelsmodule_c__channels_fini_L1383_thm : c_Modules__interpchannelsmodule_c__channels_fini_L1383_spec := by unfold c_Modules__interpchannelsmodule_c__channels_fini_L1383_spec c_Modules__interpchannelsmodule_c__channels_fini_L1383_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:1760-1771` (`channel_destroy`). -/
def c_Modules__interpchannelsmodule_c_channel_destroy_L1760_fn : CFunc :=
  { name := "channel_destroy"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1760
    lineEnd := 1771
    params := ["channels", "cid"]
    body := (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_remove" [(.var "channels"), (.var "cid"), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.ifElse (.binop .ne (.var "chan") (.int 0)) (.exprStmt (.call "_channel_free" [(.var "chan")])) .nop) (.ret (.int 0)))))) }

def c_Modules__interpchannelsmodule_c_channel_destroy_L1760_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal),
    (((evalBinOp .ne (defaultCEnv "_channels_remove" [a_channels, a_cid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_destroy_L1760_fn [a_channels, a_cid] h = (defaultCEnv "_channels_remove" [a_channels, a_cid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_channels_remove" [a_channels, a_cid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (.int 0) (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_destroy_L1760_fn [a_channels, a_cid] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_channels_remove" [a_channels, a_cid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (.int 0) (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_destroy_L1760_fn [a_channels, a_cid] h = (.int 0)))

theorem c_Modules__interpchannelsmodule_c_channel_destroy_L1760_thm : c_Modules__interpchannelsmodule_c_channel_destroy_L1760_spec := by unfold c_Modules__interpchannelsmodule_c_channel_destroy_L1760_spec c_Modules__interpchannelsmodule_c_channel_destroy_L1760_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:1826-1844` (`channel_clear_sent`). -/
def c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_fn : CFunc :=
  { name := "channel_clear_sent"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1826
    lineEnd := 1844
    params := ["channels", "cid", "waiting"]
    body := (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.var "WAITING_RELEASED"))])) (.ret .void)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "chan") (.int 0))])) (.seq (.callAssign "itemid" "_waiting_get_itemid" [(.var "waiting")]) (.seq (.exprStmt (.call "_channel_remove" [(.var "chan"), (.var "itemid")])) (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")]))))))))) }

def c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (o_waiting : Nat),
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_fn [a_channels, a_cid, (.ptr o_waiting)] h = .void)) ∧
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_fn [a_channels, a_cid, (.ptr o_waiting)] h).fields = ((defaultCEnv "PyThread_release_lock" [(.int 0)] (defaultCEnv "_channel_remove" [(.int 0), (defaultCEnv "_waiting_get_itemid" [(.ptr o_waiting)] (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).2).1] (defaultCEnv "_waiting_get_itemid" [(.ptr o_waiting)] (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).2).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_fn [a_channels, a_cid, (.ptr o_waiting)] h).exc = ((defaultCEnv "PyThread_release_lock" [(.int 0)] (defaultCEnv "_channel_remove" [(.int 0), (defaultCEnv "_waiting_get_itemid" [(.ptr o_waiting)] (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).2).1] (defaultCEnv "_waiting_get_itemid" [(.ptr o_waiting)] (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).2).2).2).2).exc))

theorem c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_thm : c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_spec := by unfold c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_spec c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:1979-2000` (`channel_release`). -/
def c_Modules__interpchannelsmodule_c_channel_release_L1979_fn : CFunc :=
  { name := "channel_release"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1979
    lineEnd := 2000
    params := ["channels", "cid", "send", "recv"]
    body := (.seq (.callAssign "interp" "_get_current_interp" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.callAssign "res" "_channel_release_interpreter" [(.var "chan"), (.var "interpid"), (.binop .sub (.var "send") (.var "recv"))]) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.ret (.var "res"))))))))))) }

def c_Modules__interpchannelsmodule_c_channel_release_L1979_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_send : CVal) (a_recv : CVal),
    (((evalBinOp .eq (defaultCEnv "_get_current_interp" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_release_L1979_fn [a_channels, a_cid, a_send, a_recv] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_interp" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] (defaultCEnv "PyInterpreterState_GetID" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_release_L1979_fn [a_channels, a_cid, a_send, a_recv] h = (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] (defaultCEnv "PyInterpreterState_GetID" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_interp" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] (defaultCEnv "PyInterpreterState_GetID" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_release_L1979_fn [a_channels, a_cid, a_send, a_recv] h = (defaultCEnv "_channel_release_interpreter" [(.int 0), (defaultCEnv "PyInterpreterState_GetID" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).1, (evalBinOp .sub a_send a_recv)] (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] (defaultCEnv "PyInterpreterState_GetID" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).2).2).1))

theorem c_Modules__interpchannelsmodule_c_channel_release_L1979_thm : c_Modules__interpchannelsmodule_c_channel_release_L1979_spec := by unfold c_Modules__interpchannelsmodule_c_channel_release_L1979_spec c_Modules__interpchannelsmodule_c_channel_release_L1979_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2006-2009` (`channel_close`). -/
def c_Modules__interpchannelsmodule_c_channel_close_L2006_fn : CFunc :=
  { name := "channel_close"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2006
    lineEnd := 2009
    params := ["channels", "cid", "end", "force"]
    body := (.ret (.call "_channels_close" [(.var "channels"), (.var "cid"), (.int 0), (.var "end"), (.var "force")])) }

def c_Modules__interpchannelsmodule_c_channel_close_L2006_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_end : CVal) (a_force : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_channel_close_L2006_fn [a_channels, a_cid, a_end, a_force] h = (defaultCEnv "_channels_close" [a_channels, a_cid, (.int 0), a_end, a_force] h).1

theorem c_Modules__interpchannelsmodule_c_channel_close_L2006_thm : c_Modules__interpchannelsmodule_c_channel_close_L2006_spec := by unfold c_Modules__interpchannelsmodule_c_channel_close_L2006_spec c_Modules__interpchannelsmodule_c_channel_close_L2006_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2033-2044` (`channel_get_defaults`). -/
def c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_fn : CFunc :=
  { name := "channel_get_defaults"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2033
    lineEnd := 2044
    params := ["channels", "cid", "defaults"]
    body := (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "channel" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "channel"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.field (.var "channel") "defaults")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.ret (.int 0)))))))) }

def c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_defaults : CVal),
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_fn [a_channels, a_cid, a_defaults] h = (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_fn [a_channels, a_cid, a_defaults] h = (.int 0)))

theorem c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_thm : c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_spec := by unfold c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_spec c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2047-2061` (`_channel_get_count`). -/
def c_Modules__interpchannelsmodule_c__channel_get_count_L2047_fn : CFunc :=
  { name := "_channel_get_count"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2047
    lineEnd := 2061
    params := ["channels", "cid", "p_count"]
    body := (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "chan") (.int 0))])) (.seq (.assignLocal "count" (.field (.field (.var "chan") "queue") "count")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.seq (.exprStmt (.var "count")) (.ret (.int 0)))))))))) }

def c_Modules__interpchannelsmodule_c__channel_get_count_L2047_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_p_count : CVal),
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_get_count_L2047_fn [a_channels, a_cid, a_p_count] h = (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (.int 0)), (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_get_count_L2047_fn [a_channels, a_cid, a_p_count] h = (.int 0)))

theorem c_Modules__interpchannelsmodule_c__channel_get_count_L2047_thm : c_Modules__interpchannelsmodule_c__channel_get_count_L2047_spec := by unfold c_Modules__interpchannelsmodule_c__channel_get_count_L2047_spec c_Modules__interpchannelsmodule_c__channel_get_count_L2047_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2454-2471` (`channelid_repr`). -/
def c_Modules__interpchannelsmodule_c_channelid_repr_L2454_fn : CFunc :=
  { name := "channelid_repr"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2454
    lineEnd := 2471
    params := ["self"]
    body := (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "self")]) (.seq (.callAssign "name" "_PyType_Name" [(.var "type")]) (.seq (.assignLocal "cidobj" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "cidobj") "end") (.int 1)) (.assignLocal "fmt" (.str "%s(%ld, send=True)")) (.ifElse (.binop .eq (.field (.var "cidobj") "end") (.unop .neg (.int 1))) (.assignLocal "fmt" (.str "%s(%ld, recv=True)")) (.assignLocal "fmt" (.str "%s(%ld)")))) (.ret (.call "PyUnicode_FromFormat" [(.var "fmt"), (.var "name"), (.field (.var "cidobj") "cid")])))))) }

def c_Modules__interpchannelsmodule_c_channelid_repr_L2454_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "end") (.int 1))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_repr_L2454_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s(%ld, send=True)"), (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).1, ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "cid")] (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2).1)) ∧
    (((evalBinOp .eq ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "end") (.int 1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "end") (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_repr_L2454_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s(%ld, recv=True)"), (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).1, ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "cid")] (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2).1)) ∧
    (((evalBinOp .eq ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "end") (.int 1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "end") (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_repr_L2454_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s(%ld)"), (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).1, ((defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2.fields o_self "cid")] (defaultCEnv "_PyType_Name" [(h.fields o_self "__type__")] h).2).1))

theorem c_Modules__interpchannelsmodule_c_channelid_repr_L2454_thm : c_Modules__interpchannelsmodule_c_channelid_repr_L2454_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_repr_L2454_spec c_Modules__interpchannelsmodule_c_channelid_repr_L2454_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2474-2478` (`channelid_str`). -/
def c_Modules__interpchannelsmodule_c_channelid_str_L2474_fn : CFunc :=
  { name := "channelid_str"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2474
    lineEnd := 2478
    params := ["self"]
    body := (.seq (.assignLocal "cidobj" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "%ld"), (.field (.var "cidobj") "cid")]))) }

def c_Modules__interpchannelsmodule_c_channelid_str_L2474_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__interpchannelsmodule_c_channelid_str_L2474_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%ld"), (h.fields o_self "cid")] h).1

theorem c_Modules__interpchannelsmodule_c_channelid_str_L2474_thm : c_Modules__interpchannelsmodule_c_channelid_str_L2474_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_str_L2474_spec c_Modules__interpchannelsmodule_c_channelid_str_L2474_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2481-2485` (`channelid_int`). -/
def c_Modules__interpchannelsmodule_c_channelid_int_L2481_fn : CFunc :=
  { name := "channelid_int"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2481
    lineEnd := 2485
    params := ["self"]
    body := (.seq (.assignLocal "cidobj" (.var "self")) (.ret (.call "PyLong_FromLongLong" [(.field (.var "cidobj") "cid")]))) }

def c_Modules__interpchannelsmodule_c_channelid_int_L2481_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__interpchannelsmodule_c_channelid_int_L2481_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLongLong" [(h.fields o_self "cid")] h).1

theorem c_Modules__interpchannelsmodule_c_channelid_int_L2481_thm : c_Modules__interpchannelsmodule_c_channelid_int_L2481_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_int_L2481_spec c_Modules__interpchannelsmodule_c_channelid_int_L2481_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2488-2498` (`channelid_hash`). -/
def c_Modules__interpchannelsmodule_c_channelid_hash_L2488_fn : CFunc :=
  { name := "channelid_hash"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2488
    lineEnd := 2498
    params := ["self"]
    body := (.seq (.assignLocal "cidobj" (.var "self")) (.seq (.callAssign "pyid" "PyLong_FromLongLong" [(.field (.var "cidobj") "cid")]) (.seq (.ifElse (.binop .eq (.var "pyid") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "pyid")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pyid")])) (.ret (.var "hash"))))))) }

def c_Modules__interpchannelsmodule_c_channelid_hash_L2488_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLongLong" [(h.fields o_self "cid")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_hash_L2488_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLongLong" [(h.fields o_self "cid")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_hash_L2488_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_Hash" [(defaultCEnv "PyLong_FromLongLong" [(h.fields o_self "cid")] h).1] (defaultCEnv "PyLong_FromLongLong" [(h.fields o_self "cid")] h).2).1))

theorem c_Modules__interpchannelsmodule_c_channelid_hash_L2488_thm : c_Modules__interpchannelsmodule_c_channelid_hash_L2488_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_hash_L2488_spec c_Modules__interpchannelsmodule_c_channelid_hash_L2488_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2566-2578` (`_channelobj_from_cidobj`). -/
def c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_fn : CFunc :=
  { name := "_channelobj_from_cidobj"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2566
    lineEnd := 2578
    params := ["cidobj", "end"]
    body := (.seq (.callAssign "cls" "_get_current_channelend_type" [(.var "end")]) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "chan" "PyObject_CallFunctionObjArgs" [(.var "cls"), (.var "cidobj"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cls")])) (.seq (.ifElse (.binop .eq (.var "chan") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "chan"))))))) }

def c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_spec : Prop :=
  ∀ (h : CHeap) (a_cidobj : CVal) (a_end : CVal),
    (((evalBinOp .eq (defaultCEnv "_get_current_channelend_type" [a_end] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_fn [a_cidobj, a_end] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_channelend_type" [a_end] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunctionObjArgs" [(defaultCEnv "_get_current_channelend_type" [a_end] h).1, a_cidobj, (.int 0)] (defaultCEnv "_get_current_channelend_type" [a_end] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_fn [a_cidobj, a_end] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_channelend_type" [a_end] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunctionObjArgs" [(defaultCEnv "_get_current_channelend_type" [a_end] h).1, a_cidobj, (.int 0)] (defaultCEnv "_get_current_channelend_type" [a_end] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_fn [a_cidobj, a_end] h = (defaultCEnv "PyObject_CallFunctionObjArgs" [(defaultCEnv "_get_current_channelend_type" [a_end] h).1, a_cidobj, (.int 0)] (defaultCEnv "_get_current_channelend_type" [a_end] h).2).1))

theorem c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_thm : c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_spec := by unfold c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_spec c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:2906-2908` (`_global_channels`). -/
def c_Modules__interpchannelsmodule_c__global_channels_L2906_fn : CFunc :=
  { name := "_global_channels"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2906
    lineEnd := 2908
    params := []
    body := (.ret (.unop .addr (.field (.var "_globals") "channels"))) }

def c_Modules__interpchannelsmodule_c__global_channels_L2906_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__interpchannelsmodule_c__global_channels_L2906_fn [] h = (evalUnOp .addr (match .null with | CVal.ptr o => h.fields o "channels" | v => CVal.opaque "field:channels" [v]))

theorem c_Modules__interpchannelsmodule_c__global_channels_L2906_thm : c_Modules__interpchannelsmodule_c__global_channels_L2906_spec := by unfold c_Modules__interpchannelsmodule_c__global_channels_L2906_spec c_Modules__interpchannelsmodule_c__global_channels_L2906_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:3627-3632` (`module_traverse`). -/
def c_Modules__interpchannelsmodule_c_module_traverse_L3627_fn : CFunc :=
  { name := "module_traverse"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3627
    lineEnd := 3632
    params := ["mod", "visit", "arg"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.call "traverse_module_state" [(.var "state"), (.var "visit"), (.var "arg")])))) }

def c_Modules__interpchannelsmodule_c_module_traverse_L3627_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_visit : CVal) (a_arg : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_module_traverse_L3627_fn [a_mod, a_visit, a_arg] h = (defaultCEnv "traverse_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1, a_visit, a_arg] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpchannelsmodule_c_module_traverse_L3627_thm : c_Modules__interpchannelsmodule_c_module_traverse_L3627_spec := by unfold c_Modules__interpchannelsmodule_c_module_traverse_L3627_spec c_Modules__interpchannelsmodule_c_module_traverse_L3627_fn; c_wp

/-- Mirror of `Modules/_pickle.c:2291-2304` (`fast_save_leave`). -/
def c_Modules__pickle_c_fast_save_leave_L2291_fn : CFunc :=
  { name := "fast_save_leave"
    pyFile := "Modules/_pickle.c"
    lineStart := 2291
    lineEnd := 2304
    params := ["self", "obj"]
    body := (.seq (.ifElse (.binop .ge (.binop .sub (.field (.var "self") "fast_nesting") (.int 1)) (.var "FAST_NESTING_LIMIT")) (.seq (.callAssign "key" "PyLong_FromVoidPtr" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.field (.var "self") "fast_memo"), (.var "key")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")]))))) .nop) (.ret (.int 1))) }

def c_Modules__pickle_c_fast_save_leave_L2291_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_self "fast_nesting") (.int 1)) .null)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_fast_save_leave_L2291_fn [(.ptr o_self), a_obj] h = (.int 0))) ∧
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_self "fast_nesting") (.int 1)) .null)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_DelItem" [((defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).2.fields o_self "fast_memo"), (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).1] (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_fast_save_leave_L2291_fn [(.ptr o_self), a_obj] h = (.int 0))) ∧
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_self "fast_nesting") (.int 1)) .null)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_DelItem" [((defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).2.fields o_self "fast_memo"), (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).1] (defaultCEnv "PyLong_FromVoidPtr" [a_obj] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_fast_save_leave_L2291_fn [(.ptr o_self), a_obj] h = (.int 1))) ∧
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_self "fast_nesting") (.int 1)) .null)).truthy = false → (callCFuncRet c_Modules__pickle_c_fast_save_leave_L2291_fn [(.ptr o_self), a_obj] h = (.int 1)))

theorem c_Modules__pickle_c_fast_save_leave_L2291_thm : c_Modules__pickle_c_fast_save_leave_L2291_spec := by unfold c_Modules__pickle_c_fast_save_leave_L2291_spec c_Modules__pickle_c_fast_save_leave_L2291_fn; c_wp

/-- Mirror of `Modules/_pickle.c:3628-3635` (`batch_dict_exact`). -/
def c_Modules__pickle_c_batch_dict_exact_L3628_fn : CFunc :=
  { name := "batch_dict_exact"
    pyFile := "Modules/_pickle.c"
    lineStart := 3628
    lineEnd := 3635
    params := ["state", "self", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "obj")])) (.seq (.callAssign "ret" "batch_dict_exact_impl" [(.var "state"), (.var "self"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "ret"))))) }

def c_Modules__pickle_c_batch_dict_exact_L3628_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_self : CVal) (a_obj : CVal),
    callCFuncRet c_Modules__pickle_c_batch_dict_exact_L3628_fn [a_state, a_self, a_obj] h = (defaultCEnv "batch_dict_exact_impl" [a_state, a_self, a_obj] h).1

theorem c_Modules__pickle_c_batch_dict_exact_L3628_thm : c_Modules__pickle_c_batch_dict_exact_L3628_spec := by unfold c_Modules__pickle_c_batch_dict_exact_L3628_spec c_Modules__pickle_c_batch_dict_exact_L3628_fn; c_wp

/-- Mirror of `Modules/_pickle.c:3862-3872` (`save_frozenset`). -/
def c_Modules__pickle_c_save_frozenset_L3862_fn : CFunc :=
  { name := "save_frozenset"
    pyFile := "Modules/_pickle.c"
    lineStart := 3862
    lineEnd := 3872
    params := ["state", "self", "obj"]
    body := (.seq (.ifElse (.binop .and (.field (.var "self") "fast") (.unop .not (.call "fast_save_enter" [(.var "self"), (.var "obj")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "status" "save_frozenset_impl" [(.var "state"), (.var "self"), (.var "obj")]) (.seq (.ifElse (.binop .and (.field (.var "self") "fast") (.unop .not (.call "fast_save_leave" [(.var "self"), (.var "obj")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "status"))))) }

def c_Modules__pickle_c_save_frozenset_L3862_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (a_obj : CVal),
    (((evalBinOp .and (h.fields o_self "fast") (evalUnOp .not (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).1))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_frozenset_L3862_fn [a_state, (.ptr o_self), a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (h.fields o_self "fast") (evalUnOp .not (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).1))).truthy = false → ((evalBinOp .and ((defaultCEnv "save_frozenset_impl" [a_state, (.ptr o_self), a_obj] (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).2).2.fields o_self "fast") (evalUnOp .not (defaultCEnv "fast_save_leave" [(.ptr o_self), a_obj] (defaultCEnv "save_frozenset_impl" [a_state, (.ptr o_self), a_obj] (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).2).2).1))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_frozenset_L3862_fn [a_state, (.ptr o_self), a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (h.fields o_self "fast") (evalUnOp .not (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).1))).truthy = false → ((evalBinOp .and ((defaultCEnv "save_frozenset_impl" [a_state, (.ptr o_self), a_obj] (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).2).2.fields o_self "fast") (evalUnOp .not (defaultCEnv "fast_save_leave" [(.ptr o_self), a_obj] (defaultCEnv "save_frozenset_impl" [a_state, (.ptr o_self), a_obj] (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).2).2).1))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_frozenset_L3862_fn [a_state, (.ptr o_self), a_obj] h = (defaultCEnv "save_frozenset_impl" [a_state, (.ptr o_self), a_obj] (defaultCEnv "fast_save_enter" [(.ptr o_self), a_obj] h).2).1))

theorem c_Modules__pickle_c_save_frozenset_L3862_thm : c_Modules__pickle_c_save_frozenset_L3862_spec := by unfold c_Modules__pickle_c_save_frozenset_L3862_spec c_Modules__pickle_c_save_frozenset_L3862_fn; c_wp

/-- Mirror of `Modules/_pickle.c:4168-4181` (`save_singleton_type`). -/
def c_Modules__pickle_c_save_singleton_type_L4168_fn : CFunc :=
  { name := "save_singleton_type"
    pyFile := "Modules/_pickle.c"
    lineStart := 4168
    lineEnd := 4181
    params := ["state", "self", "obj", "singleton"]
    body := (.seq (.callAssign "reduce_value" "Py_BuildValue" [(.str "O(O)"), (.unop .addr (.var "PyType_Type")), (.var "singleton")]) (.seq (.ifElse (.binop .eq (.var "reduce_value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "status" "save_reduce" [(.var "state"), (.var "self"), (.var "reduce_value"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reduce_value")])) (.ret (.var "status")))))) }

def c_Modules__pickle_c_save_singleton_type_L4168_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_self : CVal) (a_obj : CVal) (a_singleton : CVal),
    (((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(.str "O(O)"), (evalUnOp .addr .null), a_singleton] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_singleton_type_L4168_fn [a_state, a_self, a_obj, a_singleton] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(.str "O(O)"), (evalUnOp .addr .null), a_singleton] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_singleton_type_L4168_fn [a_state, a_self, a_obj, a_singleton] h = (defaultCEnv "save_reduce" [a_state, a_self, (defaultCEnv "Py_BuildValue" [(.str "O(O)"), (evalUnOp .addr .null), a_singleton] h).1, a_obj] (defaultCEnv "Py_BuildValue" [(.str "O(O)"), (evalUnOp .addr .null), a_singleton] h).2).1))

theorem c_Modules__pickle_c_save_singleton_type_L4168_thm : c_Modules__pickle_c_save_singleton_type_L4168_spec := by unfold c_Modules__pickle_c_save_singleton_type_L4168_spec c_Modules__pickle_c_save_singleton_type_L4168_fn; c_wp

/-- Mirror of `Modules/_pickle.c:4844-4847` (`persistent_id`). -/
def c_Modules__pickle_c_persistent_id_L4844_fn : CFunc :=
  { name := "persistent_id"
    pyFile := "Modules/_pickle.c"
    lineStart := 4844
    lineEnd := 4847
    params := ["self", "obj"]
    body := (.ret (.call "__cwp_Py_None" [])) }

def c_Modules__pickle_c_persistent_id_L4844_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_obj : CVal),
    callCFuncRet c_Modules__pickle_c_persistent_id_L4844_fn [a_self, a_obj] h = (.opaque "Py_None" [])

theorem c_Modules__pickle_c_persistent_id_L4844_thm : c_Modules__pickle_c_persistent_id_L4844_spec := by unfold c_Modules__pickle_c_persistent_id_L4844_spec c_Modules__pickle_c_persistent_id_L4844_fn; c_wp

/-- Mirror of `Modules/_pickle.c:4942-4949` (`_pickle_Pickler_clear_memo_impl`). -/
def c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_fn : CFunc :=
  { name := "_pickle_Pickler_clear_memo_impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 4942
    lineEnd := 4949
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "memo") (.exprStmt (.call "PyMemoTable_Clear" [(.field (.var "self") "memo")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "memo")).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_fn [(.ptr o_self)] h = (.opaque "Py_None" []))) ∧
    (((h.fields o_self "memo")).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_thm : c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_spec := by unfold c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_spec c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_fn; c_wp

/-- Mirror of `Modules/_pickle.c:5348-5352` (`Pickler_get_memo`). -/
def c_Modules__pickle_c_Pickler_get_memo_L5348_fn : CFunc :=
  { name := "Pickler_get_memo"
    pyFile := "Modules/_pickle.c"
    lineStart := 5348
    lineEnd := 5352
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PicklerMemoProxy_New" [(.var "self")]))) }

def c_Modules__pickle_c_Pickler_get_memo_L5348_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules__pickle_c_Pickler_get_memo_L5348_fn [a_op, a__unused_closure] h = (defaultCEnv "PicklerMemoProxy_New" [a_op] h).1

theorem c_Modules__pickle_c_Pickler_get_memo_L5348_thm : c_Modules__pickle_c_Pickler_get_memo_L5348_spec := by unfold c_Modules__pickle_c_Pickler_get_memo_L5348_spec c_Modules__pickle_c_Pickler_get_memo_L5348_fn; c_wp

/-- Mirror of `Modules/_pickle.c:5433-5445` (`Pickler_setattr`). -/
def c_Modules__pickle_c_Pickler_setattr_L5433_fn : CFunc :=
  { name := "Pickler_setattr"
    pyFile := "Modules/_pickle.c"
    lineStart := 5433
    lineEnd := 5445
    params := ["self", "name", "value"]
    body := (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "persistent_id")])) (.seq (.assignLocal "po" (.var "self")) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "value")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "po") "persistent_id_attr")), (.var "value")])) (.ret (.int 0))))) .nop) (.ret (.call "PyObject_GenericSetAttr" [(.var "self"), (.var "name"), (.var "value")]))) }

def c_Modules__pickle_c_Pickler_setattr_L5433_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_name : Nat) (o_value : Nat),
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).1)).truthy = true → (callCFuncRet c_Modules__pickle_c_Pickler_setattr_L5433_fn [(.ptr o_self), (.ptr o_name), (.ptr o_value)] h = (.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).1)).truthy = false → (callCFuncRet c_Modules__pickle_c_Pickler_setattr_L5433_fn [(.ptr o_self), (.ptr o_name), (.ptr o_value)] h = (defaultCEnv "PyObject_GenericSetAttr" [(.ptr o_self), (.ptr o_name), (.ptr o_value)] (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).2).1))

theorem c_Modules__pickle_c_Pickler_setattr_L5433_thm : c_Modules__pickle_c_Pickler_setattr_L5433_spec := by unfold c_Modules__pickle_c_Pickler_setattr_L5433_spec c_Modules__pickle_c_Pickler_setattr_L5433_fn; c_wp

/-- Mirror of `Modules/_pickle.c:6291-6297` (`newobj_unpickling_error`). -/
def c_Modules__pickle_c_newobj_unpickling_error_L6291_fn : CFunc :=
  { name := "newobj_unpickling_error"
    pyFile := "Modules/_pickle.c"
    lineStart := 6291
    lineEnd := 6297
    params := ["st", "msg", "use_kwargs", "arg"]
    body := (.exprStmt (.call "PyErr_Format" [(.field (.var "st") "UnpicklingError"), (.var "msg"), (.ite (.var "use_kwargs") (.str "NEWOBJ_EX") (.str "NEWOBJ")), (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_name")])) }

def c_Modules__pickle_c_newobj_unpickling_error_L6291_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_msg : CVal) (a_use_kwargs : CVal) (o_arg : Nat),
    (callCFuncHeap c_Modules__pickle_c_newobj_unpickling_error_L6291_fn [(.ptr o_st), a_msg, a_use_kwargs, (.ptr o_arg)] h).exc.isSome = true

theorem c_Modules__pickle_c_newobj_unpickling_error_L6291_thm : c_Modules__pickle_c_newobj_unpickling_error_L6291_spec := by unfold c_Modules__pickle_c_newobj_unpickling_error_L6291_spec c_Modules__pickle_c_newobj_unpickling_error_L6291_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:3635-3642` (`module_clear`). -/
def c_Modules__interpchannelsmodule_c_module_clear_L3635_fn : CFunc :=
  { name := "module_clear"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3635
    lineEnd := 3642
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.call "clear_module_state" [(.var "state")])))) }

def c_Modules__interpchannelsmodule_c_module_clear_L3635_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_module_clear_L3635_fn [a_mod] h = (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpchannelsmodule_c_module_clear_L3635_thm : c_Modules__interpchannelsmodule_c_module_clear_L3635_spec := by unfold c_Modules__interpchannelsmodule_c_module_clear_L3635_spec c_Modules__interpchannelsmodule_c_module_clear_L3635_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:3645-3654` (`module_free`). -/
def c_Modules__interpchannelsmodule_c_module_free_L3645_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3645
    lineEnd := 3654
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.exprStmt (.call "clear_module_state" [(.var "state")])) (.exprStmt (.call "_globals_fini" []))))) }

def c_Modules__interpchannelsmodule_c_module_free_L3645_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c_module_free_L3645_fn [a_mod] h).fields = ((defaultCEnv "_globals_fini" [] (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c_module_free_L3645_fn [a_mod] h).exc = ((defaultCEnv "_globals_fini" [] (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).2).exc

theorem c_Modules__interpchannelsmodule_c_module_free_L3645_thm : c_Modules__interpchannelsmodule_c_module_free_L3645_spec := by unfold c_Modules__interpchannelsmodule_c_module_free_L3645_spec c_Modules__interpchannelsmodule_c_module_free_L3645_fn; c_wp

/-- Mirror of `Modules/_pickle.c:969-978` (`_Pickler_ClearBuffer`). -/
def c_Modules__pickle_c__Pickler_ClearBuffer_L969_fn : CFunc :=
  { name := "_Pickler_ClearBuffer"
    pyFile := "Modules/_pickle.c"
    lineStart := 969
    lineEnd := 978
    params := ["self"]
    body := (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "output_buffer")), (.call "PyBytes_FromStringAndSize" [(.int 0), (.field (.var "self") "max_output_len")])])) (.seq (.ifElse (.binop .eq (.field (.var "self") "output_buffer") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "output_len" (.int 0)) (.seq (.assignField (.var "self") "frame_start" (.unop .neg (.int 1))) (.ret (.int 0)))))) }

def c_Modules__pickle_c__Pickler_ClearBuffer_L969_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq ((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr (h.fields o_self "output_buffer")), (defaultCEnv "PyBytes_FromStringAndSize" [(.int 0), (h.fields o_self "max_output_len")] h).1] (defaultCEnv "PyBytes_FromStringAndSize" [(.int 0), (h.fields o_self "max_output_len")] h).2).2.fields o_self "output_buffer") (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__Pickler_ClearBuffer_L969_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq ((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr (h.fields o_self "output_buffer")), (defaultCEnv "PyBytes_FromStringAndSize" [(.int 0), (h.fields o_self "max_output_len")] h).1] (defaultCEnv "PyBytes_FromStringAndSize" [(.int 0), (h.fields o_self "max_output_len")] h).2).2.fields o_self "output_buffer") (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__Pickler_ClearBuffer_L969_fn [(.ptr o_self)] h = (.int 0)))

theorem c_Modules__pickle_c__Pickler_ClearBuffer_L969_thm : c_Modules__pickle_c__Pickler_ClearBuffer_L969_spec := by unfold c_Modules__pickle_c__Pickler_ClearBuffer_L969_spec c_Modules__pickle_c__Pickler_ClearBuffer_L969_fn; c_wp

/-- Mirror of `Modules/_pickle.c:1035-1049` (`_Pickler_FlushToFile`). -/
def c_Modules__pickle_c__Pickler_FlushToFile_L1035_fn : CFunc :=
  { name := "_Pickler_FlushToFile"
    pyFile := "Modules/_pickle.c"
    lineStart := 1035
    lineEnd := 1049
    params := ["self"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "write") (.int 0))])) (.seq (.callAssign "output" "_Pickler_GetString" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "output") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "result" "_Pickle_FastCall" [(.field (.var "self") "write"), (.var "output")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "result")])) (.ret (.ite (.binop .eq (.var "result") (.int 0)) (.unop .neg (.int 1)) (.int 0)))))))) }

def c_Modules__pickle_c__Pickler_FlushToFile_L1035_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (defaultCEnv "_Pickler_GetString" [(.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__Pickler_FlushToFile_L1035_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Pickler_GetString" [(.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__Pickler_FlushToFile_L1035_fn [(.ptr o_self)] h = (if ((evalBinOp .eq (defaultCEnv "_Pickle_FastCall" [((defaultCEnv "_Pickler_GetString" [(.ptr o_self)] h).2.fields o_self "write"), (defaultCEnv "_Pickler_GetString" [(.ptr o_self)] h).1] (defaultCEnv "_Pickler_GetString" [(.ptr o_self)] h).2).1 (.int 0))).truthy then (evalUnOp .neg (.int 1)) else (.int 0))))

theorem c_Modules__pickle_c__Pickler_FlushToFile_L1035_thm : c_Modules__pickle_c__Pickler_FlushToFile_L1035_spec := by unfold c_Modules__pickle_c__Pickler_FlushToFile_L1035_spec c_Modules__pickle_c__Pickler_FlushToFile_L1035_fn; c_wp

/-- Mirror of `Modules/_pickle.c:1261-1265` (`bad_readline`). -/
def c_Modules__pickle_c_bad_readline_L1261_fn : CFunc :=
  { name := "bad_readline"
    pyFile := "Modules/_pickle.c"
    lineStart := 1261
    lineEnd := 1265
    params := ["st"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "pickle data was truncated")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__pickle_c_bad_readline_L1261_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (callCFuncHeap c_Modules__pickle_c_bad_readline_L1261_fn [(.ptr o_st)] h).exc.isSome = true ∧
    callCFuncRet c_Modules__pickle_c_bad_readline_L1261_fn [(.ptr o_st)] h = (evalUnOp .neg (.int 1))

theorem c_Modules__pickle_c_bad_readline_L1261_thm : c_Modules__pickle_c_bad_readline_L1261_spec := by unfold c_Modules__pickle_c_bad_readline_L1261_spec c_Modules__pickle_c_bad_readline_L1261_fn; c_wp

/-- Mirror of `Modules/_pickle.c:1269-1275` (`_Unpickler_EndFrame`). -/
def c_Modules__pickle_c__Unpickler_EndFrame_L1269_fn : CFunc :=
  { name := "_Unpickler_EndFrame"
    pyFile := "Modules/_pickle.c"
    lineStart := 1269
    lineEnd := 1275
    params := ["self"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "self") "frame_end") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "self") "next_read_idx") (.field (.var "self") "frame_end"))])) (.seq (.assignField (.var "self") "input_len" (.field (.var "self") "saved_input_len")) (.assignField (.var "self") "frame_end" (.unop .neg (.int 1)))))) }

def c_Modules__pickle_c__Unpickler_EndFrame_L1269_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules__pickle_c__Unpickler_EndFrame_L1269_fn [(.ptr o_self)] h).fields o_self "input_len" = (h.fields o_self "saved_input_len") ∧
    (callCFuncHeap c_Modules__pickle_c__Unpickler_EndFrame_L1269_fn [(.ptr o_self)] h).fields o_self "frame_end" = (evalUnOp .neg (.int 1)) ∧
    (∀ f' : String, f' ≠ "frame_end" → f' ≠ "input_len" → (callCFuncHeap c_Modules__pickle_c__Unpickler_EndFrame_L1269_fn [(.ptr o_self)] h).fields o_self f' = h.fields o_self f')

theorem c_Modules__pickle_c__Unpickler_EndFrame_L1269_thm : c_Modules__pickle_c__Unpickler_EndFrame_L1269_spec := by unfold c_Modules__pickle_c__Unpickler_EndFrame_L1269_spec c_Modules__pickle_c__Unpickler_EndFrame_L1269_fn; c_wp

/-- Mirror of `Modules/_pickle.c:1280-1289` (`_Unpickler_LeaveFrame`). -/
def c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn : CFunc :=
  { name := "_Unpickler_LeaveFrame"
    pyFile := "Modules/_pickle.c"
    lineStart := 1280
    lineEnd := 1289
    params := ["st", "self", "straddle"]
    body := (.seq (.ifElse (.var "straddle") (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "pickle exhausted before end of frame")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_Unpickler_EndFrame" [(.var "self")])) (.ret (.int 0)))) }

def c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_self : CVal) (a_straddle : CVal),
    ((a_straddle).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn [(.ptr o_st), a_self, a_straddle] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn [(.ptr o_st), a_self, a_straddle] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_straddle).truthy = false → (callCFuncRet c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn [(.ptr o_st), a_self, a_straddle] h = (.int 0)))

theorem c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_thm : c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_spec := by unfold c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_spec c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn; c_wp

/-- Mirror of `Modules/_pickle.c:1293-1311` (`_Unpickler_SkipConsumed`). -/
def c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_fn : CFunc :=
  { name := "_Unpickler_SkipConsumed"
    pyFile := "Modules/_pickle.c"
    lineStart := 1293
    lineEnd := 1311
    params := ["self"]
    body := (.seq (.assignLocal "consumed" (.binop .sub (.field (.var "self") "next_read_idx") (.field (.var "self") "prefetched_idx"))) (.seq (.ifElse (.binop .le (.var "consumed") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "self") "peek")])) (.seq (.callAssign "r" "PyObject_CallFunction" [(.field (.var "self") "read"), (.str "n"), (.var "consumed")]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "r")])) (.seq (.assignField (.var "self") "prefetched_idx" (.field (.var "self") "next_read_idx")) (.ret (.int 0))))))))) }

def c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (evalBinOp .sub (h.fields o_self "next_read_idx") (h.fields o_self "prefetched_idx")) (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (evalBinOp .sub (h.fields o_self "next_read_idx") (h.fields o_self "prefetched_idx")) (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunction" [(h.fields o_self "read"), (.str "n"), (evalBinOp .sub (h.fields o_self "next_read_idx") (h.fields o_self "prefetched_idx"))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .le (evalBinOp .sub (h.fields o_self "next_read_idx") (h.fields o_self "prefetched_idx")) (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunction" [(h.fields o_self "read"), (.str "n"), (evalBinOp .sub (h.fields o_self "next_read_idx") (h.fields o_self "prefetched_idx"))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_fn [(.ptr o_self)] h = (.int 0)))

theorem c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_thm : c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_spec := by unfold c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_spec c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-clear-L932"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_clear"]
    statement := "_channelends_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:932-941"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_clear_L932_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_clear_L932_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-free-L944"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_free"]
    statement := "_channelends_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:944-948"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_free_L944_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_free_L944_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-is-open-L999"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_is_open"]
    statement := "_channelends_is_open satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:999-1012"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_is_open_L999_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_is_open_L999_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelref-free-L1334"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelref_free"]
    statement := "_channelref_free satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1334-1341"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelref_free_L1334_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelref_free_L1334_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-fini-L1383"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_fini"]
    statement := "_channels_fini satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:1383-1395"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_fini_L1383_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_fini_L1383_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-destroy-L1760"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_destroy"]
    statement := "channel_destroy satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1760-1771"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_destroy_L1760_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_destroy_L1760_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-clear-sent-L1826"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_clear_sent"]
    statement := "channel_clear_sent satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1826-1844"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_clear_sent_L1826_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-release-L1979"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_release"]
    statement := "channel_release satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1979-2000"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_release_L1979_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_release_L1979_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-close-L2006"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_close"]
    statement := "channel_close satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:2006-2009"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_close_L2006_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_close_L2006_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-get-defaults-L2033"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_get_defaults"]
    statement := "channel_get_defaults satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2033-2044"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_get_defaults_L2033_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-get-count-L2047"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_get_count"]
    statement := "_channel_get_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2047-2061"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_get_count_L2047_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_get_count_L2047_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-repr-L2454"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_repr"]
    statement := "channelid_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2454-2471"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_repr_L2454_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_repr_L2454_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-str-L2474"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_str"]
    statement := "channelid_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:2474-2478"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_str_L2474_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_str_L2474_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-int-L2481"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_int"]
    statement := "channelid_int satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:2481-2485"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_int_L2481_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_int_L2481_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-hash-L2488"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_hash"]
    statement := "channelid_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2488-2498"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_hash_L2488_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_hash_L2488_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelobj-from-cidobj-L2566"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelobj_from_cidobj"]
    statement := "_channelobj_from_cidobj satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2566-2578"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelobj_from_cidobj_L2566_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-global-channels-L2906"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_global_channels"]
    statement := "_global_channels satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:2906-2908"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__global_channels_L2906_spec
    thm := some ``c_Modules__interpchannelsmodule_c__global_channels_L2906_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-module-traverse-L3627"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["module_traverse"]
    statement := "module_traverse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:3627-3632"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_module_traverse_L3627_spec
    thm := some ``c_Modules__interpchannelsmodule_c_module_traverse_L3627_thm },
  { id := "c-wp-Modules-pickle-c-fast-save-leave-L2291"
    pyFile := "Modules/_pickle.c"
    pyFns := ["fast_save_leave"]
    statement := "fast_save_leave satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_pickle.c:2291-2304"
    status := .proven
    prop := ``c_Modules__pickle_c_fast_save_leave_L2291_spec
    thm := some ``c_Modules__pickle_c_fast_save_leave_L2291_thm },
  { id := "c-wp-Modules-pickle-c-batch-dict-exact-L3628"
    pyFile := "Modules/_pickle.c"
    pyFns := ["batch_dict_exact"]
    statement := "batch_dict_exact satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:3628-3635"
    status := .proven
    prop := ``c_Modules__pickle_c_batch_dict_exact_L3628_spec
    thm := some ``c_Modules__pickle_c_batch_dict_exact_L3628_thm },
  { id := "c-wp-Modules-pickle-c-save-frozenset-L3862"
    pyFile := "Modules/_pickle.c"
    pyFns := ["save_frozenset"]
    statement := "save_frozenset satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:3862-3872"
    status := .proven
    prop := ``c_Modules__pickle_c_save_frozenset_L3862_spec
    thm := some ``c_Modules__pickle_c_save_frozenset_L3862_thm },
  { id := "c-wp-Modules-pickle-c-save-singleton-type-L4168"
    pyFile := "Modules/_pickle.c"
    pyFns := ["save_singleton_type"]
    statement := "save_singleton_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:4168-4181"
    status := .proven
    prop := ``c_Modules__pickle_c_save_singleton_type_L4168_spec
    thm := some ``c_Modules__pickle_c_save_singleton_type_L4168_thm },
  { id := "c-wp-Modules-pickle-c-persistent-id-L4844"
    pyFile := "Modules/_pickle.c"
    pyFns := ["persistent_id"]
    statement := "persistent_id satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:4844-4847"
    status := .proven
    prop := ``c_Modules__pickle_c_persistent_id_L4844_spec
    thm := some ``c_Modules__pickle_c_persistent_id_L4844_thm },
  { id := "c-wp-Modules-pickle-c-pickle-Pickler-clear-memo-impl-L4942"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_Pickler_clear_memo_impl"]
    statement := "_pickle_Pickler_clear_memo_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:4942-4949"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_spec
    thm := some ``c_Modules__pickle_c__pickle_Pickler_clear_memo_impl_L4942_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-get-memo-L5348"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Pickler_get_memo"]
    statement := "Pickler_get_memo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:5348-5352"
    status := .proven
    prop := ``c_Modules__pickle_c_Pickler_get_memo_L5348_spec
    thm := some ``c_Modules__pickle_c_Pickler_get_memo_L5348_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-setattr-L5433"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Pickler_setattr"]
    statement := "Pickler_setattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:5433-5445"
    status := .proven
    prop := ``c_Modules__pickle_c_Pickler_setattr_L5433_spec
    thm := some ``c_Modules__pickle_c_Pickler_setattr_L5433_thm },
  { id := "c-wp-Modules-pickle-c-newobj-unpickling-error-L6291"
    pyFile := "Modules/_pickle.c"
    pyFns := ["newobj_unpickling_error"]
    statement := "newobj_unpickling_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:6291-6297"
    status := .proven
    prop := ``c_Modules__pickle_c_newobj_unpickling_error_L6291_spec
    thm := some ``c_Modules__pickle_c_newobj_unpickling_error_L6291_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-module-clear-L3635"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["module_clear"]
    statement := "module_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:3635-3642"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_module_clear_L3635_spec
    thm := some ``c_Modules__interpchannelsmodule_c_module_clear_L3635_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-module-free-L3645"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:3645-3654"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_module_free_L3645_spec
    thm := some ``c_Modules__interpchannelsmodule_c_module_free_L3645_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-ClearBuffer-L969"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_ClearBuffer"]
    statement := "_Pickler_ClearBuffer satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:969-978"
    status := .proven
    prop := ``c_Modules__pickle_c__Pickler_ClearBuffer_L969_spec
    thm := some ``c_Modules__pickle_c__Pickler_ClearBuffer_L969_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-FlushToFile-L1035"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_FlushToFile"]
    statement := "_Pickler_FlushToFile satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:1035-1049"
    status := .proven
    prop := ``c_Modules__pickle_c__Pickler_FlushToFile_L1035_spec
    thm := some ``c_Modules__pickle_c__Pickler_FlushToFile_L1035_thm },
  { id := "c-wp-Modules-pickle-c-bad-readline-L1261"
    pyFile := "Modules/_pickle.c"
    pyFns := ["bad_readline"]
    statement := "bad_readline satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_pickle.c:1261-1265"
    status := .proven
    prop := ``c_Modules__pickle_c_bad_readline_L1261_spec
    thm := some ``c_Modules__pickle_c_bad_readline_L1261_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-EndFrame-L1269"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_EndFrame"]
    statement := "_Unpickler_EndFrame satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_pickle.c:1269-1275"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_EndFrame_L1269_spec
    thm := some ``c_Modules__pickle_c__Unpickler_EndFrame_L1269_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-LeaveFrame-L1280"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_LeaveFrame"]
    statement := "_Unpickler_LeaveFrame satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:1280-1289"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_spec
    thm := some ``c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-SkipConsumed-L1293"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_SkipConsumed"]
    statement := "_Unpickler_SkipConsumed satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:1293-1311"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_spec
    thm := some ``c_Modules__pickle_c__Unpickler_SkipConsumed_L1293_thm }
]

end PyLean.CWP.CWave14d
