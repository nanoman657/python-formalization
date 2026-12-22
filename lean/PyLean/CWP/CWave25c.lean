import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_asynciomodule.c:255-285` (`_is_coroutine`). -/
def c_Modules__asynciomodule_c__is_coroutine_L255_fn : CFunc :=
  { name := "_is_coroutine"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 255
    lineEnd := 285
    params := ["state", "coro"]
    body := (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "state") "asyncio_iscoroutine_func"), (.var "coro")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "is_res_true" "PyObject_IsTrue" [(.var "res")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.seq (.ifElse (.binop .le (.var "is_res_true") (.int 0)) (.ret (.var "is_res_true")) .nop) (.seq (.ifElse (.binop .lt (.call "__cwp_PySet_GET_SIZE" [(.field (.var "state") "iscoroutine_typecache")]) (.int 100)) (.ifElse (.call "PySet_Add" [(.field (.var "state") "iscoroutine_typecache"), (.call "__cwp_Py_TYPE" [(.var "coro")])]) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 1)))))))) }

def c_Modules__asynciomodule_c__is_coroutine_L255_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_coro : Nat),
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_iscoroutine_func"), (CVal.ptr o_coro)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__is_coroutine_L255_fn [(CVal.ptr o_state), (CVal.ptr o_coro)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_iscoroutine_func"), (CVal.ptr o_coro)] h; let s_2 := defaultCEnv "PyObject_IsTrue" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__is_coroutine_L255_fn [(CVal.ptr o_state), (CVal.ptr o_coro)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_iscoroutine_func"), (CVal.ptr o_coro)] h; let s_2 := defaultCEnv "PyObject_IsTrue" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_PySet_GET_SIZE" [(s_3.2.fields o_state "iscoroutine_typecache")] s_3.2; let s_5 := defaultCEnv "PySet_Add" [(s_4.2.fields o_state "iscoroutine_typecache"), (s_4.2.fields o_coro "__type__")] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 100))).truthy = true → (s_5.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__is_coroutine_L255_fn [(CVal.ptr o_state), (CVal.ptr o_coro)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_iscoroutine_func"), (CVal.ptr o_coro)] h; let s_2 := defaultCEnv "PyObject_IsTrue" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_PySet_GET_SIZE" [(s_3.2.fields o_state "iscoroutine_typecache")] s_3.2; let s_5 := defaultCEnv "PySet_Add" [(s_4.2.fields o_state "iscoroutine_typecache"), (s_4.2.fields o_coro "__type__")] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 100))).truthy = true → (s_5.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__is_coroutine_L255_fn [(CVal.ptr o_state), (CVal.ptr o_coro)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_iscoroutine_func"), (CVal.ptr o_coro)] h; let s_2 := defaultCEnv "PyObject_IsTrue" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_PySet_GET_SIZE" [(s_3.2.fields o_state "iscoroutine_typecache")] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 100))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__is_coroutine_L255_fn [(CVal.ptr o_state), (CVal.ptr o_coro)] h = (CVal.int 1))))

theorem c_Modules__asynciomodule_c__is_coroutine_L255_thm : c_Modules__asynciomodule_c__is_coroutine_L255_spec := by unfold c_Modules__asynciomodule_c__is_coroutine_L255_spec c_Modules__asynciomodule_c__is_coroutine_L255_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:319-340` (`get_future_loop`). -/
def c_Modules__asynciomodule_c_get_future_loop_L319_fn : CFunc :=
  { name := "get_future_loop"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 319
    lineEnd := 340
    params := ["state", "fut"]
    body := (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")]) (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")])) (.seq (.assignLocal "loop" (.field (.var "fut") "fut_loop")) (.ret (.call "__cwp_Py_NewRef" [(.var "loop")]))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "fut"), (.unop .addr (.opaque "_Py_ID:get_loop" [])), (.unop .addr (.var "getloop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "getloop") (.int 0)) (.seq (.callAssign "res" "PyObject_CallNoArgs" [(.var "getloop")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "getloop")])) (.ret (.var "res")))) .nop) (.ret (.call "PyObject_GetAttr" [(.var "fut"), (.unop .addr (.opaque "_Py_ID:_loop" []))]))))) }

def c_Modules__asynciomodule_c_get_future_loop_L319_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_fut : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (h.fields o_state "FutureType")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (s_1.2.fields o_state "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.fields o_fut "fut_loop")] s_2.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_get_future_loop_L319_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (h.fields o_state "FutureType")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (s_1.2.fields o_state "TaskType")] s_1.2; let s_3 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_fut), (evalUnOp .addr (CVal.opaque "_Py_ID:get_loop" [])), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_get_future_loop_L319_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (h.fields o_state "FutureType")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (s_1.2.fields o_state "TaskType")] s_1.2; let s_3 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_fut), (evalUnOp .addr (CVal.opaque "_Py_ID:get_loop" [])), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyObject_CallNoArgs" [CVal.null] s_3.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_get_future_loop_L319_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = s_4.1)))

theorem c_Modules__asynciomodule_c_get_future_loop_L319_thm : c_Modules__asynciomodule_c_get_future_loop_L319_spec := by unfold c_Modules__asynciomodule_c_get_future_loop_L319_spec c_Modules__asynciomodule_c_get_future_loop_L319_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:343-363` (`get_event_loop`). -/
def c_Modules__asynciomodule_c_get_event_loop_L343_fn : CFunc :=
  { name := "get_event_loop"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 343
    lineEnd := 363
    params := ["state"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.callAssign "loop" "__cwp_Py_XNewRef" [(.field (.var "ts") "asyncio_running_loop")]) (.seq (.ifElse (.binop .ne (.var "loop") (.int 0)) (.ret (.var "loop")) .nop) (.seq (.callAssign "policy" "PyObject_CallNoArgs" [(.field (.var "state") "asyncio_get_event_loop_policy")]) (.seq (.ifElse (.binop .eq (.var "policy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "loop" "PyObject_CallMethodNoArgs" [(.var "policy"), (.unop .addr (.opaque "_Py_ID:get_event_loop" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "policy")])) (.ret (.var "loop"))))))))) }

def c_Modules__asynciomodule_c_get_event_loop_L343_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__cwp_Py_XNewRef" [(fieldVal s_1.2 s_1.1 "asyncio_running_loop")] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_get_event_loop_L343_fn [(CVal.ptr o_state)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__cwp_Py_XNewRef" [(fieldVal s_1.2 s_1.1 "asyncio_running_loop")] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [(s_2.2.fields o_state "asyncio_get_event_loop_policy")] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_get_event_loop_L343_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__cwp_Py_XNewRef" [(fieldVal s_1.2 s_1.1 "asyncio_running_loop")] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [(s_2.2.fields o_state "asyncio_get_event_loop_policy")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodNoArgs" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:get_event_loop" []))] s_3.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_get_event_loop_L343_fn [(CVal.ptr o_state)] h = s_4.1)))

theorem c_Modules__asynciomodule_c_get_event_loop_L343_thm : c_Modules__asynciomodule_c_get_event_loop_L343_spec := by unfold c_Modules__asynciomodule_c_get_event_loop_L343_spec c_Modules__asynciomodule_c_get_event_loop_L343_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:87-114` (`append_repr`). -/
def c_Python_ast_unparse_c_append_repr_L87_fn : CFunc :=
  { name := "append_repr"
    pyFile := "Python/ast_unparse.c"
    lineStart := 87
    lineEnd := 114
    params := ["writer", "obj"]
    body := (.seq (.callAssign "repr" "PyObject_Repr" [(.var "obj")]) (.seq (.ifElse (.unop .not (.var "repr")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .or (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyFloat_Type"))]) (.call "__builtin_isinf_sign" [(.call "PyFloat_AS_DOUBLE" [(.var "obj")])])) (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyComplex_Type"))])) (.seq (.callAssign "new_repr" "PyUnicode_Replace" [(.var "repr"), (.unop .addr (.opaque "_Py_ID:inf" [])), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_str_replace_inf" [])), (.unop .neg (.int 1))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "repr")])) (.seq (.ifElse (.unop .not (.var "new_repr")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "repr" (.var "new_repr"))))) .nop) (.seq (.callAssign "ret" "PyUnicodeWriter_WriteStr" [(.var "writer"), (.var "repr")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "repr")])) (.ret (.var "ret"))))))) }

def c_Python_ast_unparse_c_append_repr_L87_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_obj : Nat),
    (let s_1 := defaultCEnv "PyObject_Repr" [(CVal.ptr o_obj)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_repr_L87_fn [a_writer, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyFloat_AS_DOUBLE" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "__builtin_isinf_sign" [s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyUnicode_Replace" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:inf" [])), (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_str_replace_inf" [])), (evalUnOp .neg (CVal.int 1))] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .and s_2.1 s_4.1) s_5.1)).truthy = true → ((evalUnOp .not s_6.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_repr_L87_fn [a_writer, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyFloat_AS_DOUBLE" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "__builtin_isinf_sign" [s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyUnicode_Replace" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:inf" [])), (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_str_replace_inf" [])), (evalUnOp .neg (CVal.int 1))] s_5.2; let s_7 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_6.2; let s_8 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, s_6.1] s_7.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .and s_2.1 s_4.1) s_5.1)).truthy = true → ((evalUnOp .not s_6.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_repr_L87_fn [a_writer, (CVal.ptr o_obj)] h = s_8.1))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyFloat_AS_DOUBLE" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "__builtin_isinf_sign" [s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, s_1.1] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .and s_2.1 s_4.1) s_5.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_repr_L87_fn [a_writer, (CVal.ptr o_obj)] h = s_6.1)))

