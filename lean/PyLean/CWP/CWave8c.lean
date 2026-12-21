import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/context.c:224-230` (`context_switched`). -/
def c_Python_context_c_context_switched_L224_fn : CFunc :=
  { name := "context_switched"
    pyFile := "Python/context.c"
    lineStart := 224
    lineEnd := 230
    params := ["ts"]
    body := (.seq (.assignField (.var "ts") "context_ver" (.binop .add (.field (.var "ts") "context_ver") (.int 1))) (.exprStmt (.call "notify_context_watchers" [(.var "ts"), (.var "Py_CONTEXT_SWITCHED"), (.field (.var "ts") "context")]))) }

def c_Python_context_c_context_switched_L224_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat),
    (callCFuncHeap c_Python_context_c_context_switched_L224_fn [(.ptr o_ts)] h).fields = ((defaultCEnv "notify_context_watchers" [(.ptr o_ts), .null, ((h.setField o_ts "context_ver" (evalBinOp .add (h.fields o_ts "context_ver") (.int 1))).fields o_ts "context")] (h.setField o_ts "context_ver" (evalBinOp .add (h.fields o_ts "context_ver") (.int 1)))).2).fields ∧
    (callCFuncHeap c_Python_context_c_context_switched_L224_fn [(.ptr o_ts)] h).exc = ((defaultCEnv "notify_context_watchers" [(.ptr o_ts), .null, ((h.setField o_ts "context_ver" (evalBinOp .add (h.fields o_ts "context_ver") (.int 1))).fields o_ts "context")] (h.setField o_ts "context_ver" (evalBinOp .add (h.fields o_ts "context_ver") (.int 1)))).2).exc

theorem c_Python_context_c_context_switched_L224_thm : c_Python_context_c_context_switched_L224_spec := by unfold c_Python_context_c_context_switched_L224_spec c_Python_context_c_context_switched_L224_fn; c_wp

/-- Mirror of `Python/context.c:234-255` (`_PyContext_Enter`). -/
def c_Python_context_c__PyContext_Enter_L234_fn : CFunc :=
  { name := "_PyContext_Enter"
    pyFile := "Python/context.c"
    lineStart := 234
    lineEnd := 255
    params := ["ts", "octx"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "octx"), (.unop .addr (.var "PyContext_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of Context was expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "ctx" (.var "octx")) (.seq (.assignLocal "already_entered" (.field (.var "ctx") "ctx_entered")) (.seq (.assignField (.var "ctx") "ctx_entered" (.int 1)) (.seq (.ifElse (.var "already_entered") (.seq (.exprStmt (.call "_PyErr_Format" [(.var "ts"), (.var "PyExc_RuntimeError"), (.str "cannot enter context: %R is already entered"), (.var "ctx")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "ctx") "ctx_prev" (.field (.var "ts") "context")) (.seq (.assignField (.var "ts") "context" (.call "__cwp_Py_NewRef" [(.var "ctx")])) (.seq (.exprStmt (.call "context_switched" [(.var "ts")])) (.ret (.int 0)))))))))) }

def c_Python_context_c__PyContext_Enter_L234_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (o_octx : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_context_c__PyContext_Enter_L234_fn [(.ptr o_ts), (.ptr o_octx)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__PyContext_Enter_L234_fn [(.ptr o_ts), (.ptr o_octx)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_octx "ctx_entered")).truthy = true → (callCFuncRet c_Python_context_c__PyContext_Enter_L234_fn [(.ptr o_ts), (.ptr o_octx)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_octx "ctx_entered")).truthy = false → (callCFuncRet c_Python_context_c__PyContext_Enter_L234_fn [(.ptr o_ts), (.ptr o_octx)] h = (.int 0)))

theorem c_Python_context_c__PyContext_Enter_L234_thm : c_Python_context_c__PyContext_Enter_L234_spec := by unfold c_Python_context_c__PyContext_Enter_L234_spec c_Python_context_c__PyContext_Enter_L234_fn; c_wp

/-- Mirror of `Python/context.c:259-264` (`PyContext_Enter`). -/
def c_Python_context_c_PyContext_Enter_L259_fn : CFunc :=
  { name := "PyContext_Enter"
    pyFile := "Python/context.c"
    lineStart := 259
    lineEnd := 264
    params := ["octx"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "ts") (.int 0))])) (.ret (.call "_PyContext_Enter" [(.var "ts"), (.var "octx")])))) }

def c_Python_context_c_PyContext_Enter_L259_spec : Prop :=
  ∀ (h : CHeap) (a_octx : CVal),
    callCFuncRet c_Python_context_c_PyContext_Enter_L259_fn [a_octx] h = (defaultCEnv "_PyContext_Enter" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_octx] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_context_c_PyContext_Enter_L259_thm : c_Python_context_c_PyContext_Enter_L259_spec := by unfold c_Python_context_c_PyContext_Enter_L259_spec c_Python_context_c_PyContext_Enter_L259_fn; c_wp

/-- Mirror of `Python/context.c:268-294` (`_PyContext_Exit`). -/
def c_Python_context_c__PyContext_Exit_L268_fn : CFunc :=
  { name := "_PyContext_Exit"
    pyFile := "Python/context.c"
    lineStart := 268
    lineEnd := 294
    params := ["ts", "octx"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "octx"), (.unop .addr (.var "PyContext_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of Context was expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "ctx" (.var "octx")) (.seq (.assignLocal "already_entered" (.field (.var "ctx") "ctx_entered")) (.seq (.ifElse (.unop .not (.var "already_entered")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "cannot exit context: %R has not been entered"), (.var "ctx")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "ts") "context") (.var "ctx")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot exit context: thread state references a different context object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "ts") "context")), (.field (.var "ctx") "ctx_prev")])) (.seq (.assignField (.var "ctx") "ctx_prev" (.int 0)) (.seq (.assignField (.var "ctx") "ctx_entered" (.int 0)) (.seq (.exprStmt (.call "context_switched" [(.var "ts")])) (.ret (.int 0))))))))))) }

def c_Python_context_c__PyContext_Exit_L268_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (o_octx : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalUnOp .not ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_octx "ctx_entered"))).truthy = true → ((callCFuncHeap c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalUnOp .not ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_octx "ctx_entered"))).truthy = false → ((evalBinOp .ne ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_ts "context") (.ptr o_octx))).truthy = true → ((callCFuncHeap c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalUnOp .not ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_octx "ctx_entered"))).truthy = false → ((evalBinOp .ne ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2.fields o_ts "context") (.ptr o_octx))).truthy = false → (callCFuncRet c_Python_context_c__PyContext_Exit_L268_fn [(.ptr o_ts), (.ptr o_octx)] h = (.int 0)))

theorem c_Python_context_c__PyContext_Exit_L268_thm : c_Python_context_c__PyContext_Exit_L268_spec := by unfold c_Python_context_c__PyContext_Exit_L268_spec c_Python_context_c__PyContext_Exit_L268_fn; c_wp

/-- Mirror of `Python/context.c:297-302` (`PyContext_Exit`). -/
def c_Python_context_c_PyContext_Exit_L297_fn : CFunc :=
  { name := "PyContext_Exit"
    pyFile := "Python/context.c"
    lineStart := 297
    lineEnd := 302
    params := ["octx"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "ts") (.int 0))])) (.ret (.call "_PyContext_Exit" [(.var "ts"), (.var "octx")])))) }

def c_Python_context_c_PyContext_Exit_L297_spec : Prop :=
  ∀ (h : CHeap) (a_octx : CVal),
    callCFuncRet c_Python_context_c_PyContext_Exit_L297_fn [a_octx] h = (defaultCEnv "_PyContext_Exit" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_octx] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_context_c_PyContext_Exit_L297_thm : c_Python_context_c_PyContext_Exit_L297_spec := by unfold c_Python_context_c_PyContext_Exit_L297_spec c_Python_context_c_PyContext_Exit_L297_fn; c_wp

/-- Mirror of `Python/context.c:306-315` (`PyContextVar_New`). -/
def c_Python_context_c_PyContextVar_New_L306_fn : CFunc :=
  { name := "PyContextVar_New"
    pyFile := "Python/context.c"
    lineStart := 306
    lineEnd := 315
    params := ["name", "def"]
    body := (.seq (.callAssign "pyname" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "pyname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "var" "contextvar_new" [(.var "pyname"), (.var "def")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pyname")])) (.ret (.var "var")))))) }

def c_Python_context_c_PyContextVar_New_L306_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_def : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c_PyContextVar_New_L306_fn [a_name, a_def] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_context_c_PyContextVar_New_L306_fn [a_name, a_def] h = (defaultCEnv "contextvar_new" [(defaultCEnv "PyUnicode_FromString" [a_name] h).1, a_def] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Python_context_c_PyContextVar_New_L306_thm : c_Python_context_c_PyContextVar_New_L306_spec := by unfold c_Python_context_c_PyContextVar_New_L306_spec c_Python_context_c_PyContextVar_New_L306_fn; c_wp

/-- Mirror of `Python/context.c:508-519` (`context_new_from_vars`). -/
def c_Python_context_c_context_new_from_vars_L508_fn : CFunc :=
  { name := "context_new_from_vars"
    pyFile := "Python/context.c"
    lineStart := 508
    lineEnd := 519
    params := ["vars"]
    body := (.seq (.callAssign "ctx" "_context_alloc" []) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ctx") "ctx_vars" (.call "__cwp_Py_NewRef" [(.var "vars")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/context.c"), (.int 517), (.var "ctx")])) (.ret (.var "ctx")))))) }

def c_Python_context_c_context_new_from_vars_L508_spec : Prop :=
  ∀ (h : CHeap) (o_vars : Nat),
    (((evalBinOp .eq (defaultCEnv "_context_alloc" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_new_from_vars_L508_fn [(.ptr o_vars)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_context_alloc" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_context_c_context_new_from_vars_L508_fn [(.ptr o_vars)] h = (defaultCEnv "_context_alloc" [] h).1))

theorem c_Python_context_c_context_new_from_vars_L508_thm : c_Python_context_c_context_new_from_vars_L508_spec := by unfold c_Python_context_c_context_new_from_vars_L508_spec c_Python_context_c_context_new_from_vars_L508_fn; c_wp

/-- Mirror of `Python/context.c:914-939` (`contextvar_generate_hash`). -/
def c_Python_context_c_contextvar_generate_hash_L914_fn : CFunc :=
  { name := "contextvar_generate_hash"
    pyFile := "Python/context.c"
    lineStart := 914
    lineEnd := 939
    params := ["addr", "name"]
    body := (.seq (.callAssign "name_hash" "PyObject_Hash" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "res" (.binop .bxor (.call "Py_HashPointer" [(.var "addr")]) (.var "name_hash"))) (.ret (.ite (.binop .eq (.var "res") (.unop .neg (.int 1))) (.unop .neg (.int 2)) (.var "res")))))) }

def c_Python_context_c_contextvar_generate_hash_L914_spec : Prop :=
  ∀ (h : CHeap) (a_addr : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_name] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_context_c_contextvar_generate_hash_L914_fn [a_addr, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_name] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_context_c_contextvar_generate_hash_L914_fn [a_addr, a_name] h = (if ((evalBinOp .eq (evalBinOp .bxor (defaultCEnv "Py_HashPointer" [a_addr] (defaultCEnv "PyObject_Hash" [a_name] h).2).1 (defaultCEnv "PyObject_Hash" [a_name] h).1) (evalUnOp .neg (.int 1)))).truthy then (evalUnOp .neg (.int 2)) else (evalBinOp .bxor (defaultCEnv "Py_HashPointer" [a_addr] (defaultCEnv "PyObject_Hash" [a_name] h).2).1 (defaultCEnv "PyObject_Hash" [a_name] h).1))))

theorem c_Python_context_c_contextvar_generate_hash_L914_thm : c_Python_context_c_contextvar_generate_hash_L914_spec := by unfold c_Python_context_c_contextvar_generate_hash_L914_spec c_Python_context_c_contextvar_generate_hash_L914_fn; c_wp

/-- Mirror of `Python/context.c:989-1002` (`contextvar_tp_new`). -/
def c_Python_context_c_contextvar_tp_new_L989_fn : CFunc :=
  { name := "contextvar_tp_new"
    pyFile := "Python/context.c"
    lineStart := 989
    lineEnd := 1002
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str ""), (.str "default"), (.int 0)])) (.seq (.assignLocal "def" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O|$O:ContextVar"), (.var "kwlist"), (.unop .addr (.var "name")), (.unop .addr (.var "def"))])) (.ret (.int 0)) .nop) (.ret (.call "contextvar_new" [(.var "name"), (.var "def")]))))) }

def c_Python_context_c_contextvar_tp_new_L989_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (.str "O|$O:ContextVar"), (.opaque "init_list" [(.str ""), (.str "default"), (.int 0)]), (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).1)).truthy = true → (callCFuncRet c_Python_context_c_contextvar_tp_new_L989_fn [a_type, a_args, a_kwds] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (.str "O|$O:ContextVar"), (.opaque "init_list" [(.str ""), (.str "default"), (.int 0)]), (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).1)).truthy = false → (callCFuncRet c_Python_context_c_contextvar_tp_new_L989_fn [a_type, a_args, a_kwds] h = (defaultCEnv "contextvar_new" [.null, (.int 0)] (defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (.str "O|$O:ContextVar"), (.opaque "init_list" [(.str ""), (.str "default"), (.int 0)]), (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Python_context_c_contextvar_tp_new_L989_thm : c_Python_context_c_contextvar_tp_new_L989_spec := by unfold c_Python_context_c_contextvar_tp_new_L989_spec c_Python_context_c_contextvar_tp_new_L989_fn; c_wp

/-- Mirror of `Python/context.c:1036-1040` (`contextvar_tp_hash`). -/
def c_Python_context_c_contextvar_tp_hash_L1036_fn : CFunc :=
  { name := "contextvar_tp_hash"
    pyFile := "Python/context.c"
    lineStart := 1036
    lineEnd := 1040
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.field (.var "self") "var_hash"))) }

def c_Python_context_c_contextvar_tp_hash_L1036_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Python_context_c_contextvar_tp_hash_L1036_fn [(.ptr o_op)] h = (h.fields o_op "var_hash")

theorem c_Python_context_c_contextvar_tp_hash_L1036_thm : c_Python_context_c_contextvar_tp_hash_L1036_spec := by unfold c_Python_context_c_contextvar_tp_hash_L1036_spec c_Python_context_c_contextvar_tp_hash_L1036_fn; c_wp

/-- Mirror of `Python/context.c:1132-1136` (`_contextvars_ContextVar_set_impl`). -/
def c_Python_context_c__contextvars_ContextVar_set_impl_L1132_fn : CFunc :=
  { name := "_contextvars_ContextVar_set_impl"
    pyFile := "Python/context.c"
    lineStart := 1132
    lineEnd := 1136
    params := ["self", "value"]
    body := (.ret (.call "PyContextVar_Set" [(.var "self"), (.var "value")])) }

def c_Python_context_c__contextvars_ContextVar_set_impl_L1132_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal),
    callCFuncRet c_Python_context_c__contextvars_ContextVar_set_impl_L1132_fn [a_self, a_value] h = (defaultCEnv "PyContextVar_Set" [a_self, a_value] h).1

theorem c_Python_context_c__contextvars_ContextVar_set_impl_L1132_thm : c_Python_context_c__contextvars_ContextVar_set_impl_L1132_spec := by unfold c_Python_context_c__contextvars_ContextVar_set_impl_L1132_spec c_Python_context_c__contextvars_ContextVar_set_impl_L1132_fn; c_wp

/-- Mirror of `Python/context.c:1150-1164` (`_contextvars_ContextVar_reset_impl`). -/
def c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn : CFunc :=
  { name := "_contextvars_ContextVar_reset_impl"
    pyFile := "Python/context.c"
    lineStart := 1150
    lineEnd := 1164
    params := ["self", "token"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "token"), (.unop .addr (.var "PyContextToken_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected an instance of Token, got %R"), (.var "token")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "PyContextVar_Reset" [(.var "self"), (.var "token")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_token : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_token), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn [a_self, (.ptr o_token)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn [a_self, (.ptr o_token)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_token), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "PyContextVar_Reset" [a_self, (.ptr o_token)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_token), (evalUnOp .addr .null)] h).2).1).truthy = true → (callCFuncRet c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn [a_self, (.ptr o_token)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_token), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "PyContextVar_Reset" [a_self, (.ptr o_token)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_token), (evalUnOp .addr .null)] h).2).1).truthy = false → (callCFuncRet c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn [a_self, (.ptr o_token)] h = (.opaque "Py_None" [])))

theorem c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_thm : c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_spec := by unfold c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_spec c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_fn; c_wp

/-- Mirror of `Python/context.c:1215-1220` (`token_tp_new`). -/
def c_Python_context_c_token_tp_new_L1215_fn : CFunc :=
  { name := "token_tp_new"
    pyFile := "Python/context.c"
    lineStart := 1215
    lineEnd := 1220
    params := ["type", "args", "kwds"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Tokens can only be created by ContextVars")])) (.ret (.int 0))) }

def c_Python_context_c_token_tp_new_L1215_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (callCFuncHeap c_Python_context_c_token_tp_new_L1215_fn [a_type, a_args, a_kwds] h).exc.isSome = true ∧
    callCFuncRet c_Python_context_c_token_tp_new_L1215_fn [a_type, a_args, a_kwds] h = (.int 0)

theorem c_Python_context_c_token_tp_new_L1215_thm : c_Python_context_c_token_tp_new_L1215_spec := by unfold c_Python_context_c_token_tp_new_L1215_spec c_Python_context_c_token_tp_new_L1215_fn; c_wp

/-- Mirror of `Python/context.c:1283-1287` (`token_get_var`). -/
def c_Python_context_c_token_get_var_L1283_fn : CFunc :=
  { name := "token_get_var"
    pyFile := "Python/context.c"
    lineStart := 1283
    lineEnd := 1287
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "tok_var")]))) }

def c_Python_context_c_token_get_var_L1283_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Python_context_c_token_get_var_L1283_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_op "tok_var")] h).1

theorem c_Python_context_c_token_get_var_L1283_thm : c_Python_context_c_token_get_var_L1283_spec := by unfold c_Python_context_c_token_get_var_L1283_spec c_Python_context_c_token_get_var_L1283_fn; c_wp

/-- Mirror of `Python/context.c:1290-1298` (`token_get_old_value`). -/
def c_Python_context_c_token_get_old_value_L1290_fn : CFunc :=
  { name := "token_get_old_value"
    pyFile := "Python/context.c"
    lineStart := 1290
    lineEnd := 1298
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "tok_oldval") (.int 0)) (.ret (.call "get_token_missing" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "tok_oldval")])))) }

def c_Python_context_c_token_get_old_value_L1290_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_op "tok_oldval") (.int 0))).truthy = true → (callCFuncRet c_Python_context_c_token_get_old_value_L1290_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "get_token_missing" [] h).1)) ∧
    (((evalBinOp .eq (h.fields o_op "tok_oldval") (.int 0))).truthy = false → (callCFuncRet c_Python_context_c_token_get_old_value_L1290_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_op "tok_oldval")] h).1))

theorem c_Python_context_c_token_get_old_value_L1290_thm : c_Python_context_c_token_get_old_value_L1290_spec := by unfold c_Python_context_c_token_get_old_value_L1290_spec c_Python_context_c_token_get_old_value_L1290_fn; c_wp

/-- Mirror of `Python/context.c:1313-1317` (`token_enter_impl`). -/
def c_Python_context_c_token_enter_impl_L1313_fn : CFunc :=
  { name := "token_enter_impl"
    pyFile := "Python/context.c"
    lineStart := 1313
    lineEnd := 1317
    params := ["self"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "self")])) }

def c_Python_context_c_token_enter_impl_L1313_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Python_context_c_token_enter_impl_L1313_fn [(.ptr o_self)] h = (.ptr o_self)

theorem c_Python_context_c_token_enter_impl_L1313_thm : c_Python_context_c_token_enter_impl_L1313_spec := by unfold c_Python_context_c_token_enter_impl_L1313_spec c_Python_context_c_token_enter_impl_L1313_fn; c_wp

/-- Mirror of `Python/context.c:1331-1340` (`token_exit_impl`). -/
def c_Python_context_c_token_exit_impl_L1331_fn : CFunc :=
  { name := "token_exit_impl"
    pyFile := "Python/context.c"
    lineStart := 1331
    lineEnd := 1340
    params := ["self", "type", "val", "tb"]
    body := (.seq (.callAssign "ret" "PyContextVar_Reset" [(.field (.var "self") "tok_var"), (.var "self")]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_context_c_token_exit_impl_L1331_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_type : CVal) (a_val : CVal) (a_tb : CVal),
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Reset" [(h.fields o_self "tok_var"), (.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c_token_exit_impl_L1331_fn [(.ptr o_self), a_type, a_val, a_tb] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Reset" [(h.fields o_self "tok_var"), (.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_context_c_token_exit_impl_L1331_fn [(.ptr o_self), a_type, a_val, a_tb] h = (.opaque "Py_None" [])))

theorem c_Python_context_c_token_exit_impl_L1331_thm : c_Python_context_c_token_exit_impl_L1331_spec := by unfold c_Python_context_c_token_exit_impl_L1331_spec c_Python_context_c_token_exit_impl_L1331_fn; c_wp

/-- Mirror of `Python/context.c:1393-1396` (`context_token_missing_tp_repr`). -/
def c_Python_context_c_context_token_missing_tp_repr_L1393_fn : CFunc :=
  { name := "context_token_missing_tp_repr"
    pyFile := "Python/context.c"
    lineStart := 1393
    lineEnd := 1396
    params := ["self"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "<Token.MISSING>")])) }

def c_Python_context_c_context_token_missing_tp_repr_L1393_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_context_c_context_token_missing_tp_repr_L1393_fn [a_self] h = (defaultCEnv "PyUnicode_FromString" [(.str "<Token.MISSING>")] h).1

theorem c_Python_context_c_context_token_missing_tp_repr_L1393_thm : c_Python_context_c_context_token_missing_tp_repr_L1393_spec := by unfold c_Python_context_c_context_token_missing_tp_repr_L1393_spec c_Python_context_c_context_token_missing_tp_repr_L1393_fn; c_wp

/-- Mirror of `Python/context.c:1399-1407` (`context_token_missing_tp_dealloc`). -/
def c_Python_context_c_context_token_missing_tp_dealloc_L1399_fn : CFunc :=
  { name := "context_token_missing_tp_dealloc"
    pyFile := "Python/context.c"
    lineStart := 1399
    lineEnd := 1407
    params := ["_unused_self"]
    body := (.ret .void) }

def c_Python_context_c_context_token_missing_tp_dealloc_L1399_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal),
    callCFuncRet c_Python_context_c_context_token_missing_tp_dealloc_L1399_fn [a__unused_self] h = .void

theorem c_Python_context_c_context_token_missing_tp_dealloc_L1399_thm : c_Python_context_c_context_token_missing_tp_dealloc_L1399_spec := by unfold c_Python_context_c_context_token_missing_tp_dealloc_L1399_spec c_Python_context_c_context_token_missing_tp_dealloc_L1399_fn; c_wp

/-- Mirror of `Python/context.c:1422-1425` (`get_token_missing`). -/
def c_Python_context_c_get_token_missing_L1422_fn : CFunc :=
  { name := "get_token_missing"
    pyFile := "Python/context.c"
    lineStart := 1422
    lineEnd := 1425
    params := []
    body := (.ret (.unop .addr (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "context_token_missing"))) }

def c_Python_context_c_get_token_missing_L1422_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_context_c_get_token_missing_L1422_fn [] h = (evalUnOp .addr (match (match (match .null with | CVal.ptr o => h.fields o "static_objects" | v => CVal.opaque "field:static_objects" [v]) with | CVal.ptr o => h.fields o "singletons" | v => CVal.opaque "field:singletons" [v]) with | CVal.ptr o => h.fields o "context_token_missing" | v => CVal.opaque "field:context_token_missing" [v]))

theorem c_Python_context_c_get_token_missing_L1422_thm : c_Python_context_c_get_token_missing_L1422_spec := by unfold c_Python_context_c_get_token_missing_L1422_spec c_Python_context_c_get_token_missing_L1422_fn; c_wp

/-- Mirror of `Python/context.c:1432-1445` (`_PyContext_Init`). -/
def c_Python_context_c__PyContext_Init_L1432_fn : CFunc :=
  { name := "_PyContext_Init"
    pyFile := "Python/context.c"
    lineStart := 1432
    lineEnd := 1445
    params := ["interp"]
    body := (.seq (.callAssign "missing" "get_token_missing" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyUnstable_IsImmortal" [(.var "missing")])])) (.seq (.ifElse (.call "PyDict_SetItemString" [(.call "_PyType_GetDict" [(.unop .addr (.var "PyContextToken_Type"))]), (.str "MISSING"), (.var "missing")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "missing")])) (.ret (.opaque "compound_lit" []))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "missing")])) (.ret (.opaque "compound_lit" [])))))) }

def c_Python_context_c__PyContext_Init_L1432_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (((defaultCEnv "PyDict_SetItemString" [(defaultCEnv "_PyType_GetDict" [(evalUnOp .addr .null)] (defaultCEnv "get_token_missing" [] h).2).1, (.str "MISSING"), (defaultCEnv "get_token_missing" [] h).1] (defaultCEnv "_PyType_GetDict" [(evalUnOp .addr .null)] (defaultCEnv "get_token_missing" [] h).2).2).1).truthy = true → (callCFuncRet c_Python_context_c__PyContext_Init_L1432_fn [a_interp] h = (.opaque "compound_lit" []))) ∧
    (((defaultCEnv "PyDict_SetItemString" [(defaultCEnv "_PyType_GetDict" [(evalUnOp .addr .null)] (defaultCEnv "get_token_missing" [] h).2).1, (.str "MISSING"), (defaultCEnv "get_token_missing" [] h).1] (defaultCEnv "_PyType_GetDict" [(evalUnOp .addr .null)] (defaultCEnv "get_token_missing" [] h).2).2).1).truthy = false → (callCFuncRet c_Python_context_c__PyContext_Init_L1432_fn [a_interp] h = (.opaque "compound_lit" [])))

theorem c_Python_context_c__PyContext_Init_L1432_thm : c_Python_context_c__PyContext_Init_L1432_spec := by unfold c_Python_context_c__PyContext_Init_L1432_spec c_Python_context_c__PyContext_Init_L1432_fn; c_wp

/-- Mirror of `Python/context.c:539-548` (`context_check_key_type`). -/
def c_Python_context_c_context_check_key_type_L539_fn : CFunc :=
  { name := "context_check_key_type"
    pyFile := "Python/context.c"
    lineStart := 539
    lineEnd := 548
    params := ["key"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "key"), (.unop .addr (.var "PyContextVar_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a ContextVar key was expected, got %R"), (.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_context_c_context_check_key_type_L539_spec : Prop :=
  ∀ (h : CHeap) (o_key : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_key), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_context_c_context_check_key_type_L539_fn [(.ptr o_key)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_context_check_key_type_L539_fn [(.ptr o_key)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_key), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Python_context_c_context_check_key_type_L539_fn [(.ptr o_key)] h = (.int 0)))

theorem c_Python_context_c_context_check_key_type_L539_thm : c_Python_context_c_context_check_key_type_L539_spec := by unfold c_Python_context_c_context_check_key_type_L539_spec c_Python_context_c_context_check_key_type_L539_fn; c_wp

/-- Mirror of `Python/context.c:551-559` (`context_tp_new`). -/
def c_Python_context_c_context_tp_new_L551_fn : CFunc :=
  { name := "context_tp_new"
    pyFile := "Python/context.c"
    lineStart := 551
    lineEnd := 559
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.binop .or (.call "PyTuple_Size" [(.var "args")]) (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.call "PyDict_Size" [(.var "kwds")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Context() does not accept any arguments")])) (.ret (.int 0))) .nop) (.ret (.call "PyContext_New" []))) }

def c_Python_context_c_context_tp_new_L551_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .or (defaultCEnv "PyTuple_Size" [a_args] h).1 (evalBinOp .and (evalBinOp .ne a_kwds (.int 0)) (defaultCEnv "PyDict_Size" [a_kwds] (defaultCEnv "PyTuple_Size" [a_args] h).2).1))).truthy = true → ((callCFuncHeap c_Python_context_c_context_tp_new_L551_fn [a_type, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_context_tp_new_L551_fn [a_type, a_args, a_kwds] h = (.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyTuple_Size" [a_args] h).1 (evalBinOp .and (evalBinOp .ne a_kwds (.int 0)) (defaultCEnv "PyDict_Size" [a_kwds] (defaultCEnv "PyTuple_Size" [a_args] h).2).1))).truthy = false → (callCFuncRet c_Python_context_c_context_tp_new_L551_fn [a_type, a_args, a_kwds] h = (defaultCEnv "PyContext_New" [] (defaultCEnv "PyDict_Size" [a_kwds] (defaultCEnv "PyTuple_Size" [a_args] h).2).2).1))

theorem c_Python_context_c_context_tp_new_L551_thm : c_Python_context_c_context_tp_new_L551_spec := by unfold c_Python_context_c_context_tp_new_L551_spec c_Python_context_c_context_tp_new_L551_fn; c_wp

/-- Mirror of `Python/context.c:593-600` (`context_tp_iter`). -/
def c_Python_context_c_context_tp_iter_L593_fn : CFunc :=
  { name := "context_tp_iter"
    pyFile := "Python/context.c"
    lineStart := 593
    lineEnd := 600
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_NewIterKeys" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res")))))) }

def c_Python_context_c_context_tp_iter_L593_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Python_context_c_context_tp_iter_L593_fn [a_op] h = (defaultCEnv "_PyHamt_NewIterKeys" [(defaultCEnv "context_get_vars" [a_op] h).1] (defaultCEnv "context_get_vars" [a_op] h).2).1

theorem c_Python_context_c_context_tp_iter_L593_thm : c_Python_context_c_context_tp_iter_L593_spec := by unfold c_Python_context_c_context_tp_iter_L593_spec c_Python_context_c_context_tp_iter_L593_fn; c_wp

/-- Mirror of `Python/context.c:633-640` (`context_tp_len`). -/
def c_Python_context_c_context_tp_len_L633_fn : CFunc :=
  { name := "context_tp_len"
    pyFile := "Python/context.c"
    lineStart := 633
    lineEnd := 640
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_Len" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res")))))) }

def c_Python_context_c_context_tp_len_L633_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Python_context_c_context_tp_len_L633_fn [a_op] h = (defaultCEnv "_PyHamt_Len" [(defaultCEnv "context_get_vars" [a_op] h).1] (defaultCEnv "context_get_vars" [a_op] h).2).1

theorem c_Python_context_c_context_tp_len_L633_thm : c_Python_context_c_context_tp_len_L633_spec := by unfold c_Python_context_c_context_tp_len_L633_spec c_Python_context_c_context_tp_len_L633_fn; c_wp

/-- Mirror of `Python/context.c:665-676` (`context_tp_contains`). -/
def c_Python_context_c_context_tp_contains_L665_fn : CFunc :=
  { name := "context_tp_contains"
    pyFile := "Python/context.c"
    lineStart := 665
    lineEnd := 676
    params := ["op", "key"]
    body := (.seq (.ifElse (.call "context_check_key_type" [(.var "key")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "val" (.int 0)) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_Find" [(.var "vars"), (.var "key"), (.unop .addr (.var "val"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res")))))))) }

def c_Python_context_c_context_tp_contains_L665_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = true → (callCFuncRet c_Python_context_c_context_tp_contains_L665_fn [a_op, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = false → (callCFuncRet c_Python_context_c_context_tp_contains_L665_fn [a_op, a_key] h = (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_op] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_op] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1))

theorem c_Python_context_c_context_tp_contains_L665_thm : c_Python_context_c_context_tp_contains_L665_spec := by unfold c_Python_context_c_context_tp_contains_L665_spec c_Python_context_c_context_tp_contains_L665_fn; c_wp

/-- Mirror of `Python/context.c:693-713` (`_contextvars_Context_get_impl`). -/
def c_Python_context_c__contextvars_Context_get_impl_L693_fn : CFunc :=
  { name := "_contextvars_Context_get_impl"
    pyFile := "Python/context.c"
    lineStart := 693
    lineEnd := 713
    params := ["self", "key", "default_value"]
    body := (.seq (.ifElse (.call "context_check_key_type" [(.var "key")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "val" (.int 0)) (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "found" "_PyHamt_Find" [(.var "vars"), (.var "key"), (.unop .addr (.var "val"))]) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "val")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.seq (.ifElse (.binop .lt (.var "found") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "found") (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "default_value")])) .nop) (.ret (.var "val")))))))))) }

def c_Python_context_c__contextvars_Context_get_impl_L693_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (o_default_value : Nat),
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = true → (callCFuncRet c_Python_context_c__contextvars_Context_get_impl_L693_fn [a_self, a_key, (.ptr o_default_value)] h = (.int 0))) ∧
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c__contextvars_Context_get_impl_L693_fn [a_self, a_key, (.ptr o_default_value)] h = (.int 0))) ∧
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c__contextvars_Context_get_impl_L693_fn [a_self, a_key, (.ptr o_default_value)] h = (.ptr o_default_value))) ∧
    (((defaultCEnv "context_check_key_type" [a_key] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyHamt_Find" [(defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).1, a_key, (evalUnOp .addr (.int 0))] (defaultCEnv "context_get_vars" [a_self] (defaultCEnv "context_check_key_type" [a_key] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_context_c__contextvars_Context_get_impl_L693_fn [a_self, a_key, (.ptr o_default_value)] h = (.int 0)))

theorem c_Python_context_c__contextvars_Context_get_impl_L693_thm : c_Python_context_c__contextvars_Context_get_impl_L693_spec := by unfold c_Python_context_c__contextvars_Context_get_impl_L693_spec c_Python_context_c__contextvars_Context_get_impl_L693_fn; c_wp

/-- Mirror of `Python/context.c:725-732` (`_contextvars_Context_items_impl`). -/
def c_Python_context_c__contextvars_Context_items_impl_L725_fn : CFunc :=
  { name := "_contextvars_Context_items_impl"
    pyFile := "Python/context.c"
    lineStart := 725
    lineEnd := 732
    params := ["self"]
    body := (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_NewIterItems" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res"))))) }

def c_Python_context_c__contextvars_Context_items_impl_L725_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_context_c__contextvars_Context_items_impl_L725_fn [a_self] h = (defaultCEnv "_PyHamt_NewIterItems" [(defaultCEnv "context_get_vars" [a_self] h).1] (defaultCEnv "context_get_vars" [a_self] h).2).1

theorem c_Python_context_c__contextvars_Context_items_impl_L725_thm : c_Python_context_c__contextvars_Context_items_impl_L725_spec := by unfold c_Python_context_c__contextvars_Context_items_impl_L725_spec c_Python_context_c__contextvars_Context_items_impl_L725_fn; c_wp

/-- Mirror of `Python/context.c:742-749` (`_contextvars_Context_keys_impl`). -/
def c_Python_context_c__contextvars_Context_keys_impl_L742_fn : CFunc :=
  { name := "_contextvars_Context_keys_impl"
    pyFile := "Python/context.c"
    lineStart := 742
    lineEnd := 749
    params := ["self"]
    body := (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_NewIterKeys" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res"))))) }

def c_Python_context_c__contextvars_Context_keys_impl_L742_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_context_c__contextvars_Context_keys_impl_L742_fn [a_self] h = (defaultCEnv "_PyHamt_NewIterKeys" [(defaultCEnv "context_get_vars" [a_self] h).1] (defaultCEnv "context_get_vars" [a_self] h).2).1

theorem c_Python_context_c__contextvars_Context_keys_impl_L742_thm : c_Python_context_c__contextvars_Context_keys_impl_L742_spec := by unfold c_Python_context_c__contextvars_Context_keys_impl_L742_spec c_Python_context_c__contextvars_Context_keys_impl_L742_fn; c_wp

/-- Mirror of `Python/context.c:759-766` (`_contextvars_Context_values_impl`). -/
def c_Python_context_c__contextvars_Context_values_impl_L759_fn : CFunc :=
  { name := "_contextvars_Context_values_impl"
    pyFile := "Python/context.c"
    lineStart := 759
    lineEnd := 766
    params := ["self"]
    body := (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "_PyHamt_NewIterValues" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res"))))) }

def c_Python_context_c__contextvars_Context_values_impl_L759_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_context_c__contextvars_Context_values_impl_L759_fn [a_self] h = (defaultCEnv "_PyHamt_NewIterValues" [(defaultCEnv "context_get_vars" [a_self] h).1] (defaultCEnv "context_get_vars" [a_self] h).2).1

theorem c_Python_context_c__contextvars_Context_values_impl_L759_thm : c_Python_context_c__contextvars_Context_values_impl_L759_spec := by unfold c_Python_context_c__contextvars_Context_values_impl_L759_spec c_Python_context_c__contextvars_Context_values_impl_L759_fn; c_wp

/-- Mirror of `Python/context.c:776-783` (`_contextvars_Context_copy_impl`). -/
def c_Python_context_c__contextvars_Context_copy_impl_L776_fn : CFunc :=
  { name := "_contextvars_Context_copy_impl"
    pyFile := "Python/context.c"
    lineStart := 776
    lineEnd := 783
    params := ["self"]
    body := (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "res" "context_new_from_vars" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res"))))) }

def c_Python_context_c__contextvars_Context_copy_impl_L776_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_context_c__contextvars_Context_copy_impl_L776_fn [a_self] h = (defaultCEnv "context_new_from_vars" [(defaultCEnv "context_get_vars" [a_self] h).1] (defaultCEnv "context_get_vars" [a_self] h).2).1

theorem c_Python_context_c__contextvars_Context_copy_impl_L776_thm : c_Python_context_c__contextvars_Context_copy_impl_L776_spec := by unfold c_Python_context_c__contextvars_Context_copy_impl_L776_spec c_Python_context_c__contextvars_Context_copy_impl_L776_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1702-1706` (`unicodedata_isxidstart_impl`). -/
def c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_fn : CFunc :=
  { name := "unicodedata_isxidstart_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1702
    lineEnd := 1706
    params := ["module", "chr"]
    body := (.ret (.call "PyBool_FromLong" [(.call "_PyUnicode_IsXidStart" [(.var "chr")])])) }

