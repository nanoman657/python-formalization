import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpchannelsmodule.c:204-221` (`wait_for_lock`). -/
def c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn : CFunc :=
  { name := "wait_for_lock"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 204
    lineEnd := 221
    params := ["mutex", "timeout"]
    body := (.seq (.callAssign "res" "PyThread_acquire_lock_timed_with_retries" [(.var "mutex"), (.var "timeout")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 2)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "timeout") (.int 0))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TimeoutError"), (.str "timed out")])) (.ret (.unop .neg (.int 1)))))) .nop)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "res") (.int 1))])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.ret (.int 0)))))) }

def c_Modules__interpchannelsmodule_c_wait_for_lock_L204_spec : Prop :=
  ∀ (h : CHeap) (a_mutex : CVal) (a_timeout : CVal),
    (((evalBinOp .eq (defaultCEnv "PyThread_acquire_lock_timed_with_retries" [a_mutex, a_timeout] h).1 (CVal.int 2))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn [a_mutex, a_timeout] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyThread_acquire_lock_timed_with_retries" [a_mutex, a_timeout] h).1 (CVal.int 2))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyThread_acquire_lock_timed_with_retries" [a_mutex, a_timeout] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn [a_mutex, a_timeout] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn [a_mutex, a_timeout] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyThread_acquire_lock_timed_with_retries" [a_mutex, a_timeout] h).1 (CVal.int 2))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyThread_acquire_lock_timed_with_retries" [a_mutex, a_timeout] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn [a_mutex, a_timeout] h = (CVal.int 0)))

theorem c_Modules__interpchannelsmodule_c_wait_for_lock_L204_thm : c_Modules__interpchannelsmodule_c_wait_for_lock_L204_spec := by unfold c_Modules__interpchannelsmodule_c_wait_for_lock_L204_spec c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:224-237` (`ensure_highlevel_module_loaded`). -/
def c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn : CFunc :=
  { name := "ensure_highlevel_module_loaded"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 224
    lineEnd := 237
    params := []
    body := (.seq (.callAssign "highlevel" "PyImport_ImportModule" [(.str "concurrent.interpreters._channels")]) (.seq (.ifElse (.binop .eq (.var "highlevel") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "highlevel" "PyImport_ImportModule" [(.str "test.support.channels")]) (.ifElse (.binop .eq (.var "highlevel") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "highlevel")])) (.ret (.int 0))))) }

def c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(CVal.str "concurrent.interpreters._channels")] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(CVal.str "test.support.channels")] ((defaultCEnv "PyImport_ImportModule" [(CVal.str "concurrent.interpreters._channels")] h).2.setExc none)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn [] h).exc = none ∧ callCFuncRet c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn [] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(CVal.str "concurrent.interpreters._channels")] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(CVal.str "test.support.channels")] ((defaultCEnv "PyImport_ImportModule" [(CVal.str "concurrent.interpreters._channels")] h).2.setExc none)).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn [] h).exc = none ∧ callCFuncRet c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(CVal.str "concurrent.interpreters._channels")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn [] h = (CVal.int 0)))

theorem c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_thm : c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_spec := by unfold c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_spec c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:478-486` (`_waiting_clear`). -/
def c_Modules__interpchannelsmodule_c__waiting_clear_L478_fn : CFunc :=
  { name := "_waiting_clear"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 478
    lineEnd := 486
    params := ["waiting"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.field (.var "waiting") "status") (.int 1)) (.binop .ne (.field (.var "waiting") "status") (.int 2)))])) (.ifElse (.binop .ne (.field (.var "waiting") "mutex") (.int 0)) (.seq (.exprStmt (.call "PyThread_free_lock" [(.field (.var "waiting") "mutex")])) (.assignField (.var "waiting") "mutex" (.int 0))) .nop)) }

def c_Modules__interpchannelsmodule_c__waiting_clear_L478_spec : Prop :=
  ∀ (h : CHeap) (o_waiting : Nat),
    (((evalBinOp .ne (h.fields o_waiting "mutex") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_clear_L478_fn [(CVal.ptr o_waiting)] h).fields = (((defaultCEnv "PyThread_free_lock" [(h.fields o_waiting "mutex")] h).2.setField o_waiting "mutex" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_clear_L478_fn [(CVal.ptr o_waiting)] h).exc = (((defaultCEnv "PyThread_free_lock" [(h.fields o_waiting "mutex")] h).2.setField o_waiting "mutex" (CVal.int 0))).exc)) ∧
    (((evalBinOp .ne (h.fields o_waiting "mutex") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_clear_L478_fn [(CVal.ptr o_waiting)] h) = h))

theorem c_Modules__interpchannelsmodule_c__waiting_clear_L478_thm : c_Modules__interpchannelsmodule_c__waiting_clear_L478_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_clear_L478_spec c_Modules__interpchannelsmodule_c__waiting_clear_L478_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:503-516` (`_waiting_release`). -/
def c_Modules__interpchannelsmodule_c__waiting_release_L503_fn : CFunc :=
  { name := "_waiting_release"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 503
    lineEnd := 516
    params := ["waiting", "received"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "waiting") "mutex") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.int 1))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "waiting") "received"))])) (.seq (.assignField (.var "waiting") "status" (.int 2)) (.seq (.ifElse (.binop .ne (.field (.var "waiting") "received") (.var "received")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "received") (.int 1))])) (.assignField (.var "waiting") "received" (.var "received"))) .nop) (.seq (.assignField (.var "waiting") "status" (.int 3)) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "waiting") "mutex")])))))))) }