theorem c_Python_ast_unparse_c_append_repr_L87_thm : c_Python_ast_unparse_c_append_repr_L87_spec := by unfold c_Python_ast_unparse_c_append_repr_L87_spec c_Python_ast_unparse_c_append_repr_L87_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:221-231` (`append_ast_arg`). -/
def c_Python_ast_unparse_c_append_ast_arg_L221_fn : CFunc :=
  { name := "append_ast_arg"
    pyFile := "Python/ast_unparse.c"
    lineStart := 221
    lineEnd := 231
    params := ["writer", "arg"]
    body := (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.field (.var "arg") "arg")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.var "arg") "annotation") (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ": ")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.var "arg") "annotation"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ret (.int 0)))) }

def c_Python_ast_unparse_c_append_ast_arg_L221_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_arg : Nat),
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_arg "arg")] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_arg_L221_fn [a_writer, (CVal.ptr o_arg)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_arg "arg")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str ": ")] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_arg "annotation")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_arg_L221_fn [a_writer, (CVal.ptr o_arg)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_arg "arg")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str ": ")] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (s_2.2.fields o_arg "annotation"), (CVal.int 1)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_arg "annotation")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_arg_L221_fn [a_writer, (CVal.ptr o_arg)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_arg "arg")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str ": ")] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (s_2.2.fields o_arg "annotation"), (CVal.int 1)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_arg "annotation")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_arg_L221_fn [a_writer, (CVal.ptr o_arg)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_arg "arg")] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_arg "annotation")).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_arg_L221_fn [a_writer, (CVal.ptr o_arg)] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_arg_L221_thm : c_Python_ast_unparse_c_append_ast_arg_L221_spec := by unfold c_Python_ast_unparse_c_append_ast_arg_L221_spec c_Python_ast_unparse_c_append_ast_arg_L221_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:424-434` (`append_ast_comprehensions`). -/
def c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_comprehensions"
    pyFile := "Python/ast_unparse.c"
    lineStart := 424
    lineEnd := 434
    params := ["writer", "comprehensions"]
    body := (.seq (.assignLocal "gen_count" (.ite (.binop .eq (.var "comprehensions") (.int 0)) (.int 0) (.field (.var "comprehensions") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "gen_count")) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_comprehension" [(.var "writer"), (.index (.field (.var "comprehensions") "typed_elements") (.var "i"))])) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_ast_unparse_c_append_ast_comprehensions_L424_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_comprehensions : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn (fuel + 2)) [a_writer, (CVal.ptr o_comprehensions)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "append_ast_comprehension" [a_writer, (indexVal (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2.fields o_comprehensions "typed_elements") (CVal.int 0))] (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn (fuel + 2)) [a_writer, (CVal.ptr o_comprehensions)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_comprehension" [a_writer, (indexVal (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2.fields o_comprehensions "typed_elements") (CVal.int 0))] (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_comprehensions) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_comprehensions "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn (fuel + 2)) [a_writer, (CVal.ptr o_comprehensions)] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_comprehensions_L424_thm : c_Python_ast_unparse_c_append_ast_comprehensions_L424_spec := by unfold c_Python_ast_unparse_c_append_ast_comprehensions_L424_spec c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:437-443` (`append_ast_genexp`). -/
def c_Python_ast_unparse_c_append_ast_genexp_L437_fn : CFunc :=
  { name := "append_ast_genexp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 437
    lineEnd := 443
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 40)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "GeneratorExp") "elt"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_comprehensions" [(.var "writer"), (.field (.field (.field (.var "e") "v") "GeneratorExp") "generators")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 41)]))))) }

def c_Python_ast_unparse_c_append_ast_genexp_L437_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 40)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_genexp_L437_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 40)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "GeneratorExp") "elt"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_genexp_L437_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 40)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "GeneratorExp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "GeneratorExp") "generators")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_genexp_L437_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 40)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "GeneratorExp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "GeneratorExp") "generators")] s_2.2; let s_4 := defaultCEnv "append_char" [a_writer, (CVal.int 41)] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_genexp_L437_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_ast_genexp_L437_thm : c_Python_ast_unparse_c_append_ast_genexp_L437_spec := by unfold c_Python_ast_unparse_c_append_ast_genexp_L437_spec c_Python_ast_unparse_c_append_ast_genexp_L437_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:446-452` (`append_ast_listcomp`). -/
def c_Python_ast_unparse_c_append_ast_listcomp_L446_fn : CFunc :=
  { name := "append_ast_listcomp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 446
    lineEnd := 452
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 91)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "ListComp") "elt"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_comprehensions" [(.var "writer"), (.field (.field (.field (.var "e") "v") "ListComp") "generators")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 93)]))))) }

def c_Python_ast_unparse_c_append_ast_listcomp_L446_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_listcomp_L446_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "ListComp") "elt"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_listcomp_L446_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "ListComp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "ListComp") "generators")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_listcomp_L446_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "ListComp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "ListComp") "generators")] s_2.2; let s_4 := defaultCEnv "append_char" [a_writer, (CVal.int 93)] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_listcomp_L446_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_ast_listcomp_L446_thm : c_Python_ast_unparse_c_append_ast_listcomp_L446_spec := by unfold c_Python_ast_unparse_c_append_ast_listcomp_L446_spec c_Python_ast_unparse_c_append_ast_listcomp_L446_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:455-461` (`append_ast_setcomp`). -/
def c_Python_ast_unparse_c_append_ast_setcomp_L455_fn : CFunc :=
  { name := "append_ast_setcomp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 455
    lineEnd := 461
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 123)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "SetComp") "elt"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_comprehensions" [(.var "writer"), (.field (.field (.field (.var "e") "v") "SetComp") "generators")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 125)]))))) }

def c_Python_ast_unparse_c_append_ast_setcomp_L455_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_setcomp_L455_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "SetComp") "elt"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_setcomp_L455_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "SetComp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "SetComp") "generators")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_setcomp_L455_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "SetComp") "elt"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_ast_comprehensions" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "SetComp") "generators")] s_2.2; let s_4 := defaultCEnv "append_char" [a_writer, (CVal.int 125)] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_setcomp_L455_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_ast_setcomp_L455_thm : c_Python_ast_unparse_c_append_ast_setcomp_L455_spec := by unfold c_Python_ast_unparse_c_append_ast_setcomp_L455_spec c_Python_ast_unparse_c_append_ast_setcomp_L455_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:545-560` (`append_ast_keyword`). -/
def c_Python_ast_unparse_c_append_ast_keyword_L545_fn : CFunc :=
  { name := "append_ast_keyword"
    pyFile := "Python/ast_unparse.c"
    lineStart := 545
    lineEnd := 560
    params := ["writer", "kw"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "kw") "arg") (.int 0)) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "**")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.field (.var "kw") "arg")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 61)])) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.var "kw") "value"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_ast_unparse_c_append_ast_keyword_L545_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_kw : Nat),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "**")] h; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "**")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (s_1.2.fields o_kw "value"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "**")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (s_1.2.fields o_kw "value"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_kw "arg")] h; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_kw "arg")] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 61)] s_1.2; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_kw "arg")] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 61)] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (s_2.2.fields o_kw "value"), (CVal.int 1)] s_2.2; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (h.fields o_kw "arg")] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 61)] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (s_2.2.fields o_kw "value"), (CVal.int 1)] s_2.2; (((evalBinOp .eq (h.fields o_kw "arg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_keyword_L545_fn [a_writer, (CVal.ptr o_kw)] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_keyword_L545_thm : c_Python_ast_unparse_c_append_ast_keyword_L545_spec := by unfold c_Python_ast_unparse_c_append_ast_keyword_L545_spec c_Python_ast_unparse_c_append_ast_keyword_L545_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:598-611` (`escape_braces`). -/
def c_Python_ast_unparse_c_escape_braces_L598_fn : CFunc :=
  { name := "escape_braces"
    pyFile := "Python/ast_unparse.c"
    lineStart := 598
    lineEnd := 611
    params := ["orig"]
    body := (.seq (.callAssign "temp" "PyUnicode_Replace" [(.var "orig"), (.ite (.binop .lt (.int 123) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 123))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 123) (.int 128))))), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_open_br" [])), (.unop .neg (.int 1))]) (.seq (.ifElse (.unop .not (.var "temp")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyUnicode_Replace" [(.var "temp"), (.ite (.binop .lt (.int 125) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 125))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 125) (.int 128))))), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_close_br" [])), (.unop .neg (.int 1))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])) (.ret (.var "result")))))) }

def c_Python_ast_unparse_c_escape_braces_L598_spec : Prop :=
  ∀ (h : CHeap) (a_orig : CVal),
    (let s_1 := defaultCEnv "PyUnicode_Replace" [a_orig, (if ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128)))), h)).1, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_open_br" [])), (evalUnOp .neg (CVal.int 1))] (if ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128)))), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_escape_braces_L598_fn [a_orig] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Replace" [a_orig, (if ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128)))), h)).1, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_open_br" [])), (evalUnOp .neg (CVal.int 1))] (if ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128)))), h)).2; let s_2 := defaultCEnv "PyUnicode_Replace" [s_1.1, (if ((evalBinOp .lt (CVal.int 125) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal s_1.2 (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 125))), s_1.2) else ((evalUnOp .addr (indexVal s_1.2 (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 125) (CVal.int 128)))), s_1.2)).1, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_close_br" [])), (evalUnOp .neg (CVal.int 1))] (if ((evalBinOp .lt (CVal.int 125) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal s_1.2 (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 125))), s_1.2) else ((evalUnOp .addr (indexVal s_1.2 (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 125) (CVal.int 128)))), s_1.2)).2; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_escape_braces_L598_fn [a_orig] h = s_2.1)))

