import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave28c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/qsbr.c:221-233` (`_Py_qsbr_register`). -/
def c_Python_qsbr_c__Py_qsbr_register_L221_fn : CFunc :=
  { name := "_Py_qsbr_register"
    pyFile := "Python/qsbr.c"
    lineStart := 221
    lineEnd := 233
    params := ["tstate", "interp", "index"]
    body := (.seq (.assignLocal "shared" (.unop .addr (.field (.var "interp") "qsbr"))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "shared") "mutex"))])) (.seq (.assignLocal "qsbr" (.unop .addr (.field (.index (.field (.field (.var "interp") "qsbr") "array") (.var "index")) "qsbr"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.field (.var "qsbr") "allocated") (.binop .eq (.field (.var "qsbr") "tstate") (.int 0)))])) (.seq (.assignField (.var "qsbr") "tstate" (.var "tstate")) (.seq (.assignField (.var "tstate") "qsbr" (.var "qsbr")) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "shared") "mutex"))])))))))) }

def c_Python_qsbr_c__Py_qsbr_register_L221_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_interp : Nat) (i_index : Int),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal ((setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "qsbr") "array") (CVal.int i_index)) "qsbr")) "tstate" (CVal.ptr o_tstate)).setField o_tstate "qsbr" (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "qsbr") "array") (CVal.int i_index)) "qsbr"))) (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] ((setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "qsbr") "array") (CVal.int i_index)) "qsbr")) "tstate" (CVal.ptr o_tstate)).setField o_tstate "qsbr" (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "qsbr") "array") (CVal.int i_index)) "qsbr"))); ((callCFuncHeap c_Python_qsbr_c__Py_qsbr_register_L221_fn [(CVal.ptr o_tstate), (CVal.ptr o_interp), (CVal.int i_index)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_qsbr_c__Py_qsbr_register_L221_fn [(CVal.ptr o_tstate), (CVal.ptr o_interp), (CVal.int i_index)] h).exc = (s_2.2).exc))

theorem c_Python_qsbr_c__Py_qsbr_register_L221_thm : c_Python_qsbr_c__Py_qsbr_register_L221_spec := by unfold c_Python_qsbr_c__Py_qsbr_register_L221_spec c_Python_qsbr_c__Py_qsbr_register_L221_fn; c_wp_loop

/-- Mirror of `Modules/_queuemodule.c:73-88` (`RingBuf_Fini`). -/
def c_Modules__queuemodule_c_RingBuf_Fini_L73_fn (fuel : Nat) : CFunc :=
  { name := "RingBuf_Fini"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 73
    lineEnd := 88
    params := ["buf"]
    body := (.seq (.assignLocal "items" (.field (.var "buf") "items")) (.seq (.assignLocal "num_items" (.field (.var "buf") "num_items")) (.seq (.assignLocal "cap" (.field (.var "buf") "items_cap")) (.seq (.assignLocal "idx" (.field (.var "buf") "get_idx")) (.seq (.assignField (.var "buf") "items" (.int 0)) (.seq (.assignField (.var "buf") "put_idx" (.int 0)) (.seq (.assignField (.var "buf") "get_idx" (.int 0)) (.seq (.assignField (.var "buf") "num_items" (.int 0)) (.seq (.assignField (.var "buf") "items_cap" (.int 0)) (.seq (.seq (.assignLocal "n" (.var "num_items")) (.whileLoop fuel (.binop .gt (.var "n") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.index (.var "items") (.var "idx"))])) (.exprStmt (.binop .sub (.var "n") (.int 1)))))) (.exprStmt (.call "PyMem_Free" [(.var "items")])))))))))))) }

def c_Modules__queuemodule_c_RingBuf_Fini_L73_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_buf : Nat),
    (((evalBinOp .gt (h.fields o_buf "num_items") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__queuemodule_c_RingBuf_Fini_L73_fn (fuel + 2)) [(CVal.ptr o_buf)] h).fields o_buf "items" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules__queuemodule_c_RingBuf_Fini_L73_fn (fuel + 2)) [(CVal.ptr o_buf)] h).fields o_buf "put_idx" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules__queuemodule_c_RingBuf_Fini_L73_fn (fuel + 2)) [(CVal.ptr o_buf)] h).fields o_buf "get_idx" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules__queuemodule_c_RingBuf_Fini_L73_fn (fuel + 2)) [(CVal.ptr o_buf)] h).fields o_buf "num_items" = (CVal.int 0)))

theorem c_Modules__queuemodule_c_RingBuf_Fini_L73_thm : c_Modules__queuemodule_c_RingBuf_Fini_L73_spec := by unfold c_Modules__queuemodule_c_RingBuf_Fini_L73_spec c_Modules__queuemodule_c_RingBuf_Fini_L73_fn; c_wp_loop

/-- Mirror of `Modules/_queuemodule.c:136-155` (`RingBuf_Get`). -/
def c_Modules__queuemodule_c_RingBuf_Get_L136_fn : CFunc :=
  { name := "RingBuf_Get"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 136
    lineEnd := 155
    params := ["buf"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "buf") "num_items") (.int 0))])) (.seq (.ifElse (.binop .lt (.field (.var "buf") "num_items") (.binop .div (.field (.var "buf") "items_cap") (.int 4))) (.exprStmt (.call "resize_ringbuf" [(.var "buf"), (.binop .div (.field (.var "buf") "items_cap") (.int 2))])) .nop) (.seq (.assignLocal "item" (.index (.field (.var "buf") "items") (.field (.var "buf") "get_idx"))) (.seq (.assignIndex (.field (.var "buf") "items") (.field (.var "buf") "get_idx") (.int 0)) (.seq (.assignField (.var "buf") "get_idx" (.binop .mod (.binop .add (.field (.var "buf") "get_idx") (.int 1)) (.field (.var "buf") "items_cap"))) (.seq (.assignField (.var "buf") "num_items" (.binop .sub (.field (.var "buf") "num_items") (.int 1))) (.ret (.var "item")))))))) }

def c_Modules__queuemodule_c_RingBuf_Get_L136_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    (let s_1 := defaultCEnv "resize_ringbuf" [(CVal.ptr o_buf), (evalBinOp .div (h.fields o_buf "items_cap") (CVal.int 2))] h; (((evalBinOp .lt (h.fields o_buf "num_items") (evalBinOp .div (h.fields o_buf "items_cap") (CVal.int 4)))).truthy = true → (callCFuncRet c_Modules__queuemodule_c_RingBuf_Get_L136_fn [(CVal.ptr o_buf)] h = (indexVal s_1.2 (s_1.2.fields o_buf "items") (s_1.2.fields o_buf "get_idx"))))) ∧
    (((evalBinOp .lt (h.fields o_buf "num_items") (evalBinOp .div (h.fields o_buf "items_cap") (CVal.int 4)))).truthy = false → (callCFuncRet c_Modules__queuemodule_c_RingBuf_Get_L136_fn [(CVal.ptr o_buf)] h = (indexVal h (h.fields o_buf "items") (h.fields o_buf "get_idx"))))

theorem c_Modules__queuemodule_c_RingBuf_Get_L136_thm : c_Modules__queuemodule_c_RingBuf_Get_L136_spec := by unfold c_Modules__queuemodule_c_RingBuf_Get_L136_spec c_Modules__queuemodule_c_RingBuf_Get_L136_fn; c_wp_loop

/-- Mirror of `Modules/_queuemodule.c:159-174` (`RingBuf_Put`). -/
def c_Modules__queuemodule_c_RingBuf_Put_L159_fn : CFunc :=
  { name := "RingBuf_Put"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 159
    lineEnd := 174
    params := ["buf", "item"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "buf") "num_items") (.field (.var "buf") "items_cap"))])) (.seq (.ifElse (.binop .eq (.field (.var "buf") "num_items") (.field (.var "buf") "items_cap")) (.ifElse (.binop .lt (.call "resize_ringbuf" [(.var "buf"), (.binop .mul (.field (.var "buf") "items_cap") (.int 2))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.assignIndex (.field (.var "buf") "items") (.field (.var "buf") "put_idx") (.call "__cwp_Py_NewRef" [(.var "item")])) (.seq (.assignField (.var "buf") "put_idx" (.binop .mod (.binop .add (.field (.var "buf") "put_idx") (.int 1)) (.field (.var "buf") "items_cap"))) (.seq (.assignField (.var "buf") "num_items" (.binop .add (.field (.var "buf") "num_items") (.int 1))) (.ret (.int 0))))))) }

def c_Modules__queuemodule_c_RingBuf_Put_L159_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat) (o_item : Nat),
    (let s_1 := defaultCEnv "resize_ringbuf" [(CVal.ptr o_buf), (evalBinOp .mul (h.fields o_buf "items_cap") (CVal.int 2))] h; (((evalBinOp .eq (h.fields o_buf "num_items") (h.fields o_buf "items_cap"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__queuemodule_c_RingBuf_Put_L159_fn [(CVal.ptr o_buf), (CVal.ptr o_item)] h).exc.isSome = true ∧ callCFuncRet c_Modules__queuemodule_c_RingBuf_Put_L159_fn [(CVal.ptr o_buf), (CVal.ptr o_item)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "resize_ringbuf" [(CVal.ptr o_buf), (evalBinOp .mul (h.fields o_buf "items_cap") (CVal.int 2))] h; (((evalBinOp .eq (h.fields o_buf "num_items") (h.fields o_buf "items_cap"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__queuemodule_c_RingBuf_Put_L159_fn [(CVal.ptr o_buf), (CVal.ptr o_item)] h = (CVal.int 0)))) ∧
    (((evalBinOp .eq (h.fields o_buf "num_items") (h.fields o_buf "items_cap"))).truthy = false → (callCFuncRet c_Modules__queuemodule_c_RingBuf_Put_L159_fn [(CVal.ptr o_buf), (CVal.ptr o_item)] h = (CVal.int 0)))

theorem c_Modules__queuemodule_c_RingBuf_Put_L159_thm : c_Modules__queuemodule_c_RingBuf_Put_L159_spec := by unfold c_Modules__queuemodule_c_RingBuf_Put_L159_spec c_Modules__queuemodule_c_RingBuf_Put_L159_fn; c_wp_loop

/-- Mirror of `Modules/atexitmodule.c:27-55` (`PyUnstable_AtExit`). -/
def c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn : CFunc :=
  { name := "PyUnstable_AtExit"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 27
    lineEnd := 55
    params := ["interp", "func", "data"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "interp") (.var "interp"))])) (.seq (.callAssign "callback" "PyMem_Malloc" [(.opaque "sizeof_atexit_callback" [])]) (.seq (.ifElse (.binop .eq (.var "callback") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "callback") "func" (.var "func")) (.seq (.assignField (.var "callback") "data" (.var "data")) (.seq (.assignField (.var "callback") "next" (.int 0)) (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "atexit"))) (.seq (.assignLocal "top" (.field (.var "state") "ll_callbacks")) (.seq (.ifElse (.binop .eq (.var "top") (.int 0)) (.assignField (.var "state") "ll_callbacks" (.var "callback")) (.seq (.assignField (.var "callback") "next" (.var "top")) (.assignField (.var "state") "ll_callbacks" (.var "callback")))) (.ret (.int 0))))))))))))) }

def c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_func : CVal) (a_data : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_atexit_callback" [])] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn [(CVal.ptr o_interp), a_func, a_data] h).exc.isSome = true ∧ callCFuncRet c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn [(CVal.ptr o_interp), a_func, a_data] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_atexit_callback" [])] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "func" a_func) s_3.1 "data" a_data) s_3.1 "next" (CVal.int 0)) (evalUnOp .addr ((setFieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "func" a_func) s_3.1 "data" a_data) s_3.1 "next" (CVal.int 0)).fields o_interp "atexit")) "ll_callbacks") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn [(CVal.ptr o_interp), a_func, a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_atexit_callback" [])] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "func" a_func) s_3.1 "data" a_data) s_3.1 "next" (CVal.int 0)) (evalUnOp .addr ((setFieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "func" a_func) s_3.1 "data" a_data) s_3.1 "next" (CVal.int 0)).fields o_interp "atexit")) "ll_callbacks") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn [(CVal.ptr o_interp), a_func, a_data] h = (CVal.int 0))))

theorem c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_thm : c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_spec := by unfold c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_spec c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_fn; c_wp_loop

/-- Mirror of `Modules/atexitmodule.c:81-100` (`_PyAtExit_Fini`). -/
def c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn (fuel : Nat) : CFunc :=
  { name := "_PyAtExit_Fini"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 81
    lineEnd := 100
    params := ["interp"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "atexit"))) (.seq (.exprStmt (.call "atexit_cleanup" [(.var "state")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "callbacks"))])) (.seq (.assignLocal "next" (.field (.var "state") "ll_callbacks")) (.seq (.assignField (.var "state") "ll_callbacks" (.int 0)) (.whileLoop fuel (.binop .ne (.var "next") (.int 0)) (.seq (.assignLocal "callback" (.var "next")) (.seq (.assignLocal "next" (.field (.var "callback") "next")) (.seq (.assignLocal "exitfunc" (.field (.var "callback") "func")) (.seq (.assignLocal "data" (.field (.var "callback") "data")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "callback")])) (.exprStmt (.call "exitfunc" [(.var "data")]))))))))))))) }

def c_Modules_atexitmodule_c__PyAtExit_Fini_L81_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "atexit_cleanup" [(evalUnOp .addr (h.fields o_interp "atexit"))] h; (((evalBinOp .ne (fieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = ((setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks" (CVal.int 0))).fields ∧ (callCFuncHeap (c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = ((setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks" (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "atexit_cleanup" [(evalUnOp .addr (h.fields o_interp "atexit"))] h; let s_2 := defaultCEnv "exitfunc" [(fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks" (CVal.int 0)) (fieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks") "data")] (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks" (CVal.int 0)); (((evalBinOp .ne (fieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks" (CVal.int 0)) (fieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "atexit")) "ll_callbacks") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_2.2).exc)))

theorem c_Modules_atexitmodule_c__PyAtExit_Fini_L81_thm : c_Modules_atexitmodule_c__PyAtExit_Fini_L81_spec := by unfold c_Modules_atexitmodule_c__PyAtExit_Fini_L81_spec c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn; c_wp_loop

/-- Mirror of `Modules/atexitmodule.c:261-297` (`atexit_unregister_locked`). -/
def c_Modules_atexitmodule_c_atexit_unregister_locked_L261_fn (fuel : Nat) : CFunc :=
  { name := "atexit_unregister_locked"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 261
    lineEnd := 297
    params := ["callbacks", "func"]
    body := (.seq (.seq (.assignLocal "i" (.binop .sub (.call "__cwp_PyList_GET_SIZE" [(.var "callbacks")]) (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.callAssign "tuple" "__cwp_Py_NewRef" [(.call "__cwp_PyList_GET_ITEM" [(.var "callbacks"), (.var "i")])]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "tuple"), (.unop .addr (.var "PyTuple_Type"))])])) (.seq (.callAssign "to_compare" "__cwp_PyTuple_GET_ITEM" [(.var "tuple"), (.int 0)]) (.seq (.callAssign "cmp" "PyObject_RichCompareBool" [(.var "func"), (.var "to_compare"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 1)) (.seq (.assignLocal "j" (.binop .sub (.call "__cwp_PyList_GET_SIZE" [(.var "callbacks")]) (.int 1))) (.seq (.callAssign "j" "__cwp_Py_MIN" [(.var "j"), (.var "i")]) (.seq .nop (.whileLoop fuel (.binop .ge (.var "j") (.int 0)) (.seq (.ifElse (.binop .eq (.call "__cwp_PyList_GET_ITEM" [(.var "callbacks"), (.var "j")]) (.var "tuple")) (.seq (.ifElse (.binop .lt (.call "PyList_SetSlice" [(.var "callbacks"), (.var "j"), (.binop .add (.var "j") (.int 1)), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignLocal "i" (.var "j"))) .nop) (.assignLocal "j" (.binop .sub (.var "j") (.int 1)))))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.ifElse (.binop .ge (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.var "callbacks")])) (.callAssign "i" "__cwp_PyList_GET_SIZE" [(.var "callbacks")]) .nop)))))))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules_atexitmodule_c_atexit_unregister_locked_L261_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_callbacks : Nat) (a_func : CVal),
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_callbacks "__size__") (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_atexitmodule_c_atexit_unregister_locked_L261_fn (fuel + 2)) [(CVal.ptr o_callbacks), a_func] h = (CVal.int 0)))

theorem c_Modules_atexitmodule_c_atexit_unregister_locked_L261_thm : c_Modules_atexitmodule_c_atexit_unregister_locked_L261_spec := by unfold c_Modules_atexitmodule_c_atexit_unregister_locked_L261_spec c_Modules_atexitmodule_c_atexit_unregister_locked_L261_fn; c_wp_loop

/-- Mirror of `Modules/md5module.c:73-84` (`newMD5object`). -/
def c_Modules_md5module_c_newMD5object_L73_fn : CFunc :=
  { name := "newMD5object"
    pyFile := "Modules/md5module.c"
    lineStart := 73
    lineEnd := 84
    params := ["st"]
    body := (.seq (.callAssign "md5" "_PyObject_GC_New" [(.field (.var "st") "md5_type")]) (.seq (.ifElse (.unop .not (.var "md5")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "md5") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "md5") "hash_state" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "md5")])) (.ret (.var "md5"))))))) }

def c_Modules_md5module_c_newMD5object_L73_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "md5_type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_md5module_c_newMD5object_L73_fn [(CVal.ptr o_st)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "md5_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_md5module_c_newMD5object_L73_fn [(CVal.ptr o_st)] h = s_1.1)))

theorem c_Modules_md5module_c_newMD5object_L73_thm : c_Modules_md5module_c_newMD5object_L73_spec := by unfold c_Modules_md5module_c_newMD5object_L73_spec c_Modules_md5module_c_newMD5object_L73_fn; c_wp_loop

/-- Mirror of `Modules/md5module.c:113-131` (`MD5Type_copy_impl`). -/
def c_Modules_md5module_c_MD5Type_copy_impl_L113_fn : CFunc :=
  { name := "MD5Type_copy_impl"
    pyFile := "Modules/md5module.c"
    lineStart := 113
    lineEnd := 131
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.call "newMD5object" [(.var "st")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.assignField (.var "newobj") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_MD5_copy" [(.field (.var "self") "hash_state")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .eq (.field (.var "newobj") "hash_state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newobj")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.ret (.var "newobj")))))))) }

def c_Modules_md5module_c_MD5Type_copy_impl_L113_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newMD5object" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_md5module_c_MD5Type_copy_impl_L113_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newMD5object" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_copy" [(s_3.2.fields o_self "hash_state")] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_4.2 CVal.null "hash_state" s_4.1).fields o_self "mutex"))] (setFieldVal s_4.2 CVal.null "hash_state" s_4.1); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_5.2 CVal.null "hash_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_md5module_c_MD5Type_copy_impl_L113_fn [(CVal.ptr o_self), a_cls] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newMD5object" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_copy" [(s_3.2.fields o_self "hash_state")] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_4.2 CVal.null "hash_state" s_4.1).fields o_self "mutex"))] (setFieldVal s_4.2 CVal.null "hash_state" s_4.1); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_5.2 CVal.null "hash_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_md5module_c_MD5Type_copy_impl_L113_fn [(CVal.ptr o_self), a_cls] h = CVal.null)))

theorem c_Modules_md5module_c_MD5Type_copy_impl_L113_thm : c_Modules_md5module_c_MD5Type_copy_impl_L113_spec := by unfold c_Modules_md5module_c_MD5Type_copy_impl_L113_spec c_Modules_md5module_c_MD5Type_copy_impl_L113_fn; c_wp_loop

/-- Mirror of `Modules/md5module.c:168-185` (`update`). -/
def c_Modules_md5module_c_update_L168_fn (fuel : Nat) : CFunc :=
  { name := "update"
    pyFile := "Modules/md5module.c"
    lineStart := 168
    lineEnd := 185
    params := ["state", "buf", "len"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_MD5_update" [(.var "state"), (.var "buf"), (.int 4294967295)])) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))) (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295)))))) (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_MD5_update" [(.var "state"), (.var "buf"), (.var "len")])))) }

def c_Modules_md5module_c_update_L168_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_update" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_md5module_c_update_L168_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_md5module_c_update_L168_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_update" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_update" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_md5module_c_update_L168_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_md5module_c_update_L168_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_2.2).exc)))

theorem c_Modules_md5module_c_update_L168_thm : c_Modules_md5module_c_update_L168_spec := by unfold c_Modules_md5module_c_update_L168_spec c_Modules_md5module_c_update_L168_fn; c_wp_loop

/-- Mirror of `Modules/md5module.c:197-208` (`MD5Type_update_impl`). -/
def c_Modules_md5module_c_MD5Type_update_impl_L197_fn : CFunc :=
  { name := "MD5Type_update_impl"
    pyFile := "Modules/md5module.c"
    lineStart := 197
    lineEnd := 208
    params := ["self", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "obj"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_md5module_c_MD5Type_update_impl_L197_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_md5module_c_MD5Type_update_impl_L197_fn [(CVal.ptr o_self), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_md5module_c_MD5Type_update_impl_L197_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_md5module_c_MD5Type_update_impl_L197_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_md5module_c_MD5Type_update_impl_L197_thm : c_Modules_md5module_c_MD5Type_update_impl_L197_spec := by unfold c_Modules_md5module_c_MD5Type_update_impl_L197_spec c_Modules_md5module_c_MD5Type_update_impl_L197_fn; c_wp_loop

/-- Mirror of `Modules/sha1module.c:71-82` (`newSHA1object`). -/
def c_Modules_sha1module_c_newSHA1object_L71_fn : CFunc :=
  { name := "newSHA1object"
    pyFile := "Modules/sha1module.c"
    lineStart := 71
    lineEnd := 82
    params := ["st"]
    body := (.seq (.callAssign "sha" "_PyObject_GC_New" [(.field (.var "st") "sha1_type")]) (.seq (.ifElse (.binop .eq (.var "sha") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "sha") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "sha") "hash_state" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "sha")])) (.ret (.var "sha"))))))) }

def c_Modules_sha1module_c_newSHA1object_L71_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "sha1_type")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha1module_c_newSHA1object_L71_fn [(CVal.ptr o_st)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "sha1_type")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha1module_c_newSHA1object_L71_fn [(CVal.ptr o_st)] h = s_1.1)))

theorem c_Modules_sha1module_c_newSHA1object_L71_thm : c_Modules_sha1module_c_newSHA1object_L71_spec := by unfold c_Modules_sha1module_c_newSHA1object_L71_spec c_Modules_sha1module_c_newSHA1object_L71_fn; c_wp_loop

/-- Mirror of `Modules/sha1module.c:112-130` (`SHA1Type_copy_impl`). -/
def c_Modules_sha1module_c_SHA1Type_copy_impl_L112_fn : CFunc :=
  { name := "SHA1Type_copy_impl"
    pyFile := "Modules/sha1module.c"
    lineStart := 112
    lineEnd := 130
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "_PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.call "newSHA1object" [(.var "st")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.assignField (.var "newobj") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA1_copy" [(.field (.var "self") "hash_state")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .eq (.field (.var "newobj") "hash_state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newobj")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.ret (.var "newobj")))))))) }

def c_Modules_sha1module_c_SHA1Type_copy_impl_L112_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newSHA1object" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha1module_c_SHA1Type_copy_impl_L112_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newSHA1object" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_copy" [(s_3.2.fields o_self "hash_state")] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_4.2 CVal.null "hash_state" s_4.1).fields o_self "mutex"))] (setFieldVal s_4.2 CVal.null "hash_state" s_4.1); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_5.2 CVal.null "hash_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha1module_c_SHA1Type_copy_impl_L112_fn [(CVal.ptr o_self), a_cls] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "newSHA1object" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_copy" [(s_3.2.fields o_self "hash_state")] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_4.2 CVal.null "hash_state" s_4.1).fields o_self "mutex"))] (setFieldVal s_4.2 CVal.null "hash_state" s_4.1); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_5.2 CVal.null "hash_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha1module_c_SHA1Type_copy_impl_L112_fn [(CVal.ptr o_self), a_cls] h = CVal.null)))

theorem c_Modules_sha1module_c_SHA1Type_copy_impl_L112_thm : c_Modules_sha1module_c_SHA1Type_copy_impl_L112_spec := by unfold c_Modules_sha1module_c_SHA1Type_copy_impl_L112_spec c_Modules_sha1module_c_SHA1Type_copy_impl_L112_fn; c_wp_loop

/-- Mirror of `Modules/sha1module.c:167-183` (`update`). -/
def c_Modules_sha1module_c_update_L167_fn (fuel : Nat) : CFunc :=
  { name := "update"
    pyFile := "Modules/sha1module.c"
    lineStart := 167
    lineEnd := 183
    params := ["state", "buf", "len"]
    body := (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA1_update" [(.var "state"), (.var "buf"), (.int 4294967295)])) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))) (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295)))))) (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA1_update" [(.var "state"), (.var "buf"), (.var "len")]))) }

def c_Modules_sha1module_c_update_L167_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_update" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha1module_c_update_L167_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_sha1module_c_update_L167_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_update" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_update" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha1module_c_update_L167_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_sha1module_c_update_L167_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_2.2).exc)))

theorem c_Modules_sha1module_c_update_L167_thm : c_Modules_sha1module_c_update_L167_spec := by unfold c_Modules_sha1module_c_update_L167_spec c_Modules_sha1module_c_update_L167_fn; c_wp_loop

/-- Mirror of `Modules/sha1module.c:195-206` (`SHA1Type_update_impl`). -/
def c_Modules_sha1module_c_SHA1Type_update_impl_L195_fn : CFunc :=
  { name := "SHA1Type_update_impl"
    pyFile := "Modules/sha1module.c"
    lineStart := 195
    lineEnd := 206
    params := ["self", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "obj"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_sha1module_c_SHA1Type_update_impl_L195_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha1module_c_SHA1Type_update_impl_L195_fn [(CVal.ptr o_self), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_sha1module_c_SHA1Type_update_impl_L195_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_sha1module_c_SHA1Type_update_impl_L195_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_sha1module_c_SHA1Type_update_impl_L195_thm : c_Modules_sha1module_c_SHA1Type_update_impl_L195_spec := by unfold c_Modules_sha1module_c_SHA1Type_update_impl_L195_spec c_Modules_sha1module_c_SHA1Type_update_impl_L195_fn; c_wp_loop

/-- Mirror of `Objects/bytearrayobject.c:2750-2773` (`_common_reduce`). -/
def c_Objects_bytearrayobject_c__common_reduce_L2750_fn : CFunc :=
  { name := "_common_reduce"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2750
    lineEnd := 2773
    params := ["self", "proto"]
    body := (.seq (.callAssign "state" "_PyObject_GetState" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_SIZE" [(.var "self")])) (.ret (.call "Py_BuildValue" [(.str "(O()N)"), (.call "__cwp_Py_TYPE" [(.var "self")]), (.var "state")])) .nop) (.seq (.callAssign "buf" "__cwp_PyByteArray_AS_STRING" [(.var "self")]) (.ifElse (.binop .lt (.var "proto") (.int 3)) (.seq (.callAssign "latin1" "PyUnicode_DecodeLatin1" [(.var "buf"), (.call "__cwp_Py_SIZE" [(.var "self")]), (.int 0)]) (.ret (.call "Py_BuildValue" [(.str "(O(Ns)N)"), (.call "__cwp_Py_TYPE" [(.var "self")]), (.var "latin1"), (.str "latin-1"), (.var "state")]))) (.ret (.call "Py_BuildValue" [(.str "(O(y#)N)"), (.call "__cwp_Py_TYPE" [(.var "self")]), (.var "buf"), (.call "__cwp_Py_SIZE" [(.var "self")]), (.var "state")]))))))) }

def c_Objects_bytearrayobject_c__common_reduce_L2750_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_proto : CVal),
    (let s_1 := defaultCEnv "_PyObject_GetState" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c__common_reduce_L2750_fn [(CVal.ptr o_self), a_proto] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GetState" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "(O()N)"), (s_1.2.fields o_self "__type__"), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "__size__"))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c__common_reduce_L2750_fn [(CVal.ptr o_self), a_proto] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GetState" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_PyByteArray_AS_STRING" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_DecodeLatin1" [s_2.1, (s_2.2.fields o_self "__size__"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(Ns)N)"), (s_3.2.fields o_self "__type__"), s_3.1, (CVal.str "latin-1"), s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "__size__"))).truthy = false → ((evalBinOp .lt a_proto (CVal.int 3))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c__common_reduce_L2750_fn [(CVal.ptr o_self), a_proto] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GetState" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_PyByteArray_AS_STRING" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(y#)N)"), (s_2.2.fields o_self "__type__"), s_2.1, (s_2.2.fields o_self "__size__"), s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "__size__"))).truthy = false → ((evalBinOp .lt a_proto (CVal.int 3))).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c__common_reduce_L2750_fn [(CVal.ptr o_self), a_proto] h = s_3.1)))

theorem c_Objects_bytearrayobject_c__common_reduce_L2750_thm : c_Objects_bytearrayobject_c__common_reduce_L2750_spec := by unfold c_Objects_bytearrayobject_c__common_reduce_L2750_spec c_Objects_bytearrayobject_c__common_reduce_L2750_fn; c_wp_loop

/-- Mirror of `Objects/bytearrayobject.c:2914-2928` (`bytearray_mod_lock_held`). -/
def c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_fn : CFunc :=
  { name := "bytearray_mod_lock_held"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2914
    lineEnd := 2928
    params := ["v", "w"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyByteArray_Type"))])) (.ret (.call "__cwp_Py_NotImplemented" [])) .nop) (.seq (.assignLocal "self" (.var "v")) (.seq (.assignField (.var "self") "ob_exports" (.binop .add (.field (.var "self") "ob_exports") (.int 1))) (.seq (.callAssign "res" "_PyBytes_FormatEx" [(.call "__cwp_PyByteArray_AS_STRING" [(.var "v")]), (.call "__cwp_PyByteArray_GET_SIZE" [(.var "v")]), (.var "w"), (.int 1)]) (.seq (.assignField (.var "self") "ob_exports" (.binop .sub (.field (.var "self") "ob_exports") (.int 1))) (.ret (.var "res"))))))) }

def c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (a_w : CVal),
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_fn [(CVal.ptr o_v), a_w] h = (CVal.opaque "Py_NotImplemented" [])))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyByteArray_AS_STRING" [(CVal.ptr o_v)] (s_1.2.setField o_v "ob_exports" (evalBinOp .add (s_1.2.fields o_v "ob_exports") (CVal.int 1))); let s_3 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyBytes_FormatEx" [s_2.1, s_3.1, a_w, (CVal.int 1)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_fn [(CVal.ptr o_v), a_w] h = s_4.1)))

theorem c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_thm : c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_spec := by unfold c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_spec c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_fn; c_wp_loop

/-- Mirror of `Objects/bytearrayobject.c:3095-3108` (`bytearrayiter_reduce`). -/
def c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_fn : CFunc :=
  { name := "bytearrayiter_reduce"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 3095
    lineEnd := 3108
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "iter" "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]) (.seq (.assignLocal "it" (.var "self")) (.seq (.assignLocal "index" (.field (.var "it") "it_index")) (.seq (.ifElse (.binop .ge (.var "index") (.int 0)) (.ret (.call "Py_BuildValue" [(.str "N(O)n"), (.var "iter"), (.field (.var "it") "it_seq"), (.var "index")])) .nop) (.ret (.call "Py_BuildValue" [(.str "N(())"), (.var "iter")])))))) }

def c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "N(O)n"), s_1.1, (s_1.2.fields o_self "it_seq"), (s_1.2.fields o_self "it_index")] s_1.2; (((evalBinOp .ge (s_1.2.fields o_self "it_index") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_fn [(CVal.ptr o_self), a__unused_ignored] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "N(())"), s_1.1] s_1.2; (((evalBinOp .ge (s_1.2.fields o_self "it_index") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_fn [(CVal.ptr o_self), a__unused_ignored] h = s_2.1)))

theorem c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_thm : c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_spec := by unfold c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_spec c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_fn; c_wp_loop

/-- Mirror of `Objects/enumobject.c:410-423` (`reversed_vectorcall`). -/
def c_Objects_enumobject_c_reversed_vectorcall_L410_fn : CFunc :=
  { name := "reversed_vectorcall"
    pyFile := "Objects/enumobject.c"
    lineStart := 410
    lineEnd := 423
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "reversed"), (.var "kwnames")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 1) (.var "nargs")) (.binop .le (.var "nargs") (.int 1))) (.call "_PyArg_CheckPositional" [(.str "reversed"), (.var "nargs"), (.int 1), (.int 1)]))) (.ret (.int 0)) .nop) (.ret (.call "reversed_new_impl" [(.var "type"), (.index (.var "args") (.int 0))]))))) }

def c_Objects_enumobject_c_reversed_vectorcall_L410_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "reversed"), a_kwnames] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_vectorcall_L410_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "reversed"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "reversed"), s_2.1, (CVal.int 1), (CVal.int 1)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_vectorcall_L410_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "reversed"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "reversed"), s_2.1, (CVal.int 1), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "reversed_new_impl" [a_type, (s_3.2.arr o_args 0)] s_3.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = false → (callCFuncRet c_Objects_enumobject_c_reversed_vectorcall_L410_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_4.1)))

theorem c_Objects_enumobject_c_reversed_vectorcall_L410_thm : c_Objects_enumobject_c_reversed_vectorcall_L410_spec := by unfold c_Objects_enumobject_c_reversed_vectorcall_L410_spec c_Objects_enumobject_c_reversed_vectorcall_L410_fn; c_wp_loop

/-- Mirror of `Objects/enumobject.c:467-481` (`reversed_len`). -/
def c_Objects_enumobject_c_reversed_len_L467_fn : CFunc :=
  { name := "reversed_len"
    pyFile := "Objects/enumobject.c"
    lineStart := 467
    lineEnd := 481
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "ro" (.var "op")) (.seq (.assignLocal "index" (.field (.var "ro") "index")) (.seq (.ifElse (.binop .eq (.var "index") (.unop .neg (.int 1))) (.ret (.call "PyLong_FromLong" [(.int 0)])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "seqsize" "PySequence_Size" [(.field (.var "ro") "seq")]) (.seq (.ifElse (.binop .eq (.var "seqsize") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "position" (.binop .add (.var "index") (.int 1))) (.ret (.call "PyLong_FromSsize_t" [(.ite (.binop .lt (.var "seqsize") (.var "position")) (.int 0) (.var "position"))]))))))))) }

def c_Objects_enumobject_c_reversed_len_L467_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] h; (((evalBinOp .eq (h.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_len_L467_fn [(CVal.ptr o_op), a__unused_ignored] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [(h.fields o_op "seq")] h; (((evalBinOp .eq (h.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_len_L467_fn [(CVal.ptr o_op), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [(h.fields o_op "seq")] h; let s_2 := defaultCEnv "PyLong_FromSsize_t" [(if ((evalBinOp .lt s_1.1 (evalBinOp .add (h.fields o_op "index") (CVal.int 1)))).truthy then ((CVal.int 0), s_1.2) else ((evalBinOp .add (h.fields o_op "index") (CVal.int 1)), s_1.2)).1] (if ((evalBinOp .lt s_1.1 (evalBinOp .add (h.fields o_op "index") (CVal.int 1)))).truthy then ((CVal.int 0), s_1.2) else ((evalBinOp .add (h.fields o_op "index") (CVal.int 1)), s_1.2)).2; (((evalBinOp .eq (h.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_enumobject_c_reversed_len_L467_fn [(CVal.ptr o_op), a__unused_ignored] h = s_2.1)))

theorem c_Objects_enumobject_c_reversed_len_L467_thm : c_Objects_enumobject_c_reversed_len_L467_spec := by unfold c_Objects_enumobject_c_reversed_len_L467_spec c_Objects_enumobject_c_reversed_len_L467_fn; c_wp_loop

/-- Mirror of `Objects/enumobject.c:499-520` (`reversed_setstate`). -/
def c_Objects_enumobject_c_reversed_setstate_L499_fn : CFunc :=
  { name := "reversed_setstate"
    pyFile := "Objects/enumobject.c"
    lineStart := 499
    lineEnd := 520
    params := ["op", "state"]
    body := (.seq (.assignLocal "ro" (.var "op")) (.seq (.callAssign "index" "PyLong_AsSsize_t" [(.var "state")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "index") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignLocal "ro_index" (.field (.var "ro") "index")) (.seq (.ifElse (.binop .ne (.var "ro_index") (.unop .neg (.int 1))) (.seq (.callAssign "n" "PySequence_Size" [(.field (.var "ro") "seq")]) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "index") (.unop .neg (.int 1))) (.assignLocal "index" (.unop .neg (.int 1))) (.ifElse (.binop .gt (.var "index") (.binop .sub (.var "n") (.int 1))) (.assignLocal "index" (.binop .sub (.var "n") (.int 1))) .nop)) (.assignField (.var "ro") "index" (.var "index"))))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Objects_enumobject_c_reversed_setstate_L499_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_state : CVal),
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PySequence_Size" [(s_2.2.fields o_op "seq")] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .ne (s_2.2.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PySequence_Size" [(s_2.2.fields o_op "seq")] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .ne (s_2.2.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PySequence_Size" [(s_2.2.fields o_op "seq")] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .ne (s_2.2.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (evalBinOp .sub s_3.1 (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PySequence_Size" [(s_2.2.fields o_op "seq")] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .ne (s_2.2.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (evalBinOp .sub s_3.1 (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsSsize_t" [a_state] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .ne (s_2.2.fields o_op "index") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_enumobject_c_reversed_setstate_L499_fn [(CVal.ptr o_op), a_state] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_enumobject_c_reversed_setstate_L499_thm : c_Objects_enumobject_c_reversed_setstate_L499_spec := by unfold c_Objects_enumobject_c_reversed_setstate_L499_spec c_Objects_enumobject_c_reversed_setstate_L499_fn; c_wp_loop

/-- Mirror of `Objects/interpolationobject.c:9-32` (`_conversion_converter`). -/
def c_Objects_interpolationobject_c__conversion_converter_L9_fn : CFunc :=
  { name := "_conversion_converter"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 9
    lineEnd := 32
    params := ["arg", "conversion"]
    body := (.seq (.ifElse (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Interpolation() argument 'conversion' must be str, not %T"), (.var "arg")])) (.ret (.int 0))) .nop) (.seq (.callAssign "conv_str" "PyUnicode_AsUTF8AndSize" [(.var "arg"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "len") (.int 1)) (.unop .not (.binop .or (.binop .or (.binop .eq (.index (.var "conv_str") (.int 0)) (.int 97)) (.binop .eq (.index (.var "conv_str") (.int 0)) (.int 114))) (.binop .eq (.index (.var "conv_str") (.int 0)) (.int 115))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Interpolation() argument 'conversion' must be one of 's', 'a' or 'r'")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.var "arg")) (.ret (.int 1))))))) }

def c_Objects_interpolationobject_c__conversion_converter_L9_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_conversion : CVal),
    (((evalBinOp .eq a_arg (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_arg] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_arg (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h).exc.isSome = true ∧ callCFuncRet c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_arg] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_arg, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_arg (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .ne CVal.null (CVal.int 1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 97)) (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 114))) (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 115)))))).truthy = true → ((callCFuncHeap c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h).exc.isSome = true ∧ callCFuncRet c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_arg] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_arg, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_arg (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .ne CVal.null (CVal.int 1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 97)) (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 114))) (evalBinOp .eq (indexVal s_3.2 s_3.1 (CVal.int 0)) (CVal.int 115)))))).truthy = false → (callCFuncRet c_Objects_interpolationobject_c__conversion_converter_L9_fn [a_arg, a_conversion] h = (CVal.int 1))))

theorem c_Objects_interpolationobject_c__conversion_converter_L9_thm : c_Objects_interpolationobject_c__conversion_converter_L9_spec := by unfold c_Objects_interpolationobject_c__conversion_converter_L9_spec c_Objects_interpolationobject_c__conversion_converter_L9_fn; c_wp_loop

/-- Mirror of `Objects/interpolationobject.c:63-79` (`interpolation_new_impl`). -/
def c_Objects_interpolationobject_c_interpolation_new_impl_L63_fn : CFunc :=
  { name := "interpolation_new_impl"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 63
    lineEnd := 79
    params := ["type", "value", "expression", "conversion", "format_spec"]
    body := (.seq (.callAssign "self" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.unop .not (.var "self")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "value" (.call "_Py_NewRef" [(.var "value")])) (.seq (.assignField (.var "self") "expression" (.call "_Py_NewRef" [(.var "expression")])) (.seq (.assignField (.var "self") "conversion" (.call "_Py_NewRef" [(.var "conversion")])) (.seq (.assignField (.var "self") "format_spec" (.call "_Py_NewRef" [(.var "format_spec")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.ret (.var "self"))))))))) }

def c_Objects_interpolationobject_c_interpolation_new_impl_L63_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_value : CVal) (a_expression : CVal) (a_conversion : CVal) (a_format_spec : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_interpolationobject_c_interpolation_new_impl_L63_fn [a_type, a_value, a_expression, a_conversion, a_format_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_interpolationobject_c_interpolation_new_impl_L63_fn [a_type, a_value, a_expression, a_conversion, a_format_spec] h = s_1.1)))

theorem c_Objects_interpolationobject_c_interpolation_new_impl_L63_thm : c_Objects_interpolationobject_c_interpolation_new_impl_L63_spec := by unfold c_Objects_interpolationobject_c_interpolation_new_impl_L63_spec c_Objects_interpolationobject_c_interpolation_new_impl_L63_fn; c_wp_loop

/-- Mirror of `Objects/interpolationobject.c:112-118` (`interpolation_repr`). -/
def c_Objects_interpolationobject_c_interpolation_repr_L112_fn : CFunc :=
  { name := "interpolation_repr"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 112
    lineEnd := 118
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "%s(%R, %R, %R, %R)"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "self")])]), (.field (.var "self") "value"), (.field (.var "self") "expression"), (.field (.var "self") "conversion"), (.field (.var "self") "format_spec")]))) }

def c_Objects_interpolationobject_c_interpolation_repr_L112_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "_PyType_Name" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R, %R, %R, %R)"), s_2.1, (s_2.2.fields o_op "value"), (s_2.2.fields o_op "expression"), (s_2.2.fields o_op "conversion"), (s_2.2.fields o_op "format_spec")] s_2.2; (callCFuncRet c_Objects_interpolationobject_c_interpolation_repr_L112_fn [(CVal.ptr o_op)] h = s_3.1))

theorem c_Objects_interpolationobject_c_interpolation_repr_L112_thm : c_Objects_interpolationobject_c_interpolation_repr_L112_spec := by unfold c_Objects_interpolationobject_c_interpolation_repr_L112_spec c_Objects_interpolationobject_c_interpolation_repr_L112_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:370-383` (`perf_map_jit_write_fully`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel : Nat) : CFunc :=
  { name := "perf_map_jit_write_fully"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 370
    lineEnd := 383
    params := ["buffer", "size"]
    body := (.seq (.assignLocal "out_file" (.field (.var "perf_jit_map_state") "perf_map")) (.seq (.assignLocal "ptr" (.var "buffer")) (.whileLoop fuel (.binop .gt (.var "size") (.int 0)) (.seq (.callAssign "written" "fwrite" [(.var "ptr"), (.int 1), (.var "size"), (.var "out_file")]) (.seq (.ifElse (.binop .eq (.var "written") (.int 0)) (.exprStmt (.call "__builtin_unreachable" [])) .nop) (.seq (.assignLocal "size" (.binop .sub (.var "size") (.var "written"))) (.assignLocal "ptr" (.binop .add (.var "ptr") (.var "written"))))))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_buffer : CVal) (a_size : CVal),
    (((evalBinOp .gt a_size (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel + 2)) [a_buffer, a_size] h) = h)) ∧
    (let s_1 := defaultCEnv "fwrite" [a_buffer, (CVal.int 1), a_size, (fieldVal h CVal.null "perf_map")] h; let s_2 := defaultCEnv "__builtin_unreachable" [] s_1.2; (((evalBinOp .gt a_size (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_size s_1.1) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel + 2)) [a_buffer, a_size] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel + 2)) [a_buffer, a_size] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "fwrite" [a_buffer, (CVal.int 1), a_size, (fieldVal h CVal.null "perf_map")] h; (((evalBinOp .gt a_size (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub a_size s_1.1) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel + 2)) [a_buffer, a_size] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn (fuel + 2)) [a_buffer, a_size] h).exc = (s_1.2).exc)))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_spec c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:395-409` (`perf_map_jit_write_header`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_fn : CFunc :=
  { name := "perf_map_jit_write_header"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 395
    lineEnd := 409
    params := ["pid", "out_file"]
    body := (.seq (.assignField (.var "header") "magic" (.int 1248416836)) (.seq (.assignField (.var "header") "version" (.int 1)) (.seq (.assignField (.var "header") "size" (.opaque "sizeof_Header" [])) (.seq (.assignField (.var "header") "elf_mach_target" (.call "GetElfMachineArchitecture" [])) (.seq (.assignField (.var "header") "reserved" (.int 0)) (.seq (.assignField (.var "header") "process_id" (.var "pid")) (.seq (.assignField (.var "header") "time_stamp" (.call "get_current_time_microseconds" [])) (.seq (.assignField (.var "header") "flags" (.int 0)) (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "header")), (.opaque "sizeof_" [])])))))))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_spec : Prop :=
  ∀ (h : CHeap) (a_pid : CVal) (a_out_file : CVal),
    (let s_1 := defaultCEnv "GetElfMachineArchitecture" [] (setFieldVal (setFieldVal (setFieldVal h CVal.null "magic" (CVal.int 1248416836)) CVal.null "version" (CVal.int 1)) CVal.null "size" (CVal.opaque "sizeof_Header" [])); let s_2 := defaultCEnv "get_current_time_microseconds" [] (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "elf_mach_target" s_1.1) CVal.null "reserved" (CVal.int 0)) CVal.null "process_id" a_pid); let s_3 := defaultCEnv "perf_map_jit_write_fully" [(evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" [])] (setFieldVal (setFieldVal s_2.2 CVal.null "time_stamp" s_2.1) CVal.null "flags" (CVal.int 0)); ((callCFuncHeap c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_fn [a_pid, a_out_file] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_fn [a_pid, a_out_file] h).exc = (s_3.2).exc))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_spec c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:794-825` (`perf_map_jit_fini`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn : CFunc :=
  { name := "perf_map_jit_fini"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 794
    lineEnd := 825
    params := ["state"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.seq (.ifElse (.binop .ne (.field (.var "perf_jit_map_state") "perf_map") (.int 0)) (.seq (.exprStmt (.call "fclose" [(.field (.var "perf_jit_map_state") "perf_map")])) (.assignField (.var "perf_jit_map_state") "perf_map" (.int 0))) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.seq (.ifElse (.binop .ne (.field (.var "perf_jit_map_state") "mapped_buffer") (.int 0)) (.seq (.exprStmt (.call "munmap" [(.field (.var "perf_jit_map_state") "mapped_buffer"), (.field (.var "perf_jit_map_state") "mapped_size")])) (.assignField (.var "perf_jit_map_state") "mapped_buffer" (.int 0))) .nop) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state" (.int 0)) (.ret (.int 0))))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; let s_2 := defaultCEnv "fclose" [(fieldVal s_1.2 CVal.null "perf_map")] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_2.2 CVal.null "perf_map" (CVal.int 0)) CVal.null "map_lock"))] (setFieldVal s_2.2 CVal.null "perf_map" (CVal.int 0)); (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 CVal.null "mapped_buffer") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn [a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; let s_2 := defaultCEnv "fclose" [(fieldVal s_1.2 CVal.null "perf_map")] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_2.2 CVal.null "perf_map" (CVal.int 0)) CVal.null "map_lock"))] (setFieldVal s_2.2 CVal.null "perf_map" (CVal.int 0)); (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 CVal.null "mapped_buffer") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn [a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "map_lock"))] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 CVal.null "mapped_buffer") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn [a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 CVal.null "map_lock"))] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 CVal.null "mapped_buffer") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn [a_state] h = (CVal.int 0))))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_spec c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_fn; c_wp_loop

/-- Mirror of `Modules/_bz2module.c:639-668` (`_bz2_BZ2Decompressor_impl`). -/
def c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_fn : CFunc :=
  { name := "_bz2_BZ2Decompressor_impl"
    pyFile := "Modules/_bz2module.c"
    lineStart := 639
    lineEnd := 668
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "self") "bzerror" (.int 0)) (.seq (.assignField (.var "self") "needs_input" (.int 1)) (.seq (.assignField (.var "self") "bzs_avail_in_real" (.int 0)) (.seq (.assignField (.var "self") "input_buffer" (.int 0)) (.seq (.assignField (.var "self") "input_buffer_size" (.int 0)) (.seq (.assignField (.var "self") "unused_data" (.call "Py_GetConstant" [(.int 8)])) (.seq (.callAssign "bzerror" "BZ2_bzDecompressInit" [(.unop .addr (.field (.var "self") "bzs")), (.int 0), (.int 0)]) (.seq (.ifElse (.call "catch_bz2_error" [(.var "bzerror")]) .nop .nop) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0)))))))))))))))) }