def c_Modules__interpchannelsmodule_c__waiting_release_L503_spec : Prop :=
  ∀ (h : CHeap) (o_waiting : Nat) (a_received : CVal),
    (((evalBinOp .ne ((h.setField o_waiting "status" (CVal.int 2)).fields o_waiting "received") a_received)).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_release_L503_fn [(CVal.ptr o_waiting), a_received] h).fields = ((defaultCEnv "PyThread_release_lock" [((((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "received" a_received).setField o_waiting "status" (CVal.int 3)).fields o_waiting "mutex")] (((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "received" a_received).setField o_waiting "status" (CVal.int 3))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_release_L503_fn [(CVal.ptr o_waiting), a_received] h).exc = ((defaultCEnv "PyThread_release_lock" [((((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "received" a_received).setField o_waiting "status" (CVal.int 3)).fields o_waiting "mutex")] (((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "received" a_received).setField o_waiting "status" (CVal.int 3))).2).exc)) ∧
    (((evalBinOp .ne ((h.setField o_waiting "status" (CVal.int 2)).fields o_waiting "received") a_received)).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_release_L503_fn [(CVal.ptr o_waiting), a_received] h).fields = ((defaultCEnv "PyThread_release_lock" [(((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "status" (CVal.int 3)).fields o_waiting "mutex")] ((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "status" (CVal.int 3))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_release_L503_fn [(CVal.ptr o_waiting), a_received] h).exc = ((defaultCEnv "PyThread_release_lock" [(((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "status" (CVal.int 3)).fields o_waiting "mutex")] ((h.setField o_waiting "status" (CVal.int 2)).setField o_waiting "status" (CVal.int 3))).2).exc))

theorem c_Modules__interpchannelsmodule_c__waiting_release_L503_thm : c_Modules__interpchannelsmodule_c__waiting_release_L503_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_release_L503_spec c_Modules__interpchannelsmodule_c__waiting_release_L503_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:551-572` (`_channelitem_init`). -/
def c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn : CFunc :=
  { name := "_channelitem_init"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 551
    lineEnd := 572
    params := ["item", "interpid", "data", "waiting", "unboundop"]
    body := (.seq (.ifElse (.binop .lt (.var "interpid") (.int 0)) (.callAssign "interpid" "_get_interpid" [(.var "data")]) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "data") (.int 0)) (.binop .lt (.field (.var "data") "interpid") (.int 0))) (.binop .eq (.var "interpid") (.field (.var "data") "interpid")))]))) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.assignField (.var "waiting") "itemid" (.call "_channelitem_ID" [(.var "item")])) .nop))) }

def c_Modules__interpchannelsmodule_c__channelitem_init_L551_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal) (a_interpid : CVal) (o_data : Nat) (o_waiting : Nat) (a_unboundop : CVal),
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.ptr o_waiting) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).fields = (((defaultCEnv "_channelitem_ID" [a_item] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).2.setField o_waiting "itemid" (defaultCEnv "_channelitem_ID" [a_item] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).1)).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).exc = (((defaultCEnv "_channelitem_ID" [a_item] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).2.setField o_waiting "itemid" (defaultCEnv "_channelitem_ID" [a_item] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).1)).exc)) ∧
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.ptr o_waiting) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).fields = ((defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).exc = ((defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).exc)) ∧
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_waiting) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).fields o_waiting "itemid" = (defaultCEnv "_channelitem_ID" [a_item] h).1 ∧ (∀ f' : String, f' ≠ "itemid" → (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h).fields o_waiting f' = h.fields o_waiting f'))) ∧
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_waiting) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn [a_item, a_interpid, (CVal.ptr o_data), (CVal.ptr o_waiting), a_unboundop] h) = h))

theorem c_Modules__interpchannelsmodule_c__channelitem_init_L551_thm : c_Modules__interpchannelsmodule_c__channelitem_init_L551_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_init_L551_spec c_Modules__interpchannelsmodule_c__channelitem_init_L551_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:735-751` (`_channelqueue_get`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_get_L735_fn : CFunc :=
  { name := "_channelqueue_get"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 735
    lineEnd := 751
    params := ["queue", "p_data", "p_waiting", "p_unboundop"]
    body := (.seq (.assignLocal "item" (.field (.var "queue") "first")) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.unop .neg (.int 5))) .nop) (.seq (.assignField (.var "queue") "first" (.field (.var "item") "next")) (.seq (.ifElse (.binop .eq (.field (.var "queue") "last") (.var "item")) (.assignField (.var "queue") "last" (.int 0)) .nop) (.seq (.assignField (.var "queue") "count" (.binop .sub (.field (.var "queue") "count") (.int 1))) (.seq (.exprStmt (.call "_channelitem_popped" [(.var "item"), (.var "p_data"), (.var "p_waiting"), (.var "p_unboundop")])) (.ret (.int 0)))))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_get_L735_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_p_data : CVal) (a_p_waiting : CVal) (a_p_unboundop : CVal),
    (((evalBinOp .eq (h.fields o_queue "first") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_get_L735_fn [(CVal.ptr o_queue), a_p_data, a_p_waiting, a_p_unboundop] h = (evalUnOp .neg (CVal.int 5)))) ∧
    (((evalBinOp .eq (h.fields o_queue "first") (CVal.int 0))).truthy = false → ((evalBinOp .eq ((h.setField o_queue "first" (fieldVal h (h.fields o_queue "first") "next")).fields o_queue "last") (h.fields o_queue "first"))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_get_L735_fn [(CVal.ptr o_queue), a_p_data, a_p_waiting, a_p_unboundop] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_queue "first") (CVal.int 0))).truthy = false → ((evalBinOp .eq ((h.setField o_queue "first" (fieldVal h (h.fields o_queue "first") "next")).fields o_queue "last") (h.fields o_queue "first"))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_get_L735_fn [(CVal.ptr o_queue), a_p_data, a_p_waiting, a_p_unboundop] h = (CVal.int 0)))

theorem c_Modules__interpchannelsmodule_c__channelqueue_get_L735_thm : c_Modules__interpchannelsmodule_c__channelqueue_get_L735_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_get_L735_spec c_Modules__interpchannelsmodule_c__channelqueue_get_L735_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:917-929` (`_channelends_new`). -/
def c_Modules__interpchannelsmodule_c__channelends_new_L917_fn : CFunc :=
  { name := "_channelends_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 917
    lineEnd := 929
    params := []
    body := (.seq (.callAssign "ends" "PyMem_RawMalloc" [(.opaque "sizeof__channelends" [])]) (.seq (.ifElse (.binop .eq (.var "ends") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "ends") "numsendopen" (.int 0)) (.seq (.assignField (.var "ends") "numrecvopen" (.int 0)) (.seq (.assignField (.var "ends") "send" (.int 0)) (.seq (.assignField (.var "ends") "recv" (.int 0)) (.ret (.var "ends")))))))) }

def c_Modules__interpchannelsmodule_c__channelends_new_L917_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelends" [])] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_new_L917_fn [] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelends_new_L917_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelends" [])] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_new_L917_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelends" [])] h).1))

theorem c_Modules__interpchannelsmodule_c__channelends_new_L917_thm : c_Modules__interpchannelsmodule_c__channelends_new_L917_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_new_L917_spec c_Modules__interpchannelsmodule_c__channelends_new_L917_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:951-977` (`_channelends_add`). -/
def c_Modules__interpchannelsmodule_c__channelends_add_L951_fn : CFunc :=
  { name := "_channelends_add"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 951
    lineEnd := 977
    params := ["ends", "prev", "interpid", "send"]
    body := (.seq (.callAssign "end" "_channelend_new" [(.var "interpid")]) (.seq (.ifElse (.binop .eq (.var "end") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "prev") (.int 0)) (.ifElse (.var "send") (.assignField (.var "ends") "send" (.var "end")) (.assignField (.var "ends") "recv" (.var "end"))) (.assignField (.var "prev") "next" (.var "end"))) (.seq (.ifElse (.var "send") (.assignField (.var "ends") "numsendopen" (.binop .add (.field (.var "ends") "numsendopen") (.int 1))) (.assignField (.var "ends") "numrecvopen" (.binop .add (.field (.var "ends") "numrecvopen") (.int 1)))) (.ret (.var "end")))))) }

def c_Modules__interpchannelsmodule_c__channelends_add_L951_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat) (o_prev : Nat) (a_interpid : CVal) (a_send : CVal),
    (((evalBinOp .eq (defaultCEnv "_channelend_new" [a_interpid] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_add_L951_fn [(CVal.ptr o_ends), (CVal.ptr o_prev), a_interpid, a_send] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_channelend_new" [a_interpid] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_prev) (CVal.int 0))).truthy = true → (a_send).truthy = true → (a_send).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_add_L951_fn [(CVal.ptr o_ends), (CVal.ptr o_prev), a_interpid, a_send] h = (defaultCEnv "_channelend_new" [a_interpid] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_channelend_new" [a_interpid] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_prev) (CVal.int 0))).truthy = true → (a_send).truthy = false → (a_send).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_add_L951_fn [(CVal.ptr o_ends), (CVal.ptr o_prev), a_interpid, a_send] h = (defaultCEnv "_channelend_new" [a_interpid] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_channelend_new" [a_interpid] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_prev) (CVal.int 0))).truthy = false → (a_send).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_add_L951_fn [(CVal.ptr o_ends), (CVal.ptr o_prev), a_interpid, a_send] h = (defaultCEnv "_channelend_new" [a_interpid] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_channelend_new" [a_interpid] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_prev) (CVal.int 0))).truthy = false → (a_send).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_add_L951_fn [(CVal.ptr o_ends), (CVal.ptr o_prev), a_interpid, a_send] h = (defaultCEnv "_channelend_new" [a_interpid] h).1))