theorem c_Python_ast_unparse_c_escape_braces_L598_thm : c_Python_ast_unparse_c_escape_braces_L598_spec := by unfold c_Python_ast_unparse_c_escape_braces_L598_spec c_Python_ast_unparse_c_escape_braces_L598_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:899-908` (`append_ast_yield`). -/
def c_Python_ast_unparse_c_append_ast_yield_L899_fn : CFunc :=
  { name := "append_ast_yield"
    pyFile := "Python/ast_unparse.c"
    lineStart := 899
    lineEnd := 908
    params := ["writer", "e"]
    body := (.seq (.ifElse (.unop .not (.field (.field (.field (.var "e") "v") "Yield") "value")) (.ret (.call "append_charp" [(.var "writer"), (.str "(yield)")])) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(yield ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Yield") "value"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 41)]))))) }

def c_Python_ast_unparse_c_append_ast_yield_L899_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield)")] h; (((evalUnOp .not (fieldVal h (fieldVal h (h.fields o_e "v") "Yield") "value"))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_L899_fn [a_writer, (CVal.ptr o_e)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield ")] h; (((evalUnOp .not (fieldVal h (fieldVal h (h.fields o_e "v") "Yield") "value"))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_L899_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield ")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Yield") "value"), (CVal.int 1)] s_1.2; (((evalUnOp .not (fieldVal h (fieldVal h (h.fields o_e "v") "Yield") "value"))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_L899_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield ")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Yield") "value"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_char" [a_writer, (CVal.int 41)] s_2.2; (((evalUnOp .not (fieldVal h (fieldVal h (h.fields o_e "v") "Yield") "value"))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_L899_fn [a_writer, (CVal.ptr o_e)] h = s_3.1)))

theorem c_Python_ast_unparse_c_append_ast_yield_L899_thm : c_Python_ast_unparse_c_append_ast_yield_L899_spec := by unfold c_Python_ast_unparse_c_append_ast_yield_L899_spec c_Python_ast_unparse_c_append_ast_yield_L899_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:911-916` (`append_ast_yield_from`). -/
def c_Python_ast_unparse_c_append_ast_yield_from_L911_fn : CFunc :=
  { name := "append_ast_yield_from"
    pyFile := "Python/ast_unparse.c"
    lineStart := 911
    lineEnd := 916
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(yield from ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "YieldFrom") "value"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 41)])))) }

def c_Python_ast_unparse_c_append_ast_yield_from_L911_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield from ")] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_from_L911_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield from ")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "YieldFrom") "value"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_from_L911_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(yield from ")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "YieldFrom") "value"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "append_char" [a_writer, (CVal.int 41)] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_yield_from_L911_fn [a_writer, (CVal.ptr o_e)] h = s_3.1)))

theorem c_Python_ast_unparse_c_append_ast_yield_from_L911_thm : c_Python_ast_unparse_c_append_ast_yield_from_L911_spec := by unfold c_Python_ast_unparse_c_append_ast_yield_from_L911_spec c_Python_ast_unparse_c_append_ast_yield_from_L911_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:919-926` (`append_ast_await`). -/
def c_Python_ast_unparse_c_append_ast_await_L919_fn : CFunc :=
  { name := "append_ast_await"
    pyFile := "Python/ast_unparse.c"
    lineStart := 919
    lineEnd := 926
    params := ["writer", "e", "level"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 14)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "await ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Await") "value"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 14)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_ast_unparse_c_append_ast_await_L919_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_await_L919_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "await ")] s_1.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_await_L919_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "await ")] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Await") "value"), (CVal.int 15)] s_2.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_await_L919_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "await ")] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Await") "value"), (CVal.int 15)] s_2.2; let s_4 := defaultCEnv "append_charp" [a_writer, (CVal.str ")")] s_3.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_4.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_await_L919_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "await ")] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Await") "value"), (CVal.int 15)] s_2.2; let s_4 := defaultCEnv "append_charp" [a_writer, (CVal.str ")")] s_3.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 14)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_4.1))).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_await_L919_fn [a_writer, (CVal.ptr o_e), a_level] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_await_L919_thm : c_Python_ast_unparse_c_append_ast_await_L919_spec := by unfold c_Python_ast_unparse_c_append_ast_await_L919_spec c_Python_ast_unparse_c_append_ast_await_L919_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:19-31` (`Py_SetRecursionLimit`). -/
def c_Python_ceval_c_Py_SetRecursionLimit_L19_fn (fuel : Nat) : CFunc :=
  { name := "Py_SetRecursionLimit"
    pyFile := "Python/ceval.c"
    lineStart := 19
    lineEnd := 31
    params := ["new_limit"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignField (.field (.var "interp") "ceval") "recursion_limit" (.var "new_limit")) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "p" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "p") (.seq (.seq (.assignLocal "depth" (.binop .sub (.field (.var "p") "py_recursion_limit") (.field (.var "p") "py_recursion_remaining"))) (.seq (.assignField (.var "p") "py_recursion_limit" (.var "new_limit")) (.assignField (.var "p") "py_recursion_remaining" (.binop .sub (.var "new_limit") (.var "depth"))))) (.assignLocal "p" (.field (.var "p") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])))))))) }

def c_Python_ceval_c_Py_SetRecursionLimit_L19_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_new_limit : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ceval") "recursion_limit" a_new_limit) (fieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ceval") "recursion_limit" a_new_limit) (fieldVal (setFieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ceval") "recursion_limit" a_new_limit) s_1.1 "runtime") "interpreters") "mutex")), (CVal.int 0)] (setFieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ceval") "recursion_limit" a_new_limit); let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_3.2 s_1.1 "runtime") "interpreters") "mutex"))] s_3.2; let s_5 := defaultCEnv "_PyEval_StartTheWorld" [s_1.1] s_4.2; (((fieldVal s_3.2 (fieldVal s_3.2 s_1.1 "threads") "head")).truthy = false → ((callCFuncHeap (c_Python_ceval_c_Py_SetRecursionLimit_L19_fn (fuel + 2)) [a_new_limit] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_ceval_c_Py_SetRecursionLimit_L19_fn (fuel + 2)) [a_new_limit] h).exc = (s_5.2).exc)))