def c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])) s_1.1 "bzerror" (CVal.int 0)) s_1.1 "needs_input" (CVal.int 1)) s_1.1 "bzs_avail_in_real" (CVal.int 0)) s_1.1 "input_buffer" (CVal.int 0)) s_1.1 "input_buffer_size" (CVal.int 0)); let s_3 := defaultCEnv "BZ2_bzDecompressInit" [(evalUnOp .addr (fieldVal (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1) s_1.1 "bzs")), (CVal.int 0), (CVal.int 0)] (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1); let s_4 := defaultCEnv "catch_bz2_error" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_fn [a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])) s_1.1 "bzerror" (CVal.int 0)) s_1.1 "needs_input" (CVal.int 1)) s_1.1 "bzs_avail_in_real" (CVal.int 0)) s_1.1 "input_buffer" (CVal.int 0)) s_1.1 "input_buffer_size" (CVal.int 0)); let s_3 := defaultCEnv "BZ2_bzDecompressInit" [(evalUnOp .addr (fieldVal (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1) s_1.1 "bzs")), (CVal.int 0), (CVal.int 0)] (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1); let s_4 := defaultCEnv "catch_bz2_error" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_fn [a_type] h = s_1.1)))

theorem c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_thm : c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_spec := by unfold c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_spec c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_fn; c_wp_loop

