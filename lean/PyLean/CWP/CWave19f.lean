import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pystats.c:770-782` (`_PyStats_ThreadInit`). -/
def c_Python_pystats_c__PyStats_ThreadInit_L770_fn : CFunc :=
  { name := "_PyStats_ThreadInit"
    pyFile := "Python/pystats.c"
    lineStart := 770
    lineEnd := 782
    params := ["interp", "tstate"]
    body := (.ret (.int 1)) }

def c_Python_pystats_c__PyStats_ThreadInit_L770_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_tstate : CVal),
    callCFuncRet c_Python_pystats_c__PyStats_ThreadInit_L770_fn [a_interp, a_tstate] h = (CVal.int 1)

theorem c_Python_pystats_c__PyStats_ThreadInit_L770_thm : c_Python_pystats_c__PyStats_ThreadInit_L770_spec := by unfold c_Python_pystats_c__PyStats_ThreadInit_L770_spec c_Python_pystats_c__PyStats_ThreadInit_L770_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:226-235` (`is_terminator_uop`). -/
def c_Python_optimizer_analysis_c_is_terminator_uop_L226_fn : CFunc :=
  { name := "is_terminator_uop"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 226
    lineEnd := 235
    params := ["uop"]
    body := (.seq (.assignLocal "opcode" (.field (.var "uop") "opcode")) (.ret (.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 300)) (.binop .eq (.var "opcode") (.int 524))) (.binop .eq (.var "opcode") (.int 405))) (.binop .eq (.var "opcode") (.int 399))))) }

def c_Python_optimizer_analysis_c_is_terminator_uop_L226_spec : Prop :=
  ∀ (h : CHeap) (o_uop : Nat),
    callCFuncRet c_Python_optimizer_analysis_c_is_terminator_uop_L226_fn [(CVal.ptr o_uop)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (h.fields o_uop "opcode") (CVal.int 300)) (evalBinOp .eq (h.fields o_uop "opcode") (CVal.int 524))) (evalBinOp .eq (h.fields o_uop "opcode") (CVal.int 405))) (evalBinOp .eq (h.fields o_uop "opcode") (CVal.int 399)))

theorem c_Python_optimizer_analysis_c_is_terminator_uop_L226_thm : c_Python_optimizer_analysis_c_is_terminator_uop_L226_spec := by unfold c_Python_optimizer_analysis_c_is_terminator_uop_L226_spec c_Python_optimizer_analysis_c_is_terminator_uop_L226_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:504-507` (`get_current_code_object`). -/
def c_Python_optimizer_analysis_c_get_current_code_object_L504_fn : CFunc :=
  { name := "get_current_code_object"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 504
    lineEnd := 507
    params := ["ctx"]
    body := (.ret (.field (.field (.var "ctx") "frame") "code")) }

def c_Python_optimizer_analysis_c_get_current_code_object_L504_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    callCFuncRet c_Python_optimizer_analysis_c_get_current_code_object_L504_fn [(CVal.ptr o_ctx)] h = (fieldVal h (h.fields o_ctx "frame") "code")

theorem c_Python_optimizer_analysis_c_get_current_code_object_L504_thm : c_Python_optimizer_analysis_c_get_current_code_object_L504_spec := by unfold c_Python_optimizer_analysis_c_get_current_code_object_L504_spec c_Python_optimizer_analysis_c_get_current_code_object_L504_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:510-513` (`get_co_name`). -/
def c_Python_optimizer_analysis_c_get_co_name_L510_fn : CFunc :=
  { name := "get_co_name"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 510
    lineEnd := 513
    params := ["ctx", "index"]
    body := (.ret (.call "__cwp_PyTuple_GET_ITEM" [(.field (.call "get_current_code_object" [(.var "ctx")]) "co_names"), (.var "index")])) }

def c_Python_optimizer_analysis_c_get_co_name_L510_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (i_index : Int),
    callCFuncRet c_Python_optimizer_analysis_c_get_co_name_L510_fn [a_ctx, (CVal.int i_index)] h = (defaultCEnv "__cwp_PyTuple_GET_ITEM" [(fieldVal (defaultCEnv "get_current_code_object" [a_ctx] h).2 (defaultCEnv "get_current_code_object" [a_ctx] h).1 "co_names"), (CVal.int i_index)] (defaultCEnv "get_current_code_object" [a_ctx] h).2).1

theorem c_Python_optimizer_analysis_c_get_co_name_L510_thm : c_Python_optimizer_analysis_c_get_co_name_L510_spec := by unfold c_Python_optimizer_analysis_c_get_co_name_L510_spec c_Python_optimizer_analysis_c_get_co_name_L510_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:533-541` (`test_bit_set_in_true`). -/
def c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_fn : CFunc :=
  { name := "test_bit_set_in_true"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 533
    lineEnd := 541
    params := ["bit"]
    body := (.seq (.assignLocal "true_bits" (.unop .addr (.bool true))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.binop .bxor (.var "true_bits") (.unop .addr (.bool false))) (.binop .shl (.int 1) (.var "bit")))])) (.ret (.binop .band (.var "true_bits") (.binop .shl (.int 1) (.var "bit")))))) }

def c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_spec : Prop :=
  ∀ (h : CHeap) (a_bit : CVal),
    callCFuncRet c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_fn [a_bit] h = (evalBinOp .band (evalUnOp .addr (CVal.bool true)) (evalBinOp .shl (CVal.int 1) a_bit))

theorem c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_thm : c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_spec := by unfold c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_spec c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:50-63` (`RingBuf_Init`). -/
def c_Modules__queuemodule_c_RingBuf_Init_L50_fn : CFunc :=
  { name := "RingBuf_Init"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 50
    lineEnd := 63
    params := ["buf"]
    body := (.seq (.assignField (.var "buf") "put_idx" (.int 0)) (.seq (.assignField (.var "buf") "get_idx" (.int 0)) (.seq (.assignField (.var "buf") "items_cap" (.int 0)) (.seq (.assignField (.var "buf") "num_items" (.int 0)) (.seq (.assignField (.var "buf") "items" (.call "PyMem_Calloc" [(.var "INITIAL_RING_BUF_CAPACITY"), (.opaque "sizeof_PyObject__" [])])) (.seq (.ifElse (.binop .eq (.field (.var "buf") "items") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "buf") "items_cap" (.var "INITIAL_RING_BUF_CAPACITY")) (.ret (.int 0))))))))) }

def c_Modules__queuemodule_c_RingBuf_Init_L50_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    (((evalBinOp .eq (((defaultCEnv "PyMem_Calloc" [CVal.null, (CVal.opaque "sizeof_PyObject__" [])] ((((h.setField o_buf "put_idx" (CVal.int 0)).setField o_buf "get_idx" (CVal.int 0)).setField o_buf "items_cap" (CVal.int 0)).setField o_buf "num_items" (CVal.int 0))).2.setField o_buf "items" (defaultCEnv "PyMem_Calloc" [CVal.null, (CVal.opaque "sizeof_PyObject__" [])] ((((h.setField o_buf "put_idx" (CVal.int 0)).setField o_buf "get_idx" (CVal.int 0)).setField o_buf "items_cap" (CVal.int 0)).setField o_buf "num_items" (CVal.int 0))).1).fields o_buf "items") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "put_idx" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "get_idx" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "items_cap" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "num_items" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).exc.isSome = true ∧ callCFuncRet c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (((defaultCEnv "PyMem_Calloc" [CVal.null, (CVal.opaque "sizeof_PyObject__" [])] ((((h.setField o_buf "put_idx" (CVal.int 0)).setField o_buf "get_idx" (CVal.int 0)).setField o_buf "items_cap" (CVal.int 0)).setField o_buf "num_items" (CVal.int 0))).2.setField o_buf "items" (defaultCEnv "PyMem_Calloc" [CVal.null, (CVal.opaque "sizeof_PyObject__" [])] ((((h.setField o_buf "put_idx" (CVal.int 0)).setField o_buf "get_idx" (CVal.int 0)).setField o_buf "items_cap" (CVal.int 0)).setField o_buf "num_items" (CVal.int 0))).1).fields o_buf "items") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "put_idx" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "get_idx" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "items_cap" = CVal.null ∧ (callCFuncHeap c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h).fields o_buf "num_items" = (CVal.int 0) ∧ callCFuncRet c_Modules__queuemodule_c_RingBuf_Init_L50_fn [(CVal.ptr o_buf)] h = (CVal.int 0)))

