import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/weakrefobject.c:133-138` (`_PyWeakref_ClearRef`). -/
def c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_fn : CFunc :=
  { name := "_PyWeakref_ClearRef"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 133
    lineEnd := 138
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "clear_weakref_lock_held" [(.var "self"), (.int 0)])))) }

def c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (callCFuncHeap c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_fn [a_self] h).fields = ((defaultCEnv "clear_weakref_lock_held" [a_self, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_fn [a_self] h).exc = ((defaultCEnv "clear_weakref_lock_held" [a_self, (.int 0)] h).2).exc

theorem c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_thm : c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_spec := by unfold c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_spec c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:190-202` (`weakref_hash_lock_held`). -/
def c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn : CFunc :=
  { name := "weakref_hash_lock_held"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 190
    lineEnd := 202
    params := ["self"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "self") "hash") (.unop .neg (.int 1))) (.ret (.field (.var "self") "hash")) .nop) (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "weak object has gone away")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "hash" (.call "PyObject_Hash" [(.var "obj")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.field (.var "self") "hash"))))))) }

def c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .ne (h.fields o_self "hash") (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn [(.ptr o_self)] h = (h.fields o_self "hash"))) ∧
    (((evalBinOp .ne (h.fields o_self "hash") (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_self "hash") (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn [(.ptr o_self)] h = ((defaultCEnv "Py_DECREF" [(defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).1] ((defaultCEnv "PyObject_Hash" [(defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).1] (defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).2).2.setField o_self "hash" (defaultCEnv "PyObject_Hash" [(defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).1] (defaultCEnv "_PyWeakref_GET_REF" [(.ptr o_self)] h).2).1)).2.fields o_self "hash")))

theorem c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_thm : c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_spec := by unfold c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_spec c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:205-213` (`weakref_hash`). -/
def c_Objects_weakrefobject_c_weakref_hash_L205_fn : CFunc :=
  { name := "weakref_hash"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 205
    lineEnd := 213
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "hash" "weakref_hash_lock_held" [(.var "self")]) (.ret (.var "hash")))) }

def c_Objects_weakrefobject_c_weakref_hash_L205_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_weakrefobject_c_weakref_hash_L205_fn [a_op] h = (defaultCEnv "weakref_hash_lock_held" [a_op] h).1

theorem c_Objects_weakrefobject_c_weakref_hash_L205_thm : c_Objects_weakrefobject_c_weakref_hash_L205_spec := by unfold c_Objects_weakrefobject_c_weakref_hash_L205_spec c_Objects_weakrefobject_c_weakref_hash_L205_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:360-363` (`is_basic_ref`). -/
def c_Objects_weakrefobject_c_is_basic_ref_L360_fn : CFunc :=
  { name := "is_basic_ref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 360
    lineEnd := 363
    params := ["ref"]
    body := (.ret (.binop .and (.binop .eq (.field (.var "ref") "wr_callback") (.int 0)) (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_RefType"))]))) }

def c_Objects_weakrefobject_c_is_basic_ref_L360_spec : Prop :=
  ∀ (h : CHeap) (o_ref : Nat),
    callCFuncRet c_Objects_weakrefobject_c_is_basic_ref_L360_fn [(.ptr o_ref)] h = (evalBinOp .and (evalBinOp .eq (h.fields o_ref "wr_callback") (.int 0)) (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_ref), (evalUnOp .addr .null)] h).1)

theorem c_Objects_weakrefobject_c_is_basic_ref_L360_thm : c_Objects_weakrefobject_c_is_basic_ref_L360_spec := by unfold c_Objects_weakrefobject_c_is_basic_ref_L360_spec c_Objects_weakrefobject_c_is_basic_ref_L360_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:366-369` (`is_basic_proxy`). -/
def c_Objects_weakrefobject_c_is_basic_proxy_L366_fn : CFunc :=
  { name := "is_basic_proxy"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 366
    lineEnd := 369
    params := ["proxy"]
    body := (.ret (.binop .and (.binop .eq (.field (.var "proxy") "wr_callback") (.int 0)) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "proxy"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "proxy"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))])))) }

def c_Objects_weakrefobject_c_is_basic_proxy_L366_spec : Prop :=
  ∀ (h : CHeap) (o_proxy : Nat),
    callCFuncRet c_Objects_weakrefobject_c_is_basic_proxy_L366_fn [(.ptr o_proxy)] h = (evalBinOp .and (evalBinOp .eq (h.fields o_proxy "wr_callback") (.int 0)) (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_proxy), (evalUnOp .addr .null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_proxy), (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_proxy), (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_weakrefobject_c_is_basic_proxy_L366_thm : c_Objects_weakrefobject_c_is_basic_proxy_L366_spec := by unfold c_Objects_weakrefobject_c_is_basic_proxy_L366_spec c_Objects_weakrefobject_c_is_basic_proxy_L366_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:372-375` (`is_basic_ref_or_proxy`). -/
def c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_fn : CFunc :=
  { name := "is_basic_ref_or_proxy"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 372
    lineEnd := 375
    params := ["wr"]
    body := (.ret (.binop .or (.call "is_basic_ref" [(.var "wr")]) (.call "is_basic_proxy" [(.var "wr")]))) }

def c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_spec : Prop :=
  ∀ (h : CHeap) (a_wr : CVal),
    callCFuncRet c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_fn [a_wr] h = (evalBinOp .or (defaultCEnv "is_basic_ref" [a_wr] h).1 (defaultCEnv "is_basic_proxy" [a_wr] (defaultCEnv "is_basic_ref" [a_wr] h).2).1)

theorem c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_thm : c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_spec := by unfold c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_spec c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:404-412` (`allocate_weakref`). -/
def c_Objects_weakrefobject_c_allocate_weakref_L404_fn : CFunc :=
  { name := "allocate_weakref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 404
    lineEnd := 412
    params := ["type", "obj", "callback"]
    body := (.seq (.callAssign "newref" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "newref") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "init_weakref" [(.var "newref"), (.var "obj"), (.var "callback")])) (.ret (.var "newref"))))) }

def c_Objects_weakrefobject_c_allocate_weakref_L404_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_obj : CVal) (a_callback : CVal),
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [a_type, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_allocate_weakref_L404_fn [a_type, a_obj, a_callback] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [a_type, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_allocate_weakref_L404_fn [a_type, a_obj, a_callback] h = (defaultCEnv "tp_alloc" [a_type, (.int 0)] h).1))

theorem c_Objects_weakrefobject_c_allocate_weakref_L404_thm : c_Objects_weakrefobject_c_allocate_weakref_L404_spec := by unfold c_Objects_weakrefobject_c_allocate_weakref_L404_spec c_Objects_weakrefobject_c_allocate_weakref_L404_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:460-464` (`parse_weakref_init_args`). -/
def c_Objects_weakrefobject_c_parse_weakref_init_args_L460_fn : CFunc :=
  { name := "parse_weakref_init_args"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 460
    lineEnd := 464
    params := ["funcname", "args", "kwargs", "obp", "callbackp"]
    body := (.ret (.call "PyArg_UnpackTuple" [(.var "args"), (.var "funcname"), (.int 1), (.int 2), (.var "obp"), (.var "callbackp")])) }

def c_Objects_weakrefobject_c_parse_weakref_init_args_L460_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (a_args : CVal) (a_kwargs : CVal) (a_obp : CVal) (a_callbackp : CVal),
    callCFuncRet c_Objects_weakrefobject_c_parse_weakref_init_args_L460_fn [a_funcname, a_args, a_kwargs, a_obp, a_callbackp] h = (defaultCEnv "PyArg_UnpackTuple" [a_args, a_funcname, (.int 1), (.int 2), a_obp, a_callbackp] h).1

theorem c_Objects_weakrefobject_c_parse_weakref_init_args_L460_thm : c_Objects_weakrefobject_c_parse_weakref_init_args_L460_spec := by unfold c_Objects_weakrefobject_c_parse_weakref_init_args_L460_spec c_Objects_weakrefobject_c_parse_weakref_init_args_L460_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:467-474` (`weakref___new__`). -/
def c_Objects_weakrefobject_c_weakref___new___L467_fn : CFunc :=
  { name := "weakref___new__"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 467
    lineEnd := 474
    params := ["type", "args", "kwargs"]
    body := (.seq (.assignLocal "callback" (.int 0)) (.seq (.ifElse (.call "parse_weakref_init_args" [(.str "__new__"), (.var "args"), (.var "kwargs"), (.unop .addr (.var "ob")), (.unop .addr (.var "callback"))]) (.ret (.call "get_or_create_weakref" [(.var "type"), (.var "ob"), (.var "callback")])) .nop) (.ret (.int 0)))) }

def c_Objects_weakrefobject_c_weakref___new___L467_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((defaultCEnv "parse_weakref_init_args" [(.str "__new__"), a_args, a_kwargs, (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).1).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref___new___L467_fn [a_type, a_args, a_kwargs] h = (defaultCEnv "get_or_create_weakref" [a_type, .null, (.int 0)] (defaultCEnv "parse_weakref_init_args" [(.str "__new__"), a_args, a_kwargs, (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).2).1)) ∧
    (((defaultCEnv "parse_weakref_init_args" [(.str "__new__"), a_args, a_kwargs, (evalUnOp .addr .null), (evalUnOp .addr (.int 0))] h).1).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_weakref___new___L467_fn [a_type, a_args, a_kwargs] h = (.int 0)))

theorem c_Objects_weakrefobject_c_weakref___new___L467_thm : c_Objects_weakrefobject_c_weakref___new___L467_spec := by unfold c_Objects_weakrefobject_c_weakref___new___L467_spec c_Objects_weakrefobject_c_weakref___new___L467_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:1016-1027` (`handle_callback`). -/
def c_Objects_weakrefobject_c_handle_callback_L1016_fn : CFunc :=
  { name := "handle_callback"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1016
    lineEnd := 1027
    params := ["ref", "callback"]
    body := (.seq (.callAssign "cbresult" "PyObject_CallOneArg" [(.var "callback"), (.var "ref")]) (.ifElse (.binop .eq (.var "cbresult") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while calling weakref callback %R"), (.var "callback")])) (.exprStmt (.call "Py_DECREF" [(.var "cbresult")])))) }

def c_Objects_weakrefobject_c_handle_callback_L1016_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal) (a_callback : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_handle_callback_L1016_fn [a_ref, a_callback] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored while calling weakref callback %R"), a_callback] (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).2).2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_handle_callback_L1016_fn [a_ref, a_callback] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored while calling weakref callback %R"), a_callback] (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_handle_callback_L1016_fn [a_ref, a_callback] h).fields = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).1] (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).2).2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_handle_callback_L1016_fn [a_ref, a_callback] h).exc = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).1] (defaultCEnv "PyObject_CallOneArg" [a_callback, a_ref] h).2).2).exc))