theorem c_Python_ceval_c_Py_SetRecursionLimit_L19_thm : c_Python_ceval_c_Py_SetRecursionLimit_L19_spec := by unfold c_Python_ceval_c_Py_SetRecursionLimit_L19_spec c_Python_ceval_c_Py_SetRecursionLimit_L19_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:146-204` (`hardware_stack_limits`). -/
def c_Python_ceval_c_hardware_stack_limits_L146_fn : CFunc :=
  { name := "hardware_stack_limits"
    pyFile := "Python/ceval.c"
    lineStart := 146
    lineEnd := 204
    params := ["base", "top", "sp"]
    body := (.seq (.callAssign "err" "pthread_getattr_np" [(.call "pthread_self" []), (.unop .addr (.var "attr"))]) (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.callAssign "err" "pthread_attr_getguardsize" [(.unop .addr (.var "attr")), (.unop .addr (.var "guard_size"))]) (.seq (.assignLocal "err" (.binop .bor (.var "err") (.call "pthread_attr_getstack" [(.unop .addr (.var "attr")), (.unop .addr (.var "stack_addr")), (.unop .addr (.var "stack_size"))]))) (.assignLocal "err" (.binop .bor (.var "err") (.call "pthread_attr_destroy" [(.unop .addr (.var "attr"))]))))) .nop) (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.exprStmt (.binop .add (.var "stack_addr") (.var "guard_size"))) (.seq (.exprStmt (.binop .add (.var "stack_addr") (.var "stack_size"))) (.ret .void))) .nop) (.seq (.assignLocal "top_addr" (.binop .band (.binop .add (.binop .add (.var "sp") (.binop .mul (.int 8) (.opaque "sizeof_void__" []))) (.binop .sub (.binop .mul (.int 4) (.int 1024)) (.int 1))) (.unop .bnot (.binop .sub (.binop .mul (.int 4) (.int 1024)) (.int 1))))) (.seq (.exprStmt (.var "top_addr")) (.exprStmt (.binop .sub (.var "top_addr") (.int 4000000)))))))) }

def c_Python_ceval_c_hardware_stack_limits_L146_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal) (a_top : CVal) (a_sp : CVal),
    (let s_1 := defaultCEnv "pthread_self" [] h; let s_2 := defaultCEnv "pthread_getattr_np" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "pthread_attr_getguardsize" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "pthread_attr_getstack" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "pthread_attr_destroy" [(evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalBinOp .bor (evalBinOp .bor s_3.1 s_4.1) s_5.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_hardware_stack_limits_L146_fn [a_base, a_top, a_sp] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "pthread_self" [] h; let s_2 := defaultCEnv "pthread_getattr_np" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "pthread_attr_getguardsize" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "pthread_attr_getstack" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "pthread_attr_destroy" [(evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalBinOp .bor (evalBinOp .bor s_3.1 s_4.1) s_5.1) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_hardware_stack_limits_L146_fn [a_base, a_top, a_sp] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_ceval_c_hardware_stack_limits_L146_fn [a_base, a_top, a_sp] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "pthread_self" [] h; let s_2 := defaultCEnv "pthread_getattr_np" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_hardware_stack_limits_L146_fn [a_base, a_top, a_sp] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_ceval_c_hardware_stack_limits_L146_fn [a_base, a_top, a_sp] h).exc = (s_2.2).exc)))

theorem c_Python_ceval_c_hardware_stack_limits_L146_thm : c_Python_ceval_c_hardware_stack_limits_L146_spec := by unfold c_Python_ceval_c_hardware_stack_limits_L146_spec c_Python_ceval_c_hardware_stack_limits_L146_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:298-336` (`_Py_CheckRecursiveCall`). -/
def c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn : CFunc :=
  { name := "_Py_CheckRecursiveCall"
    pyFile := "Python/ceval.c"
    lineStart := 298
    lineEnd := 336
    params := ["tstate", "where"]
    body := (.seq (.assignLocal "_tstate" (.var "tstate")) (.seq (.callAssign "here_addr" "_Py_get_machine_stack_pointer" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.var "here_addr") (.field (.var "_tstate") "c_stack_hard_limit")) (.seq (.assignLocal "kbytes_used" (.binop .div (.binop .sub (.field (.var "_tstate") "c_stack_top") (.var "here_addr")) (.int 1024))) (.seq (.exprStmt (.call "snprintf" [(.var "buffer"), (.int 80), (.str "Unrecoverable stack overflow (used %d kB)%s"), (.var "kbytes_used"), (.var "where")])) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.var "buffer")])))) .nop) (.ifElse (.field (.var "tstate") "recursion_headroom") (.ret (.int 0)) (.seq (.assignLocal "kbytes_used" (.binop .div (.binop .sub (.field (.var "_tstate") "c_stack_top") (.var "here_addr")) (.int 1024))) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .add (.field (.var "tstate") "recursion_headroom") (.int 1))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_RecursionError"), (.str "Stack overflow (used %d kB)%s"), (.var "kbytes_used"), (.var "where")])) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .sub (.field (.var "tstate") "recursion_headroom") (.int 1))) (.ret (.unop .neg (.int 1)))))))))))))) }

def c_Python_ceval_c__Py_CheckRecursiveCall_L298_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_where : CVal),
    (let s_1 := defaultCEnv "_Py_get_machine_stack_pointer" [] h; let s_2 := defaultCEnv "snprintf" [CVal.null, (CVal.int 80), (CVal.str "Unrecoverable stack overflow (used %d kB)%s"), (evalBinOp .div (evalBinOp .sub (s_1.2.fields o_tstate "c_stack_top") s_1.1) (CVal.int 1024)), a_where] s_1.2; let s_3 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), CVal.null] s_2.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_tstate "c_stack_hard_limit"))).truthy = true → ((s_3.2.fields o_tstate "recursion_headroom")).truthy = true → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn [(CVal.ptr o_tstate), a_where] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_get_machine_stack_pointer" [] h; let s_2 := defaultCEnv "snprintf" [CVal.null, (CVal.int 80), (CVal.str "Unrecoverable stack overflow (used %d kB)%s"), (evalBinOp .div (evalBinOp .sub (s_1.2.fields o_tstate "c_stack_top") s_1.1) (CVal.int 1024)), a_where] s_1.2; let s_3 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), CVal.null] s_2.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_tstate "c_stack_hard_limit"))).truthy = true → ((s_3.2.fields o_tstate "recursion_headroom")).truthy = false → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn [(CVal.ptr o_tstate), a_where] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_get_machine_stack_pointer" [] h; (((evalBinOp .lt s_1.1 (s_1.2.fields o_tstate "c_stack_hard_limit"))).truthy = false → ((s_1.2.fields o_tstate "recursion_headroom")).truthy = true → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn [(CVal.ptr o_tstate), a_where] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_get_machine_stack_pointer" [] h; (((evalBinOp .lt s_1.1 (s_1.2.fields o_tstate "c_stack_hard_limit"))).truthy = false → ((s_1.2.fields o_tstate "recursion_headroom")).truthy = false → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn [(CVal.ptr o_tstate), a_where] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ceval_c__Py_CheckRecursiveCall_L298_thm : c_Python_ceval_c__Py_CheckRecursiveCall_L298_spec := by unfold c_Python_ceval_c__Py_CheckRecursiveCall_L298_spec c_Python_ceval_c__Py_CheckRecursiveCall_L298_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:930-952` (`_Py_BuildString_StackRefSteal`). -/
def c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn (fuel : Nat) : CFunc :=
  { name := "_Py_BuildString_StackRefSteal"
    pyFile := "Python/ceval.c"
    lineStart := 930
    lineEnd := 952
    params := ["arguments", "total_args"]
    body := (.seq (.callAssign "args_o" "_PyObjectArray_FromStackRefArray" [(.var "arguments"), (.var "total_args"), (.var "args_o_temp")]) (.seq (.ifElse (.binop .eq (.var "args_o") (.int 0)) (.assignLocal "res" (.int 0)) .nop) (.seq (.callAssign "res" "_PyUnicode_JoinArray" [(.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), (.var "args_o"), (.var "total_args")]) (.seq (.exprStmt (.call "_PyObjectArray_Free" [(.binop .sub (.var "args_o") (.int 1)), (.var "args_o_temp")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "total_args") (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.assignLocal "tmp" (.index (.var "arguments") (.var "i"))) (.seq (.assignIndex (.var "arguments") (.var "i") (.var "PyStackRef_NULL")) (.exprStmt (.call "PyStackRef_CLOSE" [(.var "tmp")])))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.var "res")))))))) }

def c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_arguments : Nat) (a_total_args : CVal),
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), a_total_args, CVal.null] h; let s_2 := defaultCEnv "_PyUnicode_JoinArray" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1, a_total_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn (fuel + 2)) [(CVal.ptr o_arguments), a_total_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), a_total_args, CVal.null] h; let s_2 := defaultCEnv "_PyUnicode_JoinArray" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1, a_total_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn (fuel + 2)) [(CVal.ptr o_arguments), a_total_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), a_total_args, CVal.null] h; let s_2 := defaultCEnv "_PyUnicode_JoinArray" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1, a_total_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn (fuel + 2)) [(CVal.ptr o_arguments), a_total_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), a_total_args, CVal.null] h; let s_2 := defaultCEnv "_PyUnicode_JoinArray" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1, a_total_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .sub a_total_args (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn (fuel + 2)) [(CVal.ptr o_arguments), a_total_args] h = s_2.1)))