theorem c_Modules__queuemodule_c_RingBuf_Init_L50_thm : c_Modules__queuemodule_c_RingBuf_Init_L50_spec := by unfold c_Modules__queuemodule_c_RingBuf_Init_L50_spec c_Modules__queuemodule_c_RingBuf_Init_L50_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:66-70` (`RingBuf_At`). -/
def c_Modules__queuemodule_c_RingBuf_At_L66_fn : CFunc :=
  { name := "RingBuf_At"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 66
    lineEnd := 70
    params := ["buf", "idx"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "idx") (.int 0)) (.binop .lt (.var "idx") (.field (.var "buf") "num_items")))])) (.ret (.index (.field (.var "buf") "items") (.binop .mod (.binop .add (.field (.var "buf") "get_idx") (.var "idx")) (.field (.var "buf") "items_cap"))))) }

def c_Modules__queuemodule_c_RingBuf_At_L66_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat) (a_idx : CVal),
    callCFuncRet c_Modules__queuemodule_c_RingBuf_At_L66_fn [(CVal.ptr o_buf), a_idx] h = (indexVal h (h.fields o_buf "items") (evalBinOp .mod (evalBinOp .add (h.fields o_buf "get_idx") a_idx) (h.fields o_buf "items_cap")))

theorem c_Modules__queuemodule_c_RingBuf_At_L66_thm : c_Modules__queuemodule_c_RingBuf_At_L66_spec := by unfold c_Modules__queuemodule_c_RingBuf_At_L66_spec c_Modules__queuemodule_c_RingBuf_At_L66_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:249-264` (`simplequeue_new_impl`). -/
def c_Modules__queuemodule_c_simplequeue_new_impl_L249_fn : CFunc :=
  { name := "simplequeue_new_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 249
    lineEnd := 264
    params := ["type"]
    body := (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "self") (.int 0)) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.ifElse (.binop .lt (.call "RingBuf_Init" [(.unop .addr (.field (.var "self") "buf"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop)) .nop) (.ret (.var "self")))) }

def c_Modules__queuemodule_c_simplequeue_new_impl_L249_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "RingBuf_Init" [(evalUnOp .addr (fieldVal (setFieldVal (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "weakreflist" (CVal.int 0)) (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "buf"))] (setFieldVal (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "weakreflist" (CVal.int 0))).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__queuemodule_c_simplequeue_new_impl_L249_fn [a_type] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "RingBuf_Init" [(evalUnOp .addr (fieldVal (setFieldVal (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "weakreflist" (CVal.int 0)) (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "buf"))] (setFieldVal (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "weakreflist" (CVal.int 0))).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__queuemodule_c_simplequeue_new_impl_L249_fn [a_type] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__queuemodule_c_simplequeue_new_impl_L249_fn [a_type] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1))

theorem c_Modules__queuemodule_c_simplequeue_new_impl_L249_thm : c_Modules__queuemodule_c_simplequeue_new_impl_L249_spec := by unfold c_Modules__queuemodule_c_simplequeue_new_impl_L249_spec c_Modules__queuemodule_c_simplequeue_new_impl_L249_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:273-284` (`maybe_handoff_item`). -/
def c_Modules__queuemodule_c_maybe_handoff_item_L273_fn : CFunc :=
  { name := "maybe_handoff_item"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 273
    lineEnd := 284
    params := ["arg", "park_arg", "has_more_waiters"]
    body := (.seq (.assignLocal "data" (.var "arg")) (.seq (.assignLocal "item" (.var "park_arg")) (.seq (.assignField (.field (.var "data") "queue") "has_threads_waiting" (.var "has_more_waiters")) (.seq (.assignField (.var "data") "handed_off" (.binop .ne (.var "item") (.int 0))) (.ifElse (.field (.var "data") "handed_off") (.exprStmt (.call "__cwp_Py_NewRef" [(.field (.var "data") "item")])) .nop))))) }

def c_Modules__queuemodule_c_maybe_handoff_item_L273_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat) (a_park_arg : CVal) (a_has_more_waiters : CVal),
    (((((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0))).fields o_arg "handed_off")).truthy = true → ((callCFuncHeap c_Modules__queuemodule_c_maybe_handoff_item_L273_fn [(CVal.ptr o_arg), a_park_arg, a_has_more_waiters] h).fields = ((defaultCEnv "__cwp_Py_NewRef" [(((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0))).fields o_arg "item")] ((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0)))).2).fields ∧ (callCFuncHeap c_Modules__queuemodule_c_maybe_handoff_item_L273_fn [(CVal.ptr o_arg), a_park_arg, a_has_more_waiters] h).exc = ((defaultCEnv "__cwp_Py_NewRef" [(((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0))).fields o_arg "item")] ((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0)))).2).exc)) ∧
    (((((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0))).fields o_arg "handed_off")).truthy = false → ((callCFuncHeap c_Modules__queuemodule_c_maybe_handoff_item_L273_fn [(CVal.ptr o_arg), a_park_arg, a_has_more_waiters] h).fields = (((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0)))).fields ∧ (callCFuncHeap c_Modules__queuemodule_c_maybe_handoff_item_L273_fn [(CVal.ptr o_arg), a_park_arg, a_has_more_waiters] h).exc = (((setFieldVal h (h.fields o_arg "queue") "has_threads_waiting" a_has_more_waiters).setField o_arg "handed_off" (evalBinOp .ne a_park_arg (CVal.int 0)))).exc))

theorem c_Modules__queuemodule_c_maybe_handoff_item_L273_thm : c_Modules__queuemodule_c_maybe_handoff_item_L273_spec := by unfold c_Modules__queuemodule_c_maybe_handoff_item_L273_spec c_Modules__queuemodule_c_maybe_handoff_item_L273_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:302-323` (`_queue_SimpleQueue_put_impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn : CFunc :=
  { name := "_queue_SimpleQueue_put_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 302
    lineEnd := 323
    params := ["self", "item", "block", "timeout"]
    body := (.seq (.ifElse (.field (.var "self") "has_threads_waiting") (.seq (.assignLocal "data" (.opaque "init_list" [(.int 0), (.var "self"), (.var "item")])) (.seq (.exprStmt (.call "_PyParkingLot_Unpark" [(.unop .addr (.field (.var "self") "has_threads_waiting")), (.var "maybe_handoff_item"), (.unop .addr (.var "data"))])) (.ifElse (.field (.var "data") "handed_off") (.ret (.call "__cwp_Py_None" [])) .nop))) .nop) (.seq (.ifElse (.binop .lt (.call "RingBuf_Put" [(.unop .addr (.field (.var "self") "buf")), (.var "item")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_item : CVal) (a_block : CVal) (a_timeout : CVal),
    (((h.fields o_self "has_threads_waiting")).truthy = true → ((fieldVal (defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]) "handed_off")).truthy = true → (callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn [(CVal.ptr o_self), a_item, a_block, a_timeout] h = (CVal.opaque "Py_None" []))) ∧
    (((h.fields o_self "has_threads_waiting")).truthy = true → ((fieldVal (defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]) "handed_off")).truthy = false → ((evalBinOp .lt (defaultCEnv "RingBuf_Put" [(evalUnOp .addr ((defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2.fields o_self "buf")), a_item] (defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn [(CVal.ptr o_self), a_item, a_block, a_timeout] h = (CVal.int 0))) ∧
    (((h.fields o_self "has_threads_waiting")).truthy = true → ((fieldVal (defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]) "handed_off")).truthy = false → ((evalBinOp .lt (defaultCEnv "RingBuf_Put" [(evalUnOp .addr ((defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2.fields o_self "buf")), a_item] (defaultCEnv "_PyParkingLot_Unpark" [(evalUnOp .addr (h.fields o_self "has_threads_waiting")), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_item]))] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn [(CVal.ptr o_self), a_item, a_block, a_timeout] h = (CVal.opaque "Py_None" []))) ∧
    (((h.fields o_self "has_threads_waiting")).truthy = false → ((evalBinOp .lt (defaultCEnv "RingBuf_Put" [(evalUnOp .addr (h.fields o_self "buf")), a_item] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn [(CVal.ptr o_self), a_item, a_block, a_timeout] h = (CVal.int 0))) ∧
    (((h.fields o_self "has_threads_waiting")).truthy = false → ((evalBinOp .lt (defaultCEnv "RingBuf_Put" [(evalUnOp .addr (h.fields o_self "buf")), a_item] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn [(CVal.ptr o_self), a_item, a_block, a_timeout] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_thm : c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_spec c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_fn; c_wp_ext

/-- Mirror of `Modules/_queuemodule.c:510-516` (`_queue_SimpleQueue___sizeof___impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_fn : CFunc :=
  { name := "_queue_SimpleQueue___sizeof___impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 510
    lineEnd := 516
    params := ["self"]
    body := (.seq (.assignLocal "res" (.opaque "sizeof_simplequeueobject" [])) (.seq (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.field (.field (.var "self") "buf") "items_cap") (.opaque "sizeof_PyObject__" [])))) (.ret (.var "res")))) }

def c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_fn [(CVal.ptr o_self)] h = (evalBinOp .add (CVal.opaque "sizeof_simplequeueobject" []) (evalBinOp .mul (fieldVal h (h.fields o_self "buf") "items_cap") (CVal.opaque "sizeof_PyObject__" [])))

theorem c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_thm : c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_spec c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_fn; c_wp_ext