/-- Mirror of `Modules/_functoolsmodule.c:986-1004` (`keyobject_call`). -/
def c_Modules__functoolsmodule_c_keyobject_call_L986_fn : CFunc :=
  { name := "keyobject_call"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 986
    lineEnd := 1004
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwargs" (.opaque "init_list" [(.str "obj"), (.int 0)])) (.seq (.assignLocal "ko" (.var "self")) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O:K"), (.var "kwargs"), (.unop .addr (.var "object"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "_PyObject_GC_New" [(.call "__cwp_Py_TYPE" [(.var "ko")])]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "result") "cmp" (.call "__cwp_Py_NewRef" [(.field (.var "ko") "cmp")])) (.seq (.assignField (.var "result") "object" (.call "__cwp_Py_NewRef" [(.var "object")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "result")])) (.ret (.var "result")))))))))) }

def c_Modules__functoolsmodule_c_keyobject_call_L986_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:K"), (CVal.opaque "init_list" [(CVal.str "obj"), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c_keyobject_call_L986_fn [(CVal.ptr o_self), a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:K"), (CVal.opaque "init_list" [(CVal.str "obj"), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(s_1.2.fields o_self "__type__")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c_keyobject_call_L986_fn [(CVal.ptr o_self), a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:K"), (CVal.opaque "init_list" [(CVal.str "obj"), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(s_1.2.fields o_self "__type__")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__functoolsmodule_c_keyobject_call_L986_fn [(CVal.ptr o_self), a_args, a_kwds] h = s_2.1)))

theorem c_Modules__functoolsmodule_c_keyobject_call_L986_thm : c_Modules__functoolsmodule_c_keyobject_call_L986_spec := by unfold c_Modules__functoolsmodule_c_keyobject_call_L986_spec c_Modules__functoolsmodule_c_keyobject_call_L986_fn; c_wp_loop

/-- Mirror of `Modules/_zoneinfo.c:799-826` (`zoneinfo_reduce`). -/
def c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn : CFunc :=
  { name := "zoneinfo_reduce"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 799
    lineEnd := 826
    params := ["obj_self", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "obj_self")) (.seq (.ifElse (.binop .eq (.field (.var "self") "source") (.var "SOURCE_FILE")) (.seq (.callAssign "pickle_error" "PyImport_ImportModuleAttrString" [(.str "pickle"), (.str "PicklingError")]) (.seq (.ifElse (.binop .eq (.var "pickle_error") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "pickle_error"), (.str "Cannot pickle a ZoneInfo file from a file stream.")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pickle_error")])) (.ret (.int 0)))))) .nop) (.seq (.assignLocal "from_cache" (.ite (.binop .eq (.field (.var "self") "source") (.var "SOURCE_CACHE")) (.int 1) (.int 0))) (.seq (.callAssign "constructor" "PyObject_GetAttrString" [(.var "obj_self"), (.str "_unpickle")]) (.seq (.ifElse (.binop .eq (.var "constructor") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rv" "Py_BuildValue" [(.str "O(OB)"), (.var "constructor"), (.field (.var "self") "key"), (.var "from_cache")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "constructor")])) (.ret (.var "rv"))))))))) }