theorem c_Modules__interpchannelsmodule_c__channelends_add_L951_thm : c_Modules__interpchannelsmodule_c__channelends_add_L951_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_add_L951_spec c_Modules__interpchannelsmodule_c__channelends_add_L951_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:980-996` (`_channelends_associate`). -/
def c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn : CFunc :=
  { name := "_channelends_associate"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 980
    lineEnd := 996
    params := ["ends", "interpid", "send"]
    body := (.seq (.callAssign "end" "_channelend_find" [(.ite (.var "send") (.field (.var "ends") "send") (.field (.var "ends") "recv")), (.var "interpid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.seq (.ifElse (.unop .not (.field (.var "end") "open")) (.ret (.unop .neg (.int 3))) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "_channelends_add" [(.var "ends"), (.var "prev"), (.var "interpid"), (.var "send")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Modules__interpchannelsmodule_c__channelends_associate_L980_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat) (a_interpid : CVal) (a_send : CVal),
    (((evalBinOp .ne (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).2 (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 "open"))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn [(CVal.ptr o_ends), a_interpid, a_send] h = (evalUnOp .neg (CVal.int 3)))) ∧
    (((evalBinOp .ne (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).2 (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 "open"))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn [(CVal.ptr o_ends), a_interpid, a_send] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_channelends_add" [(CVal.ptr o_ends), CVal.null, a_interpid, a_send] (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn [(CVal.ptr o_ends), a_interpid, a_send] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_channelends_add" [(CVal.ptr o_ends), CVal.null, a_interpid, a_send] (defaultCEnv "_channelend_find" [(if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).1, a_interpid, (evalUnOp .addr CVal.null)] (if (a_send).truthy then ((h.fields o_ends "send"), h) else ((h.fields o_ends "recv"), h)).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn [(CVal.ptr o_ends), a_interpid, a_send] h = (CVal.int 0)))

theorem c_Modules__interpchannelsmodule_c__channelends_associate_L980_thm : c_Modules__interpchannelsmodule_c__channelends_associate_L980_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_associate_L980_spec c_Modules__interpchannelsmodule_c__channelends_associate_L980_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:1310-1322` (`_channelref_new`). -/
def c_Modules__interpchannelsmodule_c__channelref_new_L1310_fn : CFunc :=
  { name := "_channelref_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1310
    lineEnd := 1322
    params := ["cid", "chan"]
    body := (.seq (.callAssign "ref" "PyMem_RawMalloc" [(.opaque "sizeof__channelref" [])]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "ref") "cid" (.var "cid")) (.seq (.assignField (.var "ref") "chan" (.var "chan")) (.seq (.assignField (.var "ref") "next" (.int 0)) (.seq (.assignField (.var "ref") "objcount" (.int 0)) (.ret (.var "ref")))))))) }

def c_Modules__interpchannelsmodule_c__channelref_new_L1310_spec : Prop :=
  ∀ (h : CHeap) (a_cid : CVal) (a_chan : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelref" [])] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelref_new_L1310_fn [a_cid, a_chan] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelref_new_L1310_fn [a_cid, a_chan] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelref" [])] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelref_new_L1310_fn [a_cid, a_chan] h = (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__channelref" [])] h).1))

theorem c_Modules__interpchannelsmodule_c__channelref_new_L1310_thm : c_Modules__interpchannelsmodule_c__channelref_new_L1310_spec := by unfold c_Modules__interpchannelsmodule_c__channelref_new_L1310_spec c_Modules__interpchannelsmodule_c__channelref_new_L1310_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:1398-1407` (`_channels_next_id`). -/
def c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn : CFunc :=
  { name := "_channels_next_id"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1398
    lineEnd := 1407
    params := ["channels"]
    body := (.seq (.assignLocal "cid" (.field (.var "channels") "next_id")) (.seq (.ifElse (.binop .lt (.var "cid") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "channels") "next_id" (.binop .add (.field (.var "channels") "next_id") (.int 1))) (.ret (.var "cid"))))) }

def c_Modules__interpchannelsmodule_c__channels_next_id_L1398_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat),
    (((evalBinOp .lt (h.fields o_channels "next_id") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn [(CVal.ptr o_channels)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (h.fields o_channels "next_id") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn [(CVal.ptr o_channels)] h).fields o_channels "next_id" = (evalBinOp .add (h.fields o_channels "next_id") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "next_id" → (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn [(CVal.ptr o_channels)] h).fields o_channels f' = h.fields o_channels f') ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn [(CVal.ptr o_channels)] h = (h.fields o_channels "next_id")))

theorem c_Modules__interpchannelsmodule_c__channels_next_id_L1398_thm : c_Modules__interpchannelsmodule_c__channels_next_id_L1398_spec := by unfold c_Modules__interpchannelsmodule_c__channels_next_id_L1398_spec c_Modules__interpchannelsmodule_c__channels_next_id_L1398_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:1544-1559` (`_channels_remove_ref`). -/
def c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn : CFunc :=
  { name := "_channels_remove_ref"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1544
    lineEnd := 1559
    params := ["channels", "ref", "prev", "pchan"]
    body := (.seq (.ifElse (.binop .eq (.var "ref") (.field (.var "channels") "head")) (.assignField (.var "channels") "head" (.field (.var "ref") "next")) (.assignField (.var "prev") "next" (.field (.var "ref") "next"))) (.seq (.assignField (.var "channels") "numopen" (.binop .sub (.field (.var "channels") "numopen") (.int 1))) (.seq (.ifElse (.binop .ne (.var "pchan") (.int 0)) (.exprStmt (.field (.var "ref") "chan")) .nop) (.exprStmt (.call "_channelref_free" [(.var "ref")]))))) }

def c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (o_ref : Nat) (o_prev : Nat) (a_pchan : CVal),
    (((evalBinOp .eq (CVal.ptr o_ref) (h.fields o_channels "head"))).truthy = true → ((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).fields = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_channels "head" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_channels "head" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).exc = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_channels "head" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_channels "head" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .eq (CVal.ptr o_ref) (h.fields o_channels "head"))).truthy = true → ((evalBinOp .ne a_pchan (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).fields = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_channels "head" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_channels "head" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).exc = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_channels "head" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_channels "head" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .eq (CVal.ptr o_ref) (h.fields o_channels "head"))).truthy = false → ((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).fields = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_prev "next" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_prev "next" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).exc = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_prev "next" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_prev "next" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .eq (CVal.ptr o_ref) (h.fields o_channels "head"))).truthy = false → ((evalBinOp .ne a_pchan (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).fields = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_prev "next" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_prev "next" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn [(CVal.ptr o_channels), (CVal.ptr o_ref), (CVal.ptr o_prev), a_pchan] h).exc = ((defaultCEnv "_channelref_free" [(CVal.ptr o_ref)] ((h.setField o_prev "next" (h.fields o_ref "next")).setField o_channels "numopen" (evalBinOp .sub ((h.setField o_prev "next" (h.fields o_ref "next")).fields o_channels "numopen") (CVal.int 1)))).2).exc))

theorem c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_thm : c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_spec := by unfold c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_spec c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:3485-3498` (`channelsmod__channel_id`). -/
def c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_fn : CFunc :=
  { name := "channelsmod__channel_id"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3485
    lineEnd := 3498
    params := ["self", "args", "kwds"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "cls" (.field (.var "state") "ChannelIDType")) (.seq (.callAssign "mod" "get_module_from_owned_type" [(.var "cls")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "mod") (.var "self"))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.call "_channelid_new" [(.var "self"), (.var "cls"), (.var "args"), (.var "kwds")])))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "get_module_state" [a_self] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_fn [a_self, a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_module_state" [a_self] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_fn [a_self, a_args, a_kwds] h = (defaultCEnv "_channelid_new" [a_self, (fieldVal (defaultCEnv "get_module_state" [a_self] h).2 (defaultCEnv "get_module_state" [a_self] h).1 "ChannelIDType"), a_args, a_kwds] (defaultCEnv "__cwp_Py_DECREF" [(defaultCEnv "get_module_from_owned_type" [(fieldVal (defaultCEnv "get_module_state" [a_self] h).2 (defaultCEnv "get_module_state" [a_self] h).1 "ChannelIDType")] (defaultCEnv "get_module_state" [a_self] h).2).1] (defaultCEnv "get_module_from_owned_type" [(fieldVal (defaultCEnv "get_module_state" [a_self] h).2 (defaultCEnv "get_module_state" [a_self] h).1 "ChannelIDType")] (defaultCEnv "get_module_state" [a_self] h).2).2).2).1))

theorem c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_thm : c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_spec c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:199-204` (`main_mod_matches`). -/
def c_Python_crossinterp_c_main_mod_matches_L199_fn : CFunc :=
  { name := "main_mod_matches"
    pyFile := "Python/crossinterp.c"
    lineStart := 199
    lineEnd := 204
    params := ["expected"]
    body := (.seq (.callAssign "mod" "PyImport_GetModule" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___main__") "_ascii") "ob_base"))]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")])) (.ret (.binop .eq (.var "mod") (.var "expected"))))) }