theorem c_Objects_weakrefobject_c_handle_callback_L1016_thm : c_Objects_weakrefobject_c_handle_callback_L1016_spec := by unfold c_Objects_weakrefobject_c_handle_callback_L1016_spec c_Objects_weakrefobject_c_handle_callback_L1016_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:1120-1125` (`PyUnstable_Object_ClearWeakRefsNoCallbacks`). -/
def c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn : CFunc :=
  { name := "PyUnstable_Object_ClearWeakRefsNoCallbacks"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1120
    lineEnd := 1125
    params := ["obj"]
    body := (.ifElse (.call "_PyType_SUPPORTS_WEAKREFS" [(.call "_Py_TYPE_impl" [(.var "obj")])]) (.exprStmt (.call "_PyWeakref_ClearWeakRefsNoCallbacks" [(.var "obj")])) .nop) }

def c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn [a_obj] h).fields = ((defaultCEnv "_PyWeakref_ClearWeakRefsNoCallbacks" [a_obj] (defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn [a_obj] h).exc = ((defaultCEnv "_PyWeakref_ClearWeakRefsNoCallbacks" [a_obj] (defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).2).exc)) ∧
    (((defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn [a_obj] h).fields = ((defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn [a_obj] h).exc = ((defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).exc))

theorem c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_thm : c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_spec := by unfold c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_spec c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:1161-1164` (`_PyWeakref_IsDead`). -/
def c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_fn : CFunc :=
  { name := "_PyWeakref_IsDead"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1161
    lineEnd := 1164
    params := ["weakref"]
    body := (.ret (.call "_PyWeakref_IS_DEAD" [(.var "weakref")])) }

def c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_spec : Prop :=
  ∀ (h : CHeap) (a_weakref : CVal),
    callCFuncRet c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_fn [a_weakref] h = (defaultCEnv "_PyWeakref_IS_DEAD" [a_weakref] h).1

theorem c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_thm : c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_spec := by unfold c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_spec c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_fn; c_wp

/-- Mirror of `Python/marshal.c:130-135` (`w_flush`). -/
def c_Python_marshal_c_w_flush_L130_fn : CFunc :=
  { name := "w_flush"
    pyFile := "Python/marshal.c"
    lineStart := 130
    lineEnd := 135
    params := ["p"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "fwrite" [(.field (.var "p") "buf"), (.int 1), (.binop .sub (.field (.var "p") "ptr") (.field (.var "p") "buf")), (.field (.var "p") "fp")])) (.assignField (.var "p") "ptr" (.field (.var "p") "buf")))) }