/-- Mirror of `Python/import.c:165-169` (`_PyImport_ReInitLock`). -/
def c_Python_import_c__PyImport_ReInitLock_L165_fn : CFunc :=
  { name := "_PyImport_ReInitLock"
    pyFile := "Python/import.c"
    lineStart := 165
    lineEnd := 169
    params := ["interp"]
    body := (.assignField (.field (.field (.var "interp") "imports") "lock") "thread" (.call "PyThread_get_thread_ident_ex" [])) }

def c_Python_import_c__PyImport_ReInitLock_L165_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_import_c__PyImport_ReInitLock_L165_fn [(CVal.ptr o_interp)] h).fields = ((setFieldVal (defaultCEnv "PyThread_get_thread_ident_ex" [] h).2 (fieldVal h (h.fields o_interp "imports") "lock") "thread" (defaultCEnv "PyThread_get_thread_ident_ex" [] h).1)).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_ReInitLock_L165_fn [(CVal.ptr o_interp)] h).exc = ((setFieldVal (defaultCEnv "PyThread_get_thread_ident_ex" [] h).2 (fieldVal h (h.fields o_interp "imports") "lock") "thread" (defaultCEnv "PyThread_get_thread_ident_ex" [] h).1)).exc

theorem c_Python_import_c__PyImport_ReInitLock_L165_thm : c_Python_import_c__PyImport_ReInitLock_L165_spec := by unfold c_Python_import_c__PyImport_ReInitLock_L165_spec c_Python_import_c__PyImport_ReInitLock_L165_fn; c_wp_ext

/-- Mirror of `Python/import.c:194-205` (`_PyImport_GetModulesRef`). -/
def c_Python_import_c__PyImport_GetModulesRef_L194_fn : CFunc :=
  { name := "_PyImport_GetModulesRef"
    pyFile := "Python/import.c"
    lineStart := 194
    lineEnd := 205
    params := ["interp"]
    body := (.seq (.exprStmt (.call "_PyImport_AcquireLock" [(.var "interp")])) (.seq (.assignLocal "modules" (.field (.field (.var "interp") "imports") "modules")) (.seq (.ifElse (.binop .eq (.var "modules") (.int 0)) (.assignLocal "modules" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "modules")])) (.seq (.exprStmt (.call "_PyImport_ReleaseLock" [(.var "interp")])) (.ret (.var "modules"))))))) }

def c_Python_import_c__PyImport_GetModulesRef_L194_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2 ((defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2.fields o_interp "imports") "modules") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_GetModulesRef_L194_fn [(CVal.ptr o_interp)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2 ((defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2.fields o_interp "imports") "modules") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_GetModulesRef_L194_fn [(CVal.ptr o_interp)] h = (fieldVal (defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2 ((defaultCEnv "_PyImport_AcquireLock" [(CVal.ptr o_interp)] h).2.fields o_interp "imports") "modules")))

theorem c_Python_import_c__PyImport_GetModulesRef_L194_thm : c_Python_import_c__PyImport_GetModulesRef_L194_spec := by unfold c_Python_import_c__PyImport_GetModulesRef_L194_spec c_Python_import_c__PyImport_GetModulesRef_L194_fn; c_wp_ext

/-- Mirror of `Python/import.c:214-231` (`get_modules_dict`). -/
def c_Python_import_c_get_modules_dict_L214_fn : CFunc :=
  { name := "get_modules_dict"
    pyFile := "Python/import.c"
    lineStart := 214
    lineEnd := 231
    params := ["tstate", "fatal"]
    body := (.seq (.assignLocal "modules" (.field (.field (.field (.var "tstate") "interp") "imports") "modules")) (.seq (.ifElse (.binop .eq (.var "modules") (.int 0)) (.seq (.ifElse (.var "fatal") (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "interpreter has no modules dictionary")])) .nop) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_RuntimeError"), (.str "unable to get sys.modules")])) (.ret (.int 0)))) .nop) (.ret (.var "modules")))) }

def c_Python_import_c_get_modules_dict_L214_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_fatal : CVal),
    (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "modules") (CVal.int 0))).truthy = true → (a_fatal).truthy = true → (callCFuncRet c_Python_import_c_get_modules_dict_L214_fn [(CVal.ptr o_tstate), a_fatal] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "modules") (CVal.int 0))).truthy = true → (a_fatal).truthy = false → (callCFuncRet c_Python_import_c_get_modules_dict_L214_fn [(CVal.ptr o_tstate), a_fatal] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "modules") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_get_modules_dict_L214_fn [(CVal.ptr o_tstate), a_fatal] h = (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "modules")))

theorem c_Python_import_c_get_modules_dict_L214_thm : c_Python_import_c_get_modules_dict_L214_spec := by unfold c_Python_import_c_get_modules_dict_L214_spec c_Python_import_c_get_modules_dict_L214_fn; c_wp_ext

/-- Mirror of `Python/import.c:272-280` (`_PyImport_InitLazyModules`). -/
def c_Python_import_c__PyImport_InitLazyModules_L272_fn : CFunc :=
  { name := "_PyImport_InitLazyModules"
    pyFile := "Python/import.c"
    lineStart := 272
    lineEnd := 280
    params := ["interp"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .eq (.field (.field (.var "interp") "imports") "lazy_modules") (.int 0)) (.binop .eq (.field (.field (.var "interp") "imports") "lazy_pending_submodules") (.int 0)))])) (.seq (.assignField (.field (.var "interp") "imports") "lazy_pending_submodules" (.call "PyDict_New" [])) (.seq (.assignField (.field (.var "interp") "imports") "lazy_modules" (.call "PySet_New" [(.int 0)])) (.ret (.field (.field (.var "interp") "imports") "lazy_modules"))))) }

def c_Python_import_c__PyImport_InitLazyModules_L272_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_import_c__PyImport_InitLazyModules_L272_fn [(CVal.ptr o_interp)] h).fields = ((setFieldVal (defaultCEnv "PySet_New" [(CVal.int 0)] (setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1)).2 ((setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1).fields o_interp "imports") "lazy_modules" (defaultCEnv "PySet_New" [(CVal.int 0)] (setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1)).1)).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_InitLazyModules_L272_fn [(CVal.ptr o_interp)] h).exc = ((setFieldVal (defaultCEnv "PySet_New" [(CVal.int 0)] (setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1)).2 ((setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1).fields o_interp "imports") "lazy_modules" (defaultCEnv "PySet_New" [(CVal.int 0)] (setFieldVal (defaultCEnv "PyDict_New" [] h).2 (h.fields o_interp "imports") "lazy_pending_submodules" (defaultCEnv "PyDict_New" [] h).1)).1)).exc

theorem c_Python_import_c__PyImport_InitLazyModules_L272_thm : c_Python_import_c__PyImport_InitLazyModules_L272_spec := by unfold c_Python_import_c__PyImport_InitLazyModules_L272_spec c_Python_import_c__PyImport_InitLazyModules_L272_fn; c_wp_ext

/-- Mirror of `Python/import.c:299-309` (`get_importtime_name`). -/
def c_Python_import_c_get_importtime_name_L299_fn : CFunc :=
  { name := "get_importtime_name"
    pyFile := "Python/import.c"
    lineStart := 299
    lineEnd := 309
    params := ["name"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "encoded" "PyUnicode_AsEncodedString" [(.var "name"), (.str "utf-8"), (.str "backslashreplace")]) (.seq (.ifElse (.binop .eq (.var "encoded") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.var "encoded")))))) }

def c_Python_import_c_get_importtime_name_L299_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsEncodedString" [a_name, (CVal.str "utf-8"), (CVal.str "backslashreplace")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_get_importtime_name_L299_fn [a_name] h).exc = none ∧ callCFuncRet c_Python_import_c_get_importtime_name_L299_fn [a_name] h = (defaultCEnv "PyUnicode_AsEncodedString" [a_name, (CVal.str "utf-8"), (CVal.str "backslashreplace")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsEncodedString" [a_name, (CVal.str "utf-8"), (CVal.str "backslashreplace")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_get_importtime_name_L299_fn [a_name] h = (defaultCEnv "PyUnicode_AsEncodedString" [a_name, (CVal.str "utf-8"), (CVal.str "backslashreplace")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1))

theorem c_Python_import_c_get_importtime_name_L299_thm : c_Python_import_c_get_importtime_name_L299_spec := by unfold c_Python_import_c_get_importtime_name_L299_spec c_Python_import_c_get_importtime_name_L299_fn; c_wp_ext

/-- Mirror of `Python/import.c:557-575` (`_set_module_index`). -/
def c_Python_import_c__set_module_index_L557_fn : CFunc :=
  { name := "_set_module_index"
    pyFile := "Python/import.c"
    lineStart := 557
    lineEnd := 575
    params := ["def", "index"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "index") (.int 0))])) (.ifElse (.binop .eq (.var "index") (.field (.field (.var "def") "m_base") "m_index")) .nop (.ifElse (.binop .eq (.field (.field (.var "def") "m_base") "m_index") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "def") "m_base") "m_index") (.int 0))])) (.assignField (.field (.var "def") "m_base") "m_index" (.var "index"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.field (.var "def") "m_base") "m_index") (.int 0))])) (.assignField (.field (.var "def") "m_base") "m_index" (.var "index")))))) }