def c_Python_crossinterp_c_main_mod_matches_L199_spec : Prop :=
  ∀ (h : CHeap) (a_expected : CVal),
    callCFuncRet c_Python_crossinterp_c_main_mod_matches_L199_fn [a_expected] h = (evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___main__") "_ascii") "ob_base"))] h).1 a_expected)

theorem c_Python_crossinterp_c_main_mod_matches_L199_thm : c_Python_crossinterp_c_main_mod_matches_L199_spec := by unfold c_Python_crossinterp_c_main_mod_matches_L199_spec c_Python_crossinterp_c_main_mod_matches_L199_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:582-595` (`_get_pickle_dumps`). -/
def c_Python_crossinterp_c__get_pickle_dumps_L582_fn : CFunc :=
  { name := "_get_pickle_dumps"
    pyFile := "Python/crossinterp.c"
    lineStart := 582
    lineEnd := 595
    params := ["tstate"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.field (.var "tstate") "interp") "xi"))) (.seq (.assignLocal "dumps" (.field (.field (.var "state") "pickle") "dumps")) (.seq (.ifElse (.binop .ne (.var "dumps") (.int 0)) (.ret (.var "dumps")) .nop) (.seq (.callAssign "dumps" "PyImport_ImportModuleAttrString" [(.str "pickle"), (.str "dumps")]) (.seq (.ifElse (.binop .eq (.var "dumps") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "state") "pickle") "dumps" (.var "dumps")) (.ret (.var "dumps")))))))) }

def c_Python_crossinterp_c__get_pickle_dumps_L582_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "dumps") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_pickle_dumps_L582_fn [(CVal.ptr o_tstate)] h = (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "dumps"))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "dumps") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "dumps")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_pickle_dumps_L582_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "dumps") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "dumps")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__get_pickle_dumps_L582_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "dumps")] h).1))

theorem c_Python_crossinterp_c__get_pickle_dumps_L582_thm : c_Python_crossinterp_c__get_pickle_dumps_L582_spec := by unfold c_Python_crossinterp_c__get_pickle_dumps_L582_spec c_Python_crossinterp_c__get_pickle_dumps_L582_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:598-611` (`_get_pickle_loads`). -/
def c_Python_crossinterp_c__get_pickle_loads_L598_fn : CFunc :=
  { name := "_get_pickle_loads"
    pyFile := "Python/crossinterp.c"
    lineStart := 598
    lineEnd := 611
    params := ["tstate"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.field (.var "tstate") "interp") "xi"))) (.seq (.assignLocal "loads" (.field (.field (.var "state") "pickle") "loads")) (.seq (.ifElse (.binop .ne (.var "loads") (.int 0)) (.ret (.var "loads")) .nop) (.seq (.callAssign "loads" "PyImport_ImportModuleAttrString" [(.str "pickle"), (.str "loads")]) (.seq (.ifElse (.binop .eq (.var "loads") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "state") "pickle") "loads" (.var "loads")) (.ret (.var "loads")))))))) }

def c_Python_crossinterp_c__get_pickle_loads_L598_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "loads") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_pickle_loads_L598_fn [(CVal.ptr o_tstate)] h = (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "loads"))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "loads") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "loads")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_pickle_loads_L598_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_tstate "interp") "xi")) "pickle") "loads") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "loads")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__get_pickle_loads_L598_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "loads")] h).1))

theorem c_Python_crossinterp_c__get_pickle_loads_L598_thm : c_Python_crossinterp_c__get_pickle_loads_L598_spec := by unfold c_Python_crossinterp_c__get_pickle_loads_L598_spec c_Python_crossinterp_c__get_pickle_loads_L598_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:748-762` (`_set_pickle_xid_context`). -/
def c_Python_crossinterp_c__set_pickle_xid_context_L748_fn : CFunc :=
  { name := "_set_pickle_xid_context"
    pyFile := "Python/crossinterp.c"
    lineStart := 748
    lineEnd := 762
    params := ["tstate", "ctx"]
    body := (.seq (.callAssign "len" "_Py_GetMainfile" [(.field (.field (.var "ctx") "mainfile") "_utf8"), (.int 4096)]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .gt (.var "len") (.int 0)) (.seq (.assignField (.field (.var "ctx") "mainfile") "utf8" (.field (.field (.var "ctx") "mainfile") "_utf8")) (.assignField (.field (.var "ctx") "mainfile") "len" (.var "len"))) .nop)) (.ret (.int 0)))) }

def c_Python_crossinterp_c__set_pickle_xid_context_L748_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_ctx : Nat),
    (((evalBinOp .lt (defaultCEnv "_Py_GetMainfile" [(fieldVal h (h.fields o_ctx "mainfile") "_utf8"), (CVal.int 4096)] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__set_pickle_xid_context_L748_fn [a_tstate, (CVal.ptr o_ctx)] h).exc = none ∧ callCFuncRet c_Python_crossinterp_c__set_pickle_xid_context_L748_fn [a_tstate, (CVal.ptr o_ctx)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_GetMainfile" [(fieldVal h (h.fields o_ctx "mainfile") "_utf8"), (CVal.int 4096)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "_Py_GetMainfile" [(fieldVal h (h.fields o_ctx "mainfile") "_utf8"), (CVal.int 4096)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__set_pickle_xid_context_L748_fn [a_tstate, (CVal.ptr o_ctx)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_GetMainfile" [(fieldVal h (h.fields o_ctx "mainfile") "_utf8"), (CVal.int 4096)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "_Py_GetMainfile" [(fieldVal h (h.fields o_ctx "mainfile") "_utf8"), (CVal.int 4096)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__set_pickle_xid_context_L748_fn [a_tstate, (CVal.ptr o_ctx)] h = (CVal.int 0)))

theorem c_Python_crossinterp_c__set_pickle_xid_context_L748_thm : c_Python_crossinterp_c__set_pickle_xid_context_L748_spec := by unfold c_Python_crossinterp_c__set_pickle_xid_context_L748_spec c_Python_crossinterp_c__set_pickle_xid_context_L748_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:848-862` (`_PyMarshal_ReadObjectFromXIData`). -/
def c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_fn : CFunc :=
  { name := "_PyMarshal_ReadObjectFromXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 848
    lineEnd := 862
    params := ["xidata"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "shared" (.field (.var "xidata") "data")) (.seq (.callAssign "obj" "PyMarshal_ReadObjectFromString" [(.field (.var "shared") "bytes"), (.field (.var "shared") "len")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.str "object could not be unmarshalled"), (.var "cause")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cause")])) (.ret (.int 0)))))) .nop) (.ret (.var "obj")))))) }

def c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat),
    (((evalBinOp .eq (defaultCEnv "PyMarshal_ReadObjectFromString" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "bytes"), (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "len")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_fn [(CVal.ptr o_xidata)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMarshal_ReadObjectFromString" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "bytes"), (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "len")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_fn [(CVal.ptr o_xidata)] h = (defaultCEnv "PyMarshal_ReadObjectFromString" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "bytes"), (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_xidata "data") "len")] (defaultCEnv "_PyThreadState_GET" [] h).2).1))

theorem c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_thm : c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_spec := by unfold c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_spec c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1204-1218` (`_release_xid_data`). -/
def c_Python_crossinterp_c__release_xid_data_L1204_fn : CFunc :=
  { name := "_release_xid_data"
    pyFile := "Python/crossinterp.c"
    lineStart := 1204
    lineEnd := 1218
    params := ["xidata", "rawfree"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.assignLocal "res" (.ite (.var "rawfree") (.call "_PyXIData_ReleaseAndRawFree" [(.var "xidata")]) (.call "_PyXIData_Release" [(.var "xidata")]))) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "_PyXIData_Clear" [(.int 0), (.var "xidata")])) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.var "res")))))) }

def c_Python_crossinterp_c__release_xid_data_L1204_spec : Prop :=
  ∀ (h : CHeap) (a_xidata : CVal) (a_rawfree : CVal),
    (((evalBinOp .lt (if (a_rawfree).truthy then ((defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2) else ((defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__release_xid_data_L1204_fn [a_xidata, a_rawfree] h).exc = none ∧ callCFuncRet c_Python_crossinterp_c__release_xid_data_L1204_fn [a_xidata, a_rawfree] h = (if (a_rawfree).truthy then ((defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2) else ((defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2)).1)) ∧
    (((evalBinOp .lt (if (a_rawfree).truthy then ((defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2) else ((defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2)).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__release_xid_data_L1204_fn [a_xidata, a_rawfree] h = (if (a_rawfree).truthy then ((defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2) else ((defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1, (defaultCEnv "_PyXIData_Release" [a_xidata] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2)).1))

theorem c_Python_crossinterp_c__release_xid_data_L1204_thm : c_Python_crossinterp_c__release_xid_data_L1204_spec := by unfold c_Python_crossinterp_c__release_xid_data_L1204_spec c_Python_crossinterp_c__release_xid_data_L1204_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1377-1387` (`_PyXI_excinfo_clear`). -/
def c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn : CFunc :=
  { name := "_PyXI_excinfo_clear"
    pyFile := "Python/crossinterp.c"
    lineStart := 1377
    lineEnd := 1387
    params := ["info"]
    body := (.seq (.exprStmt (.call "_excinfo_clear_type" [(.unop .addr (.field (.var "info") "type"))])) (.seq (.ifElse (.binop .ne (.field (.var "info") "msg") (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.field (.var "info") "msg")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "info") "errdisplay") (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.field (.var "info") "errdisplay")])) .nop) (.exprStmt (.opaque "compound_lit" []))))) }

def c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "msg") (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "errdisplay") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).fields = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).exc = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).exc)) ∧
    (((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "msg") (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "errdisplay") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).fields = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).exc = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).exc)) ∧
    (((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "msg") (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "errdisplay") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).fields = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).exc = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).exc)) ∧
    (((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "msg") (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2.fields o_info "errdisplay") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).fields = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn [(CVal.ptr o_info)] h).exc = ((defaultCEnv "_excinfo_clear_type" [(evalUnOp .addr (h.fields o_info "type"))] h).2).exc))