def c_Python_marshal_c_w_flush_L130_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (callCFuncHeap c_Python_marshal_c_w_flush_L130_fn [(.ptr o_p)] h).fields = (((defaultCEnv "fwrite" [(h.fields o_p "buf"), (.int 1), (evalBinOp .sub (h.fields o_p "ptr") (h.fields o_p "buf")), (h.fields o_p "fp")] h).2.setField o_p "ptr" ((defaultCEnv "fwrite" [(h.fields o_p "buf"), (.int 1), (evalBinOp .sub (h.fields o_p "ptr") (h.fields o_p "buf")), (h.fields o_p "fp")] h).2.fields o_p "buf"))).fields ∧
    (callCFuncHeap c_Python_marshal_c_w_flush_L130_fn [(.ptr o_p)] h).exc = (((defaultCEnv "fwrite" [(h.fields o_p "buf"), (.int 1), (evalBinOp .sub (h.fields o_p "ptr") (h.fields o_p "buf")), (h.fields o_p "fp")] h).2.setField o_p "ptr" ((defaultCEnv "fwrite" [(h.fields o_p "buf"), (.int 1), (evalBinOp .sub (h.fields o_p "ptr") (h.fields o_p "buf")), (h.fields o_p "fp")] h).2.fields o_p "buf"))).exc

theorem c_Python_marshal_c_w_flush_L130_thm : c_Python_marshal_c_w_flush_L130_spec := by unfold c_Python_marshal_c_w_flush_L130_spec c_Python_marshal_c_w_flush_L130_fn; c_wp

/-- Mirror of `Python/marshal.c:779-783` (`w_decref_entry`). -/
def c_Python_marshal_c_w_decref_entry_L779_fn : CFunc :=
  { name := "w_decref_entry"
    pyFile := "Python/marshal.c"
    lineStart := 779
    lineEnd := 783
    params := ["key"]
    body := (.seq (.assignLocal "entry_key" (.var "key")) (.exprStmt (.call "Py_XDECREF" [(.var "entry_key")]))) }

def c_Python_marshal_c_w_decref_entry_L779_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (callCFuncHeap c_Python_marshal_c_w_decref_entry_L779_fn [a_key] h).fields = ((defaultCEnv "Py_XDECREF" [a_key] h).2).fields ∧
    (callCFuncHeap c_Python_marshal_c_w_decref_entry_L779_fn [a_key] h).exc = ((defaultCEnv "Py_XDECREF" [a_key] h).2).exc

theorem c_Python_marshal_c_w_decref_entry_L779_thm : c_Python_marshal_c_w_decref_entry_L779_spec := by unfold c_Python_marshal_c_w_decref_entry_L779_spec c_Python_marshal_c_w_decref_entry_L779_fn; c_wp

/-- Mirror of `Python/marshal.c:962-975` (`r_short`). -/
def c_Python_marshal_c_r_short_L962_fn : CFunc :=
  { name := "r_short"
    pyFile := "Python/marshal.c"
    lineStart := 962
    lineEnd := 975
    params := ["p"]
    body := (.seq (.assignLocal "x" (.unop .neg (.int 1))) (.seq (.callAssign "buffer" "r_string" [(.int 2), (.var "p")]) (.seq (.ifElse (.binop .ne (.var "buffer") (.int 0)) (.seq (.assignLocal "x" (.index (.var "buffer") (.int 0))) (.seq (.assignLocal "x" (.binop .bor (.var "x") (.binop .shl (.index (.var "buffer") (.int 1)) (.int 8)))) (.assignLocal "x" (.binop .bor (.var "x") (.unop .neg (.binop .band (.var "x") (.int 32768))))))) .nop) (.ret (.var "x"))))) }