def c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_chr : CVal),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_fn [a_module, a_chr] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "_PyUnicode_IsXidStart" [a_chr] h).1] (defaultCEnv "_PyUnicode_IsXidStart" [a_chr] h).2).1

theorem c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_thm : c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_spec := by unfold c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_spec c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1719-1723` (`unicodedata_isxidcontinue_impl`). -/
def c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_fn : CFunc :=
  { name := "unicodedata_isxidcontinue_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1719
    lineEnd := 1723
    params := ["module", "chr"]
    body := (.ret (.call "PyBool_FromLong" [(.call "_PyUnicode_IsXidContinue" [(.var "chr")])])) }

def c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_chr : CVal),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_fn [a_module, a_chr] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "_PyUnicode_IsXidContinue" [a_chr] h).1] (defaultCEnv "_PyUnicode_IsXidContinue" [a_chr] h).2).1

theorem c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_thm : c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_spec := by unfold c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_spec c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1844-1852` (`update_ri_flag`). -/
def c_Modules_unicodedata_c_update_ri_flag_L1844_fn : CFunc :=
  { name := "update_ri_flag"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1844
    lineEnd := 1852
    params := ["flag", "gcb"]
    body := (.ifElse (.binop .eq (.var "gcb") (.int 6)) (.ret (.unop .not (.var "flag"))) (.ret (.int 0))) }