theorem c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_thm : c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_spec := by unfold c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_spec c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1390-1419` (`_PyXI_excinfo_format`). -/
def c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn : CFunc :=
  { name := "_PyXI_excinfo_format"
    pyFile := "Python/crossinterp.c"
    lineStart := 1390
    lineEnd := 1419
    params := ["info"]
    body := (.seq (.exprStmt (.call "_excinfo_normalize_type" [(.unop .addr (.field (.var "info") "type")), (.unop .addr (.var "module")), (.unop .addr (.var "qualname"))])) (.ifElse (.binop .ne (.var "qualname") (.int 0)) (.ifElse (.binop .ne (.var "module") (.int 0)) (.ifElse (.binop .ne (.field (.var "info") "msg") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "%s.%s: %s"), (.var "module"), (.var "qualname"), (.field (.var "info") "msg")])) (.ret (.call "PyUnicode_FromFormat" [(.str "%s.%s"), (.var "module"), (.var "qualname")]))) (.ifElse (.binop .ne (.field (.var "info") "msg") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "%s: %s"), (.var "qualname"), (.field (.var "info") "msg")])) (.ret (.call "PyUnicode_FromString" [(.var "qualname")])))) (.ifElse (.binop .ne (.field (.var "info") "msg") (.int 0)) (.ret (.call "PyUnicode_FromString" [(.field (.var "info") "msg")])) (.ret (.call "__cwp_Py_None" []))))) }

def c_Python_crossinterp_c__PyXI_excinfo_format_L1390_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn [(CVal.ptr o_info)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s.%s: %s"), CVal.null, CVal.null, ((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg")] (defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn [(CVal.ptr o_info)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s.%s"), CVal.null, CVal.null] (defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .ne CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn [(CVal.ptr o_info)] h = (defaultCEnv "PyUnicode_FromString" [((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg")] (defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .ne CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_excinfo_normalize_type" [(evalUnOp .addr (h.fields o_info "type")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2.fields o_info "msg") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn [(CVal.ptr o_info)] h = (CVal.opaque "Py_None" [])))

theorem c_Python_crossinterp_c__PyXI_excinfo_format_L1390_thm : c_Python_crossinterp_c__PyXI_excinfo_format_L1390_spec := by unfold c_Python_crossinterp_c__PyXI_excinfo_format_L1390_spec c_Python_crossinterp_c__PyXI_excinfo_format_L1390_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1905-1912` (`xi_error_clear`). -/
def c_Python_crossinterp_c_xi_error_clear_L1905_fn : CFunc :=
  { name := "xi_error_clear"
    pyFile := "Python/crossinterp.c"
    lineStart := 1905
    lineEnd := 1912
    params := ["err"]
    body := (.seq (.assignField (.var "err") "interp" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "err") "override") (.int 0)) (.exprStmt (.call "clear_xi_failure" [(.field (.var "err") "override")])) .nop) (.exprStmt (.call "_PyXI_excinfo_clear" [(.unop .addr (.field (.var "err") "uncaught"))])))) }

def c_Python_crossinterp_c_xi_error_clear_L1905_spec : Prop :=
  ∀ (h : CHeap) (o_err : Nat),
    (((evalBinOp .ne ((h.setField o_err "interp" (CVal.int 0)).fields o_err "override") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c_xi_error_clear_L1905_fn [(CVal.ptr o_err)] h).fields = ((defaultCEnv "_PyXI_excinfo_clear" [(evalUnOp .addr ((defaultCEnv "clear_xi_failure" [((h.setField o_err "interp" (CVal.int 0)).fields o_err "override")] (h.setField o_err "interp" (CVal.int 0))).2.fields o_err "uncaught"))] (defaultCEnv "clear_xi_failure" [((h.setField o_err "interp" (CVal.int 0)).fields o_err "override")] (h.setField o_err "interp" (CVal.int 0))).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c_xi_error_clear_L1905_fn [(CVal.ptr o_err)] h).exc = ((defaultCEnv "_PyXI_excinfo_clear" [(evalUnOp .addr ((defaultCEnv "clear_xi_failure" [((h.setField o_err "interp" (CVal.int 0)).fields o_err "override")] (h.setField o_err "interp" (CVal.int 0))).2.fields o_err "uncaught"))] (defaultCEnv "clear_xi_failure" [((h.setField o_err "interp" (CVal.int 0)).fields o_err "override")] (h.setField o_err "interp" (CVal.int 0))).2).2).exc)) ∧
    (((evalBinOp .ne ((h.setField o_err "interp" (CVal.int 0)).fields o_err "override") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c_xi_error_clear_L1905_fn [(CVal.ptr o_err)] h).fields = ((defaultCEnv "_PyXI_excinfo_clear" [(evalUnOp .addr ((h.setField o_err "interp" (CVal.int 0)).fields o_err "uncaught"))] (h.setField o_err "interp" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c_xi_error_clear_L1905_fn [(CVal.ptr o_err)] h).exc = ((defaultCEnv "_PyXI_excinfo_clear" [(evalUnOp .addr ((h.setField o_err "interp" (CVal.int 0)).fields o_err "uncaught"))] (h.setField o_err "interp" (CVal.int 0))).2).exc))

theorem c_Python_crossinterp_c_xi_error_clear_L1905_thm : c_Python_crossinterp_c_xi_error_clear_L1905_spec := by unfold c_Python_crossinterp_c_xi_error_clear_L1905_spec c_Python_crossinterp_c_xi_error_clear_L1905_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1937-1962` (`xi_error_resolve_current_exc`). -/
def c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn : CFunc :=
  { name := "xi_error_resolve_current_exc"
    pyFile := "Python/crossinterp.c"
    lineStart := 1937
    lineEnd := 1962
    params := ["tstate", "override"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "override") (.int 0)) (.binop .ne (.field (.var "override") "code") (.int 0)))])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "override") (.int 0)) (.binop .ne (.field (.var "override") "code") (.int (-1))))])) (.ifElse (.binop .eq (.var "override") (.int 0)) .nop (.ifElse (.binop .eq (.field (.var "override") "code") (.int (-1))) .nop (.ifElse (.binop .ne (.var "exc") (.int 0)) (.ifElse (.binop .eq (.field (.var "override") "code") (.int (-4))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "exc"))])) .nop) .nop)))) (.ret (.var "exc"))))) }

def c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_override : Nat),
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_override) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_override) (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-1)))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_override) (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-1)))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-4)))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_override) (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-1)))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-4)))).truthy = false → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_override) (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2.fields o_override "code") (CVal.int (-1)))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn [a_tstate, (CVal.ptr o_override)] h = (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1))

theorem c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_thm : c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_spec := by unfold c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_spec c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:1989-2011` (`xi_error_set_exc`). -/
def c_Python_crossinterp_c_xi_error_set_exc_L1989_fn : CFunc :=
  { name := "xi_error_set_exc"
    pyFile := "Python/crossinterp.c"
    lineStart := 1989
    lineEnd := 2011
    params := ["tstate", "err", "exc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "xi_error_is_set" [(.var "err")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "err") "override") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "err") "interp") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "exc") (.int 0))])) (.seq (.callAssign "failure" "_PyXI_excinfo_InitFromException" [(.unop .addr (.field (.var "err") "uncaught")), (.var "exc")]) (.seq (.ifElse (.binop .ne (.var "failure") (.int 0)) (.seq (.ifElse (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_MemoryError")]) (.exprStmt (.call "xi_error_set_override_code" [(.var "tstate"), (.var "err"), (.int (-3))])) (.exprStmt (.call "xi_error_set_override_code" [(.var "tstate"), (.var "err"), (.int (-2))]))) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.ret (.var "failure"))))))))) }