theorem c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_thm : c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_spec := by unfold c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_spec c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:955-981` (`_Py_BuildMap_StackRefSteal`). -/
def c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn (fuel : Nat) : CFunc :=
  { name := "_Py_BuildMap_StackRefSteal"
    pyFile := "Python/ceval.c"
    lineStart := 955
    lineEnd := 981
    params := ["arguments", "half_args"]
    body := (.seq (.callAssign "args_o" "_PyObjectArray_FromStackRefArray" [(.var "arguments"), (.binop .mul (.var "half_args") (.int 2)), (.var "args_o_temp")]) (.seq (.ifElse (.binop .eq (.var "args_o") (.int 0)) (.assignLocal "res" (.int 0)) .nop) (.seq (.callAssign "res" "_PyDict_FromItems" [(.var "args_o"), (.int 2), (.binop .add (.var "args_o") (.int 1)), (.int 2), (.var "half_args")]) (.seq (.exprStmt (.call "_PyObjectArray_Free" [(.binop .sub (.var "args_o") (.int 1)), (.var "args_o_temp")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.binop .sub (.binop .mul (.var "half_args") (.int 2)) (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.assignLocal "tmp" (.index (.var "arguments") (.var "i"))) (.seq (.assignIndex (.var "arguments") (.var "i") (.var "PyStackRef_NULL")) (.exprStmt (.call "PyStackRef_CLOSE" [(.var "tmp")])))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.var "res")))))))) }

def c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_arguments : Nat) (a_half_args : CVal),
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), (evalBinOp .mul a_half_args (CVal.int 2)), CVal.null] h; let s_2 := defaultCEnv "_PyDict_FromItems" [s_1.1, (CVal.int 2), (evalBinOp .add s_1.1 (CVal.int 1)), (CVal.int 2), a_half_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn (fuel + 2)) [(CVal.ptr o_arguments), a_half_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), (evalBinOp .mul a_half_args (CVal.int 2)), CVal.null] h; let s_2 := defaultCEnv "_PyDict_FromItems" [s_1.1, (CVal.int 2), (evalBinOp .add s_1.1 (CVal.int 1)), (CVal.int 2), a_half_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn (fuel + 2)) [(CVal.ptr o_arguments), a_half_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), (evalBinOp .mul a_half_args (CVal.int 2)), CVal.null] h; let s_2 := defaultCEnv "_PyDict_FromItems" [s_1.1, (CVal.int 2), (evalBinOp .add s_1.1 (CVal.int 1)), (CVal.int 2), a_half_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn (fuel + 2)) [(CVal.ptr o_arguments), a_half_args] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObjectArray_FromStackRefArray" [(CVal.ptr o_arguments), (evalBinOp .mul a_half_args (CVal.int 2)), CVal.null] h; let s_2 := defaultCEnv "_PyDict_FromItems" [s_1.1, (CVal.int 2), (evalBinOp .add s_1.1 (CVal.int 1)), (CVal.int 2), a_half_args] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .sub (evalBinOp .mul a_half_args (CVal.int 2)) (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn (fuel + 2)) [(CVal.ptr o_arguments), a_half_args] h = s_2.1)))

theorem c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_thm : c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_spec := by unfold c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_spec c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:984-1000` (`_Py_LoadAttr_StackRefSteal`). -/
def c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_fn : CFunc :=
  { name := "_Py_LoadAttr_StackRefSteal"
    pyFile := "Python/ceval.c"
    lineStart := 984
    lineEnd := 1000
    params := ["tstate", "owner", "name", "self_or_null"]
    body := (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.seq (.assignField (.var "self") "ref" (.var "owner")) (.seq (.exprStmt (.call "_PyObject_GetMethodStackRef" [(.var "tstate"), (.unop .addr (.field (.var "self") "ref")), (.var "name"), (.unop .addr (.field (.var "method") "ref"))])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRefSteal" [(.var "tstate"), (.unop .addr (.var "self"))])) (.ret (.call "_PyThreadState_PopCStackRefSteal" [(.var "tstate"), (.unop .addr (.var "method"))]))))))) }

def c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_owner : CVal) (a_name : CVal) (a_self_or_null : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_PushCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GetMethodStackRef" [a_tstate, (evalUnOp .addr (fieldVal (setFieldVal s_2.2 CVal.null "ref" a_owner) CVal.null "ref")), a_name, (evalUnOp .addr (fieldVal (setFieldVal s_2.2 CVal.null "ref" a_owner) CVal.null "ref"))] (setFieldVal s_2.2 CVal.null "ref" a_owner); let s_4 := defaultCEnv "_PyThreadState_PopCStackRefSteal" [a_tstate, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyThreadState_PopCStackRefSteal" [a_tstate, (evalUnOp .addr CVal.null)] s_4.2; (callCFuncRet c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_fn [a_tstate, a_owner, a_name, a_self_or_null] h = s_5.1))

theorem c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_thm : c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_spec := by unfold c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_spec c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:1066-1086` (`_PyObjectArray_FromStackRefArray`). -/
def c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel : Nat) : CFunc :=
  { name := "_PyObjectArray_FromStackRefArray"
    pyFile := "Python/ceval.c"
    lineStart := 1066
    lineEnd := 1086
    params := ["input", "nargs", "scratch"]
    body := (.seq (.ifElse (.binop .gt (.var "nargs") (.int 10)) (.seq (.callAssign "result" "PyMem_Malloc" [(.binop .mul (.binop .add (.var "nargs") (.int 1)) (.opaque "sizeof_PyObject__" []))]) (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop)) (.assignLocal "result" (.var "scratch"))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.int 1))) (.seq (.assignIndex (.var "result") (.int 0) (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.assignIndex (.var "result") (.var "i") (.call "PyStackRef_AsPyObjectBorrow" [(.index (.var "input") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "result")))))) }

def c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_input : Nat) (a_nargs : CVal) (o_scratch : Nat),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add a_nargs (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .gt a_nargs (CVal.int 10))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h).exc.isSome = true ∧ callCFuncRet (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add a_nargs (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .gt a_nargs (CVal.int 10))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = false → (callCFuncRet (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h = (evalBinOp .add s_1.1 (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add a_nargs (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .gt a_nargs (CVal.int 10))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_nargs)).truthy = false → (callCFuncRet (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h = (evalBinOp .add s_1.1 (CVal.int 1))))) ∧
    (((evalBinOp .gt a_nargs (CVal.int 10))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = false → (callCFuncRet (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h = (evalBinOp .add (CVal.ptr o_scratch) (CVal.int 1)))) ∧
    (((evalBinOp .gt a_nargs (CVal.int 10))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_nargs)).truthy = false → (callCFuncRet (c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn (fuel + 2)) [(CVal.ptr o_input), a_nargs, (CVal.ptr o_scratch)] h = (evalBinOp .add (CVal.ptr o_scratch) (CVal.int 1))))

theorem c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_thm : c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_spec := by unfold c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_spec c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:1131-1163` (`_PyEval_GetIter`). -/
def c_Python_ceval_c__PyEval_GetIter_L1131_fn : CFunc :=
  { name := "_PyEval_GetIter"
    pyFile := "Python/ceval.c"
    lineStart := 1131
    lineEnd := 1163
    params := ["iterable", "index_or_null", "yield_from"]
    body := (.seq (.callAssign "tp" "PyStackRef_TYPE" [(.var "iterable")]) (.seq (.ifElse (.binop .ne (.field (.var "tp") "_tp_iteritem") (.int 0)) (.seq (.exprStmt (.call "PyStackRef_TagInt" [(.int 0)])) (.ret (.var "iterable"))) .nop) (.seq (.exprStmt (.var "PyStackRef_NULL")) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_iter") (.var "PyObject_SelfIter")) (.ret (.var "iterable")) .nop) (.seq (.ifElse (.binop .and (.var "yield_from") (.binop .eq (.var "tp") (.unop .addr (.var "PyCoro_Type")))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "yield_from") (.int 3)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot 'yield from' a coroutine object in a non-coroutine generator")])) (.seq (.exprStmt (.call "PyStackRef_CLOSE" [(.var "iterable")])) (.ret (.var "PyStackRef_ERROR")))) .nop) (.ret (.var "iterable")))) .nop) (.seq (.callAssign "iter_o" "PyObject_GetIter" [(.call "PyStackRef_AsPyObjectBorrow" [(.var "iterable")])]) (.seq (.exprStmt (.call "PyStackRef_CLOSE" [(.var "iterable")])) (.seq (.ifElse (.binop .eq (.var "iter_o") (.int 0)) (.ret (.var "PyStackRef_ERROR")) .nop) (.ret (.call "PyStackRef_FromPyObjectSteal" [(.var "iter_o")])))))))))) }

def c_Python_ceval_c__PyEval_GetIter_L1131_spec : Prop :=
  ∀ (h : CHeap) (a_iterable : CVal) (a_index_or_null : CVal) (a_yield_from : CVal),
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = a_iterable))) ∧
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_iter") CVal.null)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = a_iterable))) ∧
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_iter") CVal.null)).truthy = false → ((evalBinOp .and a_yield_from (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .eq a_yield_from (CVal.int 3))).truthy = true → ((callCFuncHeap c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h).exc.isSome = true ∧ callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_iter") CVal.null)).truthy = false → ((evalBinOp .and a_yield_from (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .eq a_yield_from (CVal.int 3))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = a_iterable))) ∧
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_iterable] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [s_2.1] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_iter") CVal.null)).truthy = false → ((evalBinOp .and a_yield_from (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyStackRef_TYPE" [a_iterable] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_iterable] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStackRef_CLOSE" [a_iterable] s_3.2; let s_5 := defaultCEnv "PyStackRef_FromPyObjectSteal" [s_3.1] s_4.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_iter") CVal.null)).truthy = false → ((evalBinOp .and a_yield_from (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_GetIter_L1131_fn [a_iterable, a_index_or_null, a_yield_from] h = s_5.1)))

theorem c_Python_ceval_c__PyEval_GetIter_L1131_thm : c_Python_ceval_c__PyEval_GetIter_L1131_spec := by unfold c_Python_ceval_c__PyEval_GetIter_L1131_spec c_Python_ceval_c__PyEval_GetIter_L1131_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:2778-2794` (`get_globals_builtins`). -/
def c_Python_ceval_c_get_globals_builtins_L2778_fn : CFunc :=
  { name := "get_globals_builtins"
    pyFile := "Python/ceval.c"
    lineStart := 2778
    lineEnd := 2794
    params := ["globals"]
    body := (.seq (.assignLocal "builtins" (.int 0)) (.seq (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "globals"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" [])), (.unop .addr (.var "builtins"))]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .lt (.call "PyMapping_GetOptionalItem" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" [])), (.unop .addr (.var "builtins"))]) (.int 0)) (.ret (.int 0)) .nop)) (.ret (.var "builtins")))) }

def c_Python_ceval_c_get_globals_builtins_L2778_spec : Prop :=
  ∀ (h : CHeap) (a_globals : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_get_globals_builtins_L2778_fn [a_globals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_get_globals_builtins_L2778_fn [a_globals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyMapping_GetOptionalItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_get_globals_builtins_L2778_fn [a_globals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyMapping_GetOptionalItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_get_globals_builtins_L2778_fn [a_globals] h = (CVal.int 0))))

theorem c_Python_ceval_c_get_globals_builtins_L2778_thm : c_Python_ceval_c_get_globals_builtins_L2778_spec := by unfold c_Python_ceval_c_get_globals_builtins_L2778_spec c_Python_ceval_c_get_globals_builtins_L2778_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:2797-2814` (`set_globals_builtins`). -/
def c_Python_ceval_c_set_globals_builtins_L2797_fn : CFunc :=
  { name := "set_globals_builtins"
    pyFile := "Python/ceval.c"
    lineStart := 2797
    lineEnd := 2814
    params := ["globals", "builtins"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))]) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" [])), (.var "builtins")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyObject_SetItem" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" [])), (.var "builtins")]) (.int 0)) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "globals"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot assign __builtins__ to frozendict globals")])) .nop) (.ret (.unop .neg (.int 1)))) .nop)) (.ret (.int 0))) }

def c_Python_ceval_c_set_globals_builtins_L2797_spec : Prop :=
  ∀ (h : CHeap) (a_globals : CVal) (a_builtins : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), a_builtins] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), a_builtins] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_SetItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), a_builtins] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → ((callCFuncHeap c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h).exc.isSome = true ∧ callCFuncRet c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_SetItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), a_builtins] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (callCFuncRet c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_SetItem" [a_globals, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" [])), a_builtins] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_set_globals_builtins_L2797_fn [a_globals, a_builtins] h = (CVal.int 0))))