def c_Python_marshal_c_r_short_L962_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (((evalBinOp .ne (defaultCEnv "r_string" [(.int 2), a_p] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_marshal_c_r_short_L962_fn [a_p] h).fields = ((defaultCEnv "r_string" [(.int 2), a_p] h).2).fields ∧ (callCFuncHeap c_Python_marshal_c_r_short_L962_fn [a_p] h).exc = ((defaultCEnv "r_string" [(.int 2), a_p] h).2).exc)) ∧
    (((evalBinOp .ne (defaultCEnv "r_string" [(.int 2), a_p] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_short_L962_fn [a_p] h = (evalUnOp .neg (.int 1))))

theorem c_Python_marshal_c_r_short_L962_thm : c_Python_marshal_c_r_short_L962_spec := by unfold c_Python_marshal_c_r_short_L962_spec c_Python_marshal_c_r_short_L962_fn; c_wp

/-- Mirror of `Python/marshal.c:999-1008` (`r_long64`). -/
def c_Python_marshal_c_r_long64_L999_fn : CFunc :=
  { name := "r_long64"
    pyFile := "Python/marshal.c"
    lineStart := 999
    lineEnd := 1008
    params := ["p"]
    body := (.seq (.callAssign "buffer" "r_string" [(.int 8), (.var "p")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyLong_FromByteArray" [(.var "buffer"), (.int 8), (.int 1), (.int 1)])))) }

def c_Python_marshal_c_r_long64_L999_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (((evalBinOp .eq (defaultCEnv "r_string" [(.int 8), a_p] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_long64_L999_fn [a_p] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "r_string" [(.int 8), a_p] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_long64_L999_fn [a_p] h = (defaultCEnv "_PyLong_FromByteArray" [(defaultCEnv "r_string" [(.int 8), a_p] h).1, (.int 8), (.int 1), (.int 1)] (defaultCEnv "r_string" [(.int 8), a_p] h).2).1))

theorem c_Python_marshal_c_r_long64_L999_thm : c_Python_marshal_c_r_long64_L999_spec := by unfold c_Python_marshal_c_r_long64_L999_spec c_Python_marshal_c_r_long64_L999_fn; c_wp

/-- Mirror of `Python/marshal.c:1116-1122` (`r_float_bin`). -/
def c_Python_marshal_c_r_float_bin_L1116_fn : CFunc :=
  { name := "r_float_bin"
    pyFile := "Python/marshal.c"
    lineStart := 1116
    lineEnd := 1122
    params := ["p"]
    body := (.seq (.callAssign "buf" "r_string" [(.int 8), (.var "p")]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyFloat_Unpack8" [(.var "buf"), (.int 1)])))) }

def c_Python_marshal_c_r_float_bin_L1116_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (((evalBinOp .eq (defaultCEnv "r_string" [(.int 8), a_p] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_float_bin_L1116_fn [a_p] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "r_string" [(.int 8), a_p] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_float_bin_L1116_fn [a_p] h = (defaultCEnv "PyFloat_Unpack8" [(defaultCEnv "r_string" [(.int 8), a_p] h).1, (.int 1)] (defaultCEnv "r_string" [(.int 8), a_p] h).2).1))

theorem c_Python_marshal_c_r_float_bin_L1116_thm : c_Python_marshal_c_r_float_bin_L1116_spec := by unfold c_Python_marshal_c_r_float_bin_L1116_spec c_Python_marshal_c_r_float_bin_L1116_fn; c_wp

/-- Mirror of `Python/marshal.c:1147-1160` (`r_ref_reserve`). -/
def c_Python_marshal_c_r_ref_reserve_L1147_fn : CFunc :=
  { name := "r_ref_reserve"
    pyFile := "Python/marshal.c"
    lineStart := 1147
    lineEnd := 1160
    params := ["flag", "p"]
    body := (.ifElse (.var "flag") (.seq (.callAssign "idx" "PyList_GET_SIZE" [(.field (.var "p") "refs")]) (.seq (.ifElse (.binop .ge (.var "idx") (.int 2147483646)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "bad marshal data (index list too large)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "p") "refs"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "idx"))))) (.ret (.int 0))) }

def c_Python_marshal_c_r_ref_reserve_L1147_spec : Prop :=
  ∀ (h : CHeap) (a_flag : CVal) (o_p : Nat),
    ((a_flag).truthy = true → ((evalBinOp .ge (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).1 (.int 2147483646))).truthy = true → ((callCFuncHeap c_Python_marshal_c_r_ref_reserve_L1147_fn [a_flag, (.ptr o_p)] h).exc.isSome = true ∧ callCFuncRet c_Python_marshal_c_r_ref_reserve_L1147_fn [a_flag, (.ptr o_p)] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_flag).truthy = true → ((evalBinOp .ge (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).1 (.int 2147483646))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [((defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).2.fields o_p "refs"), (evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_ref_reserve_L1147_fn [a_flag, (.ptr o_p)] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_flag).truthy = true → ((evalBinOp .ge (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).1 (.int 2147483646))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [((defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).2.fields o_p "refs"), (evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_ref_reserve_L1147_fn [a_flag, (.ptr o_p)] h = (defaultCEnv "PyList_GET_SIZE" [(h.fields o_p "refs")] h).1)) ∧
    ((a_flag).truthy = false → (callCFuncRet c_Python_marshal_c_r_ref_reserve_L1147_fn [a_flag, (.ptr o_p)] h = (.int 0)))

theorem c_Python_marshal_c_r_ref_reserve_L1147_thm : c_Python_marshal_c_r_ref_reserve_L1147_spec := by unfold c_Python_marshal_c_r_ref_reserve_L1147_spec c_Python_marshal_c_r_ref_reserve_L1147_fn; c_wp

/-- Mirror of `Python/marshal.c:1171-1179` (`r_ref_insert`). -/
def c_Python_marshal_c_r_ref_insert_L1171_fn : CFunc :=
  { name := "r_ref_insert"
    pyFile := "Python/marshal.c"
    lineStart := 1171
    lineEnd := 1179
    params := ["o", "idx", "flag", "p"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "o") (.int 0)) (.var "flag")) (.seq (.assignLocal "tmp" (.index (.field (.field (.var "p") "refs") "ob_item") (.var "idx"))) (.seq (.exprStmt (.call "PyList_SET_ITEM" [(.field (.var "p") "refs"), (.var "idx"), (.call "_Py_NewRef" [(.var "o")])])) (.exprStmt (.call "Py_DECREF" [(.var "tmp")])))) .nop) (.ret (.var "o"))) }

def c_Python_marshal_c_r_ref_insert_L1171_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (i_idx : Int) (a_flag : CVal) (o_p : Nat),
    (((evalBinOp .and (evalBinOp .ne a_o (.int 0)) a_flag)).truthy = true → (callCFuncRet c_Python_marshal_c_r_ref_insert_L1171_fn [a_o, (.int i_idx), a_flag, (.ptr o_p)] h = a_o)) ∧
    (((evalBinOp .and (evalBinOp .ne a_o (.int 0)) a_flag)).truthy = false → (callCFuncRet c_Python_marshal_c_r_ref_insert_L1171_fn [a_o, (.int i_idx), a_flag, (.ptr o_p)] h = a_o))

theorem c_Python_marshal_c_r_ref_insert_L1171_thm : c_Python_marshal_c_r_ref_insert_L1171_spec := by unfold c_Python_marshal_c_r_ref_insert_L1171_spec c_Python_marshal_c_r_ref_insert_L1171_fn; c_wp

/-- Mirror of `Python/marshal.c:1186-1196` (`r_ref`). -/
def c_Python_marshal_c_r_ref_L1186_fn : CFunc :=
  { name := "r_ref"
    pyFile := "Python/marshal.c"
    lineStart := 1186
    lineEnd := 1196
    params := ["o", "flag", "p"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "p") "refs"), (.var "o")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "o")])) (.ret (.int 0))) .nop) (.ret (.var "o"))))) }

def c_Python_marshal_c_r_ref_L1186_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_flag : CVal) (o_p : Nat),
    (((evalBinOp .eq a_o (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_ref_L1186_fn [a_o, a_flag, (.ptr o_p)] h = (.int 0))) ∧
    (((evalBinOp .eq a_o (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [(h.fields o_p "refs"), a_o] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_ref_L1186_fn [a_o, a_flag, (.ptr o_p)] h = (.int 0))) ∧
    (((evalBinOp .eq a_o (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [(h.fields o_p "refs"), a_o] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_ref_L1186_fn [a_o, a_flag, (.ptr o_p)] h = a_o))

theorem c_Python_marshal_c_r_ref_L1186_thm : c_Python_marshal_c_r_ref_L1186_spec := by unfold c_Python_marshal_c_r_ref_L1186_spec c_Python_marshal_c_r_ref_L1186_fn; c_wp

/-- Mirror of `Python/marshal.c:1841-1852` (`getfilesize`). -/
def c_Python_marshal_c_getfilesize_L1841_fn : CFunc :=
  { name := "getfilesize"
    pyFile := "Python/marshal.c"
    lineStart := 1841
    lineEnd := 1852
    params := ["fp"]
    body := (.ifElse (.binop .ne (.call "_Py_fstat_noraise" [(.call "fileno" [(.var "fp")]), (.unop .addr (.var "st"))]) (.int 0)) (.ret (.unop .neg (.int 1))) (.ret (.field (.var "st") "st_size"))) }

def c_Python_marshal_c_getfilesize_L1841_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_fstat_noraise" [(defaultCEnv "fileno" [a_fp] h).1, (evalUnOp .addr .null)] (defaultCEnv "fileno" [a_fp] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_getfilesize_L1841_fn [a_fp] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_fstat_noraise" [(defaultCEnv "fileno" [a_fp] h).1, (evalUnOp .addr .null)] (defaultCEnv "fileno" [a_fp] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_getfilesize_L1841_fn [a_fp] h = (match .null with | CVal.ptr o => (defaultCEnv "_Py_fstat_noraise" [(defaultCEnv "fileno" [a_fp] h).1, (evalUnOp .addr .null)] (defaultCEnv "fileno" [a_fp] h).2).2.fields o "st_size" | v => CVal.opaque "field:st_size" [v])))

theorem c_Python_marshal_c_getfilesize_L1841_thm : c_Python_marshal_c_getfilesize_L1841_spec := by unfold c_Python_marshal_c_getfilesize_L1841_spec c_Python_marshal_c_getfilesize_L1841_fn; c_wp

/-- Mirror of `Python/marshal.c:1986-1989` (`PyMarshal_WriteObjectToString`). -/
def c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_fn : CFunc :=
  { name := "PyMarshal_WriteObjectToString"
    pyFile := "Python/marshal.c"
    lineStart := 1986
    lineEnd := 1989
    params := ["x", "version"]
    body := (.ret (.call "_PyMarshal_WriteObjectToString" [(.var "x"), (.var "version"), (.int 1)])) }

def c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_version : CVal),
    callCFuncRet c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_fn [a_x, a_version] h = (defaultCEnv "_PyMarshal_WriteObjectToString" [a_x, a_version, (.int 1)] h).1

theorem c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_thm : c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_spec := by unfold c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_spec c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_fn; c_wp

/-- Mirror of `Python/marshal.c:2112-2117` (`marshal_dumps_impl`). -/
def c_Python_marshal_c_marshal_dumps_impl_L2112_fn : CFunc :=
  { name := "marshal_dumps_impl"
    pyFile := "Python/marshal.c"
    lineStart := 2112
    lineEnd := 2117
    params := ["module", "value", "version", "allow_code"]
    body := (.ret (.call "_PyMarshal_WriteObjectToString" [(.var "value"), (.var "version"), (.var "allow_code")])) }

def c_Python_marshal_c_marshal_dumps_impl_L2112_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_value : CVal) (a_version : CVal) (a_allow_code : CVal),
    callCFuncRet c_Python_marshal_c_marshal_dumps_impl_L2112_fn [a_module, a_value, a_version, a_allow_code] h = (defaultCEnv "_PyMarshal_WriteObjectToString" [a_value, a_version, a_allow_code] h).1

theorem c_Python_marshal_c_marshal_dumps_impl_L2112_thm : c_Python_marshal_c_marshal_dumps_impl_L2112_spec := by unfold c_Python_marshal_c_marshal_dumps_impl_L2112_spec c_Python_marshal_c_marshal_dumps_impl_L2112_fn; c_wp

/-- Mirror of `Python/marshal.c:2220-2223` (`PyMarshal_Init`). -/
def c_Python_marshal_c_PyMarshal_Init_L2220_fn : CFunc :=
  { name := "PyMarshal_Init"
    pyFile := "Python/marshal.c"
    lineStart := 2220
    lineEnd := 2223
    params := []
    body := (.ret (.call "PyModuleDef_Init" [(.unop .addr (.var "marshalmodule"))])) }

def c_Python_marshal_c_PyMarshal_Init_L2220_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_marshal_c_PyMarshal_Init_L2220_fn [] h = (defaultCEnv "PyModuleDef_Init" [(evalUnOp .addr .null)] h).1

theorem c_Python_marshal_c_PyMarshal_Init_L2220_thm : c_Python_marshal_c_PyMarshal_Init_L2220_spec := by unfold c_Python_marshal_c_PyMarshal_Init_L2220_spec c_Python_marshal_c_PyMarshal_Init_L2220_fn; c_wp

/-- Mirror of `Modules/timemodule.c:91-96` (`get_time_state`). -/
def c_Modules_timemodule_c_get_time_state_L91_fn : CFunc :=
  { name := "get_time_state"
    pyFile := "Modules/timemodule.c"
    lineStart := 91
    lineEnd := 96
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_timemodule_c_get_time_state_L91_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_timemodule_c_get_time_state_L91_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules_timemodule_c_get_time_state_L91_thm : c_Modules_timemodule_c_get_time_state_L91_spec := by unfold c_Modules_timemodule_c_get_time_state_L91_spec c_Modules_timemodule_c_get_time_state_L91_fn; c_wp

/-- Mirror of `Modules/timemodule.c:100-104` (`_PyFloat_FromPyTime`). -/
def c_Modules_timemodule_c__PyFloat_FromPyTime_L100_fn : CFunc :=
  { name := "_PyFloat_FromPyTime"
    pyFile := "Modules/timemodule.c"
    lineStart := 100
    lineEnd := 104
    params := ["t"]
    body := (.seq (.callAssign "d" "PyTime_AsSecondsDouble" [(.var "t")]) (.ret (.call "PyFloat_FromDouble" [(.var "d")]))) }

def c_Modules_timemodule_c__PyFloat_FromPyTime_L100_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal),
    callCFuncRet c_Modules_timemodule_c__PyFloat_FromPyTime_L100_fn [a_t] h = (defaultCEnv "PyFloat_FromDouble" [(defaultCEnv "PyTime_AsSecondsDouble" [a_t] h).1] (defaultCEnv "PyTime_AsSecondsDouble" [a_t] h).2).1

theorem c_Modules_timemodule_c__PyFloat_FromPyTime_L100_thm : c_Modules_timemodule_c__PyFloat_FromPyTime_L100_spec := by unfold c_Modules_timemodule_c__PyFloat_FromPyTime_L100_spec c_Modules_timemodule_c__PyFloat_FromPyTime_L100_fn; c_wp

/-- Mirror of `Modules/timemodule.c:108-115` (`time_time`). -/
def c_Modules_timemodule_c_time_time_L108_fn : CFunc :=
  { name := "time_time"
    pyFile := "Modules/timemodule.c"
    lineStart := 108
    lineEnd := 115
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_Time" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFloat_FromPyTime" [(.var "t")]))) }

def c_Modules_timemodule_c_time_time_L108_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_time_L108_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_time_L108_fn [a_self, a_unused] h = (defaultCEnv "_PyFloat_FromPyTime" [.null] (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_time_L108_thm : c_Modules_timemodule_c_time_time_L108_spec := by unfold c_Modules_timemodule_c_time_time_L108_spec c_Modules_timemodule_c_time_time_L108_fn; c_wp

/-- Mirror of `Modules/timemodule.c:125-132` (`time_time_ns`). -/
def c_Modules_timemodule_c_time_time_ns_L125_fn : CFunc :=
  { name := "time_time_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 125
    lineEnd := 132
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_Time" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")]))) }

def c_Modules_timemodule_c_time_time_ns_L125_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_time_ns_L125_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_time_ns_L125_fn [a_self, a_unused] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "PyTime_Time" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_time_ns_L125_thm : c_Modules_timemodule_c_time_time_ns_L125_spec := by unfold c_Modules_timemodule_c_time_time_ns_L125_spec c_Modules_timemodule_c_time_time_ns_L125_fn; c_wp

/-- Mirror of `Modules/timemodule.c:228-238` (`time_clock_gettime_impl`). -/
def c_Modules_timemodule_c_time_clock_gettime_impl_L228_fn : CFunc :=
  { name := "time_clock_gettime_impl"
    pyFile := "Modules/timemodule.c"
    lineStart := 228
    lineEnd := 238
    params := ["module", "clk_id"]
    body := (.seq (.callAssign "ret" "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "tp"))]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.ret (.call "PyFloat_FromDouble" [(.binop .add (.field (.var "tp") "tv_sec") (.binop .mul (.field (.var "tp") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))])))) }

def c_Modules_timemodule_c_time_clock_gettime_impl_L228_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_clk_id : CVal),
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_gettime_impl_L228_fn [a_module, a_clk_id] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clock_gettime_impl_L228_fn [a_module, a_clk_id] h = (defaultCEnv "PyFloat_FromDouble" [(evalBinOp .add (match .null with | CVal.ptr o => (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2.fields o "tv_sec" | v => CVal.opaque "field:tv_sec" [v]) (evalBinOp .mul (match .null with | CVal.ptr o => (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2.fields o "tv_nsec" | v => CVal.opaque "field:tv_nsec" [v]) (.opaque "float_1.0000000000000001E-9" [])))] (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_clock_gettime_impl_L228_thm : c_Modules_timemodule_c_time_clock_gettime_impl_L228_spec := by unfold c_Modules_timemodule_c_time_clock_gettime_impl_L228_spec c_Modules_timemodule_c_time_clock_gettime_impl_L228_fn; c_wp

/-- Mirror of `Modules/timemodule.c:250-265` (`time_clock_gettime_ns_impl`). -/
def c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_fn : CFunc :=
  { name := "time_clock_gettime_ns_impl"
    pyFile := "Modules/timemodule.c"
    lineStart := 250
    lineEnd := 265
    params := ["module", "clk_id"]
    body := (.seq (.callAssign "ret" "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimespec" [(.unop .addr (.var "t")), (.unop .addr (.var "ts"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")]))))) }

def c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_clk_id : CVal),
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_fn [a_module, a_clk_id] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyTime_FromTimespec" [(evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_fn [a_module, a_clk_id] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyTime_FromTimespec" [(evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_fn [a_module, a_clk_id] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "_PyTime_FromTimespec" [(evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "clock_gettime" [a_clk_id, (evalUnOp .addr .null)] h).2).2).1))

theorem c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_thm : c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_spec := by unfold c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_spec c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_fn; c_wp

/-- Mirror of `Modules/timemodule.c:367-385` (`time_pthread_getcpuclockid`). -/
def c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_fn : CFunc :=
  { name := "time_pthread_getcpuclockid"
    pyFile := "Modules/timemodule.c"
    lineStart := 367
    lineEnd := 385
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "k:pthread_getcpuclockid"), (.unop .addr (.var "thread_id"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "err" "pthread_getcpuclockid" [(.var "thread_id"), (.unop .addr (.var "clk_id"))]) (.seq (.ifElse (.var "err") (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0)))) .nop) (.ret (.call "PyLong_FromLong" [(.var "clk_id")]))))) }

def c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "pthread_getcpuclockid" [.null, (evalUnOp .addr .null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).2).1).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "pthread_getcpuclockid" [.null, (evalUnOp .addr .null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).2).1).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_fn [a_self, a_args] h = (defaultCEnv "PyLong_FromLong" [.null] (defaultCEnv "pthread_getcpuclockid" [.null, (evalUnOp .addr .null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "k:pthread_getcpuclockid"), (evalUnOp .addr .null)] h).2).2).1))

theorem c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_thm : c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_spec := by unfold c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_spec c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1603-1610` (`time_thread_time`). -/
def c_Modules_timemodule_c_time_thread_time_L1603_fn : CFunc :=
  { name := "time_thread_time"
    pyFile := "Modules/timemodule.c"
    lineStart := 1603
    lineEnd := 1610
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyTime_GetThreadTimeWithInfo" [(.unop .addr (.var "t")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFloat_FromPyTime" [(.var "t")]))) }

def c_Modules_timemodule_c_time_thread_time_L1603_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_thread_time_L1603_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_thread_time_L1603_fn [a_self, a_unused] h = (defaultCEnv "_PyFloat_FromPyTime" [.null] (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).2).1))

theorem c_Modules_timemodule_c_time_thread_time_L1603_thm : c_Modules_timemodule_c_time_thread_time_L1603_spec := by unfold c_Modules_timemodule_c_time_thread_time_L1603_spec c_Modules_timemodule_c_time_thread_time_L1603_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1618-1625` (`time_thread_time_ns`). -/
def c_Modules_timemodule_c_time_thread_time_ns_L1618_fn : CFunc :=
  { name := "time_thread_time_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 1618
    lineEnd := 1625
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyTime_GetThreadTimeWithInfo" [(.unop .addr (.var "t")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")]))) }

def c_Modules_timemodule_c_time_thread_time_ns_L1618_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_thread_time_ns_L1618_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_thread_time_ns_L1618_fn [a_self, a_unused] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "_PyTime_GetThreadTimeWithInfo" [(evalUnOp .addr .null), (.int 0)] h).2).1))