def c_Python_import_c__set_module_index_L557_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat) (a_index : CVal),
    (((evalBinOp .eq a_index (fieldVal h (h.fields o_def "m_base") "m_index"))).truthy = true → ((callCFuncHeap c_Python_import_c__set_module_index_L557_fn [(CVal.ptr o_def), a_index] h) = h)) ∧
    (((evalBinOp .eq a_index (fieldVal h (h.fields o_def "m_base") "m_index"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_def "m_base") "m_index") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__set_module_index_L557_fn [(CVal.ptr o_def), a_index] h).fields = ((setFieldVal h (h.fields o_def "m_base") "m_index" a_index)).fields ∧ (callCFuncHeap c_Python_import_c__set_module_index_L557_fn [(CVal.ptr o_def), a_index] h).exc = ((setFieldVal h (h.fields o_def "m_base") "m_index" a_index)).exc)) ∧
    (((evalBinOp .eq a_index (fieldVal h (h.fields o_def "m_base") "m_index"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_def "m_base") "m_index") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c__set_module_index_L557_fn [(CVal.ptr o_def), a_index] h).fields = ((setFieldVal h (h.fields o_def "m_base") "m_index" a_index)).fields ∧ (callCFuncHeap c_Python_import_c__set_module_index_L557_fn [(CVal.ptr o_def), a_index] h).exc = ((setFieldVal h (h.fields o_def "m_base") "m_index" a_index)).exc))

theorem c_Python_import_c__set_module_index_L557_thm : c_Python_import_c__set_module_index_L557_spec := by unfold c_Python_import_c__set_module_index_L557_spec c_Python_import_c__set_module_index_L557_fn; c_wp_ext

/-- Mirror of `Python/import.c:578-590` (`_modules_by_index_check`). -/
def c_Python_import_c__modules_by_index_check_L578_fn : CFunc :=
  { name := "_modules_by_index_check"
    pyFile := "Python/import.c"
    lineStart := 578
    lineEnd := 590
    params := ["interp", "index"]
    body := (.seq (.ifElse (.binop .le (.var "index") (.int 0)) (.ret (.str "invalid module index")) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "imports") "modules_by_index") (.int 0)) (.ret (.str "Interpreters module-list not accessible.")) .nop) (.seq (.ifElse (.binop .ge (.var "index") (.call "__cwp_PyList_GET_SIZE" [(.field (.field (.var "interp") "imports") "modules_by_index")])) (.ret (.str "Module index out of bounds.")) .nop) (.ret (.int 0))))) }

def c_Python_import_c__modules_by_index_check_L578_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_index : CVal),
    (((evalBinOp .le a_index (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__modules_by_index_check_L578_fn [(CVal.ptr o_interp), a_index] h = (CVal.str "invalid module index"))) ∧
    (((evalBinOp .le a_index (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_interp "imports") "modules_by_index") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__modules_by_index_check_L578_fn [(CVal.ptr o_interp), a_index] h = (CVal.str "Interpreters module-list not accessible."))) ∧
    (((evalBinOp .le a_index (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_interp "imports") "modules_by_index") (CVal.int 0))).truthy = false → ((evalBinOp .ge a_index (defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal h (h.fields o_interp "imports") "modules_by_index")] h).1)).truthy = true → (callCFuncRet c_Python_import_c__modules_by_index_check_L578_fn [(CVal.ptr o_interp), a_index] h = (CVal.str "Module index out of bounds."))) ∧
    (((evalBinOp .le a_index (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_interp "imports") "modules_by_index") (CVal.int 0))).truthy = false → ((evalBinOp .ge a_index (defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal h (h.fields o_interp "imports") "modules_by_index")] h).1)).truthy = false → (callCFuncRet c_Python_import_c__modules_by_index_check_L578_fn [(CVal.ptr o_interp), a_index] h = (CVal.int 0)))

theorem c_Python_import_c__modules_by_index_check_L578_thm : c_Python_import_c__modules_by_index_check_L578_spec := by unfold c_Python_import_c__modules_by_index_check_L578_spec c_Python_import_c__modules_by_index_check_L578_fn; c_wp_ext

/-- Mirror of `Python/import.c:625-633` (`_modules_by_index_clear_one`). -/
def c_Python_import_c__modules_by_index_clear_one_L625_fn : CFunc :=
  { name := "_modules_by_index_clear_one"
    pyFile := "Python/import.c"
    lineStart := 625
    lineEnd := 633
    params := ["interp", "index"]
    body := (.seq (.callAssign "err" "_modules_by_index_check" [(.var "interp"), (.var "index")]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.var "err")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyList_SetItem" [(.field (.field (.var "interp") "imports") "modules_by_index"), (.var "index"), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])))) }

def c_Python_import_c__modules_by_index_clear_one_L625_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_index : CVal),
    (((evalBinOp .ne (defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__modules_by_index_clear_one_L625_fn [(CVal.ptr o_interp), a_index] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__modules_by_index_clear_one_L625_fn [(CVal.ptr o_interp), a_index] h = (defaultCEnv "PyList_SetItem" [(fieldVal (defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).2 ((defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).2.fields o_interp "imports") "modules_by_index"), a_index, (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).2).1] (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h).2).2).1))

theorem c_Python_import_c__modules_by_index_clear_one_L625_thm : c_Python_import_c__modules_by_index_clear_one_L625_spec := by unfold c_Python_import_c__modules_by_index_clear_one_L625_spec c_Python_import_c__modules_by_index_clear_one_L625_fn; c_wp_ext

/-- Mirror of `Python/import.c:942-945` (`_PyImport_SetDLOpenFlags`). -/
def c_Python_import_c__PyImport_SetDLOpenFlags_L942_fn : CFunc :=
  { name := "_PyImport_SetDLOpenFlags"
    pyFile := "Python/import.c"
    lineStart := 942
    lineEnd := 945
    params := ["interp", "new_val"]
    body := (.assignField (.field (.var "interp") "imports") "dlopenflags" (.var "new_val")) }

def c_Python_import_c__PyImport_SetDLOpenFlags_L942_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_new_val : CVal),
    (callCFuncHeap c_Python_import_c__PyImport_SetDLOpenFlags_L942_fn [(CVal.ptr o_interp), a_new_val] h).fields = ((setFieldVal h (h.fields o_interp "imports") "dlopenflags" a_new_val)).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_SetDLOpenFlags_L942_fn [(CVal.ptr o_interp), a_new_val] h).exc = ((setFieldVal h (h.fields o_interp "imports") "dlopenflags" a_new_val)).exc

theorem c_Python_import_c__PyImport_SetDLOpenFlags_L942_thm : c_Python_import_c__PyImport_SetDLOpenFlags_L942_spec := by unfold c_Python_import_c__PyImport_SetDLOpenFlags_L942_spec c_Python_import_c__PyImport_SetDLOpenFlags_L942_fn; c_wp_ext

/-- Mirror of `Python/import.c:1217-1259` (`init_cached_m_dict`). -/
def c_Python_import_c_init_cached_m_dict_L1217_fn : CFunc :=
  { name := "init_cached_m_dict"
    pyFile := "Python/import.c"
    lineStart := 1217
    lineEnd := 1259
    params := ["value", "m_dict"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "value") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "value") "m_dict") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "m_dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "m_dict")]), (.binop .shl (.int 1) (.int 29))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "value") "origin") (.int 1))])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "is_interpreter_isolated" [(.var "interp")]))])) (.seq (.callAssign "copied" "PyDict_Copy" [(.var "m_dict")]) (.seq (.ifElse (.binop .eq (.var "copied") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "value") "_m_dict" (.opaque "compound_lit" [])) (.seq (.assignField (.var "value") "m_dict" (.unop .addr (.field (.var "value") "_m_dict"))) (.ret (.int 0))))))))))))) }