theorem c_Python_ceval_c_set_globals_builtins_L2797_thm : c_Python_ceval_c_set_globals_builtins_L2797_spec := by unfold c_Python_ceval_c_set_globals_builtins_L2797_spec c_Python_ceval_c_set_globals_builtins_L2797_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:2895-2913` (`PyEval_MergeCompilerFlags`). -/
def c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn : CFunc :=
  { name := "PyEval_MergeCompilerFlags"
    pyFile := "Python/ceval.c"
    lineStart := 2895
    lineEnd := 2913
    params := ["cf"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "current_frame" (.field (.var "tstate") "current_frame")) (.seq (.ifElse (.binop .eq (.var "current_frame") (.field (.var "tstate") "base_frame")) (.assignLocal "current_frame" (.int 0)) .nop) (.seq (.assignLocal "result" (.binop .ne (.field (.var "cf") "cf_flags") (.int 0))) (.seq (.ifElse (.binop .ne (.var "current_frame") (.int 0)) (.seq (.assignLocal "codeflags" (.field (.call "_PyFrame_GetCode" [(.var "current_frame")]) "co_flags")) (.seq (.assignLocal "compilerflags" (.binop .band (.var "codeflags") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 131072) (.int 262144)) (.int 524288)) (.int 1048576)) (.int 2097152)) (.int 4194304)) (.int 8388608)) (.int 16777216)))) (.ifElse (.var "compilerflags") (.seq (.assignLocal "result" (.int 1)) (.assignField (.var "cf") "cf_flags" (.binop .bor (.field (.var "cf") "cf_flags") (.var "compilerflags")))) .nop))) .nop) (.ret (.var "result"))))))) }

def c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_spec : Prop :=
  ∀ (h : CHeap) (o_cf : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (fieldVal s_1.2 s_1.1 "base_frame"))).truthy = true → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn [(CVal.ptr o_cf)] h = (evalBinOp .ne (s_1.2.fields o_cf "cf_flags") (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [(fieldVal s_1.2 s_1.1 "current_frame")] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (fieldVal s_1.2 s_1.1 "base_frame"))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = true → ((evalBinOp .band (fieldVal s_2.2 s_2.1 "co_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 131072) (CVal.int 262144)) (CVal.int 524288)) (CVal.int 1048576)) (CVal.int 2097152)) (CVal.int 4194304)) (CVal.int 8388608)) (CVal.int 16777216)))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn [(CVal.ptr o_cf)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [(fieldVal s_1.2 s_1.1 "current_frame")] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (fieldVal s_1.2 s_1.1 "base_frame"))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = true → ((evalBinOp .band (fieldVal s_2.2 s_2.1 "co_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 131072) (CVal.int 262144)) (CVal.int 524288)) (CVal.int 1048576)) (CVal.int 2097152)) (CVal.int 4194304)) (CVal.int 8388608)) (CVal.int 16777216)))).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn [(CVal.ptr o_cf)] h = (evalBinOp .ne (s_1.2.fields o_cf "cf_flags") (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (fieldVal s_1.2 s_1.1 "base_frame"))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn [(CVal.ptr o_cf)] h = (evalBinOp .ne (s_1.2.fields o_cf "cf_flags") (CVal.int 0)))))

theorem c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_thm : c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_spec := by unfold c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_spec c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_fn; c_wp_loop

/-- Mirror of `Python/ceval.c:3023-3048` (`_PyEval_ImportNameWithImport`). -/
def c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn : CFunc :=
  { name := "_PyEval_ImportNameWithImport"
    pyFile := "Python/ceval.c"
    lineStart := 3023
    lineEnd := 3048
    params := ["tstate", "import_func", "globals", "locals", "name", "fromlist", "level"]
    body := (.seq (.ifElse (.binop .eq (.var "locals") (.int 0)) (.assignLocal "locals" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.call "_PyImport_IsDefaultImportFunc" [(.field (.var "tstate") "interp"), (.var "import_func")]) (.seq (.callAssign "ilevel" "PyLong_AsInt" [(.var "level")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "ilevel") (.unop .neg (.int 1))) (.call "_PyErr_Occurred" [(.var "tstate")])) (.ret (.int 0)) .nop) (.ret (.call "PyImport_ImportModuleLevelObject" [(.var "name"), (.var "globals"), (.var "locals"), (.var "fromlist"), (.var "ilevel")])))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "name"), (.var "globals"), (.var "locals"), (.var "fromlist")])) (.seq (.callAssign "res" "PyObject_Vectorcall" [(.var "import_func"), (.var "args"), (.int 5), (.int 0)]) (.ret (.var "res")))))) }

def c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_import_func : CVal) (a_globals : CVal) (a_locals : CVal) (a_name : CVal) (a_fromlist : CVal) (a_level : CVal),
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyLong_AsInt" [a_level] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] s_2.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyLong_AsInt" [a_level] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] s_2.2; let s_4 := defaultCEnv "PyImport_ImportModuleLevelObject" [a_name, a_globals, (evalUnOp .addr (CVal.opaque "Py_None" [])), a_fromlist, s_2.1] s_3.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyObject_Vectorcall" [a_import_func, (CVal.opaque "init_list" [a_name, a_globals, (evalUnOp .addr (CVal.opaque "Py_None" [])), a_fromlist]), (CVal.int 5), (CVal.int 0)] s_1.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = true → (s_1.1).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyLong_AsInt" [a_level] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] s_2.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyLong_AsInt" [a_level] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] s_2.2; let s_4 := defaultCEnv "PyImport_ImportModuleLevelObject" [a_name, a_globals, a_locals, a_fromlist, s_2.1] s_3.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyImport_IsDefaultImportFunc" [(h.fields o_tstate "interp"), a_import_func] h; let s_2 := defaultCEnv "PyObject_Vectorcall" [a_import_func, (CVal.opaque "init_list" [a_name, a_globals, a_locals, a_fromlist]), (CVal.int 5), (CVal.int 0)] s_1.2; (((evalBinOp .eq a_locals (CVal.int 0))).truthy = false → (s_1.1).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn [(CVal.ptr o_tstate), a_import_func, a_globals, a_locals, a_name, a_fromlist, a_level] h = s_2.1)))

theorem c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_thm : c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_spec := by unfold c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_spec c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:650-669` (`build_ftstring_body`). -/
def c_Python_ast_unparse_c_build_ftstring_body_L650_fn (fuel : Nat) : CFunc :=
  { name := "build_ftstring_body"
    pyFile := "Python/ast_unparse.c"
    lineStart := 650
    lineEnd := 669
    params := ["values", "is_format_spec"]
    body := (.seq (.callAssign "body_writer" "PyUnicodeWriter_Create" [(.int 256)]) (.seq (.ifElse (.binop .eq (.var "body_writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "value_count" (.ite (.binop .eq (.var "values") (.int 0)) (.int 0) (.field (.var "values") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "value_count")) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_fstring_element" [(.var "body_writer"), (.index (.field (.var "values") "typed_elements") (.var "i")), (.var "is_format_spec")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "body_writer")])) (.ret (.int 0))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "PyUnicodeWriter_Finish" [(.var "body_writer")])))))) }

def c_Python_ast_unparse_c_build_ftstring_body_L650_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_values : Nat) (a_is_format_spec : CVal),
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 256)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_build_ftstring_body_L650_fn (fuel + 2)) [(CVal.ptr o_values), a_is_format_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 256)] h; let s_2 := defaultCEnv "PyUnicodeWriter_Finish" [s_1.1] (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_build_ftstring_body_L650_fn (fuel + 2)) [(CVal.ptr o_values), a_is_format_spec] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 256)] h; let s_2 := defaultCEnv "append_fstring_element" [s_1.1, (indexVal (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2 ((if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2.fields o_values "typed_elements") (CVal.int 0)), a_is_format_spec] (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_build_ftstring_body_L650_fn (fuel + 2)) [(CVal.ptr o_values), a_is_format_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 256)] h; let s_2 := defaultCEnv "append_fstring_element" [s_1.1, (indexVal (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2 ((if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2.fields o_values "typed_elements") (CVal.int 0)), a_is_format_spec] (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).2; let s_3 := defaultCEnv "PyUnicodeWriter_Finish" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_values) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_values "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_build_ftstring_body_L650_fn (fuel + 2)) [(CVal.ptr o_values), a_is_format_spec] h = s_3.1)))

theorem c_Python_ast_unparse_c_build_ftstring_body_L650_thm : c_Python_ast_unparse_c_build_ftstring_body_L650_spec := by unfold c_Python_ast_unparse_c_build_ftstring_body_L650_spec c_Python_ast_unparse_c_build_ftstring_body_L650_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:672-687` (`append_templatestr`). -/
def c_Python_ast_unparse_c_append_templatestr_L672_fn : CFunc :=
  { name := "append_templatestr"
    pyFile := "Python/ast_unparse.c"
    lineStart := 672
    lineEnd := 687
    params := ["writer", "e"]
    body := (.seq (.assignLocal "result" (.unop .neg (.int 1))) (.seq (.callAssign "body" "build_ftstring_body" [(.field (.field (.field (.var "e") "v") "TemplateStr") "values"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "body")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "t")])) (.binop .ne (.unop .neg (.int 1)) (.call "append_repr" [(.var "writer"), (.var "body")]))) (.assignLocal "result" (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "body")])) (.ret (.var "result"))))))) }

def c_Python_ast_unparse_c_append_templatestr_L672_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "build_ftstring_body" [(fieldVal h (fieldVal h (h.fields o_e "v") "TemplateStr") "values"), (CVal.int 0)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_templatestr_L672_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "build_ftstring_body" [(fieldVal h (fieldVal h (h.fields o_e "v") "TemplateStr") "values"), (CVal.int 0)] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "t")] s_1.2; let s_3 := defaultCEnv "append_repr" [a_writer, s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1) (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_3.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_templatestr_L672_fn [a_writer, (CVal.ptr o_e)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "build_ftstring_body" [(fieldVal h (fieldVal h (h.fields o_e "v") "TemplateStr") "values"), (CVal.int 0)] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "t")] s_1.2; let s_3 := defaultCEnv "append_repr" [a_writer, s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1) (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_3.1))).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_templatestr_L672_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_templatestr_L672_thm : c_Python_ast_unparse_c_append_templatestr_L672_spec := by unfold c_Python_ast_unparse_c_append_templatestr_L672_spec c_Python_ast_unparse_c_append_templatestr_L672_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:785-800` (`append_interpolation`). -/
def c_Python_ast_unparse_c_append_interpolation_L785_fn : CFunc :=
  { name := "append_interpolation"
    pyFile := "Python/ast_unparse.c"
    lineStart := 785
    lineEnd := 800
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_str" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Interpolation") "str")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_conversion" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Interpolation") "conversion")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_format_spec" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Interpolation") "format_spec")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_charp" [(.var "writer"), (.str "}")]))))) }