def c_Python_crossinterp_c_xi_error_set_exc_L1989_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_err : Nat) (a_exc : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyErr_ExceptionMatches" [a_tstate, CVal.null] (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).1).truthy = true → ((callCFuncHeap c_Python_crossinterp_c_xi_error_set_exc_L1989_fn [a_tstate, (CVal.ptr o_err), a_exc] h).exc = none ∧ callCFuncRet c_Python_crossinterp_c_xi_error_set_exc_L1989_fn [a_tstate, (CVal.ptr o_err), a_exc] h = (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyErr_ExceptionMatches" [a_tstate, CVal.null] (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).1).truthy = false → ((callCFuncHeap c_Python_crossinterp_c_xi_error_set_exc_L1989_fn [a_tstate, (CVal.ptr o_err), a_exc] h).exc = none ∧ callCFuncRet c_Python_crossinterp_c_xi_error_set_exc_L1989_fn [a_tstate, (CVal.ptr o_err), a_exc] h = (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_xi_error_set_exc_L1989_fn [a_tstate, (CVal.ptr o_err), a_exc] h = (defaultCEnv "_PyXI_excinfo_InitFromException" [(evalUnOp .addr ((defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2.fields o_err "uncaught")), a_exc] (defaultCEnv "xi_error_is_set" [(CVal.ptr o_err)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1))

theorem c_Python_crossinterp_c_xi_error_set_exc_L1989_thm : c_Python_crossinterp_c_xi_error_set_exc_L1989_spec := by unfold c_Python_crossinterp_c_xi_error_set_exc_L1989_spec c_Python_crossinterp_c_xi_error_set_exc_L1989_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:2150-2158` (`_sharednsitem_clear_value`). -/
def c_Python_crossinterp_c__sharednsitem_clear_value_L2150_fn : CFunc :=
  { name := "_sharednsitem_clear_value"
    pyFile := "Python/crossinterp.c"
    lineStart := 2150
    lineEnd := 2158
    params := ["item"]
    body := (.seq (.assignLocal "xidata" (.field (.var "item") "xidata")) (.ifElse (.binop .ne (.var "xidata") (.int 0)) (.seq (.assignField (.var "item") "xidata" (.int 0)) (.seq (.assignLocal "rawfree" (.int 1)) (.exprStmt (.call "_release_xid_data" [(.var "xidata"), (.var "rawfree")])))) .nop)) }

def c_Python_crossinterp_c__sharednsitem_clear_value_L2150_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .ne (h.fields o_item "xidata") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_value_L2150_fn [(CVal.ptr o_item)] h).fields = ((defaultCEnv "_release_xid_data" [(h.fields o_item "xidata"), (CVal.int 1)] (h.setField o_item "xidata" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_value_L2150_fn [(CVal.ptr o_item)] h).exc = ((defaultCEnv "_release_xid_data" [(h.fields o_item "xidata"), (CVal.int 1)] (h.setField o_item "xidata" (CVal.int 0))).2).exc)) ∧
    (((evalBinOp .ne (h.fields o_item "xidata") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_value_L2150_fn [(CVal.ptr o_item)] h) = h))

theorem c_Python_crossinterp_c__sharednsitem_clear_value_L2150_thm : c_Python_crossinterp_c__sharednsitem_clear_value_L2150_spec := by unfold c_Python_crossinterp_c__sharednsitem_clear_value_L2150_spec c_Python_crossinterp_c__sharednsitem_clear_value_L2150_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:1712-1719` (`_channel_clear_closing`). -/
def c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn : CFunc :=
  { name := "_channel_clear_closing"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1712
    lineEnd := 1719
    params := ["chan"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.ifElse (.binop .ne (.field (.var "chan") "closing") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.field (.var "chan") "closing")])) (.assignField (.var "chan") "closing" (.int 0))) .nop) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])))) }

def c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat),
    (((evalBinOp .ne ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.fields o_chan "closing") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn [(CVal.ptr o_chan)] h).fields = ((defaultCEnv "PyThread_release_lock" [(((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.setField o_chan "closing" (CVal.int 0)).fields o_chan "mutex")] ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.setField o_chan "closing" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn [(CVal.ptr o_chan)] h).exc = ((defaultCEnv "PyThread_release_lock" [(((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.setField o_chan "closing" (CVal.int 0)).fields o_chan "mutex")] ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.setField o_chan "closing" (CVal.int 0))).2).exc)) ∧
    (((evalBinOp .ne ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.fields o_chan "closing") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn [(CVal.ptr o_chan)] h).fields = ((defaultCEnv "PyThread_release_lock" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.fields o_chan "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn [(CVal.ptr o_chan)] h).exc = ((defaultCEnv "PyThread_release_lock" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2.fields o_chan "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h).2).2).exc))

theorem c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_thm : c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_spec := by unfold c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_spec c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:1722-1732` (`_channel_finish_closing`). -/
def c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_fn : CFunc :=
  { name := "_channel_finish_closing"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1722
    lineEnd := 1732
    params := ["chan"]
    body := (.seq (.assignLocal "closing" (.field (.var "chan") "closing")) (.seq (.ifElse (.binop .eq (.var "closing") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "ref" (.field (.var "closing") "ref")) (.seq (.exprStmt (.call "_channel_clear_closing" [(.var "chan")])) (.seq (.assignField (.var "ref") "chan" (.int 0)) (.exprStmt (.call "_channel_free" [(.var "chan")]))))))) }

def c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat),
    (((evalBinOp .eq (h.fields o_chan "closing") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_fn [(CVal.ptr o_chan)] h = CVal.void)) ∧
    (((evalBinOp .eq (h.fields o_chan "closing") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_fn [(CVal.ptr o_chan)] h).fields = ((defaultCEnv "_channel_free" [(CVal.ptr o_chan)] (setFieldVal (defaultCEnv "_channel_clear_closing" [(CVal.ptr o_chan)] h).2 (fieldVal h (h.fields o_chan "closing") "ref") "chan" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_fn [(CVal.ptr o_chan)] h).exc = ((defaultCEnv "_channel_free" [(CVal.ptr o_chan)] (setFieldVal (defaultCEnv "_channel_clear_closing" [(CVal.ptr o_chan)] h).2 (fieldVal h (h.fields o_chan "closing") "ref") "chan" (CVal.int 0))).2).exc))

theorem c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_thm : c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_spec := by unfold c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_spec c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:2735-2751` (`add_channelid_type`). -/
def c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn : CFunc :=
  { name := "add_channelid_type"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2735
    lineEnd := 2751
    params := ["mod"]
    body := (.seq (.callAssign "cls" "PyType_FromModuleAndSpec" [(.var "mod"), (.unop .addr (.var "channelid_typespec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddType" [(.var "mod"), (.var "cls")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cls")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "ensure_xid_class" [(.var "cls"), (.opaque "compound_lit" [])]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cls")])) (.ret (.int 0))) .nop) (.ret (.var "cls")))))) }