def c_Python_import_c_init_cached_m_dict_L1217_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat) (o_m_dict : Nat),
    (((evalBinOp .eq (CVal.ptr o_m_dict) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_cached_m_dict_L1217_fn [(CVal.ptr o_value), (CVal.ptr o_m_dict)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_m_dict) (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_Copy" [(CVal.ptr o_m_dict)] (defaultCEnv "is_interpreter_isolated" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(h.fields o_m_dict "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h).2).1] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(h.fields o_m_dict "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_cached_m_dict_L1217_fn [(CVal.ptr o_value), (CVal.ptr o_m_dict)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_m_dict) (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_Copy" [(CVal.ptr o_m_dict)] (defaultCEnv "is_interpreter_isolated" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(h.fields o_m_dict "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h).2).1] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(h.fields o_m_dict "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_init_cached_m_dict_L1217_fn [(CVal.ptr o_value), (CVal.ptr o_m_dict)] h = (CVal.int 0)))

theorem c_Python_import_c_init_cached_m_dict_L1217_thm : c_Python_import_c_init_cached_m_dict_L1217_spec := by unfold c_Python_import_c_init_cached_m_dict_L1217_spec c_Python_import_c_init_cached_m_dict_L1217_fn; c_wp_ext

/-- Mirror of `Python/import.c:1278-1293` (`get_cached_m_dict`). -/
def c_Python_import_c_get_cached_m_dict_L1278_fn : CFunc :=
  { name := "get_cached_m_dict"
    pyFile := "Python/import.c"
    lineStart := 1278
    lineEnd := 1293
    params := ["value", "name", "path"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "value") (.int 0))])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "value") "origin") (.int 1)) (.ret (.call "get_core_module_dict" [(.var "interp"), (.var "name"), (.var "path")])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "value") "def") (.int 0))])) (.seq (.assignLocal "m_dict" (.field (.field (.field (.var "value") "def") "m_base") "m_copy")) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "m_dict")])) (.ret (.var "m_dict")))))))) }

def c_Python_import_c_get_cached_m_dict_L1278_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat) (a_name : CVal) (a_path : CVal),
    (((evalBinOp .eq ((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_value "origin") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_import_c_get_cached_m_dict_L1278_fn [(CVal.ptr o_value), a_name, a_path] h = (defaultCEnv "get_core_module_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name, a_path] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)) ∧
    (((evalBinOp .eq ((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_value "origin") (CVal.int 1))).truthy = false → (callCFuncRet c_Python_import_c_get_cached_m_dict_L1278_fn [(CVal.ptr o_value), a_name, a_path] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 ((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_value "def") "m_base") "m_copy")))

theorem c_Python_import_c_get_cached_m_dict_L1278_thm : c_Python_import_c_get_cached_m_dict_L1278_spec := by unfold c_Python_import_c_get_cached_m_dict_L1278_spec c_Python_import_c_get_cached_m_dict_L1278_fn; c_wp_ext

/-- Mirror of `Python/import.c:1742-1758` (`get_core_module_dict`). -/
def c_Python_import_c_get_core_module_dict_L1742_fn : CFunc :=
  { name := "get_core_module_dict"
    pyFile := "Python/import.c"
    lineStart := 1742
    lineEnd := 1758
    params := ["interp", "name", "path"]
    body := (.seq (.ifElse (.binop .eq (.var "path") (.var "name")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "sys")]) (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "interp") "sysdict_copy")])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "builtins")]) (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "interp") "builtins_copy")])) .nop) (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])))))) .nop) (.ret (.int 0))) }

def c_Python_import_c_get_core_module_dict_L1742_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_name : CVal) (a_path : CVal),
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_get_core_module_dict_L1742_fn [(CVal.ptr o_interp), a_name, a_path] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2.fields o_interp "sysdict_copy")] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2).1)) ∧
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "builtins")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_get_core_module_dict_L1742_fn [(CVal.ptr o_interp), a_name, a_path] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "builtins")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).2.fields o_interp "builtins_copy")] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "builtins")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).2).1)) ∧
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "builtins")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (CVal.str "sys")] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_get_core_module_dict_L1742_fn [(CVal.ptr o_interp), a_name, a_path] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_path a_name)).truthy = false → (callCFuncRet c_Python_import_c_get_core_module_dict_L1742_fn [(CVal.ptr o_interp), a_name, a_path] h = (CVal.int 0)))

theorem c_Python_import_c_get_core_module_dict_L1742_thm : c_Python_import_c_get_core_module_dict_L1742_spec := by unfold c_Python_import_c_get_core_module_dict_L1742_spec c_Python_import_c_get_core_module_dict_L1742_fn; c_wp_ext

/-- Mirror of `Python/import.c:1779-1802` (`_get_extension_kind`). -/
def c_Python_import_c__get_extension_kind_L1779_fn : CFunc :=
  { name := "_get_extension_kind"
    pyFile := "Python/import.c"
    lineStart := 1779
    lineEnd := 1802
    params := ["def", "check_size"]
    body := (.seq (.ifElse (.binop .eq (.var "def") (.int 0)) (.assignLocal "kind" (.int 1)) (.ifElse (.binop .ne (.field (.var "def") "m_slots") (.int 0)) (.assignLocal "kind" (.int 2)) (.ifElse (.binop .and (.var "check_size") (.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1)))) (.assignLocal "kind" (.int 1)) (.ifElse (.binop .ne (.field (.field (.var "def") "m_base") "m_init") (.int 0)) (.assignLocal "kind" (.int 1)) (.assignLocal "kind" (.int 0)))))) (.ret (.var "kind"))) }

def c_Python_import_c__get_extension_kind_L1779_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat) (a_check_size : CVal),
    (((evalBinOp .eq (CVal.ptr o_def) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__get_extension_kind_L1779_fn [(CVal.ptr o_def), a_check_size] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_def) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_def "m_slots") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__get_extension_kind_L1779_fn [(CVal.ptr o_def), a_check_size] h = (CVal.int 2))) ∧
    (((evalBinOp .eq (CVal.ptr o_def) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_def "m_slots") (CVal.int 0))).truthy = false → ((evalBinOp .and a_check_size (evalBinOp .eq (h.fields o_def "m_size") (evalUnOp .neg (CVal.int 1))))).truthy = true → (callCFuncRet c_Python_import_c__get_extension_kind_L1779_fn [(CVal.ptr o_def), a_check_size] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_def) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_def "m_slots") (CVal.int 0))).truthy = false → ((evalBinOp .and a_check_size (evalBinOp .eq (h.fields o_def "m_size") (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_def "m_base") "m_init") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__get_extension_kind_L1779_fn [(CVal.ptr o_def), a_check_size] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_def) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_def "m_slots") (CVal.int 0))).truthy = false → ((evalBinOp .and a_check_size (evalBinOp .eq (h.fields o_def "m_size") (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_def "m_base") "m_init") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__get_extension_kind_L1779_fn [(CVal.ptr o_def), a_check_size] h = (CVal.int 0)))

theorem c_Python_import_c__get_extension_kind_L1779_thm : c_Python_import_c__get_extension_kind_L1779_spec := by unfold c_Python_import_c__get_extension_kind_L1779_spec c_Python_import_c__get_extension_kind_L1779_fn; c_wp_ext

/-- Mirror of `Python/import.c:3001-3014` (`use_frozen`). -/
def c_Python_import_c_use_frozen_L3001_fn : CFunc :=
  { name := "use_frozen"
    pyFile := "Python/import.c"
    lineStart := 3001
    lineEnd := 3014
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "override" (.field (.field (.var "interp") "imports") "override_frozen_modules")) (.ifElse (.binop .gt (.var "override") (.int 0)) (.ret (.int 1)) (.ifElse (.binop .lt (.var "override") (.int 0)) (.ret (.int 0)) (.ret (.field (.field (.var "interp") "config") "use_frozen_modules")))))) }

def c_Python_import_c_use_frozen_L3001_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .gt (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_frozen_modules") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_use_frozen_L3001_fn [] h = (CVal.int 1))) ∧
    (((evalBinOp .gt (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_frozen_modules") (CVal.int 0))).truthy = false → ((evalBinOp .lt (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_frozen_modules") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_use_frozen_L3001_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .gt (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_frozen_modules") (CVal.int 0))).truthy = false → ((evalBinOp .lt (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_frozen_modules") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_use_frozen_L3001_fn [] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "config") "use_frozen_modules")))

theorem c_Python_import_c_use_frozen_L3001_thm : c_Python_import_c_use_frozen_L3001_spec := by unfold c_Python_import_c_use_frozen_L3001_spec c_Python_import_c_use_frozen_L3001_fn; c_wp_ext