def c_Modules_unicodedata_c_update_ri_flag_L1844_spec : Prop :=
  ∀ (h : CHeap) (a_flag : CVal) (a_gcb : CVal),
    (((evalBinOp .eq a_gcb (.int 6))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_ri_flag_L1844_fn [a_flag, a_gcb] h = (evalUnOp .not a_flag))) ∧
    (((evalBinOp .eq a_gcb (.int 6))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_update_ri_flag_L1844_fn [a_flag, a_gcb] h = (.int 0)))

theorem c_Modules_unicodedata_c_update_ri_flag_L1844_thm : c_Modules_unicodedata_c_update_ri_flag_L1844_spec := by unfold c_Modules_unicodedata_c_update_ri_flag_L1844_spec c_Modules_unicodedata_c_update_ri_flag_L1844_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1938-1948` (`_Py_InitGraphemeBreak`). -/
def c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn : CFunc :=
  { name := "_Py_InitGraphemeBreak"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1938
    lineEnd := 1948
    params := ["iter", "str", "start", "end"]
    body := (.seq (.assignField (.var "iter") "str" (.var "str")) (.seq (.assignField (.var "iter") "start" (.var "start")) (.seq (.assignField (.var "iter") "end" (.var "end")) (.seq (.assignField (.var "iter") "gcb" (.int 0)) (.seq (.assignField (.var "iter") "ep_state" (.var "ExtPictState_Init")) (.seq (.assignField (.var "iter") "ri_flag" (.int 0)) (.assignField (.var "iter") "incb_state" (.var "InCBState_Init")))))))) }

def c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_spec : Prop :=
  ∀ (h : CHeap) (o_iter : Nat) (a_str : CVal) (a_start : CVal) (a_end : CVal),
    (callCFuncHeap c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn [(.ptr o_iter), a_str, a_start, a_end] h).fields o_iter "str" = a_str ∧
    (callCFuncHeap c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn [(.ptr o_iter), a_str, a_start, a_end] h).fields o_iter "start" = a_start ∧
    (callCFuncHeap c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn [(.ptr o_iter), a_str, a_start, a_end] h).fields o_iter "end" = a_end ∧
    (callCFuncHeap c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn [(.ptr o_iter), a_str, a_start, a_end] h).fields o_iter "gcb" = (.int 0)

theorem c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_thm : c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_spec := by unfold c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_spec c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-context-c-context-switched-L224"
    pyFile := "Python/context.c"
    pyFns := ["context_switched"]
    statement := "context_switched satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/context.c:224-230"
    status := .proven
    prop := ``c_Python_context_c_context_switched_L224_spec
    thm := some ``c_Python_context_c_context_switched_L224_thm },
  { id := "c-wp-Python-context-c-PyContext-Enter-L234"
    pyFile := "Python/context.c"
    pyFns := ["_PyContext_Enter"]
    statement := "_PyContext_Enter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:234-255"
    status := .proven
    prop := ``c_Python_context_c__PyContext_Enter_L234_spec
    thm := some ``c_Python_context_c__PyContext_Enter_L234_thm },
  { id := "c-wp-Python-context-c-PyContext-Enter-L259"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_Enter"]
    statement := "PyContext_Enter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:259-264"
    status := .proven
    prop := ``c_Python_context_c_PyContext_Enter_L259_spec
    thm := some ``c_Python_context_c_PyContext_Enter_L259_thm },
  { id := "c-wp-Python-context-c-PyContext-Exit-L268"
    pyFile := "Python/context.c"
    pyFns := ["_PyContext_Exit"]
    statement := "_PyContext_Exit satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/context.c:268-294"
    status := .proven
    prop := ``c_Python_context_c__PyContext_Exit_L268_spec
    thm := some ``c_Python_context_c__PyContext_Exit_L268_thm },
  { id := "c-wp-Python-context-c-PyContext-Exit-L297"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_Exit"]
    statement := "PyContext_Exit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:297-302"
    status := .proven
    prop := ``c_Python_context_c_PyContext_Exit_L297_spec
    thm := some ``c_Python_context_c_PyContext_Exit_L297_thm },
  { id := "c-wp-Python-context-c-PyContextVar-New-L306"
    pyFile := "Python/context.c"
    pyFns := ["PyContextVar_New"]
    statement := "PyContextVar_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:306-315"
    status := .proven
    prop := ``c_Python_context_c_PyContextVar_New_L306_spec
    thm := some ``c_Python_context_c_PyContextVar_New_L306_thm },
  { id := "c-wp-Python-context-c-context-new-from-vars-L508"
    pyFile := "Python/context.c"
    pyFns := ["context_new_from_vars"]
    statement := "context_new_from_vars satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:508-519"
    status := .proven
    prop := ``c_Python_context_c_context_new_from_vars_L508_spec
    thm := some ``c_Python_context_c_context_new_from_vars_L508_thm },
  { id := "c-wp-Python-context-c-contextvar-generate-hash-L914"
    pyFile := "Python/context.c"
    pyFns := ["contextvar_generate_hash"]
    statement := "contextvar_generate_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:914-939"
    status := .proven
    prop := ``c_Python_context_c_contextvar_generate_hash_L914_spec
    thm := some ``c_Python_context_c_contextvar_generate_hash_L914_thm },
  { id := "c-wp-Python-context-c-contextvar-tp-new-L989"
    pyFile := "Python/context.c"
    pyFns := ["contextvar_tp_new"]
    statement := "contextvar_tp_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:989-1002"
    status := .proven
    prop := ``c_Python_context_c_contextvar_tp_new_L989_spec
    thm := some ``c_Python_context_c_contextvar_tp_new_L989_thm },
  { id := "c-wp-Python-context-c-contextvar-tp-hash-L1036"
    pyFile := "Python/context.c"
    pyFns := ["contextvar_tp_hash"]
    statement := "contextvar_tp_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1036-1040"
    status := .proven
    prop := ``c_Python_context_c_contextvar_tp_hash_L1036_spec
    thm := some ``c_Python_context_c_contextvar_tp_hash_L1036_thm },
  { id := "c-wp-Python-context-c-contextvars-ContextVar-set-impl-L1132"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_ContextVar_set_impl"]
    statement := "_contextvars_ContextVar_set_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1132-1136"
    status := .proven
    prop := ``c_Python_context_c__contextvars_ContextVar_set_impl_L1132_spec
    thm := some ``c_Python_context_c__contextvars_ContextVar_set_impl_L1132_thm },
  { id := "c-wp-Python-context-c-contextvars-ContextVar-reset-impl-L1150"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_ContextVar_reset_impl"]
    statement := "_contextvars_ContextVar_reset_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:1150-1164"
    status := .proven
    prop := ``c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_spec
    thm := some ``c_Python_context_c__contextvars_ContextVar_reset_impl_L1150_thm },
  { id := "c-wp-Python-context-c-token-tp-new-L1215"
    pyFile := "Python/context.c"
    pyFns := ["token_tp_new"]
    statement := "token_tp_new satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/context.c:1215-1220"
    status := .proven
    prop := ``c_Python_context_c_token_tp_new_L1215_spec
    thm := some ``c_Python_context_c_token_tp_new_L1215_thm },
  { id := "c-wp-Python-context-c-token-get-var-L1283"
    pyFile := "Python/context.c"
    pyFns := ["token_get_var"]
    statement := "token_get_var satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1283-1287"
    status := .proven
    prop := ``c_Python_context_c_token_get_var_L1283_spec
    thm := some ``c_Python_context_c_token_get_var_L1283_thm },
  { id := "c-wp-Python-context-c-token-get-old-value-L1290"
    pyFile := "Python/context.c"
    pyFns := ["token_get_old_value"]
    statement := "token_get_old_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:1290-1298"
    status := .proven
    prop := ``c_Python_context_c_token_get_old_value_L1290_spec
    thm := some ``c_Python_context_c_token_get_old_value_L1290_thm },
  { id := "c-wp-Python-context-c-token-enter-impl-L1313"
    pyFile := "Python/context.c"
    pyFns := ["token_enter_impl"]
    statement := "token_enter_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1313-1317"
    status := .proven
    prop := ``c_Python_context_c_token_enter_impl_L1313_spec
    thm := some ``c_Python_context_c_token_enter_impl_L1313_thm },
  { id := "c-wp-Python-context-c-token-exit-impl-L1331"
    pyFile := "Python/context.c"
    pyFns := ["token_exit_impl"]
    statement := "token_exit_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:1331-1340"
    status := .proven
    prop := ``c_Python_context_c_token_exit_impl_L1331_spec
    thm := some ``c_Python_context_c_token_exit_impl_L1331_thm },
  { id := "c-wp-Python-context-c-context-token-missing-tp-repr-L1393"
    pyFile := "Python/context.c"
    pyFns := ["context_token_missing_tp_repr"]
    statement := "context_token_missing_tp_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1393-1396"
    status := .proven
    prop := ``c_Python_context_c_context_token_missing_tp_repr_L1393_spec
    thm := some ``c_Python_context_c_context_token_missing_tp_repr_L1393_thm },
  { id := "c-wp-Python-context-c-context-token-missing-tp-dealloc-L1399"
    pyFile := "Python/context.c"
    pyFns := ["context_token_missing_tp_dealloc"]
    statement := "context_token_missing_tp_dealloc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1399-1407"
    status := .proven
    prop := ``c_Python_context_c_context_token_missing_tp_dealloc_L1399_spec
    thm := some ``c_Python_context_c_context_token_missing_tp_dealloc_L1399_thm },
  { id := "c-wp-Python-context-c-get-token-missing-L1422"
    pyFile := "Python/context.c"
    pyFns := ["get_token_missing"]
    statement := "get_token_missing satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:1422-1425"
    status := .proven
    prop := ``c_Python_context_c_get_token_missing_L1422_spec
    thm := some ``c_Python_context_c_get_token_missing_L1422_thm },
  { id := "c-wp-Python-context-c-PyContext-Init-L1432"
    pyFile := "Python/context.c"
    pyFns := ["_PyContext_Init"]
    statement := "_PyContext_Init satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:1432-1445"
    status := .proven
    prop := ``c_Python_context_c__PyContext_Init_L1432_spec
    thm := some ``c_Python_context_c__PyContext_Init_L1432_thm },
  { id := "c-wp-Python-context-c-context-check-key-type-L539"
    pyFile := "Python/context.c"
    pyFns := ["context_check_key_type"]
    statement := "context_check_key_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:539-548"
    status := .proven
    prop := ``c_Python_context_c_context_check_key_type_L539_spec
    thm := some ``c_Python_context_c_context_check_key_type_L539_thm },
  { id := "c-wp-Python-context-c-context-tp-new-L551"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_new"]
    statement := "context_tp_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:551-559"
    status := .proven
    prop := ``c_Python_context_c_context_tp_new_L551_spec
    thm := some ``c_Python_context_c_context_tp_new_L551_thm },
  { id := "c-wp-Python-context-c-context-tp-iter-L593"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_iter"]
    statement := "context_tp_iter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:593-600"
    status := .proven
    prop := ``c_Python_context_c_context_tp_iter_L593_spec
    thm := some ``c_Python_context_c_context_tp_iter_L593_thm },
  { id := "c-wp-Python-context-c-context-tp-len-L633"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_len"]
    statement := "context_tp_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:633-640"
    status := .proven
    prop := ``c_Python_context_c_context_tp_len_L633_spec
    thm := some ``c_Python_context_c_context_tp_len_L633_thm },
  { id := "c-wp-Python-context-c-context-tp-contains-L665"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_contains"]
    statement := "context_tp_contains satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:665-676"
    status := .proven
    prop := ``c_Python_context_c_context_tp_contains_L665_spec
    thm := some ``c_Python_context_c_context_tp_contains_L665_thm },
  { id := "c-wp-Python-context-c-contextvars-Context-get-impl-L693"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_Context_get_impl"]
    statement := "_contextvars_Context_get_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/context.c:693-713"
    status := .proven
    prop := ``c_Python_context_c__contextvars_Context_get_impl_L693_spec
    thm := some ``c_Python_context_c__contextvars_Context_get_impl_L693_thm },
  { id := "c-wp-Python-context-c-contextvars-Context-items-impl-L725"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_Context_items_impl"]
    statement := "_contextvars_Context_items_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:725-732"
    status := .proven
    prop := ``c_Python_context_c__contextvars_Context_items_impl_L725_spec
    thm := some ``c_Python_context_c__contextvars_Context_items_impl_L725_thm },
  { id := "c-wp-Python-context-c-contextvars-Context-keys-impl-L742"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_Context_keys_impl"]
    statement := "_contextvars_Context_keys_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:742-749"
    status := .proven
    prop := ``c_Python_context_c__contextvars_Context_keys_impl_L742_spec
    thm := some ``c_Python_context_c__contextvars_Context_keys_impl_L742_thm },
  { id := "c-wp-Python-context-c-contextvars-Context-values-impl-L759"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_Context_values_impl"]
    statement := "_contextvars_Context_values_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:759-766"
    status := .proven
    prop := ``c_Python_context_c__contextvars_Context_values_impl_L759_spec
    thm := some ``c_Python_context_c__contextvars_Context_values_impl_L759_thm },
  { id := "c-wp-Python-context-c-contextvars-Context-copy-impl-L776"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_Context_copy_impl"]
    statement := "_contextvars_Context_copy_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:776-783"
    status := .proven
    prop := ``c_Python_context_c__contextvars_Context_copy_impl_L776_spec
    thm := some ``c_Python_context_c__contextvars_Context_copy_impl_L776_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-isxidstart-impl-L1702"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_isxidstart_impl"]
    statement := "unicodedata_isxidstart_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1702-1706"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_isxidstart_impl_L1702_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-isxidcontinue-impl-L1719"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_isxidcontinue_impl"]
    statement := "unicodedata_isxidcontinue_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1719-1723"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_isxidcontinue_impl_L1719_thm },
  { id := "c-wp-Modules-unicodedata-c-update-ri-flag-L1844"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["update_ri_flag"]
    statement := "update_ri_flag satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/unicodedata.c:1844-1852"
    status := .proven
    prop := ``c_Modules_unicodedata_c_update_ri_flag_L1844_spec
    thm := some ``c_Modules_unicodedata_c_update_ri_flag_L1844_thm },
  { id := "c-wp-Modules-unicodedata-c-Py-InitGraphemeBreak-L1938"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_Py_InitGraphemeBreak"]
    statement := "_Py_InitGraphemeBreak satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Modules/unicodedata.c:1938-1948"
    status := .proven
    prop := ``c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_spec
    thm := some ``c_Modules_unicodedata_c__Py_InitGraphemeBreak_L1938_thm }
]

end PyLean.CWP.CWave8c