def c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn [a_mod] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1] (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn [a_mod] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1] (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1, (CVal.opaque "compound_lit" [])] (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1] (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn [a_mod] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1] (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1, (CVal.opaque "compound_lit" [])] (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1] (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn [a_mod] h = (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h).1))

theorem c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_thm : c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_spec := by unfold c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_spec c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_fn; c_wp_ext

/-- Mirror of `Modules/_interpchannelsmodule.c:2912-2921` (`clear_interpreter`). -/
def c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn : CFunc :=
  { name := "clear_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2912
    lineEnd := 2921
    params := ["data"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "interp" (.var "data")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "interp") (.call "_get_current_interp" []))])) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.exprStmt (.call "_channels_clear_interpreter" [(.unop .addr (.field (.var "_globals") "channels")), (.var "interpid")])))))) }

def c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal),
    (((evalBinOp .eq (fieldVal h CVal.null "module_count") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn [a_data] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h CVal.null "module_count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn [a_data] h).fields = ((defaultCEnv "_channels_clear_interpreter" [(evalUnOp .addr (fieldVal (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2 CVal.null "channels")), (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).1] (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn [a_data] h).exc = ((defaultCEnv "_channels_clear_interpreter" [(evalUnOp .addr (fieldVal (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2 CVal.null "channels")), (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).1] (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2).2).exc))

theorem c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_thm : c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_spec := by unfold c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_spec c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:381-385` (`value_error_ptr`). -/
def c_Modules__decimal__decimal_c_value_error_ptr_L381_fn : CFunc :=
  { name := "value_error_ptr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 381
    lineEnd := 385
    params := ["mesg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.var "mesg")])) (.ret (.int 0))) }

def c_Modules__decimal__decimal_c_value_error_ptr_L381_spec : Prop :=
  ∀ (h : CHeap) (a_mesg : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_value_error_ptr_L381_fn [a_mesg] h).exc.isSome = true ∧
    callCFuncRet c_Modules__decimal__decimal_c_value_error_ptr_L381_fn [a_mesg] h = (CVal.int 0)

theorem c_Modules__decimal__decimal_c_value_error_ptr_L381_thm : c_Modules__decimal__decimal_c_value_error_ptr_L381_spec := by unfold c_Modules__decimal__decimal_c_value_error_ptr_L381_spec c_Modules__decimal__decimal_c_value_error_ptr_L381_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:388-392` (`type_error_int`). -/
def c_Modules__decimal__decimal_c_type_error_int_L388_fn : CFunc :=
  { name := "type_error_int"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 388
    lineEnd := 392
    params := ["mesg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.var "mesg")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__decimal__decimal_c_type_error_int_L388_spec : Prop :=
  ∀ (h : CHeap) (a_mesg : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_type_error_int_L388_fn [a_mesg] h).exc.isSome = true ∧
    callCFuncRet c_Modules__decimal__decimal_c_type_error_int_L388_fn [a_mesg] h = (evalUnOp .neg (CVal.int 1))

theorem c_Modules__decimal__decimal_c_type_error_int_L388_thm : c_Modules__decimal__decimal_c_type_error_int_L388_spec := by unfold c_Modules__decimal__decimal_c_type_error_int_L388_spec c_Modules__decimal__decimal_c_type_error_int_L388_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:395-399` (`runtime_error_int`). -/
def c_Modules__decimal__decimal_c_runtime_error_int_L395_fn : CFunc :=
  { name := "runtime_error_int"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 395
    lineEnd := 399
    params := ["mesg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.var "mesg")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__decimal__decimal_c_runtime_error_int_L395_spec : Prop :=
  ∀ (h : CHeap) (a_mesg : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_runtime_error_int_L395_fn [a_mesg] h).exc.isSome = true ∧
    callCFuncRet c_Modules__decimal__decimal_c_runtime_error_int_L395_fn [a_mesg] h = (evalUnOp .neg (CVal.int 1))

theorem c_Modules__decimal__decimal_c_runtime_error_int_L395_thm : c_Modules__decimal__decimal_c_runtime_error_int_L395_spec := by unfold c_Modules__decimal__decimal_c_runtime_error_int_L395_spec c_Modules__decimal__decimal_c_runtime_error_int_L395_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:404-408` (`runtime_error_ptr`). -/
def c_Modules__decimal__decimal_c_runtime_error_ptr_L404_fn : CFunc :=
  { name := "runtime_error_ptr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 404
    lineEnd := 408
    params := ["mesg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.var "mesg")])) (.ret (.int 0))) }

def c_Modules__decimal__decimal_c_runtime_error_ptr_L404_spec : Prop :=
  ∀ (h : CHeap) (a_mesg : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_runtime_error_ptr_L404_fn [a_mesg] h).exc.isSome = true ∧
    callCFuncRet c_Modules__decimal__decimal_c_runtime_error_ptr_L404_fn [a_mesg] h = (CVal.int 0)

theorem c_Modules__decimal__decimal_c_runtime_error_ptr_L404_thm : c_Modules__decimal__decimal_c_runtime_error_ptr_L404_spec := by unfold c_Modules__decimal__decimal_c_runtime_error_ptr_L404_spec c_Modules__decimal__decimal_c_runtime_error_ptr_L404_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:899-905` (`context_getround`). -/
def c_Modules__decimal__decimal_c_context_getround_L899_fn : CFunc :=
  { name := "context_getround"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 899
    lineEnd := 905
    params := ["self", "_unused_closure"]
    body := (.seq (.callAssign "i" "mpd_getround" [(.unop .addr (.field (.var "self") "ctx"))]) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.ret (.call "_Py_NewRef" [(.index (.field (.var "state") "round_map") (.var "i"))])))) }

def c_Modules__decimal__decimal_c_context_getround_L899_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_context_getround_L899_fn [(CVal.ptr o_self), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(indexVal (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] (defaultCEnv "mpd_getround" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).2 (fieldVal (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] (defaultCEnv "mpd_getround" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).2 (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] (defaultCEnv "mpd_getround" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).1 "round_map") (defaultCEnv "mpd_getround" [(evalUnOp .addr (h.fields o_self "ctx"))] h).1)] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] (defaultCEnv "mpd_getround" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).2).1

theorem c_Modules__decimal__decimal_c_context_getround_L899_thm : c_Modules__decimal__decimal_c_context_getround_L899_spec := by unfold c_Modules__decimal__decimal_c_context_getround_L899_spec c_Modules__decimal__decimal_c_context_getround_L899_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:1085-1102` (`context_setround`). -/
def c_Modules__decimal__decimal_c_context_setround_L1085_fn : CFunc :=
  { name := "context_setround"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1085
    lineEnd := 1102
    params := ["self", "value", "_unused_closure"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.seq (.callAssign "x" "getround" [(.var "state"), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "x") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.ifElse (.unop .not (.call "mpd_qsetround" [(.var "ctx"), (.var "x")])) (.ret (.call "runtime_error_int" [(.str "internal error in context_setround")])) .nop) (.ret (.int 0))))))) }

def c_Modules__decimal__decimal_c_context_setround_L1085_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setround_L1085_fn [(CVal.ptr o_self), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not (defaultCEnv "mpd_qsetround" [(evalUnOp .addr ((defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2.fields o_self "ctx")), (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1] (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_setround_L1085_fn [(CVal.ptr o_self), a_value, a__unused_closure] h = (defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_setround")] (defaultCEnv "mpd_qsetround" [(evalUnOp .addr ((defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2.fields o_self "ctx")), (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1] (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not (defaultCEnv "mpd_qsetround" [(evalUnOp .addr ((defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2.fields o_self "ctx")), (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).1] (defaultCEnv "getround" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).1, a_value] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_setround_L1085_fn [(CVal.ptr o_self), a_value, a__unused_closure] h = (CVal.int 0)))

theorem c_Modules__decimal__decimal_c_context_setround_L1085_thm : c_Modules__decimal__decimal_c_context_setround_L1085_spec := by unfold c_Modules__decimal__decimal_c_context_setround_L1085_spec c_Modules__decimal__decimal_c_context_setround_L1085_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-interpchannelsmodule-c-wait-for-lock-L204"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["wait_for_lock"]
    statement := "wait_for_lock satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:204-221"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_wait_for_lock_L204_spec
    thm := some ``c_Modules__interpchannelsmodule_c_wait_for_lock_L204_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-ensure-highlevel-module-loaded-L224"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["ensure_highlevel_module_loaded"]
    statement := "ensure_highlevel_module_loaded satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:224-237"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_spec
    thm := some ``c_Modules__interpchannelsmodule_c_ensure_highlevel_module_loaded_L224_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-clear-L478"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_clear"]
    statement := "_waiting_clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:478-486"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_clear_L478_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_clear_L478_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-release-L503"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_release"]
    statement := "_waiting_release satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:503-516"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_release_L503_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_release_L503_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-init-L551"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_init"]
    statement := "_channelitem_init satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:551-572"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_init_L551_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_init_L551_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-get-L735"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_get"]
    statement := "_channelqueue_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:735-751"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_get_L735_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_get_L735_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-new-L917"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_new"]
    statement := "_channelends_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:917-929"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_new_L917_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_new_L917_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-add-L951"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_add"]
    statement := "_channelends_add satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:951-977"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_add_L951_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_add_L951_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-associate-L980"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_associate"]
    statement := "_channelends_associate satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:980-996"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_associate_L980_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_associate_L980_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelref-new-L1310"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelref_new"]
    statement := "_channelref_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1310-1322"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelref_new_L1310_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelref_new_L1310_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-next-id-L1398"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_next_id"]
    statement := "_channels_next_id satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1398-1407"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_next_id_L1398_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_next_id_L1398_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-remove-ref-L1544"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_remove_ref"]
    statement := "_channels_remove_ref satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1544-1559"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_remove_ref_L1544_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-channel-id-L3485"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod__channel_id"]
    statement := "channelsmod__channel_id satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3485-3498"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_thm },
  { id := "c-wp-Python-crossinterp-c-main-mod-matches-L199"
    pyFile := "Python/crossinterp.c"
    pyFns := ["main_mod_matches"]
    statement := "main_mod_matches satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:199-204"
    status := .proven
    prop := ``c_Python_crossinterp_c_main_mod_matches_L199_spec
    thm := some ``c_Python_crossinterp_c_main_mod_matches_L199_thm },
  { id := "c-wp-Python-crossinterp-c-get-pickle-dumps-L582"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_get_pickle_dumps"]
    statement := "_get_pickle_dumps satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:582-595"
    status := .proven
    prop := ``c_Python_crossinterp_c__get_pickle_dumps_L582_spec
    thm := some ``c_Python_crossinterp_c__get_pickle_dumps_L582_thm },
  { id := "c-wp-Python-crossinterp-c-get-pickle-loads-L598"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_get_pickle_loads"]
    statement := "_get_pickle_loads satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:598-611"
    status := .proven
    prop := ``c_Python_crossinterp_c__get_pickle_loads_L598_spec
    thm := some ``c_Python_crossinterp_c__get_pickle_loads_L598_thm },
  { id := "c-wp-Python-crossinterp-c-set-pickle-xid-context-L748"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_set_pickle_xid_context"]
    statement := "_set_pickle_xid_context satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:748-762"
    status := .proven
    prop := ``c_Python_crossinterp_c__set_pickle_xid_context_L748_spec
    thm := some ``c_Python_crossinterp_c__set_pickle_xid_context_L748_thm },
  { id := "c-wp-Python-crossinterp-c-PyMarshal-ReadObjectFromXIData-L848"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyMarshal_ReadObjectFromXIData"]
    statement := "_PyMarshal_ReadObjectFromXIData satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:848-862"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_spec
    thm := some ``c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_thm },
  { id := "c-wp-Python-crossinterp-c-release-xid-data-L1204"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_release_xid_data"]
    statement := "_release_xid_data satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1204-1218"
    status := .proven
    prop := ``c_Python_crossinterp_c__release_xid_data_L1204_spec
    thm := some ``c_Python_crossinterp_c__release_xid_data_L1204_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-excinfo-clear-L1377"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_excinfo_clear"]
    statement := "_PyXI_excinfo_clear satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:1377-1387"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_spec
    thm := some ``c_Python_crossinterp_c__PyXI_excinfo_clear_L1377_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-excinfo-format-L1390"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_excinfo_format"]
    statement := "_PyXI_excinfo_format satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:1390-1419"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_excinfo_format_L1390_spec
    thm := some ``c_Python_crossinterp_c__PyXI_excinfo_format_L1390_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-clear-L1905"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_clear"]
    statement := "xi_error_clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1905-1912"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_clear_L1905_spec
    thm := some ``c_Python_crossinterp_c_xi_error_clear_L1905_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-resolve-current-exc-L1937"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_resolve_current_exc"]
    statement := "xi_error_resolve_current_exc satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/crossinterp.c:1937-1962"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_spec
    thm := some ``c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-set-exc-L1989"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_set_exc"]
    statement := "xi_error_set_exc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:1989-2011"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_set_exc_L1989_spec
    thm := some ``c_Python_crossinterp_c_xi_error_set_exc_L1989_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-clear-value-L2150"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_clear_value"]
    statement := "_sharednsitem_clear_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:2150-2158"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_clear_value_L2150_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_clear_value_L2150_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-clear-closing-L1712"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_clear_closing"]
    statement := "_channel_clear_closing satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1712-1719"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_clear_closing_L1712_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-finish-closing-L1722"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_finish_closing"]
    statement := "_channel_finish_closing satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1722-1732"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_finish_closing_L1722_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-add-channelid-type-L2735"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["add_channelid_type"]
    statement := "add_channelid_type satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2735-2751"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_spec
    thm := some ``c_Modules__interpchannelsmodule_c_add_channelid_type_L2735_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-clear-interpreter-L2912"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["clear_interpreter"]
    statement := "clear_interpreter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2912-2921"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_spec
    thm := some ``c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_thm },
  { id := "c-wp-Modules-decimal-decimal-c-value-error-ptr-L381"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["value_error_ptr"]
    statement := "value_error_ptr satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:381-385"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_value_error_ptr_L381_spec
    thm := some ``c_Modules__decimal__decimal_c_value_error_ptr_L381_thm },
  { id := "c-wp-Modules-decimal-decimal-c-type-error-int-L388"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["type_error_int"]
    statement := "type_error_int satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:388-392"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_type_error_int_L388_spec
    thm := some ``c_Modules__decimal__decimal_c_type_error_int_L388_thm },
  { id := "c-wp-Modules-decimal-decimal-c-runtime-error-int-L395"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["runtime_error_int"]
    statement := "runtime_error_int satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:395-399"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_runtime_error_int_L395_spec
    thm := some ``c_Modules__decimal__decimal_c_runtime_error_int_L395_thm },
  { id := "c-wp-Modules-decimal-decimal-c-runtime-error-ptr-L404"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["runtime_error_ptr"]
    statement := "runtime_error_ptr satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:404-408"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_runtime_error_ptr_L404_spec
    thm := some ``c_Modules__decimal__decimal_c_runtime_error_ptr_L404_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-getround-L899"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_getround"]
    statement := "context_getround satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:899-905"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_getround_L899_spec
    thm := some ``c_Modules__decimal__decimal_c_context_getround_L899_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-setround-L1085"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_setround"]
    statement := "context_setround satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1085-1102"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_setround_L1085_spec
    thm := some ``c_Modules__decimal__decimal_c_context_setround_L1085_thm }
]

end PyLean.CWP.CWave20a