/-- Mirror of `Python/import.c:3248-3266` (`unmarshal_frozen_code`). -/
def c_Python_import_c_unmarshal_frozen_code_L3248_fn : CFunc :=
  { name := "unmarshal_frozen_code"
    pyFile := "Python/import.c"
    lineStart := 3248
    lineEnd := 3266
    params := ["interp", "info"]
    body := (.seq (.callAssign "co" "PyMarshal_ReadObjectFromString" [(.field (.var "info") "data"), (.field (.var "info") "size")]) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "set_frozen_error" [(.int 5), (.field (.var "info") "nameobj")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "co"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "frozen object %R is not a code object"), (.field (.var "info") "nameobj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "co")])) (.ret (.int 0)))) .nop) (.ret (.var "co"))))) }

def c_Python_import_c_unmarshal_frozen_code_L3248_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (o_info : Nat),
    (((evalBinOp .eq (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_unmarshal_frozen_code_L3248_fn [a_interp, (CVal.ptr o_info)] h).exc = none ∧ callCFuncRet c_Python_import_c_unmarshal_frozen_code_L3248_fn [a_interp, (CVal.ptr o_info)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1 (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).2).1)).truthy = true → ((callCFuncHeap c_Python_import_c_unmarshal_frozen_code_L3248_fn [a_interp, (CVal.ptr o_info)] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_unmarshal_frozen_code_L3248_fn [a_interp, (CVal.ptr o_info)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1 (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).2).1)).truthy = false → (callCFuncRet c_Python_import_c_unmarshal_frozen_code_L3248_fn [a_interp, (CVal.ptr o_info)] h = (defaultCEnv "PyMarshal_ReadObjectFromString" [(h.fields o_info "data"), (h.fields o_info "size")] h).1))

theorem c_Python_import_c_unmarshal_frozen_code_L3248_thm : c_Python_import_c_unmarshal_frozen_code_L3248_spec := by unfold c_Python_import_c_unmarshal_frozen_code_L3248_spec c_Python_import_c_unmarshal_frozen_code_L3248_fn; c_wp_ext

/-- Mirror of `Python/import.c:3476-3486` (`init_importlib_external`). -/
def c_Python_import_c_init_importlib_external_L3476_fn : CFunc :=
  { name := "init_importlib_external"
    pyFile := "Python/import.c"
    lineStart := 3476
    lineEnd := 3486
    params := ["interp"]
    body := (.seq (.callAssign "value" "PyObject_CallMethod" [(.field (.field (.var "interp") "imports") "importlib"), (.str "_install_external_importers"), (.str "")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.int 0))))) }

def c_Python_import_c_init_importlib_external_L3476_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethod" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_install_external_importers"), (CVal.str "")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_importlib_external_L3476_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethod" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_install_external_importers"), (CVal.str "")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_init_importlib_external_L3476_fn [(CVal.ptr o_interp)] h = (CVal.int 0)))

theorem c_Python_import_c_init_importlib_external_L3476_thm : c_Python_import_c_init_importlib_external_L3476_spec := by unfold c_Python_import_c_init_importlib_external_L3476_spec c_Python_import_c_init_importlib_external_L3476_fn; c_wp_ext

/-- Mirror of `Python/import.c:3496-3508` (`_PyImport_GetImportlibExternalLoader`). -/
def c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_fn : CFunc :=
  { name := "_PyImport_GetImportlibExternalLoader"
    pyFile := "Python/import.c"
    lineStart := 3496
    lineEnd := 3508
    params := ["interp", "loader_name"]
    body := (.seq (.callAssign "bootstrap" "PyObject_GetAttrString" [(.field (.field (.var "interp") "imports") "importlib"), (.str "_bootstrap_external")]) (.seq (.ifElse (.binop .eq (.var "bootstrap") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "loader_type" "PyObject_GetAttrString" [(.var "bootstrap"), (.var "loader_name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bootstrap")])) (.ret (.var "loader_type")))))) }

def c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_loader_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_fn [(CVal.ptr o_interp), a_loader_name] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_fn [(CVal.ptr o_interp), a_loader_name] h = (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1, a_loader_name] (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).2).1))

theorem c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_thm : c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_spec := by unfold c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_spec c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_fn; c_wp_ext

/-- Mirror of `Python/import.c:3511-3523` (`_PyImport_BlessMyLoader`). -/
def c_Python_import_c__PyImport_BlessMyLoader_L3511_fn : CFunc :=
  { name := "_PyImport_BlessMyLoader"
    pyFile := "Python/import.c"
    lineStart := 3511
    lineEnd := 3523
    params := ["interp", "module_globals"]
    body := (.seq (.callAssign "external" "PyObject_GetAttrString" [(.field (.field (.var "interp") "imports") "importlib"), (.str "_bootstrap_external")]) (.seq (.ifElse (.binop .eq (.var "external") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "loader" "PyObject_CallMethod" [(.var "external"), (.str "_bless_my_loader"), (.str "O"), (.var "module_globals"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "external")])) (.ret (.var "loader")))))) }

def c_Python_import_c__PyImport_BlessMyLoader_L3511_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_module_globals : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_BlessMyLoader_L3511_fn [(CVal.ptr o_interp), a_module_globals] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_BlessMyLoader_L3511_fn [(CVal.ptr o_interp), a_module_globals] h = (defaultCEnv "PyObject_CallMethod" [(defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).1, (CVal.str "_bless_my_loader"), (CVal.str "O"), a_module_globals, (CVal.int 0)] (defaultCEnv "PyObject_GetAttrString" [(fieldVal h (h.fields o_interp "imports") "importlib"), (CVal.str "_bootstrap_external")] h).2).1))

theorem c_Python_import_c__PyImport_BlessMyLoader_L3511_thm : c_Python_import_c__PyImport_BlessMyLoader_L3511_spec := by unfold c_Python_import_c__PyImport_BlessMyLoader_L3511_spec c_Python_import_c__PyImport_BlessMyLoader_L3511_fn; c_wp_ext