def c_Modules__zoneinfo_c_zoneinfo_reduce_L799_spec : Prop :=
  ∀ (h : CHeap) (o_obj_self : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "PicklingError")] h; (((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn [(CVal.ptr o_obj_self), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "pickle"), (CVal.str "PicklingError")] h; (((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn [(CVal.ptr o_obj_self), a__unused_dummy] h).exc.isSome = true ∧ callCFuncRet c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn [(CVal.ptr o_obj_self), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [(CVal.ptr o_obj_self), (CVal.str "_unpickle")] (if ((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy then ((CVal.int 1), h) else ((CVal.int 0), h)).2; (((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn [(CVal.ptr o_obj_self), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [(CVal.ptr o_obj_self), (CVal.str "_unpickle")] (if ((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy then ((CVal.int 1), h) else ((CVal.int 0), h)).2; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OB)"), s_1.1, (s_1.2.fields o_obj_self "key"), (if ((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy then ((CVal.int 1), h) else ((CVal.int 0), h)).1] s_1.2; (((evalBinOp .eq (h.fields o_obj_self "source") CVal.null)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn [(CVal.ptr o_obj_self), a__unused_dummy] h = s_2.1)))

theorem c_Modules__zoneinfo_c_zoneinfo_reduce_L799_thm : c_Modules__zoneinfo_c_zoneinfo_reduce_L799_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_reduce_L799_spec c_Modules__zoneinfo_c_zoneinfo_reduce_L799_fn; c_wp_loop

/-- Mirror of `Modules/gcmodule.c:274-291` (`append_referrents`). -/
def c_Modules_gcmodule_c_append_referrents_L274_fn (fuel : Nat) : CFunc :=
  { name := "append_referrents"
    pyFile := "Modules/gcmodule.c"
    lineStart := 274
    lineEnd := 291
    params := ["result", "args"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")])) (.seq (.seq (.callAssign "obj" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "i")]) (.seq (.ifElse (.unop .not (.call "_PyObject_IS_GC" [(.var "obj")])) .nop .nop) (.seq (.assignLocal "traverse" (.field (.call "__cwp_Py_TYPE" [(.var "obj")]) "tp_traverse")) (.seq (.ifElse (.unop .not (.var "traverse")) .nop .nop) (.ifElse (.call "traverse" [(.var "obj"), (.var "referentsvisit"), (.var "result")]) (.ret (.unop .neg (.int 1))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules_gcmodule_c_append_referrents_L274_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_result : CVal) (o_args : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_args "__size__"))).truthy = false → (callCFuncRet (c_Modules_gcmodule_c_append_referrents_L274_fn (fuel + 2)) [a_result, (CVal.ptr o_args)] h = (CVal.int 0)))

theorem c_Modules_gcmodule_c_append_referrents_L274_thm : c_Modules_gcmodule_c_append_referrents_L274_spec := by unfold c_Modules_gcmodule_c_append_referrents_L274_spec c_Modules_gcmodule_c_append_referrents_L274_fn; c_wp_loop

/-- Mirror of `Modules/gcmodule.c:302-325` (`gc_get_referents_impl`). -/
def c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn : CFunc :=
  { name := "gc_get_referents_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 302
    lineEnd := 325
    params := ["module", "objs"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "gc.get_referents"), (.str "(O)"), (.var "objs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "result" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "err" "append_referrents" [(.var "result"), (.var "objs")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "result"))])) .nop) (.ret (.var "result")))))))))) }

def c_Modules_gcmodule_c_gc_get_referents_impl_L302_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_objs : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "gc.get_referents"), (CVal.str "(O)"), a_objs] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn [a_module, a_objs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "gc.get_referents"), (CVal.str "(O)"), a_objs] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn [a_module, a_objs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "gc.get_referents"), (CVal.str "(O)"), a_objs] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyEval_StopTheWorld" [s_2.1] s_3.2; let s_5 := defaultCEnv "append_referrents" [s_3.1, a_objs] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn [a_module, a_objs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "gc.get_referents"), (CVal.str "(O)"), a_objs] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyEval_StopTheWorld" [s_2.1] s_3.2; let s_5 := defaultCEnv "append_referrents" [s_3.1, a_objs] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn [a_module, a_objs] h = s_3.1)))

theorem c_Modules_gcmodule_c_gc_get_referents_impl_L302_thm : c_Modules_gcmodule_c_gc_get_referents_impl_L302_spec := by unfold c_Modules_gcmodule_c_gc_get_referents_impl_L302_spec c_Modules_gcmodule_c_gc_get_referents_impl_L302_fn; c_wp_loop

/-- Mirror of `Objects/picklebufobject.c:17-33` (`PyPickleBuffer_FromObject`). -/
def c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_fn : CFunc :=
  { name := "PyPickleBuffer_FromObject"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 17
    lineEnd := 33
    params := ["base"]
    body := (.seq (.assignLocal "type" (.unop .addr (.var "PyPickleBuffer_Type"))) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "self") "view") "obj" (.int 0)) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "base"), (.unop .addr (.field (.var "self") "view")), (.binop .bor (.binop .bor (.int 256) (.binop .bor (.int 16) (.int 8))) (.int 4))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.ret (.var "self")))))))) }