def c_Python_ast_unparse_c_append_interpolation_L785_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_interpolation_str" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Interpolation") "str")] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_L785_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_str" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Interpolation") "str")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Interpolation") "conversion")] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_L785_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_str" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Interpolation") "str")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Interpolation") "conversion")] s_1.2; let s_3 := defaultCEnv "append_interpolation_format_spec" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Interpolation") "format_spec")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_L785_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_str" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Interpolation") "str")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Interpolation") "conversion")] s_1.2; let s_3 := defaultCEnv "append_interpolation_format_spec" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Interpolation") "format_spec")] s_2.2; let s_4 := defaultCEnv "append_charp" [a_writer, (CVal.str "}")] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_L785_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_interpolation_L785_thm : c_Python_ast_unparse_c_append_interpolation_L785_spec := by unfold c_Python_ast_unparse_c_append_interpolation_L785_spec c_Python_ast_unparse_c_append_interpolation_L785_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:803-818` (`append_formattedvalue`). -/
def c_Python_ast_unparse_c_append_formattedvalue_L803_fn : CFunc :=
  { name := "append_formattedvalue"
    pyFile := "Python/ast_unparse.c"
    lineStart := 803
    lineEnd := 818
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_value" [(.var "writer"), (.field (.field (.field (.var "e") "v") "FormattedValue") "value")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_conversion" [(.var "writer"), (.field (.field (.field (.var "e") "v") "FormattedValue") "conversion")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_interpolation_format_spec" [(.var "writer"), (.field (.field (.field (.var "e") "v") "FormattedValue") "format_spec")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 125)]))))) }

def c_Python_ast_unparse_c_append_formattedvalue_L803_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_interpolation_value" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "FormattedValue") "value")] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_formattedvalue_L803_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_value" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "FormattedValue") "value")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "FormattedValue") "conversion")] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_formattedvalue_L803_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_value" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "FormattedValue") "value")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "FormattedValue") "conversion")] s_1.2; let s_3 := defaultCEnv "append_interpolation_format_spec" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "FormattedValue") "format_spec")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_formattedvalue_L803_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_interpolation_value" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "FormattedValue") "value")] h; let s_2 := defaultCEnv "append_interpolation_conversion" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "FormattedValue") "conversion")] s_1.2; let s_3 := defaultCEnv "append_interpolation_format_spec" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "FormattedValue") "format_spec")] s_2.2; let s_4 := defaultCEnv "append_char" [a_writer, (CVal.int 125)] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_formattedvalue_L803_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_formattedvalue_L803_thm : c_Python_ast_unparse_c_append_formattedvalue_L803_spec := by unfold c_Python_ast_unparse_c_append_formattedvalue_L803_spec c_Python_ast_unparse_c_append_formattedvalue_L803_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:842-859` (`append_ast_attribute`). -/
def c_Python_ast_unparse_c_append_ast_attribute_L842_fn : CFunc :=
  { name := "append_ast_attribute"
    pyFile := "Python/ast_unparse.c"
    lineStart := 842
    lineEnd := 859
    params := ["writer", "e"]
    body := (.seq (.assignLocal "v" (.field (.field (.field (.var "e") "v") "Attribute") "value")) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.var "v"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "v") "kind") (.int 22)) (.call "__cwp_Py_IS_TYPE" [(.field (.field (.field (.var "v") "v") "Constant") "value"), (.unop .addr (.var "PyLong_Type"))])) (.assignLocal "period" (.str " .")) (.assignLocal "period" (.str "."))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "period")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Attribute") "attr")])))))) }

def c_Python_ast_unparse_c_append_ast_attribute_L842_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value"), (CVal.int 15)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_attribute_L842_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "append_charp" [a_writer, (CVal.str " .")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 22)) s_2.1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_attribute_L842_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "append_charp" [a_writer, (CVal.str " .")] s_2.2; let s_4 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (fieldVal s_3.2 (fieldVal s_3.2 (s_3.2.fields o_e "v") "Attribute") "attr")] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 22)) s_2.1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_attribute_L842_fn [a_writer, (CVal.ptr o_e)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "append_charp" [a_writer, (CVal.str ".")] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 22)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_attribute_L842_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "append_charp" [a_writer, (CVal.str ".")] s_2.2; let s_4 := defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (fieldVal s_3.2 (fieldVal s_3.2 (s_3.2.fields o_e "v") "Attribute") "attr")] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 22)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_attribute_L842_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_ast_attribute_L842_thm : c_Python_ast_unparse_c_append_ast_attribute_L842_spec := by unfold c_Python_ast_unparse_c_append_ast_attribute_L842_spec c_Python_ast_unparse_c_append_ast_attribute_L842_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:882-888` (`append_ast_subscript`). -/
def c_Python_ast_unparse_c_append_ast_subscript_L882_fn : CFunc :=
  { name := "append_ast_subscript"
    pyFile := "Python/ast_unparse.c"
    lineStart := 882
    lineEnd := 888
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Subscript") "value"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 91)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Subscript") "slice"), (.int 0)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 93)]))))) }

def c_Python_ast_unparse_c_append_ast_subscript_L882_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Subscript") "value"), (CVal.int 15)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_subscript_L882_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Subscript") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_subscript_L882_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Subscript") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Subscript") "slice"), (CVal.int 0)] s_2.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_subscript_L882_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Subscript") "value"), (CVal.int 15)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] s_1.2; let s_3 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Subscript") "slice"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "append_char" [a_writer, (CVal.int 93)] s_3.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_subscript_L882_fn [a_writer, (CVal.ptr o_e)] h = s_4.1)))

theorem c_Python_ast_unparse_c_append_ast_subscript_L882_thm : c_Python_ast_unparse_c_append_ast_subscript_L882_spec := by unfold c_Python_ast_unparse_c_append_ast_subscript_L882_spec c_Python_ast_unparse_c_append_ast_subscript_L882_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:891-896` (`append_ast_starred`). -/
def c_Python_ast_unparse_c_append_ast_starred_L891_fn : CFunc :=
  { name := "append_ast_starred"
    pyFile := "Python/ast_unparse.c"
    lineStart := 891
    lineEnd := 896
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 42)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Starred") "value"), (.int 6)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_ast_unparse_c_append_ast_starred_L891_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 42)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_starred_L891_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 42)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Starred") "value"), (CVal.int 6)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_starred_L891_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 42)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Starred") "value"), (CVal.int 6)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_ast_starred_L891_fn [a_writer, (CVal.ptr o_e)] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_starred_L891_thm : c_Python_ast_unparse_c_append_ast_starred_L891_spec := by unfold c_Python_ast_unparse_c_append_ast_starred_L891_spec c_Python_ast_unparse_c_append_ast_starred_L891_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:80-99` (`PySys_GetAttr`). -/
def c_Python_sysmodule_c_PySys_GetAttr_L80_fn : CFunc :=
  { name := "PySys_GetAttr"
    pyFile := "Python/sysmodule.c"
    lineStart := 80
    lineEnd := 99
    params := ["name"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attribute name must be string, not '%T'"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sysdict" (.field (.field (.var "tstate") "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no sys module")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "sysdict"), (.var "name"), (.unop .addr (.var "value"))]) (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "lost sys.%U"), (.var "name")])) .nop) (.ret (.var "value"))))))) }

def c_Python_sysmodule_c_PySys_GetAttr_L80_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_GetAttr_L80_fn [a_name] h = CVal.null)))