/-- Mirror of `Python/import.c:3974-3978` (`import_find_and_load`). -/
def c_Python_import_c_import_find_and_load_L3974_fn : CFunc :=
  { name := "import_find_and_load"
    pyFile := "Python/import.c"
    lineStart := 3974
    lineEnd := 3978
    params := ["tstate", "abs_name"]
    body := (.ret (.call "import_find_and_load_with_name" [(.var "tstate"), (.var "abs_name"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py__find_and_load") "_ascii") "ob_base")), (.int 0)])) }

def c_Python_import_c_import_find_and_load_L3974_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_abs_name : CVal),
    callCFuncRet c_Python_import_c_import_find_and_load_L3974_fn [a_tstate, a_abs_name] h = (defaultCEnv "import_find_and_load_with_name" [a_tstate, a_abs_name, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__find_and_load") "_ascii") "ob_base")), (CVal.int 0)] h).1

theorem c_Python_import_c_import_find_and_load_L3974_thm : c_Python_import_c_import_find_and_load_L3974_spec := by unfold c_Python_import_c_import_find_and_load_L3974_spec c_Python_import_c_import_find_and_load_L3974_fn; c_wp_ext

/-- Mirror of `Python/import.c:1296-1304` (`del_extensions_cache_value`). -/
def c_Python_import_c_del_extensions_cache_value_L1296_fn : CFunc :=
  { name := "del_extensions_cache_value"
    pyFile := "Python/import.c"
    lineStart := 1296
    lineEnd := 1304
    params := ["raw"]
    body := (.seq (.assignLocal "value" (.var "raw")) (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.exprStmt (.call "del_cached_m_dict" [(.var "value")])) (.seq (.exprStmt (.call "del_cached_def" [(.var "value")])) (.exprStmt (.call "free_extensions_cache_value" [(.var "value")])))) .nop)) }

def c_Python_import_c_del_extensions_cache_value_L1296_spec : Prop :=
  ∀ (h : CHeap) (a_raw : CVal),
    (((evalBinOp .ne a_raw (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_del_extensions_cache_value_L1296_fn [a_raw] h).fields = ((defaultCEnv "free_extensions_cache_value" [a_raw] (defaultCEnv "del_cached_def" [a_raw] (defaultCEnv "del_cached_m_dict" [a_raw] h).2).2).2).fields ∧ (callCFuncHeap c_Python_import_c_del_extensions_cache_value_L1296_fn [a_raw] h).exc = ((defaultCEnv "free_extensions_cache_value" [a_raw] (defaultCEnv "del_cached_def" [a_raw] (defaultCEnv "del_cached_m_dict" [a_raw] h).2).2).2).exc)) ∧
    (((evalBinOp .ne a_raw (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c_del_extensions_cache_value_L1296_fn [a_raw] h) = h))

theorem c_Python_import_c_del_extensions_cache_value_L1296_thm : c_Python_import_c_del_extensions_cache_value_L1296_spec := by unfold c_Python_import_c_del_extensions_cache_value_L1296_spec c_Python_import_c_del_extensions_cache_value_L1296_fn; c_wp_ext

/-- Mirror of `Python/import.c:1361-1377` (`hashtable_next_match_def`). -/
def c_Python_import_c_hashtable_next_match_def_L1361_fn : CFunc :=
  { name := "hashtable_next_match_def"
    pyFile := "Python/import.c"
    lineStart := 1361
    lineEnd := 1377
    params := ["ht", "key", "value", "user_data"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "data" (.var "user_data")) (.seq (.assignLocal "cur" (.var "value")) (.seq (.ifElse (.binop .eq (.field (.var "cur") "def") (.field (.var "data") "def")) (.seq (.assignField (.var "data") "matched" (.var "cur")) (.ret (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_import_c_hashtable_next_match_def_L1361_spec : Prop :=
  ∀ (h : CHeap) (a_ht : CVal) (a_key : CVal) (o_value : Nat) (o_user_data : Nat),
    (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_hashtable_next_match_def_L1361_fn [a_ht, a_key, (CVal.ptr o_value), (CVal.ptr o_user_data)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_value "def") (h.fields o_user_data "def"))).truthy = true → ((callCFuncHeap c_Python_import_c_hashtable_next_match_def_L1361_fn [a_ht, a_key, (CVal.ptr o_value), (CVal.ptr o_user_data)] h).fields o_user_data "matched" = (CVal.ptr o_value) ∧ (∀ f' : String, f' ≠ "matched" → (callCFuncHeap c_Python_import_c_hashtable_next_match_def_L1361_fn [a_ht, a_key, (CVal.ptr o_value), (CVal.ptr o_user_data)] h).fields o_user_data f' = h.fields o_user_data f') ∧ callCFuncRet c_Python_import_c_hashtable_next_match_def_L1361_fn [a_ht, a_key, (CVal.ptr o_value), (CVal.ptr o_user_data)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_value "def") (h.fields o_user_data "def"))).truthy = false → (callCFuncRet c_Python_import_c_hashtable_next_match_def_L1361_fn [a_ht, a_key, (CVal.ptr o_value), (CVal.ptr o_user_data)] h = (CVal.int 0)))

theorem c_Python_import_c_hashtable_next_match_def_L1361_thm : c_Python_import_c_hashtable_next_match_def_L1361_spec := by unfold c_Python_import_c_hashtable_next_match_def_L1361_spec c_Python_import_c_hashtable_next_match_def_L1361_fn; c_wp_ext

/-- Mirror of `Python/import.c:1380-1386` (`_find_cached_def`). -/
def c_Python_import_c__find_cached_def_L1380_fn : CFunc :=
  { name := "_find_cached_def"
    pyFile := "Python/import.c"
    lineStart := 1380
    lineEnd := 1386
    params := ["def"]
    body := (.seq (.assignLocal "data" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.exprStmt (.call "_Py_hashtable_foreach" [(.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable"), (.var "hashtable_next_match_def"), (.unop .addr (.var "data"))])) (.ret (.field (.var "data") "matched")))) }

def c_Python_import_c__find_cached_def_L1380_spec : Prop :=
  ∀ (h : CHeap) (a_def : CVal),
    callCFuncRet c_Python_import_c__find_cached_def_L1380_fn [a_def] h = (fieldVal (defaultCEnv "_Py_hashtable_foreach" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable"), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] h).2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "matched")

theorem c_Python_import_c__find_cached_def_L1380_thm : c_Python_import_c__find_cached_def_L1380_spec := by unfold c_Python_import_c__find_cached_def_L1380_spec c_Python_import_c__find_cached_def_L1380_fn; c_wp_ext

/-- Mirror of `Python/import.c:1600-1606` (`_extensions_cache_clear_all`). -/
def c_Python_import_c__extensions_cache_clear_all_L1600_fn : CFunc :=
  { name := "_extensions_cache_clear_all"
    pyFile := "Python/import.c"
    lineStart := 1600
    lineEnd := 1606
    params := []
    body := (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable")])) (.assignField (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable" (.int 0))) }

def c_Python_import_c__extensions_cache_clear_all_L1600_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c__extensions_cache_clear_all_L1600_fn [] h).fields = ((setFieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 (fieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 (fieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 CVal.null "imports") "extensions") "hashtable" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_import_c__extensions_cache_clear_all_L1600_fn [] h).exc = ((setFieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 (fieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 (fieldVal (defaultCEnv "_Py_hashtable_destroy" [(fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable")] h).2 CVal.null "imports") "extensions") "hashtable" (CVal.int 0))).exc

theorem c_Python_import_c__extensions_cache_clear_all_L1600_thm : c_Python_import_c__extensions_cache_clear_all_L1600_spec := by unfold c_Python_import_c__extensions_cache_clear_all_L1600_spec c_Python_import_c__extensions_cache_clear_all_L1600_fn; c_wp_ext

/-- Mirror of `Python/import.c:1612-1626` (`check_multi_interp_extensions`). -/
def c_Python_import_c_check_multi_interp_extensions_L1612_fn : CFunc :=
  { name := "check_multi_interp_extensions"
    pyFile := "Python/import.c"
    lineStart := 1612
    lineEnd := 1626
    params := ["interp"]
    body := (.seq (.assignLocal "override" (.field (.field (.var "interp") "imports") "override_multi_interp_extensions_check")) (.seq (.ifElse (.binop .lt (.var "override") (.int 0)) (.ret (.int 0)) (.ifElse (.binop .gt (.var "override") (.int 0)) (.ret (.int 1)) (.ifElse (.call "_PyInterpreterState_HasFeature" [(.var "interp"), (.binop .shl (.int 1) (.int 8))]) (.ret (.int 1)) .nop))) (.ret (.int 0)))) }

def c_Python_import_c_check_multi_interp_extensions_L1612_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .lt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_check_multi_interp_extensions_L1612_fn [(CVal.ptr o_interp)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_check_multi_interp_extensions_L1612_fn [(CVal.ptr o_interp)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = false → ((defaultCEnv "_PyInterpreterState_HasFeature" [(CVal.ptr o_interp), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1).truthy = true → (callCFuncRet c_Python_import_c_check_multi_interp_extensions_L1612_fn [(CVal.ptr o_interp)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal h (h.fields o_interp "imports") "override_multi_interp_extensions_check") (CVal.int 0))).truthy = false → ((defaultCEnv "_PyInterpreterState_HasFeature" [(CVal.ptr o_interp), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1).truthy = false → (callCFuncRet c_Python_import_c_check_multi_interp_extensions_L1612_fn [(CVal.ptr o_interp)] h = (CVal.int 0)))

theorem c_Python_import_c_check_multi_interp_extensions_L1612_thm : c_Python_import_c_check_multi_interp_extensions_L1612_spec := by unfold c_Python_import_c_check_multi_interp_extensions_L1612_spec c_Python_import_c_check_multi_interp_extensions_L1612_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-pystats-c-PyStats-ThreadInit-L770"
    pyFile := "Python/pystats.c"
    pyFns := ["_PyStats_ThreadInit"]
    statement := "_PyStats_ThreadInit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystats.c:770-782"
    status := .proven
    prop := ``c_Python_pystats_c__PyStats_ThreadInit_L770_spec
    thm := some ``c_Python_pystats_c__PyStats_ThreadInit_L770_thm },
  { id := "c-wp-Python-optimizer-analysis-c-is-terminator-uop-L226"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["is_terminator_uop"]
    statement := "is_terminator_uop satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:226-235"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_is_terminator_uop_L226_spec
    thm := some ``c_Python_optimizer_analysis_c_is_terminator_uop_L226_thm },
  { id := "c-wp-Python-optimizer-analysis-c-get-current-code-object-L504"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["get_current_code_object"]
    statement := "get_current_code_object satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:504-507"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_get_current_code_object_L504_spec
    thm := some ``c_Python_optimizer_analysis_c_get_current_code_object_L504_thm },
  { id := "c-wp-Python-optimizer-analysis-c-get-co-name-L510"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["get_co_name"]
    statement := "get_co_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:510-513"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_get_co_name_L510_spec
    thm := some ``c_Python_optimizer_analysis_c_get_co_name_L510_thm },
  { id := "c-wp-Python-optimizer-analysis-c-test-bit-set-in-true-L533"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["test_bit_set_in_true"]
    statement := "test_bit_set_in_true satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:533-541"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_spec
    thm := some ``c_Python_optimizer_analysis_c_test_bit_set_in_true_L533_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-Init-L50"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_Init"]
    statement := "RingBuf_Init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_queuemodule.c:50-63"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_Init_L50_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_Init_L50_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-At-L66"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_At"]
    statement := "RingBuf_At satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:66-70"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_At_L66_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_At_L66_thm },
  { id := "c-wp-Modules-queuemodule-c-simplequeue-new-impl-L249"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["simplequeue_new_impl"]
    statement := "simplequeue_new_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_queuemodule.c:249-264"
    status := .proven
    prop := ``c_Modules__queuemodule_c_simplequeue_new_impl_L249_spec
    thm := some ``c_Modules__queuemodule_c_simplequeue_new_impl_L249_thm },
  { id := "c-wp-Modules-queuemodule-c-maybe-handoff-item-L273"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["maybe_handoff_item"]
    statement := "maybe_handoff_item satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_queuemodule.c:273-284"
    status := .proven
    prop := ``c_Modules__queuemodule_c_maybe_handoff_item_L273_spec
    thm := some ``c_Modules__queuemodule_c_maybe_handoff_item_L273_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-put-impl-L302"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue_put_impl"]
    statement := "_queue_SimpleQueue_put_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_queuemodule.c:302-323"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue_put_impl_L302_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-sizeof-impl-L510"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue___sizeof___impl"]
    statement := "_queue_SimpleQueue___sizeof___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:510-516"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue___sizeof___impl_L510_thm },
  { id := "c-wp-Python-import-c-PyImport-ReInitLock-L165"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ReInitLock"]
    statement := "_PyImport_ReInitLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:165-169"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ReInitLock_L165_spec
    thm := some ``c_Python_import_c__PyImport_ReInitLock_L165_thm },
  { id := "c-wp-Python-import-c-PyImport-GetModulesRef-L194"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetModulesRef"]
    statement := "_PyImport_GetModulesRef satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:194-205"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetModulesRef_L194_spec
    thm := some ``c_Python_import_c__PyImport_GetModulesRef_L194_thm },
  { id := "c-wp-Python-import-c-get-modules-dict-L214"
    pyFile := "Python/import.c"
    pyFns := ["get_modules_dict"]
    statement := "get_modules_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:214-231"
    status := .proven
    prop := ``c_Python_import_c_get_modules_dict_L214_spec
    thm := some ``c_Python_import_c_get_modules_dict_L214_thm },
  { id := "c-wp-Python-import-c-PyImport-InitLazyModules-L272"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_InitLazyModules"]
    statement := "_PyImport_InitLazyModules satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:272-280"
    status := .proven
    prop := ``c_Python_import_c__PyImport_InitLazyModules_L272_spec
    thm := some ``c_Python_import_c__PyImport_InitLazyModules_L272_thm },
  { id := "c-wp-Python-import-c-get-importtime-name-L299"
    pyFile := "Python/import.c"
    pyFns := ["get_importtime_name"]
    statement := "get_importtime_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:299-309"
    status := .proven
    prop := ``c_Python_import_c_get_importtime_name_L299_spec
    thm := some ``c_Python_import_c_get_importtime_name_L299_thm },
  { id := "c-wp-Python-import-c-set-module-index-L557"
    pyFile := "Python/import.c"
    pyFns := ["_set_module_index"]
    statement := "_set_module_index satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:557-575"
    status := .proven
    prop := ``c_Python_import_c__set_module_index_L557_spec
    thm := some ``c_Python_import_c__set_module_index_L557_thm },
  { id := "c-wp-Python-import-c-modules-by-index-check-L578"
    pyFile := "Python/import.c"
    pyFns := ["_modules_by_index_check"]
    statement := "_modules_by_index_check satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:578-590"
    status := .proven
    prop := ``c_Python_import_c__modules_by_index_check_L578_spec
    thm := some ``c_Python_import_c__modules_by_index_check_L578_thm },
  { id := "c-wp-Python-import-c-modules-by-index-clear-one-L625"
    pyFile := "Python/import.c"
    pyFns := ["_modules_by_index_clear_one"]
    statement := "_modules_by_index_clear_one satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:625-633"
    status := .proven
    prop := ``c_Python_import_c__modules_by_index_clear_one_L625_spec
    thm := some ``c_Python_import_c__modules_by_index_clear_one_L625_thm },
  { id := "c-wp-Python-import-c-PyImport-SetDLOpenFlags-L942"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_SetDLOpenFlags"]
    statement := "_PyImport_SetDLOpenFlags satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:942-945"
    status := .proven
    prop := ``c_Python_import_c__PyImport_SetDLOpenFlags_L942_spec
    thm := some ``c_Python_import_c__PyImport_SetDLOpenFlags_L942_thm },
  { id := "c-wp-Python-import-c-init-cached-m-dict-L1217"
    pyFile := "Python/import.c"
    pyFns := ["init_cached_m_dict"]
    statement := "init_cached_m_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1217-1259"
    status := .proven
    prop := ``c_Python_import_c_init_cached_m_dict_L1217_spec
    thm := some ``c_Python_import_c_init_cached_m_dict_L1217_thm },
  { id := "c-wp-Python-import-c-get-cached-m-dict-L1278"
    pyFile := "Python/import.c"
    pyFns := ["get_cached_m_dict"]
    statement := "get_cached_m_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1278-1293"
    status := .proven
    prop := ``c_Python_import_c_get_cached_m_dict_L1278_spec
    thm := some ``c_Python_import_c_get_cached_m_dict_L1278_thm },
  { id := "c-wp-Python-import-c-get-core-module-dict-L1742"
    pyFile := "Python/import.c"
    pyFns := ["get_core_module_dict"]
    statement := "get_core_module_dict satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:1742-1758"
    status := .proven
    prop := ``c_Python_import_c_get_core_module_dict_L1742_spec
    thm := some ``c_Python_import_c_get_core_module_dict_L1742_thm },
  { id := "c-wp-Python-import-c-get-extension-kind-L1779"
    pyFile := "Python/import.c"
    pyFns := ["_get_extension_kind"]
    statement := "_get_extension_kind satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/import.c:1779-1802"
    status := .proven
    prop := ``c_Python_import_c__get_extension_kind_L1779_spec
    thm := some ``c_Python_import_c__get_extension_kind_L1779_thm },
  { id := "c-wp-Python-import-c-use-frozen-L3001"
    pyFile := "Python/import.c"
    pyFns := ["use_frozen"]
    statement := "use_frozen satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:3001-3014"
    status := .proven
    prop := ``c_Python_import_c_use_frozen_L3001_spec
    thm := some ``c_Python_import_c_use_frozen_L3001_thm },
  { id := "c-wp-Python-import-c-unmarshal-frozen-code-L3248"
    pyFile := "Python/import.c"
    pyFns := ["unmarshal_frozen_code"]
    statement := "unmarshal_frozen_code satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:3248-3266"
    status := .proven
    prop := ``c_Python_import_c_unmarshal_frozen_code_L3248_spec
    thm := some ``c_Python_import_c_unmarshal_frozen_code_L3248_thm },
  { id := "c-wp-Python-import-c-init-importlib-external-L3476"
    pyFile := "Python/import.c"
    pyFns := ["init_importlib_external"]
    statement := "init_importlib_external satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3476-3486"
    status := .proven
    prop := ``c_Python_import_c_init_importlib_external_L3476_spec
    thm := some ``c_Python_import_c_init_importlib_external_L3476_thm },
  { id := "c-wp-Python-import-c-PyImport-GetImportlibExternalLoader-L3496"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetImportlibExternalLoader"]
    statement := "_PyImport_GetImportlibExternalLoader satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3496-3508"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_spec
    thm := some ``c_Python_import_c__PyImport_GetImportlibExternalLoader_L3496_thm },
  { id := "c-wp-Python-import-c-PyImport-BlessMyLoader-L3511"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_BlessMyLoader"]
    statement := "_PyImport_BlessMyLoader satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3511-3523"
    status := .proven
    prop := ``c_Python_import_c__PyImport_BlessMyLoader_L3511_spec
    thm := some ``c_Python_import_c__PyImport_BlessMyLoader_L3511_thm },
  { id := "c-wp-Python-import-c-import-find-and-load-L3974"
    pyFile := "Python/import.c"
    pyFns := ["import_find_and_load"]
    statement := "import_find_and_load satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:3974-3978"
    status := .proven
    prop := ``c_Python_import_c_import_find_and_load_L3974_spec
    thm := some ``c_Python_import_c_import_find_and_load_L3974_thm },
  { id := "c-wp-Python-import-c-del-extensions-cache-value-L1296"
    pyFile := "Python/import.c"
    pyFns := ["del_extensions_cache_value"]
    statement := "del_extensions_cache_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1296-1304"
    status := .proven
    prop := ``c_Python_import_c_del_extensions_cache_value_L1296_spec
    thm := some ``c_Python_import_c_del_extensions_cache_value_L1296_thm },
  { id := "c-wp-Python-import-c-hashtable-next-match-def-L1361"
    pyFile := "Python/import.c"
    pyFns := ["hashtable_next_match_def"]
    statement := "hashtable_next_match_def satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1361-1377"
    status := .proven
    prop := ``c_Python_import_c_hashtable_next_match_def_L1361_spec
    thm := some ``c_Python_import_c_hashtable_next_match_def_L1361_thm },
  { id := "c-wp-Python-import-c-find-cached-def-L1380"
    pyFile := "Python/import.c"
    pyFns := ["_find_cached_def"]
    statement := "_find_cached_def satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:1380-1386"
    status := .proven
    prop := ``c_Python_import_c__find_cached_def_L1380_spec
    thm := some ``c_Python_import_c__find_cached_def_L1380_thm },
  { id := "c-wp-Python-import-c-extensions-cache-clear-all-L1600"
    pyFile := "Python/import.c"
    pyFns := ["_extensions_cache_clear_all"]
    statement := "_extensions_cache_clear_all satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1600-1606"
    status := .proven
    prop := ``c_Python_import_c__extensions_cache_clear_all_L1600_spec
    thm := some ``c_Python_import_c__extensions_cache_clear_all_L1600_thm },
  { id := "c-wp-Python-import-c-check-multi-interp-extensions-L1612"
    pyFile := "Python/import.c"
    pyFns := ["check_multi_interp_extensions"]
    statement := "check_multi_interp_extensions satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:1612-1626"
    status := .proven
    prop := ``c_Python_import_c_check_multi_interp_extensions_L1612_spec
    thm := some ``c_Python_import_c_check_multi_interp_extensions_L1612_thm }
]

end PyLean.CWP.CWave19f