def c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_fn [a_base] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetBuffer" [a_base, (evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "view") "obj" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)) s_1.1 "view")), (evalBinOp .bor (evalBinOp .bor (CVal.int 256) (evalBinOp .bor (CVal.int 16) (CVal.int 8))) (CVal.int 4))] (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "view") "obj" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_fn [a_base] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetBuffer" [a_base, (evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "view") "obj" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)) s_1.1 "view")), (evalBinOp .bor (evalBinOp .bor (CVal.int 256) (evalBinOp .bor (CVal.int 16) (CVal.int 8))) (CVal.int 4))] (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "view") "obj" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_fn [a_base] h = s_1.1)))

theorem c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_thm : c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_spec := by unfold c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_spec c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_fn; c_wp_loop

/-- Mirror of `Objects/picklebufobject.c:70-92` (`picklebuf_new`). -/
def c_Objects_picklebufobject_c_picklebuf_new_L70_fn : CFunc :=
  { name := "picklebuf_new"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 70
    lineEnd := 92
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "keywords" (.opaque "init_list" [(.str ""), (.int 0)])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O:PickleBuffer"), (.var "keywords"), (.unop .addr (.var "base"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "self") "view") "obj" (.int 0)) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "base"), (.unop .addr (.field (.var "self") "view")), (.binop .bor (.binop .bor (.int 256) (.binop .bor (.int 16) (.int 8))) (.int 4))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.ret (.var "self"))))))))) }

def c_Objects_picklebufobject_c_picklebuf_new_L70_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:PickleBuffer"), (CVal.opaque "init_list" [(CVal.str ""), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_picklebufobject_c_picklebuf_new_L70_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:PickleBuffer"), (CVal.opaque "init_list" [(CVal.str ""), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_picklebufobject_c_picklebuf_new_L70_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:PickleBuffer"), (CVal.opaque "init_list" [(CVal.str ""), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [CVal.null, (evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_2.1 "view") "obj" (CVal.int 0)) s_2.1 "weakreflist" (CVal.int 0)) s_2.1 "view")), (evalBinOp .bor (evalBinOp .bor (CVal.int 256) (evalBinOp .bor (CVal.int 16) (CVal.int 8))) (CVal.int 4))] (setFieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_2.1 "view") "obj" (CVal.int 0)) s_2.1 "weakreflist" (CVal.int 0)); (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_picklebufobject_c_picklebuf_new_L70_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O:PickleBuffer"), (CVal.opaque "init_list" [(CVal.str ""), (CVal.int 0)]), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [CVal.null, (evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_2.1 "view") "obj" (CVal.int 0)) s_2.1 "weakreflist" (CVal.int 0)) s_2.1 "view")), (evalBinOp .bor (evalBinOp .bor (CVal.int 256) (evalBinOp .bor (CVal.int 16) (CVal.int 8))) (CVal.int 4))] (setFieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_2.1 "view") "obj" (CVal.int 0)) s_2.1 "weakreflist" (CVal.int 0)); (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_picklebufobject_c_picklebuf_new_L70_fn [a_type, a_args, a_kwds] h = s_2.1)))