theorem c_Python_sysmodule_c_PySys_GetAttr_L80_thm : c_Python_sysmodule_c_PySys_GetAttr_L80_spec := by unfold c_Python_sysmodule_c_PySys_GetAttr_L80_spec c_Python_sysmodule_c_PySys_GetAttr_L80_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:118-134` (`PySys_GetOptionalAttr`). -/
def c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn : CFunc :=
  { name := "PySys_GetOptionalAttr"
    pyFile := "Python/sysmodule.c"
    lineStart := 118
    lineEnd := 134
    params := ["name", "value"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attribute name must be string, not '%T'"), (.var "name")])) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sysdict" (.field (.field (.var "tstate") "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.ret (.call "PyDict_GetItemRef" [(.var "sysdict"), (.var "name"), (.var "value")])))))) }

def c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn [a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn [a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn [a_name, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict"), a_name, a_value] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "interp") "sysdict") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn [a_name, a_value] h = s_4.1)))

theorem c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_thm : c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_spec := by unfold c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_spec c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-asynciomodule-c-is-coroutine-L255"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_is_coroutine"]
    statement := "_is_coroutine satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_asynciomodule.c:255-285"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__is_coroutine_L255_spec
    thm := some ``c_Modules__asynciomodule_c__is_coroutine_L255_thm },
  { id := "c-wp-Modules-asynciomodule-c-get-future-loop-L319"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["get_future_loop"]
    statement := "get_future_loop satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:319-340"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_get_future_loop_L319_spec
    thm := some ``c_Modules__asynciomodule_c_get_future_loop_L319_thm },
  { id := "c-wp-Modules-asynciomodule-c-get-event-loop-L343"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["get_event_loop"]
    statement := "get_event_loop satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:343-363"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_get_event_loop_L343_spec
    thm := some ``c_Modules__asynciomodule_c_get_event_loop_L343_thm },
  { id := "c-wp-Python-ast-unparse-c-append-repr-L87"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_repr"]
    statement := "append_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:87-114"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_repr_L87_spec
    thm := some ``c_Python_ast_unparse_c_append_repr_L87_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-arg-L221"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_arg"]
    statement := "append_ast_arg satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/ast_unparse.c:221-231"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_arg_L221_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_arg_L221_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-comprehensions-L424"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_comprehensions"]
    statement := "append_ast_comprehensions satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/ast_unparse.c:424-434"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_comprehensions_L424_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_comprehensions_L424_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-genexp-L437"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_genexp"]
    statement := "append_ast_genexp satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:437-443"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_genexp_L437_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_genexp_L437_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-listcomp-L446"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_listcomp"]
    statement := "append_ast_listcomp satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:446-452"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_listcomp_L446_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_listcomp_L446_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-setcomp-L455"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_setcomp"]
    statement := "append_ast_setcomp satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:455-461"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_setcomp_L455_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_setcomp_L455_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-keyword-L545"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_keyword"]
    statement := "append_ast_keyword satisfies exact postconditions on all 7 branch path(s)"
    source := "Python/ast_unparse.c:545-560"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_keyword_L545_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_keyword_L545_thm },
  { id := "c-wp-Python-ast-unparse-c-escape-braces-L598"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["escape_braces"]
    statement := "escape_braces satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_unparse.c:598-611"
    status := .proven
    prop := ``c_Python_ast_unparse_c_escape_braces_L598_spec
    thm := some ``c_Python_ast_unparse_c_escape_braces_L598_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-yield-L899"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_yield"]
    statement := "append_ast_yield satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:899-908"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_yield_L899_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_yield_L899_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-yield-from-L911"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_yield_from"]
    statement := "append_ast_yield_from satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ast_unparse.c:911-916"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_yield_from_L911_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_yield_from_L911_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-await-L919"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_await"]
    statement := "append_ast_await satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/ast_unparse.c:919-926"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_await_L919_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_await_L919_thm },
  { id := "c-wp-Python-ceval-c-Py-SetRecursionLimit-L19"
    pyFile := "Python/ceval.c"
    pyFns := ["Py_SetRecursionLimit"]
    statement := "Py_SetRecursionLimit satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/ceval.c:19-31"
    status := .proven
    prop := ``c_Python_ceval_c_Py_SetRecursionLimit_L19_spec
    thm := some ``c_Python_ceval_c_Py_SetRecursionLimit_L19_thm },
  { id := "c-wp-Python-ceval-c-hardware-stack-limits-L146"
    pyFile := "Python/ceval.c"
    pyFns := ["hardware_stack_limits"]
    statement := "hardware_stack_limits satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:146-204"
    status := .proven
    prop := ``c_Python_ceval_c_hardware_stack_limits_L146_spec
    thm := some ``c_Python_ceval_c_hardware_stack_limits_L146_thm },
  { id := "c-wp-Python-ceval-c-Py-CheckRecursiveCall-L298"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_CheckRecursiveCall"]
    statement := "_Py_CheckRecursiveCall satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:298-336"
    status := .proven
    prop := ``c_Python_ceval_c__Py_CheckRecursiveCall_L298_spec
    thm := some ``c_Python_ceval_c__Py_CheckRecursiveCall_L298_thm },
  { id := "c-wp-Python-ceval-c-Py-BuildString-StackRefSteal-L930"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_BuildString_StackRefSteal"]
    statement := "_Py_BuildString_StackRefSteal satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/ceval.c:930-952"
    status := .proven
    prop := ``c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_spec
    thm := some ``c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_thm },
  { id := "c-wp-Python-ceval-c-Py-BuildMap-StackRefSteal-L955"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_BuildMap_StackRefSteal"]
    statement := "_Py_BuildMap_StackRefSteal satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/ceval.c:955-981"
    status := .proven
    prop := ``c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_spec
    thm := some ``c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_thm },
  { id := "c-wp-Python-ceval-c-Py-LoadAttr-StackRefSteal-L984"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_LoadAttr_StackRefSteal"]
    statement := "_Py_LoadAttr_StackRefSteal satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:984-1000"
    status := .proven
    prop := ``c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_spec
    thm := some ``c_Python_ceval_c__Py_LoadAttr_StackRefSteal_L984_thm },
  { id := "c-wp-Python-ceval-c-PyObjectArray-FromStackRefArray-L1066"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyObjectArray_FromStackRefArray"]
    statement := "_PyObjectArray_FromStackRefArray satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/ceval.c:1066-1086"
    status := .proven
    prop := ``c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_spec
    thm := some ``c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetIter-L1131"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetIter"]
    statement := "_PyEval_GetIter satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/ceval.c:1131-1163"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetIter_L1131_spec
    thm := some ``c_Python_ceval_c__PyEval_GetIter_L1131_thm },
  { id := "c-wp-Python-ceval-c-get-globals-builtins-L2778"
    pyFile := "Python/ceval.c"
    pyFns := ["get_globals_builtins"]
    statement := "get_globals_builtins satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:2778-2794"
    status := .proven
    prop := ``c_Python_ceval_c_get_globals_builtins_L2778_spec
    thm := some ``c_Python_ceval_c_get_globals_builtins_L2778_thm },
  { id := "c-wp-Python-ceval-c-set-globals-builtins-L2797"
    pyFile := "Python/ceval.c"
    pyFns := ["set_globals_builtins"]
    statement := "set_globals_builtins satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/ceval.c:2797-2814"
    status := .proven
    prop := ``c_Python_ceval_c_set_globals_builtins_L2797_spec
    thm := some ``c_Python_ceval_c_set_globals_builtins_L2797_thm },
  { id := "c-wp-Python-ceval-c-PyEval-MergeCompilerFlags-L2895"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_MergeCompilerFlags"]
    statement := "PyEval_MergeCompilerFlags satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:2895-2913"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_spec
    thm := some ``c_Python_ceval_c_PyEval_MergeCompilerFlags_L2895_thm },
  { id := "c-wp-Python-ceval-c-PyEval-ImportNameWithImport-L3023"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_ImportNameWithImport"]
    statement := "_PyEval_ImportNameWithImport satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/ceval.c:3023-3048"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_spec
    thm := some ``c_Python_ceval_c__PyEval_ImportNameWithImport_L3023_thm },
  { id := "c-wp-Python-ast-unparse-c-build-ftstring-body-L650"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["build_ftstring_body"]
    statement := "build_ftstring_body satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/ast_unparse.c:650-669"
    status := .proven
    prop := ``c_Python_ast_unparse_c_build_ftstring_body_L650_spec
    thm := some ``c_Python_ast_unparse_c_build_ftstring_body_L650_thm },
  { id := "c-wp-Python-ast-unparse-c-append-templatestr-L672"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_templatestr"]
    statement := "append_templatestr satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ast_unparse.c:672-687"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_templatestr_L672_spec
    thm := some ``c_Python_ast_unparse_c_append_templatestr_L672_thm },
  { id := "c-wp-Python-ast-unparse-c-append-interpolation-L785"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_interpolation"]
    statement := "append_interpolation satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:785-800"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_interpolation_L785_spec
    thm := some ``c_Python_ast_unparse_c_append_interpolation_L785_thm },
  { id := "c-wp-Python-ast-unparse-c-append-formattedvalue-L803"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_formattedvalue"]
    statement := "append_formattedvalue satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:803-818"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_formattedvalue_L803_spec
    thm := some ``c_Python_ast_unparse_c_append_formattedvalue_L803_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-attribute-L842"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_attribute"]
    statement := "append_ast_attribute satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/ast_unparse.c:842-859"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_attribute_L842_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_attribute_L842_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-subscript-L882"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_subscript"]
    statement := "append_ast_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_unparse.c:882-888"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_subscript_L882_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_subscript_L882_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-starred-L891"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_starred"]
    statement := "append_ast_starred satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ast_unparse.c:891-896"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_starred_L891_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_starred_L891_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-GetAttr-L80"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetAttr"]
    statement := "PySys_GetAttr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:80-99"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetAttr_L80_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetAttr_L80_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-GetOptionalAttr-L118"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetOptionalAttr"]
    statement := "PySys_GetOptionalAttr satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:118-134"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetOptionalAttr_L118_thm }
]

end PyLean.CWP.CWave25c