theorem c_Modules_timemodule_c_time_thread_time_ns_L1618_thm : c_Modules_timemodule_c_time_thread_time_ns_L1618_spec := by unfold c_Modules_timemodule_c_time_thread_time_ns_L1618_spec c_Modules_timemodule_c_time_thread_time_ns_L1618_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1781-1788` (`get_gmtoff`). -/
def c_Modules_timemodule_c_get_gmtoff_L1781_fn : CFunc :=
  { name := "get_gmtoff"
    pyFile := "Modules/timemodule.c"
    lineStart := 1781
    lineEnd := 1788
    params := ["t", "p"]
    body := (.ret (.field (.var "p") "tm_gmtoff")) }

def c_Modules_timemodule_c_get_gmtoff_L1781_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (o_p : Nat),
    callCFuncRet c_Modules_timemodule_c_get_gmtoff_L1781_fn [a_t, (.ptr o_p)] h = (h.fields o_p "tm_gmtoff")

theorem c_Modules_timemodule_c_get_gmtoff_L1781_thm : c_Modules_timemodule_c_get_gmtoff_L1781_spec := by unfold c_Modules_timemodule_c_get_gmtoff_L1781_spec c_Modules_timemodule_c_get_gmtoff_L1781_fn; c_wp

/-- Mirror of `Modules/timemodule.c:2191-2194` (`time_module_free`). -/
def c_Modules_timemodule_c_time_module_free_L2191_fn : CFunc :=
  { name := "time_module_free"
    pyFile := "Modules/timemodule.c"
    lineStart := 2191
    lineEnd := 2194
    params := ["module"]
    body := (.exprStmt (.call "time_module_clear" [(.var "module")])) }

def c_Modules_timemodule_c_time_module_free_L2191_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_timemodule_c_time_module_free_L2191_fn [a_module] h).fields = ((defaultCEnv "time_module_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_timemodule_c_time_module_free_L2191_fn [a_module] h).exc = ((defaultCEnv "time_module_clear" [a_module] h).2).exc

theorem c_Modules_timemodule_c_time_module_free_L2191_thm : c_Modules_timemodule_c_time_module_free_L2191_spec := by unfold c_Modules_timemodule_c_time_module_free_L2191_spec c_Modules_timemodule_c_time_module_free_L2191_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-ClearRef-L133"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["_PyWeakref_ClearRef"]
    statement := "_PyWeakref_ClearRef satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/weakrefobject.c:133-138"
    status := .proven
    prop := ``c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_spec
    thm := some ``c_Objects_weakrefobject_c__PyWeakref_ClearRef_L133_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-hash-lock-held-L190"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref_hash_lock_held"]
    statement := "weakref_hash_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:190-202"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_spec
    thm := some ``c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-hash-L205"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref_hash"]
    statement := "weakref_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:205-213"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref_hash_L205_spec
    thm := some ``c_Objects_weakrefobject_c_weakref_hash_L205_thm },
  { id := "c-wp-Objects-weakrefobject-c-is-basic-ref-L360"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["is_basic_ref"]
    statement := "is_basic_ref satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:360-363"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_is_basic_ref_L360_spec
    thm := some ``c_Objects_weakrefobject_c_is_basic_ref_L360_thm },
  { id := "c-wp-Objects-weakrefobject-c-is-basic-proxy-L366"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["is_basic_proxy"]
    statement := "is_basic_proxy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:366-369"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_is_basic_proxy_L366_spec
    thm := some ``c_Objects_weakrefobject_c_is_basic_proxy_L366_thm },
  { id := "c-wp-Objects-weakrefobject-c-is-basic-ref-or-proxy-L372"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["is_basic_ref_or_proxy"]
    statement := "is_basic_ref_or_proxy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:372-375"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_spec
    thm := some ``c_Objects_weakrefobject_c_is_basic_ref_or_proxy_L372_thm },
  { id := "c-wp-Objects-weakrefobject-c-allocate-weakref-L404"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["allocate_weakref"]
    statement := "allocate_weakref satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:404-412"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_allocate_weakref_L404_spec
    thm := some ``c_Objects_weakrefobject_c_allocate_weakref_L404_thm },
  { id := "c-wp-Objects-weakrefobject-c-parse-weakref-init-args-L460"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["parse_weakref_init_args"]
    statement := "parse_weakref_init_args satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:460-464"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_parse_weakref_init_args_L460_spec
    thm := some ``c_Objects_weakrefobject_c_parse_weakref_init_args_L460_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-new-L467"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref___new__"]
    statement := "weakref___new__ satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:467-474"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref___new___L467_spec
    thm := some ``c_Objects_weakrefobject_c_weakref___new___L467_thm },
  { id := "c-wp-Objects-weakrefobject-c-handle-callback-L1016"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["handle_callback"]
    statement := "handle_callback satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:1016-1027"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_handle_callback_L1016_spec
    thm := some ``c_Objects_weakrefobject_c_handle_callback_L1016_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyUnstable-Object-ClearWeakRefsNoCallbacks-L1120"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyUnstable_Object_ClearWeakRefsNoCallbacks"]
    statement := "PyUnstable_Object_ClearWeakRefsNoCallbacks satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:1120-1125"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_spec
    thm := some ``c_Objects_weakrefobject_c_PyUnstable_Object_ClearWeakRefsNoCallbacks_L1120_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-IsDead-L1161"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["_PyWeakref_IsDead"]
    statement := "_PyWeakref_IsDead satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:1161-1164"
    status := .proven
    prop := ``c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_spec
    thm := some ``c_Objects_weakrefobject_c__PyWeakref_IsDead_L1161_thm },
  { id := "c-wp-Python-marshal-c-w-flush-L130"
    pyFile := "Python/marshal.c"
    pyFns := ["w_flush"]
    statement := "w_flush satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/marshal.c:130-135"
    status := .proven
    prop := ``c_Python_marshal_c_w_flush_L130_spec
    thm := some ``c_Python_marshal_c_w_flush_L130_thm },
  { id := "c-wp-Python-marshal-c-w-decref-entry-L779"
    pyFile := "Python/marshal.c"
    pyFns := ["w_decref_entry"]
    statement := "w_decref_entry satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/marshal.c:779-783"
    status := .proven
    prop := ``c_Python_marshal_c_w_decref_entry_L779_spec
    thm := some ``c_Python_marshal_c_w_decref_entry_L779_thm },
  { id := "c-wp-Python-marshal-c-r-short-L962"
    pyFile := "Python/marshal.c"
    pyFns := ["r_short"]
    statement := "r_short satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:962-975"
    status := .proven
    prop := ``c_Python_marshal_c_r_short_L962_spec
    thm := some ``c_Python_marshal_c_r_short_L962_thm },
  { id := "c-wp-Python-marshal-c-r-long64-L999"
    pyFile := "Python/marshal.c"
    pyFns := ["r_long64"]
    statement := "r_long64 satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:999-1008"
    status := .proven
    prop := ``c_Python_marshal_c_r_long64_L999_spec
    thm := some ``c_Python_marshal_c_r_long64_L999_thm },
  { id := "c-wp-Python-marshal-c-r-float-bin-L1116"
    pyFile := "Python/marshal.c"
    pyFns := ["r_float_bin"]
    statement := "r_float_bin satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:1116-1122"
    status := .proven
    prop := ``c_Python_marshal_c_r_float_bin_L1116_spec
    thm := some ``c_Python_marshal_c_r_float_bin_L1116_thm },
  { id := "c-wp-Python-marshal-c-r-ref-reserve-L1147"
    pyFile := "Python/marshal.c"
    pyFns := ["r_ref_reserve"]
    statement := "r_ref_reserve satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/marshal.c:1147-1160"
    status := .proven
    prop := ``c_Python_marshal_c_r_ref_reserve_L1147_spec
    thm := some ``c_Python_marshal_c_r_ref_reserve_L1147_thm },
  { id := "c-wp-Python-marshal-c-r-ref-insert-L1171"
    pyFile := "Python/marshal.c"
    pyFns := ["r_ref_insert"]
    statement := "r_ref_insert satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:1171-1179"
    status := .proven
    prop := ``c_Python_marshal_c_r_ref_insert_L1171_spec
    thm := some ``c_Python_marshal_c_r_ref_insert_L1171_thm },
  { id := "c-wp-Python-marshal-c-r-ref-L1186"
    pyFile := "Python/marshal.c"
    pyFns := ["r_ref"]
    statement := "r_ref satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/marshal.c:1186-1196"
    status := .proven
    prop := ``c_Python_marshal_c_r_ref_L1186_spec
    thm := some ``c_Python_marshal_c_r_ref_L1186_thm },
  { id := "c-wp-Python-marshal-c-getfilesize-L1841"
    pyFile := "Python/marshal.c"
    pyFns := ["getfilesize"]
    statement := "getfilesize satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:1841-1852"
    status := .proven
    prop := ``c_Python_marshal_c_getfilesize_L1841_spec
    thm := some ``c_Python_marshal_c_getfilesize_L1841_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-WriteObjectToString-L1986"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_WriteObjectToString"]
    statement := "PyMarshal_WriteObjectToString satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/marshal.c:1986-1989"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_spec
    thm := some ``c_Python_marshal_c_PyMarshal_WriteObjectToString_L1986_thm },
  { id := "c-wp-Python-marshal-c-marshal-dumps-impl-L2112"
    pyFile := "Python/marshal.c"
    pyFns := ["marshal_dumps_impl"]
    statement := "marshal_dumps_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/marshal.c:2112-2117"
    status := .proven
    prop := ``c_Python_marshal_c_marshal_dumps_impl_L2112_spec
    thm := some ``c_Python_marshal_c_marshal_dumps_impl_L2112_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-Init-L2220"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_Init"]
    statement := "PyMarshal_Init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/marshal.c:2220-2223"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_Init_L2220_spec
    thm := some ``c_Python_marshal_c_PyMarshal_Init_L2220_thm },
  { id := "c-wp-Modules-timemodule-c-get-time-state-L91"
    pyFile := "Modules/timemodule.c"
    pyFns := ["get_time_state"]
    statement := "get_time_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/timemodule.c:91-96"
    status := .proven
    prop := ``c_Modules_timemodule_c_get_time_state_L91_spec
    thm := some ``c_Modules_timemodule_c_get_time_state_L91_thm },
  { id := "c-wp-Modules-timemodule-c-PyFloat-FromPyTime-L100"
    pyFile := "Modules/timemodule.c"
    pyFns := ["_PyFloat_FromPyTime"]
    statement := "_PyFloat_FromPyTime satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/timemodule.c:100-104"
    status := .proven
    prop := ``c_Modules_timemodule_c__PyFloat_FromPyTime_L100_spec
    thm := some ``c_Modules_timemodule_c__PyFloat_FromPyTime_L100_thm },
  { id := "c-wp-Modules-timemodule-c-time-time-L108"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_time"]
    statement := "time_time satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:108-115"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_time_L108_spec
    thm := some ``c_Modules_timemodule_c_time_time_L108_thm },
  { id := "c-wp-Modules-timemodule-c-time-time-ns-L125"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_time_ns"]
    statement := "time_time_ns satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:125-132"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_time_ns_L125_spec
    thm := some ``c_Modules_timemodule_c_time_time_ns_L125_thm },
  { id := "c-wp-Modules-timemodule-c-time-clock-gettime-impl-L228"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clock_gettime_impl"]
    statement := "time_clock_gettime_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:228-238"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clock_gettime_impl_L228_spec
    thm := some ``c_Modules_timemodule_c_time_clock_gettime_impl_L228_thm },
  { id := "c-wp-Modules-timemodule-c-time-clock-gettime-ns-impl-L250"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clock_gettime_ns_impl"]
    statement := "time_clock_gettime_ns_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:250-265"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_spec
    thm := some ``c_Modules_timemodule_c_time_clock_gettime_ns_impl_L250_thm },
  { id := "c-wp-Modules-timemodule-c-time-pthread-getcpuclockid-L367"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_pthread_getcpuclockid"]
    statement := "time_pthread_getcpuclockid satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:367-385"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_spec
    thm := some ``c_Modules_timemodule_c_time_pthread_getcpuclockid_L367_thm },
  { id := "c-wp-Modules-timemodule-c-time-thread-time-L1603"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_thread_time"]
    statement := "time_thread_time satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1603-1610"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_thread_time_L1603_spec
    thm := some ``c_Modules_timemodule_c_time_thread_time_L1603_thm },
  { id := "c-wp-Modules-timemodule-c-time-thread-time-ns-L1618"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_thread_time_ns"]
    statement := "time_thread_time_ns satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1618-1625"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_thread_time_ns_L1618_spec
    thm := some ``c_Modules_timemodule_c_time_thread_time_ns_L1618_thm },
  { id := "c-wp-Modules-timemodule-c-get-gmtoff-L1781"
    pyFile := "Modules/timemodule.c"
    pyFns := ["get_gmtoff"]
    statement := "get_gmtoff satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/timemodule.c:1781-1788"
    status := .proven
    prop := ``c_Modules_timemodule_c_get_gmtoff_L1781_spec
    thm := some ``c_Modules_timemodule_c_get_gmtoff_L1781_thm },
  { id := "c-wp-Modules-timemodule-c-time-module-free-L2191"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_module_free"]
    statement := "time_module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/timemodule.c:2191-2194"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_module_free_L2191_spec
    thm := some ``c_Modules_timemodule_c_time_module_free_L2191_thm }
]

end PyLean.CWP.CWave7b