theorem c_Objects_picklebufobject_c_picklebuf_new_L70_thm : c_Objects_picklebufobject_c_picklebuf_new_L70_spec := by unfold c_Objects_picklebufobject_c_picklebuf_new_L70_spec c_Objects_picklebufobject_c_picklebuf_new_L70_fn; c_wp_loop

/-- Mirror of `Parser/string_parser.c:122-132` (`decode_utf8`). -/
def c_Parser_string_parser_c_decode_utf8_L122_fn (fuel : Nat) : CFunc :=
  { name := "decode_utf8"
    pyFile := "Parser/string_parser.c"
    lineStart := 122
    lineEnd := 132
    params := ["sPtr", "end"]
    body := (.seq (.assignLocal "t" (.unop .deref (.var "sPtr"))) (.seq (.whileLoop fuel (.binop .and (.binop .lt (.var "s") (.var "end")) (.binop .band (.unop .deref (.var "s")) (.int 128))) (.assignLocal "s" (.binop .add (.var "s") (.int 1)))) (.seq (.exprStmt (.var "s")) (.ret (.call "PyUnicode_DecodeUTF8" [(.var "t"), (.binop .sub (.var "s") (.var "t")), (.int 0)]))))) }

def c_Parser_string_parser_c_decode_utf8_L122_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_sPtr : CVal) (a_end : CVal),
    (let s_1 := defaultCEnv "PyUnicode_DecodeUTF8" [(evalUnOp .deref a_sPtr), (evalBinOp .sub CVal.null (evalUnOp .deref a_sPtr)), (CVal.int 0)] h; (((evalBinOp .and (evalBinOp .lt CVal.null a_end) (evalBinOp .band (evalUnOp .deref CVal.null) (CVal.int 128)))).truthy = false → (callCFuncRet (c_Parser_string_parser_c_decode_utf8_L122_fn (fuel + 2)) [a_sPtr, a_end] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_DecodeUTF8" [(evalUnOp .deref a_sPtr), (evalBinOp .sub (evalBinOp .add CVal.null (CVal.int 1)) (evalUnOp .deref a_sPtr)), (CVal.int 0)] h; (((evalBinOp .and (evalBinOp .lt CVal.null a_end) (evalBinOp .band (evalUnOp .deref CVal.null) (CVal.int 128)))).truthy = true → ((evalBinOp .and (evalBinOp .lt (evalBinOp .add CVal.null (CVal.int 1)) a_end) (evalBinOp .band (evalUnOp .deref (evalBinOp .add CVal.null (CVal.int 1))) (CVal.int 128)))).truthy = false → (callCFuncRet (c_Parser_string_parser_c_decode_utf8_L122_fn (fuel + 2)) [a_sPtr, a_end] h = s_1.1)))

theorem c_Parser_string_parser_c_decode_utf8_L122_thm : c_Parser_string_parser_c_decode_utf8_L122_spec := by unfold c_Parser_string_parser_c_decode_utf8_L122_spec c_Parser_string_parser_c_decode_utf8_L122_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-qsbr-c-Py-qsbr-register-L221"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_register"]
    statement := "_Py_qsbr_register satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/qsbr.c:221-233"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_register_L221_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_register_L221_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-Fini-L73"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_Fini"]
    statement := "RingBuf_Fini satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_queuemodule.c:73-88"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_Fini_L73_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_Fini_L73_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-Get-L136"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_Get"]
    statement := "RingBuf_Get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_queuemodule.c:136-155"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_Get_L136_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_Get_L136_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-Put-L159"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_Put"]
    statement := "RingBuf_Put satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_queuemodule.c:159-174"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_Put_L159_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_Put_L159_thm },
  { id := "c-wp-Modules-atexitmodule-c-PyUnstable-AtExit-L27"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["PyUnstable_AtExit"]
    statement := "PyUnstable_AtExit satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/atexitmodule.c:27-55"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_spec
    thm := some ``c_Modules_atexitmodule_c_PyUnstable_AtExit_L27_thm },
  { id := "c-wp-Modules-atexitmodule-c-PyAtExit-Fini-L81"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["_PyAtExit_Fini"]
    statement := "_PyAtExit_Fini satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/atexitmodule.c:81-100"
    status := .proven
    prop := ``c_Modules_atexitmodule_c__PyAtExit_Fini_L81_spec
    thm := some ``c_Modules_atexitmodule_c__PyAtExit_Fini_L81_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-unregister-locked-L261"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_unregister_locked"]
    statement := "atexit_unregister_locked satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/atexitmodule.c:261-297"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_unregister_locked_L261_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_unregister_locked_L261_thm },
  { id := "c-wp-Modules-md5module-c-newMD5object-L73"
    pyFile := "Modules/md5module.c"
    pyFns := ["newMD5object"]
    statement := "newMD5object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/md5module.c:73-84"
    status := .proven
    prop := ``c_Modules_md5module_c_newMD5object_L73_spec
    thm := some ``c_Modules_md5module_c_newMD5object_L73_thm },
  { id := "c-wp-Modules-md5module-c-MD5Type-copy-impl-L113"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5Type_copy_impl"]
    statement := "MD5Type_copy_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/md5module.c:113-131"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5Type_copy_impl_L113_spec
    thm := some ``c_Modules_md5module_c_MD5Type_copy_impl_L113_thm },
  { id := "c-wp-Modules-md5module-c-update-L168"
    pyFile := "Modules/md5module.c"
    pyFns := ["update"]
    statement := "update satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/md5module.c:168-185"
    status := .proven
    prop := ``c_Modules_md5module_c_update_L168_spec
    thm := some ``c_Modules_md5module_c_update_L168_thm },
  { id := "c-wp-Modules-md5module-c-MD5Type-update-impl-L197"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5Type_update_impl"]
    statement := "MD5Type_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/md5module.c:197-208"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5Type_update_impl_L197_spec
    thm := some ``c_Modules_md5module_c_MD5Type_update_impl_L197_thm },
  { id := "c-wp-Modules-sha1module-c-newSHA1object-L71"
    pyFile := "Modules/sha1module.c"
    pyFns := ["newSHA1object"]
    statement := "newSHA1object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha1module.c:71-82"
    status := .proven
    prop := ``c_Modules_sha1module_c_newSHA1object_L71_spec
    thm := some ``c_Modules_sha1module_c_newSHA1object_L71_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1Type-copy-impl-L112"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1Type_copy_impl"]
    statement := "SHA1Type_copy_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha1module.c:112-130"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1Type_copy_impl_L112_spec
    thm := some ``c_Modules_sha1module_c_SHA1Type_copy_impl_L112_thm },
  { id := "c-wp-Modules-sha1module-c-update-L167"
    pyFile := "Modules/sha1module.c"
    pyFns := ["update"]
    statement := "update satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/sha1module.c:167-183"
    status := .proven
    prop := ``c_Modules_sha1module_c_update_L167_spec
    thm := some ``c_Modules_sha1module_c_update_L167_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1Type-update-impl-L195"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1Type_update_impl"]
    statement := "SHA1Type_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha1module.c:195-206"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1Type_update_impl_L195_spec
    thm := some ``c_Modules_sha1module_c_SHA1Type_update_impl_L195_thm },
  { id := "c-wp-Objects-bytearrayobject-c-common-reduce-L2750"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["_common_reduce"]
    statement := "_common_reduce satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/bytearrayobject.c:2750-2773"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c__common_reduce_L2750_spec
    thm := some ``c_Objects_bytearrayobject_c__common_reduce_L2750_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-mod-lock-held-L2914"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_mod_lock_held"]
    statement := "bytearray_mod_lock_held satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/bytearrayobject.c:2914-2928"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_mod_lock_held_L2914_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearrayiter-reduce-L3095"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearrayiter_reduce"]
    statement := "bytearrayiter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/bytearrayobject.c:3095-3108"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearrayiter_reduce_L3095_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-vectorcall-L410"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_vectorcall"]
    statement := "reversed_vectorcall satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/enumobject.c:410-423"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_vectorcall_L410_spec
    thm := some ``c_Objects_enumobject_c_reversed_vectorcall_L410_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-len-L467"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_len"]
    statement := "reversed_len satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/enumobject.c:467-481"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_len_L467_spec
    thm := some ``c_Objects_enumobject_c_reversed_len_L467_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-setstate-L499"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_setstate"]
    statement := "reversed_setstate satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/enumobject.c:499-520"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_setstate_L499_spec
    thm := some ``c_Objects_enumobject_c_reversed_setstate_L499_thm },
  { id := "c-wp-Objects-interpolationobject-c-conversion-converter-L9"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["_conversion_converter"]
    statement := "_conversion_converter satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/interpolationobject.c:9-32"
    status := .proven
    prop := ``c_Objects_interpolationobject_c__conversion_converter_L9_spec
    thm := some ``c_Objects_interpolationobject_c__conversion_converter_L9_thm },
  { id := "c-wp-Objects-interpolationobject-c-interpolation-new-impl-L63"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["interpolation_new_impl"]
    statement := "interpolation_new_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/interpolationobject.c:63-79"
    status := .proven
    prop := ``c_Objects_interpolationobject_c_interpolation_new_impl_L63_spec
    thm := some ``c_Objects_interpolationobject_c_interpolation_new_impl_L63_thm },
  { id := "c-wp-Objects-interpolationobject-c-interpolation-repr-L112"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["interpolation_repr"]
    statement := "interpolation_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/interpolationobject.c:112-118"
    status := .proven
    prop := ``c_Objects_interpolationobject_c_interpolation_repr_L112_spec
    thm := some ``c_Objects_interpolationobject_c_interpolation_repr_L112_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-write-fully-L370"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_write_fully"]
    statement := "perf_map_jit_write_fully satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/perf_jit_trampoline.c:370-383"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-write-header-L395"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_write_header"]
    statement := "perf_map_jit_write_header satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/perf_jit_trampoline.c:395-409"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_header_L395_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-fini-L794"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_fini"]
    statement := "perf_map_jit_fini satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/perf_jit_trampoline.c:794-825"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_fini_L794_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-BZ2Decompressor-impl-L639"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_BZ2Decompressor_impl"]
    statement := "_bz2_BZ2Decompressor_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_bz2module.c:639-668"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_spec
    thm := some ``c_Modules__bz2module_c__bz2_BZ2Decompressor_impl_L639_thm },
  { id := "c-wp-Modules-functoolsmodule-c-keyobject-call-L986"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["keyobject_call"]
    statement := "keyobject_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_functoolsmodule.c:986-1004"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_keyobject_call_L986_spec
    thm := some ``c_Modules__functoolsmodule_c_keyobject_call_L986_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-reduce-L799"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_reduce"]
    statement := "zoneinfo_reduce satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_zoneinfo.c:799-826"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_reduce_L799_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_reduce_L799_thm },
  { id := "c-wp-Modules-gcmodule-c-append-referrents-L274"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["append_referrents"]
    statement := "append_referrents satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/gcmodule.c:274-291"
    status := .proven
    prop := ``c_Modules_gcmodule_c_append_referrents_L274_spec
    thm := some ``c_Modules_gcmodule_c_append_referrents_L274_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-referents-impl-L302"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_referents_impl"]
    statement := "gc_get_referents_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/gcmodule.c:302-325"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_referents_impl_L302_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_referents_impl_L302_thm },
  { id := "c-wp-Objects-picklebufobject-c-PyPickleBuffer-FromObject-L17"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["PyPickleBuffer_FromObject"]
    statement := "PyPickleBuffer_FromObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/picklebufobject.c:17-33"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_spec
    thm := some ``c_Objects_picklebufobject_c_PyPickleBuffer_FromObject_L17_thm },
  { id := "c-wp-Objects-picklebufobject-c-picklebuf-new-L70"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["picklebuf_new"]
    statement := "picklebuf_new satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/picklebufobject.c:70-92"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_picklebuf_new_L70_spec
    thm := some ``c_Objects_picklebufobject_c_picklebuf_new_L70_thm },
  { id := "c-wp-Parser-string-parser-c-decode-utf8-L122"
    pyFile := "Parser/string_parser.c"
    pyFns := ["decode_utf8"]
    statement := "decode_utf8 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/string_parser.c:122-132"
    status := .proven
    prop := ``c_Parser_string_parser_c_decode_utf8_L122_spec
    thm := some ``c_Parser_string_parser_c_decode_utf8_L122_thm }
]

end PyLean.CWP.CWave28c
