import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:8430-8461` (`object___reduce_ex___impl`). -/
def c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn : CFunc :=
  { name := "object___reduce_ex___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 8430
    lineEnd := 8461
    params := ["self", "protocol"]
    body := (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__reduce__" [])), (.unop .addr (.var "reduce"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "reduce") (.int 0)) (.seq (.callAssign "cls" "_Py_TYPE_impl" [(.var "self")]) (.seq (.callAssign "clsreduce" "PyObject_GetAttr" [(.var "cls"), (.unop .addr (.opaque "_Py_ID:__reduce__" []))]) (.seq (.ifElse (.binop .eq (.var "clsreduce") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "reduce")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "override" (.binop .ne (.var "clsreduce") (.field (.field (.var "interp") "cached_objects") "objreduce"))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "clsreduce")])) (.ifElse (.var "override") (.seq (.callAssign "res" "_PyObject_CallNoArgs" [(.var "reduce")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "reduce")])) (.ret (.var "res")))) (.exprStmt (.call "Py_DECREF" [(.var "reduce")]))))))))) .nop) (.ret (.call "_common_reduce" [(.var "self"), (.var "protocol")])))) }

def c_Objects_typeobject_c_object___reduce_ex___impl_L8430_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_protocol : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn [a_self, a_protocol] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" []))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn [a_self, a_protocol] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" []))] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GET" [] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "_PyObject_CallNoArgs" [CVal.null] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (fieldVal s_4.2 (fieldVal s_4.2 s_4.1 "cached_objects") "objreduce"))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn [a_self, a_protocol] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__reduce__" []))] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GET" [] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [CVal.null] s_5.2; let s_7 := defaultCEnv "_common_reduce" [a_self, a_protocol] s_6.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (fieldVal s_4.2 (fieldVal s_4.2 s_4.1 "cached_objects") "objreduce"))).truthy = false → (callCFuncRet c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn [a_self, a_protocol] h = s_7.1)))

theorem c_Objects_typeobject_c_object___reduce_ex___impl_L8430_thm : c_Objects_typeobject_c_object___reduce_ex___impl_L8430_spec := by unfold c_Objects_typeobject_c_object___reduce_ex___impl_L8430_spec c_Objects_typeobject_c_object___reduce_ex___impl_L8430_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:8732-8745` (`type_add_methods`). -/
def c_Objects_typeobject_c_type_add_methods_L8732_fn (fuel : Nat) : CFunc :=
  { name := "type_add_methods"
    pyFile := "Objects/typeobject.c"
    lineStart := 8732
    lineEnd := 8745
    params := ["type"]
    body := (.seq (.assignLocal "meth" (.field (.var "type") "tp_methods")) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.field (.var "meth") "ml_name") (.int 0)) (.seq (.ifElse (.binop .lt (.call "type_add_method" [(.var "type"), (.var "meth")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "meth" (.binop .add (.var "meth") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_add_methods_L8732_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat),
    (((evalBinOp .eq (h.fields o_type "tp_methods") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_methods_L8732_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_type "tp_methods") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_type "tp_methods") "ml_name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_methods_L8732_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "type_add_method" [(CVal.ptr o_type), (h.fields o_type "tp_methods")] h; (((evalBinOp .eq (h.fields o_type "tp_methods") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_type "tp_methods") "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_methods_L8732_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "type_add_method" [(CVal.ptr o_type), (h.fields o_type "tp_methods")] h; (((evalBinOp .eq (h.fields o_type "tp_methods") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_type "tp_methods") "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (h.fields o_type "tp_methods") (CVal.int 1)) "ml_name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_methods_L8732_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_add_methods_L8732_thm : c_Objects_typeobject_c_type_add_methods_L8732_spec := by unfold c_Objects_typeobject_c_type_add_methods_L8732_spec c_Objects_typeobject_c_type_add_methods_L8732_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:8749-8769` (`type_add_members`). -/
def c_Objects_typeobject_c_type_add_members_L8749_fn (fuel : Nat) : CFunc :=
  { name := "type_add_members"
    pyFile := "Objects/typeobject.c"
    lineStart := 8749
    lineEnd := 8769
    params := ["type"]
    body := (.seq (.assignLocal "memb" (.field (.var "type") "tp_members")) (.seq (.ifElse (.binop .eq (.var "memb") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.field (.var "memb") "name") (.int 0)) (.seq (.seq (.callAssign "descr" "PyDescr_NewMember" [(.var "type"), (.var "memb")]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetDefaultRef" [(.var "dict"), (.field (.var "descr") "d_name"), (.var "descr"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "descr")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "descr")]))))) (.assignLocal "memb" (.binop .add (.var "memb") (.int 1)))))) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_add_members_L8749_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat),
    (((evalBinOp .eq (h.fields o_type "tp_members") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_members_L8749_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; (((evalBinOp .eq (h.fields o_type "tp_members") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_members") "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_members_L8749_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewMember" [(CVal.ptr o_type), (h.fields o_type "tp_members")] s_1.2; (((evalBinOp .eq (h.fields o_type "tp_members") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_members") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_members_L8749_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewMember" [(CVal.ptr o_type), (h.fields o_type "tp_members")] s_1.2; let s_3 := defaultCEnv "PyDict_SetDefaultRef" [s_1.1, (fieldVal s_2.2 s_2.1 "d_name"), s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .eq (h.fields o_type "tp_members") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_members") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_members_L8749_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewMember" [(CVal.ptr o_type), (h.fields o_type "tp_members")] s_1.2; let s_3 := defaultCEnv "PyDict_SetDefaultRef" [s_1.1, (fieldVal s_2.2 s_2.1 "d_name"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_2.1] s_3.2; (((evalBinOp .eq (h.fields o_type "tp_members") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_members") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 (evalBinOp .add (h.fields o_type "tp_members") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_members_L8749_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_add_members_L8749_thm : c_Objects_typeobject_c_type_add_members_L8749_spec := by unfold c_Objects_typeobject_c_type_add_members_L8749_spec c_Objects_typeobject_c_type_add_members_L8749_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:8773-8794` (`type_add_getset`). -/
def c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel : Nat) : CFunc :=
  { name := "type_add_getset"
    pyFile := "Objects/typeobject.c"
    lineStart := 8773
    lineEnd := 8794
    params := ["type"]
    body := (.seq (.assignLocal "gsp" (.field (.var "type") "tp_getset")) (.seq (.ifElse (.binop .eq (.var "gsp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.field (.var "gsp") "name") (.int 0)) (.seq (.seq (.callAssign "descr" "PyDescr_NewGetSet" [(.var "type"), (.var "gsp")]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetDefaultRef" [(.var "dict"), (.field (.var "descr") "d_name"), (.var "descr"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "descr")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "descr")]))))) (.assignLocal "gsp" (.binop .add (.var "gsp") (.int 1)))))) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_add_getset_L8773_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat),
    (((evalBinOp .eq (h.fields o_type "tp_getset") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; (((evalBinOp .eq (h.fields o_type "tp_getset") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_getset") "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (h.fields o_type "tp_getset")] s_1.2; (((evalBinOp .eq (h.fields o_type "tp_getset") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_getset") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (h.fields o_type "tp_getset")] s_1.2; let s_3 := defaultCEnv "PyDict_SetDefaultRef" [s_1.1, (fieldVal s_2.2 s_2.1 "d_name"), s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .eq (h.fields o_type "tp_getset") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_getset") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (h.fields o_type "tp_getset")] s_1.2; let s_3 := defaultCEnv "PyDict_SetDefaultRef" [s_1.1, (fieldVal s_2.2 s_2.1 "d_name"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_2.1] s_3.2; (((evalBinOp .eq (h.fields o_type "tp_getset") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_type "tp_getset") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 (evalBinOp .add (h.fields o_type "tp_getset") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_add_getset_L8773_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_add_getset_L8773_thm : c_Objects_typeobject_c_type_add_getset_L8773_spec := by unfold c_Objects_typeobject_c_type_add_getset_L8773_spec c_Objects_typeobject_c_type_add_getset_L8773_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:8865-8875` (`overrides_hash`). -/
def c_Objects_typeobject_c_overrides_hash_L8865_fn : CFunc :=
  { name := "overrides_hash"
    pyFile := "Objects/typeobject.c"
    lineStart := 8865
    lineEnd := 8875
    params := ["type"]
    body := (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__eq__" []))]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__hash__" []))]) .nop) (.ret (.var "r")))))) }

def c_Objects_typeobject_c_overrides_hash_L8865_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__eq__" []))] s_1.2; let s_3 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__hash__" []))] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_overrides_hash_L8865_fn [a_type] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__eq__" []))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_overrides_hash_L8865_fn [a_type] h = s_2.1)))

theorem c_Objects_typeobject_c_overrides_hash_L8865_thm : c_Objects_typeobject_c_overrides_hash_L8865_spec := by unfold c_Objects_typeobject_c_overrides_hash_L8865_spec c_Objects_typeobject_c_overrides_hash_L8865_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9238-9257` (`type_ready_fill_dict`). -/
def c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn : CFunc :=
  { name := "type_ready_fill_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 9238
    lineEnd := 9257
    params := ["type"]
    body := (.seq (.ifElse (.binop .lt (.call "add_operators" [(.var "type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "type_add_methods" [(.var "type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "type_add_members" [(.var "type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "type_add_getset" [(.var "type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "type_dict_set_doc" [(.var "type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_type_ready_fill_dict_L9238_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "add_operators" [a_type] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_operators" [a_type] h; let s_2 := defaultCEnv "type_add_methods" [a_type] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_operators" [a_type] h; let s_2 := defaultCEnv "type_add_methods" [a_type] s_1.2; let s_3 := defaultCEnv "type_add_members" [a_type] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_operators" [a_type] h; let s_2 := defaultCEnv "type_add_methods" [a_type] s_1.2; let s_3 := defaultCEnv "type_add_members" [a_type] s_2.2; let s_4 := defaultCEnv "type_add_getset" [a_type] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_operators" [a_type] h; let s_2 := defaultCEnv "type_add_methods" [a_type] s_1.2; let s_3 := defaultCEnv "type_add_members" [a_type] s_2.2; let s_4 := defaultCEnv "type_add_getset" [a_type] s_3.2; let s_5 := defaultCEnv "type_dict_set_doc" [a_type] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_operators" [a_type] h; let s_2 := defaultCEnv "type_add_methods" [a_type] s_1.2; let s_3 := defaultCEnv "type_add_members" [a_type] s_2.2; let s_4 := defaultCEnv "type_add_getset" [a_type] s_3.2; let s_5 := defaultCEnv "type_dict_set_doc" [a_type] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn [a_type] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_ready_fill_dict_L9238_thm : c_Objects_typeobject_c_type_ready_fill_dict_L9238_spec := by unfold c_Objects_typeobject_c_type_ready_fill_dict_L9238_spec c_Objects_typeobject_c_type_ready_fill_dict_L9238_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9454-9465` (`type_ready_add_subclasses`). -/
def c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn (fuel : Nat) : CFunc :=
  { name := "type_ready_add_subclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 9454
    lineEnd := 9465
    params := ["type"]
    body := (.seq (.callAssign "bases" "lookup_tp_bases" [(.var "type")]) (.seq (.callAssign "nbase" "PyTuple_GET_SIZE" [(.var "bases")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nbase")) (.seq (.seq (.assignLocal "b" (.index (.field (.var "bases") "ob_item") (.var "i"))) (.ifElse (.binop .and (.call "PyType_Check" [(.var "b")]) (.binop .lt (.call "add_subclass" [(.var "b"), (.var "type")]) (.int 0))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_ready_add_subclasses_L9454_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "lookup_tp_bases" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [s_1.1] s_1.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn (fuel + 2)) [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_bases" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Check" [(indexVal s_2.2 (fieldVal s_2.2 s_1.1 "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "add_subclass" [(indexVal s_2.2 (fieldVal s_2.2 s_1.1 "ob_item") (CVal.int 0)), a_type] s_3.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .and s_3.1 (evalBinOp .lt s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn (fuel + 2)) [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_bases" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Check" [(indexVal s_2.2 (fieldVal s_2.2 s_1.1 "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "add_subclass" [(indexVal s_2.2 (fieldVal s_2.2 s_1.1 "ob_item") (CVal.int 0)), a_type] s_3.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .and s_3.1 (evalBinOp .lt s_4.1 (CVal.int 0)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn (fuel + 2)) [a_type] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_ready_add_subclasses_L9454_thm : c_Objects_typeobject_c_type_ready_add_subclasses_L9454_spec := by unfold c_Objects_typeobject_c_type_ready_add_subclasses_L9454_spec c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9793-9823` (`add_subclass`). -/
def c_Objects_typeobject_c_add_subclass_L9793_fn : CFunc :=
  { name := "add_subclass"
    pyFile := "Objects/typeobject.c"
    lineStart := 9793
    lineEnd := 9823
    params := ["base", "type"]
    body := (.seq (.callAssign "key" "PyLong_FromVoidPtr" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ref" "PyWeakref_NewRef" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "subclasses" "lookup_tp_subclasses" [(.var "base")]) (.seq (.ifElse (.binop .eq (.var "subclasses") (.int 0)) (.seq (.callAssign "subclasses" "init_tp_subclasses" [(.var "base")]) (.ifElse (.binop .eq (.var "subclasses") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ref")])) (.ret (.unop .neg (.int 1))))) .nop)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "subclasses"), (.var "key"), (.var "ref")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ref")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.var "result")))))))))))) }

def c_Objects_typeobject_c_add_subclass_L9793_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal) (a_type : CVal),
    (let s_1 := defaultCEnv "PyLong_FromVoidPtr" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_subclass_L9793_fn [a_base, a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromVoidPtr" [a_type] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_type, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_subclass_L9793_fn [a_base, a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromVoidPtr" [a_type] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_type, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "lookup_tp_subclasses" [a_base] s_2.2; let s_4 := defaultCEnv "init_tp_subclasses" [a_base] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_subclass_L9793_fn [a_base, a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromVoidPtr" [a_type] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_type, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "lookup_tp_subclasses" [a_base] s_2.2; let s_4 := defaultCEnv "init_tp_subclasses" [a_base] s_3.2; let s_5 := defaultCEnv "PyDict_SetItem" [s_4.1, s_1.1, s_2.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_add_subclass_L9793_fn [a_base, a_type] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromVoidPtr" [a_type] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_type, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "lookup_tp_subclasses" [a_base] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [s_3.1, s_1.1, s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_add_subclass_L9793_fn [a_base, a_type] h = s_4.1)))

theorem c_Objects_typeobject_c_add_subclass_L9793_thm : c_Objects_typeobject_c_add_subclass_L9793_spec := by unfold c_Objects_typeobject_c_add_subclass_L9793_spec c_Objects_typeobject_c_add_subclass_L9793_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9826-9839` (`add_all_subclasses`). -/
def c_Objects_typeobject_c_add_all_subclasses_L9826_fn (fuel : Nat) : CFunc :=
  { name := "add_all_subclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 9826
    lineEnd := 9839
    params := ["type", "bases"]
    body := (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "bases")]) (.seq (.assignLocal "res" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "obj" (.index (.field (.var "bases") "ob_item") (.var "i"))) (.seq (.assignLocal "base" (.var "obj")) (.ifElse (.binop .lt (.call "add_subclass" [(.var "base"), (.var "type")]) (.int 0)) (.assignLocal "res" (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "res"))))) }

def c_Objects_typeobject_c_add_all_subclasses_L9826_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_bases : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_add_all_subclasses_L9826_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; let s_2 := defaultCEnv "add_subclass" [(indexVal s_1.2 (s_1.2.fields o_bases "ob_item") (CVal.int 0)), a_type] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_add_all_subclasses_L9826_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; let s_2 := defaultCEnv "add_subclass" [(indexVal s_1.2 (s_1.2.fields o_bases "ob_item") (CVal.int 0)), a_type] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_add_all_subclasses_L9826_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_add_all_subclasses_L9826_thm : c_Objects_typeobject_c_add_all_subclasses_L9826_spec := by unfold c_Objects_typeobject_c_add_all_subclasses_L9826_spec c_Objects_typeobject_c_add_all_subclasses_L9826_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9873-9893` (`remove_subclass`). -/
def c_Objects_typeobject_c_remove_subclass_L9873_fn : CFunc :=
  { name := "remove_subclass"
    pyFile := "Objects/typeobject.c"
    lineStart := 9873
    lineEnd := 9893
    params := ["base", "type"]
    body := (.seq (.callAssign "subclasses" "lookup_tp_subclasses" [(.var "base")]) (.seq (.ifElse (.binop .eq (.var "subclasses") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "key" "get_subclasses_key" [(.var "type"), (.var "base")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "key") (.int 0)) (.call "PyDict_DelItem" [(.var "subclasses"), (.var "key")])) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "key")])) (.ifElse (.binop .eq (.call "PyDict_Size" [(.var "subclasses")]) (.int 0)) (.exprStmt (.call "clear_tp_subclasses" [(.var "base")])) .nop))))))) }

def c_Objects_typeobject_c_remove_subclass_L9873_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal) (a_type : CVal),
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_base] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_base] h; let s_2 := defaultCEnv "get_subclasses_key" [a_type, a_base] s_1.2; let s_3 := defaultCEnv "PyDict_DelItem" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] (s_3.2.setExc none); let s_5 := defaultCEnv "PyDict_Size" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) s_3.1)).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).exc = none))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_base] h; let s_2 := defaultCEnv "get_subclasses_key" [a_type, a_base] s_1.2; let s_3 := defaultCEnv "PyDict_DelItem" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] (s_3.2.setExc none); let s_5 := defaultCEnv "PyDict_Size" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) s_3.1)).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).exc = none))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_base] h; let s_2 := defaultCEnv "get_subclasses_key" [a_type, a_base] s_1.2; let s_3 := defaultCEnv "PyDict_DelItem" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyDict_Size" [s_1.1] s_4.2; let s_6 := defaultCEnv "clear_tp_subclasses" [a_base] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) s_3.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_base] h; let s_2 := defaultCEnv "get_subclasses_key" [a_type, a_base] s_1.2; let s_3 := defaultCEnv "PyDict_DelItem" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyDict_Size" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) s_3.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_remove_subclass_L9873_fn [a_base, a_type] h).exc = (s_5.2).exc)))

theorem c_Objects_typeobject_c_remove_subclass_L9873_thm : c_Objects_typeobject_c_remove_subclass_L9873_spec := by unfold c_Objects_typeobject_c_remove_subclass_L9873_spec c_Objects_typeobject_c_remove_subclass_L9873_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:9896-9909` (`remove_all_subclasses`). -/
def c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel : Nat) : CFunc :=
  { name := "remove_all_subclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 9896
    lineEnd := 9909
    params := ["type", "bases"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyTuple_GET_SIZE" [(.var "bases")])) (.seq (.seq (.assignLocal "base" (.index (.field (.var "bases") "ob_item") (.var "i"))) (.ifElse (.call "PyType_Check" [(.var "base")]) (.exprStmt (.call "remove_subclass" [(.var "base"), (.var "type")])) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))))) }

def c_Objects_typeobject_c_remove_all_subclasses_L9896_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_bases : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; let s_2 := defaultCEnv "PyType_Check" [(indexVal s_1.2 (s_1.2.fields o_bases "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "remove_subclass" [(indexVal s_1.2 (s_1.2.fields o_bases "ob_item") (CVal.int 0)), a_type] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] s_3.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_2.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_4.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; let s_2 := defaultCEnv "PyType_Check" [(indexVal s_1.2 (s_1.2.fields o_bases "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_2.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_3.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_remove_all_subclasses_L9896_fn (fuel + 2)) [a_type, (CVal.ptr o_bases)] h).exc = (s_3.2).exc)))

theorem c_Objects_typeobject_c_remove_all_subclasses_L9896_thm : c_Objects_typeobject_c_remove_all_subclasses_L9896_spec := by unfold c_Objects_typeobject_c_remove_all_subclasses_L9896_spec c_Objects_typeobject_c_remove_all_subclasses_L9896_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10073-10086` (`wrap_indexargfunc`). -/
def c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn : CFunc :=
  { name := "wrap_indexargfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10073
    lineEnd := 10086
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "o" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "i" "PyNumber_AsSsize_t" [(.var "o"), (.var "PyExc_OverflowError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "indirect_call" [(.var "self"), (.var "i")]))))))) }

def c_Objects_typeobject_c_wrap_indexargfunc_L10073_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn [a_self, (CVal.ptr o_args), a_wrapped] h = s_4.1)))

theorem c_Objects_typeobject_c_wrap_indexargfunc_L10073_thm : c_Objects_typeobject_c_wrap_indexargfunc_L10073_spec := by unfold c_Objects_typeobject_c_wrap_indexargfunc_L10073_spec c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10089-10108` (`getindex`). -/
def c_Objects_typeobject_c_getindex_L10089_fn : CFunc :=
  { name := "getindex"
    pyFile := "Objects/typeobject.c"
    lineStart := 10089
    lineEnd := 10108
    params := ["self", "arg"]
    body := (.seq (.callAssign "i" "PyNumber_AsSsize_t" [(.var "arg"), (.var "PyExc_OverflowError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.seq (.assignLocal "sq" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_as_sequence")) (.ifElse (.binop .and (.var "sq") (.field (.var "sq") "sq_length")) (.seq (.callAssign "n" "indirect_call" [(.var "self")]) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .neg (.int 1)))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.var "n"))))) .nop)) .nop) (.ret (.var "i"))))) }

def c_Objects_typeobject_c_getindex_L10089_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_arg, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_getindex_L10089_fn [a_self, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_arg, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self] s_3.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (fieldVal s_3.2 s_3.1 "tp_as_sequence") (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_sequence") "sq_length"))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_getindex_L10089_fn [a_self, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_arg, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self] s_3.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (fieldVal s_3.2 s_3.1 "tp_as_sequence") (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_sequence") "sq_length"))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_getindex_L10089_fn [a_self, a_arg] h = (evalBinOp .add s_1.1 s_4.1)))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_arg, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (fieldVal s_3.2 s_3.1 "tp_as_sequence") (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_sequence") "sq_length"))).truthy = false → (callCFuncRet c_Objects_typeobject_c_getindex_L10089_fn [a_self, a_arg] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_arg, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_getindex_L10089_fn [a_self, a_arg] h = s_1.1)))

theorem c_Objects_typeobject_c_getindex_L10089_thm : c_Objects_typeobject_c_getindex_L10089_spec := by unfold c_Objects_typeobject_c_getindex_L10089_spec c_Objects_typeobject_c_getindex_L10089_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10111-10127` (`wrap_sq_item`). -/
def c_Objects_typeobject_c_wrap_sq_item_L10111_fn : CFunc :=
  { name := "wrap_sq_item"
    pyFile := "Objects/typeobject.c"
    lineStart := 10111
    lineEnd := 10127
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 1)) (.seq (.assignLocal "arg" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "i" "getindex" [(.var "self"), (.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "indirect_call" [(.var "self"), (.var "i")]))))) .nop) (.seq (.exprStmt (.call "check_num_args" [(.var "args"), (.int 1)])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_wrap_sq_item_L10111_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "getindex" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_item_L10111_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "getindex" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_sq_item_L10111_fn [a_self, (CVal.ptr o_args), a_wrapped] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_sq_item_L10111_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_wrap_sq_item_L10111_thm : c_Objects_typeobject_c_wrap_sq_item_L10111_spec := by unfold c_Objects_typeobject_c_wrap_sq_item_L10111_spec c_Objects_typeobject_c_wrap_sq_item_L10111_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10130-10146` (`wrap_sq_setitem`). -/
def c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn : CFunc :=
  { name := "wrap_sq_setitem"
    pyFile := "Objects/typeobject.c"
    lineStart := 10130
    lineEnd := 10146
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__setitem__"), (.int 2), (.int 2), (.unop .addr (.var "arg")), (.unop .addr (.var "value"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "i" "getindex" [(.var "self"), (.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "i"), (.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Objects_typeobject_c_wrap_sq_setitem_L10130_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "getindex" [a_self, CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "getindex" [a_self, CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1, CVal.null] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "getindex" [a_self, CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1, CVal.null] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn [a_self, a_args, a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_typeobject_c_wrap_sq_setitem_L10130_thm : c_Objects_typeobject_c_wrap_sq_setitem_L10130_spec := by unfold c_Objects_typeobject_c_wrap_sq_setitem_L10130_spec c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10149-10166` (`wrap_sq_delitem`). -/
def c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn : CFunc :=
  { name := "wrap_sq_delitem"
    pyFile := "Objects/typeobject.c"
    lineStart := 10149
    lineEnd := 10166
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "arg" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "i" "getindex" [(.var "self"), (.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "i"), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))))) }

def c_Objects_typeobject_c_wrap_sq_delitem_L10149_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "getindex" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "getindex" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "getindex" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, s_2.1, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_typeobject_c_wrap_sq_delitem_L10149_thm : c_Objects_typeobject_c_wrap_sq_delitem_L10149_spec := by unfold c_Objects_typeobject_c_wrap_sq_delitem_L10149_spec c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10170-10184` (`wrap_objobjproc`). -/
def c_Objects_typeobject_c_wrap_objobjproc_L10170_fn : CFunc :=
  { name := "wrap_objobjproc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10170
    lineEnd := 10184
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "value" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "value")]) (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) (.ret (.call "PyBool_FromLong" [(.var "res")]))))))) }

def c_Objects_typeobject_c_wrap_objobjproc_L10170_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_objobjproc_L10170_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_objobjproc_L10170_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyBool_FromLong" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_objobjproc_L10170_fn [a_self, (CVal.ptr o_args), a_wrapped] h = s_4.1)))

theorem c_Objects_typeobject_c_wrap_objobjproc_L10170_thm : c_Objects_typeobject_c_wrap_objobjproc_L10170_spec := by unfold c_Objects_typeobject_c_wrap_objobjproc_L10170_spec c_Objects_typeobject_c_wrap_objobjproc_L10170_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10202-10215` (`wrap_delitem`). -/
def c_Objects_typeobject_c_wrap_delitem_L10202_fn : CFunc :=
  { name := "wrap_delitem"
    pyFile := "Objects/typeobject.c"
    lineStart := 10202
    lineEnd := 10215
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "key" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "key"), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Objects_typeobject_c_wrap_delitem_L10202_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_delitem_L10202_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_delitem_L10202_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_delitem_L10202_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_typeobject_c_wrap_delitem_L10202_thm : c_Objects_typeobject_c_wrap_delitem_L10202_spec := by unfold c_Objects_typeobject_c_wrap_delitem_L10202_spec c_Objects_typeobject_c_wrap_delitem_L10202_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10301-10316` (`wrap_delattr`). -/
def c_Objects_typeobject_c_wrap_delattr_L10301_fn : CFunc :=
  { name := "wrap_delattr"
    pyFile := "Objects/typeobject.c"
    lineStart := 10301
    lineEnd := 10316
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "name" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.ifElse (.unop .not (.call "hackcheck" [(.var "self"), (.var "func"), (.str "__delattr__")])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "name"), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Objects_typeobject_c_wrap_delattr_L10301_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_delattr_L10301_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__delattr__")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_delattr_L10301_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__delattr__")] s_1.2; let s_3 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_delattr_L10301_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h; let s_2 := defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__delattr__")] s_1.2; let s_3 := defaultCEnv "indirect_call" [a_self, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_delattr_L10301_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_typeobject_c_wrap_delattr_L10301_thm : c_Objects_typeobject_c_wrap_delattr_L10301_spec := by unfold c_Objects_typeobject_c_wrap_delattr_L10301_spec c_Objects_typeobject_c_wrap_delattr_L10301_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10394-10412` (`wrap_descr_get`). -/
def c_Objects_typeobject_c_wrap_descr_get_L10394_fn : CFunc :=
  { name := "wrap_descr_get"
    pyFile := "Objects/typeobject.c"
    lineStart := 10394
    lineEnd := 10412
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.assignLocal "type" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__get__"), (.int 1), (.int 2), (.unop .addr (.var "obj")), (.unop .addr (.var "type"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "obj" (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "type") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "type" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "type") (.int 0)) (.binop .eq (.var "obj") (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__get__(None, None) is invalid")])) (.ret (.int 0))) .nop) (.ret (.call "indirect_call" [(.var "self"), (.var "obj"), (.var "type")])))))))) }

def c_Objects_typeobject_c_wrap_descr_get_L10394_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__get__"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__get__"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__get__"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__get__"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "indirect_call" [a_self, CVal.null, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__get__"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "indirect_call" [a_self, CVal.null, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_descr_get_L10394_fn [a_self, a_args, a_wrapped] h = s_2.1)))

theorem c_Objects_typeobject_c_wrap_descr_get_L10394_thm : c_Objects_typeobject_c_wrap_descr_get_L10394_spec := by unfold c_Objects_typeobject_c_wrap_descr_get_L10394_spec c_Objects_typeobject_c_wrap_descr_get_L10394_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10446-10465` (`wrap_buffer`). -/
def c_Objects_typeobject_c_wrap_buffer_L10446_fn : CFunc :=
  { name := "wrap_buffer"
    pyFile := "Objects/typeobject.c"
    lineStart := 10446
    lineEnd := 10465
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "arg" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__buffer__"), (.int 1), (.int 1), (.unop .addr (.var "arg"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "flags" "PyNumber_AsSsize_t" [(.var "arg"), (.var "PyExc_OverflowError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .gt (.var "flags") (.int 2147483647)) (.binop .lt (.var "flags") (.binop .sub (.unop .neg (.int 2147483647)) (.int 1)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "buffer flags out of range")])) (.ret (.int 0))) .nop) (.ret (.call "_PyMemoryView_FromBufferProc" [(.var "self"), (.var "flags"), (.var "wrapped")]))))))) }

def c_Objects_typeobject_c_wrap_buffer_L10446_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__buffer__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_buffer_L10446_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__buffer__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.int 0), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_buffer_L10446_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__buffer__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.int 0), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or (evalBinOp .gt s_2.1 (CVal.int 2147483647)) (evalBinOp .lt s_2.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1))))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_wrap_buffer_L10446_fn [a_self, a_args, a_wrapped] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_wrap_buffer_L10446_fn [a_self, a_args, a_wrapped] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__buffer__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.int 0), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "_PyMemoryView_FromBufferProc" [a_self, s_2.1, a_wrapped] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or (evalBinOp .gt s_2.1 (CVal.int 2147483647)) (evalBinOp .lt s_2.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1))))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_buffer_L10446_fn [a_self, a_args, a_wrapped] h = s_4.1)))

theorem c_Objects_typeobject_c_wrap_buffer_L10446_thm : c_Objects_typeobject_c_wrap_buffer_L10446_spec := by unfold c_Objects_typeobject_c_wrap_buffer_L10446_spec c_Objects_typeobject_c_wrap_buffer_L10446_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10600-10619` (`add_tp_new_wrapper`). -/
def c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn : CFunc :=
  { name := "add_tp_new_wrapper"
    pyFile := "Objects/typeobject.c"
    lineStart := 10600
    lineEnd := 10619
    params := ["type"]
    body := (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__new__" []))]) (.seq (.ifElse (.binop .gt (.var "r") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "func" "PyCMethod_New" [(.var "tp_new_methoddef"), (.var "type"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "func")])) (.seq (.callAssign "r" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__new__" [])), (.var "func")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.var "r"))))))))))) }

def c_Objects_typeobject_c_add_tp_new_wrapper_L10600_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_1.2; (((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_1.2; (((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_1.2; let s_3 := defaultCEnv "PyCMethod_New" [CVal.null, a_type, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn [a_type] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_type] h; let s_2 := defaultCEnv "PyDict_Contains" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_1.2; let s_3 := defaultCEnv "PyCMethod_New" [CVal.null, a_type, (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" [])), s_3.1] s_4.2; (((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn [a_type] h = s_5.1)))

theorem c_Objects_typeobject_c_add_tp_new_wrapper_L10600_thm : c_Objects_typeobject_c_add_tp_new_wrapper_L10600_spec := by unfold c_Objects_typeobject_c_add_tp_new_wrapper_L10600_spec c_Objects_typeobject_c_add_tp_new_wrapper_L10600_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10761-10788` (`slot_sq_ass_item`). -/
def c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn : CFunc :=
  { name := "slot_sq_ass_item"
    pyFile := "Objects/typeobject.c"
    lineStart := 10761
    lineEnd := 10788
    params := ["self", "index", "value"]
    body := (.seq (.callAssign "index_obj" "PyLong_FromSsize_t" [(.var "index")]) (.seq (.ifElse (.binop .eq (.var "index_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignIndex (.var "stack") (.int 0) (.var "self")) (.seq (.assignIndex (.var "stack") (.int 1) (.var "index_obj")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__delitem__" [])), (.var "stack"), (.int 2)]) (.seq (.assignIndex (.var "stack") (.int 2) (.var "value")) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__setitem__" [])), (.var "stack"), (.int 3)]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "index_obj")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))))))))) }

def c_Objects_typeobject_c_slot_sq_ass_item_L10761_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_index : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_index] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn [a_self, a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_index] h; let s_2 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delitem__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal s_1.2 CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) s_1.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn [a_self, a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_index] h; let s_2 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delitem__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal s_1.2 CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) s_1.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn [a_self, a_index, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_index] h; let s_2 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setitem__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal s_1.2 CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) s_1.1) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn [a_self, a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_index] h; let s_2 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setitem__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal s_1.2 CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) s_1.1) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn [a_self, a_index, a_value] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_slot_sq_ass_item_L10761_thm : c_Objects_typeobject_c_slot_sq_ass_item_L10761_spec := by unfold c_Objects_typeobject_c_slot_sq_ass_item_L10761_spec c_Objects_typeobject_c_slot_sq_ass_item_L10761_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10818-10837` (`slot_mp_ass_subscript`). -/
def c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn : CFunc :=
  { name := "slot_mp_ass_subscript"
    pyFile := "Objects/typeobject.c"
    lineStart := 10818
    lineEnd := 10837
    params := ["self", "key", "value"]
    body := (.seq (.assignIndex (.var "stack") (.int 0) (.var "self")) (.seq (.assignIndex (.var "stack") (.int 1) (.var "key")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__delitem__" [])), (.var "stack"), (.int 2)]) (.seq (.assignIndex (.var "stack") (.int 2) (.var "value")) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__setitem__" [])), (.var "stack"), (.int 3)]))) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delitem__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_key); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn [a_self, a_key, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delitem__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_key); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn [a_self, a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setitem__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_key) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn [a_self, a_key, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setitem__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_key) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn [a_self, a_key, a_value] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_thm : c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_spec := by unfold c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_spec c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:10988-10999` (`slot_tp_repr`). -/
def c_Objects_typeobject_c_slot_tp_repr_L10988_fn : CFunc :=
  { name := "slot_tp_repr"
    pyFile := "Objects/typeobject.c"
    lineStart := 10988
    lineEnd := 10999
    params := ["self"]
    body := (.seq (.callAssign "res" "_PyObject_MaybeCallSpecialNoArgs" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__repr__" []))]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.ret (.var "res")) (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop)) (.ret (.call "PyUnicode_FromFormat" [(.str "<%s object at %p>"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "self")])))) }

def c_Objects_typeobject_c_slot_tp_repr_L10988_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__repr__" []))] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_repr_L10988_fn [a_self] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__repr__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_repr_L10988_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__repr__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s object at %p>"), (fieldVal s_3.2 s_3.1 "tp_name"), a_self] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_repr_L10988_fn [a_self] h = s_4.1)))

theorem c_Objects_typeobject_c_slot_tp_repr_L10988_thm : c_Objects_typeobject_c_slot_tp_repr_L10988_spec := by unfold c_Objects_typeobject_c_slot_tp_repr_L10988_spec c_Objects_typeobject_c_slot_tp_repr_L10988_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:11142-11160` (`slot_tp_setattro`). -/
def c_Objects_typeobject_c_slot_tp_setattro_L11142_fn : CFunc :=
  { name := "slot_tp_setattro"
    pyFile := "Objects/typeobject.c"
    lineStart := 11142
    lineEnd := 11160
    params := ["self", "name", "value"]
    body := (.seq (.assignIndex (.var "stack") (.int 0) (.var "self")) (.seq (.assignIndex (.var "stack") (.int 1) (.var "name")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__delattr__" [])), (.var "stack"), (.int 2)]) (.seq (.assignIndex (.var "stack") (.int 2) (.var "value")) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__setattr__" [])), (.var "stack"), (.int 3)]))) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_slot_tp_setattro_L11142_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delattr__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_name); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_setattro_L11142_fn [a_self, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delattr__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_name); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_setattro_L11142_fn [a_self, a_name, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setattr__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_name) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_setattro_L11142_fn [a_self, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__setattr__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_name) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_setattro_L11142_fn [a_self, a_name, a_value] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_slot_tp_setattro_L11142_thm : c_Objects_typeobject_c_slot_tp_setattro_L11142_spec := by unfold c_Objects_typeobject_c_slot_tp_setattro_L11142_spec c_Objects_typeobject_c_slot_tp_setattro_L11142_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:11259-11277` (`slot_tp_descr_set`). -/
def c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn : CFunc :=
  { name := "slot_tp_descr_set"
    pyFile := "Objects/typeobject.c"
    lineStart := 11259
    lineEnd := 11277
    params := ["self", "target", "value"]
    body := (.seq (.assignIndex (.var "stack") (.int 0) (.var "self")) (.seq (.assignIndex (.var "stack") (.int 1) (.var "target")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__delete__" [])), (.var "stack"), (.int 2)]) (.seq (.assignIndex (.var "stack") (.int 2) (.var "value")) (.callAssign "res" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__set__" [])), (.var "stack"), (.int 3)]))) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_slot_tp_descr_set_L11259_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_target : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delete__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_target); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn [a_self, a_target, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__delete__" [])), CVal.null, (CVal.int 2)] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_target); (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn [a_self, a_target, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__set__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_target) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn [a_self, a_target, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__set__" [])), CVal.null, (CVal.int 3)] (setIndexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) a_self) CVal.null (CVal.int 1) a_target) CVal.null (CVal.int 2) a_value); (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn [a_self, a_target, a_value] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_slot_tp_descr_set_L11259_thm : c_Objects_typeobject_c_slot_tp_descr_set_L11259_spec := by unfold c_Objects_typeobject_c_slot_tp_descr_set_L11259_spec c_Objects_typeobject_c_slot_tp_descr_set_L11259_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:11297-11314` (`slot_tp_new`). -/
def c_Objects_typeobject_c_slot_tp_new_L11297_fn : CFunc :=
  { name := "slot_tp_new"
    pyFile := "Objects/typeobject.c"
    lineStart := 11297
    lineEnd := 11314
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "func_ref"))])) (.seq (.assignField (.var "func_ref") "ref" (.call "_PyObject_GetAttrStackRef" [(.var "type"), (.unop .addr (.opaque "_Py_ID:__new__" []))])) (.seq (.ifElse (.binop .eq (.field (.field (.var "func_ref") "ref") "bits") (.int 1)) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "func_ref"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.field (.var "func_ref") "ref")]) (.seq (.callAssign "result" "_PyObject_Call_Prepend" [(.var "tstate"), (.var "func"), (.var "type"), (.var "args"), (.var "kwds")]) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "func_ref"))])) (.ret (.var "result"))))))))) }

def c_Objects_typeobject_c_slot_tp_new_L11297_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GetAttrStackRef" [a_type, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_2.2; (((evalBinOp .eq (fieldVal (setFieldVal s_3.2 CVal.null "ref" s_3.1) (fieldVal (setFieldVal s_3.2 CVal.null "ref" s_3.1) CVal.null "ref") "bits") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_new_L11297_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GetAttrStackRef" [a_type, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" []))] s_2.2; let s_4 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal (setFieldVal s_3.2 CVal.null "ref" s_3.1) CVal.null "ref")] (setFieldVal s_3.2 CVal.null "ref" s_3.1); let s_5 := defaultCEnv "_PyObject_Call_Prepend" [s_1.1, s_4.1, a_type, a_args, a_kwds] s_4.2; (((evalBinOp .eq (fieldVal (setFieldVal s_3.2 CVal.null "ref" s_3.1) (fieldVal (setFieldVal s_3.2 CVal.null "ref" s_3.1) CVal.null "ref") "bits") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_new_L11297_fn [a_type, a_args, a_kwds] h = s_5.1)))

theorem c_Objects_typeobject_c_slot_tp_new_L11297_thm : c_Objects_typeobject_c_slot_tp_new_L11297_spec := by unfold c_Objects_typeobject_c_slot_tp_new_L11297_spec c_Objects_typeobject_c_slot_tp_new_L11297_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:11317-11344` (`slot_tp_finalize`). -/
def c_Objects_typeobject_c_slot_tp_finalize_L11317_fn : CFunc :=
  { name := "slot_tp_finalize"
    pyFile := "Objects/typeobject.c"
    lineStart := 11317
    lineEnd := 11344
    params := ["self"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.callAssign "unbound" "lookup_maybe_method" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__del__" [])), (.unop .addr (.field (.var "cref") "ref"))]) (.seq (.ifElse (.binop .ge (.var "unbound") (.int 0)) (.seq (.callAssign "del" "PyStackRef_AsPyObjectBorrow" [(.field (.var "cref") "ref")]) (.seq (.callAssign "res" "call_unbound_noarg" [(.var "unbound"), (.var "del"), (.var "self")]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while calling deallocator %R"), (.var "del")])) (.exprStmt (.call "Py_DECREF" [(.var "res")]))))) .nop) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))))) }

def c_Objects_typeobject_c_slot_tp_finalize_L11317_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "lookup_maybe_method" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__del__" [])), (evalUnOp .addr (fieldVal s_3.2 CVal.null "ref"))] s_3.2; let s_5 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_4.2 CVal.null "ref")] s_4.2; let s_6 := defaultCEnv "call_unbound_noarg" [s_4.1, s_5.1, a_self] s_5.2; let s_7 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while calling deallocator %R"), s_5.1] s_6.2; let s_8 := defaultCEnv "_PyThreadState_PopCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_8.2; (((evalBinOp .ge s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "lookup_maybe_method" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__del__" [])), (evalUnOp .addr (fieldVal s_3.2 CVal.null "ref"))] s_3.2; let s_5 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_4.2 CVal.null "ref")] s_4.2; let s_6 := defaultCEnv "call_unbound_noarg" [s_4.1, s_5.1, a_self] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_6.1] s_6.2; let s_8 := defaultCEnv "_PyThreadState_PopCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_8.2; (((evalBinOp .ge s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "lookup_maybe_method" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__del__" [])), (evalUnOp .addr (fieldVal s_3.2 CVal.null "ref"))] s_3.2; let s_5 := defaultCEnv "_PyThreadState_PopCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_5.2; (((evalBinOp .ge s_4.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_slot_tp_finalize_L11317_fn [a_self] h).exc = (s_6.2).exc)))

theorem c_Objects_typeobject_c_slot_tp_finalize_L11317_thm : c_Objects_typeobject_c_slot_tp_finalize_L11317_spec := by unfold c_Objects_typeobject_c_slot_tp_finalize_L11317_spec c_Objects_typeobject_c_slot_tp_finalize_L11317_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:11933-11941` (`has_slotdef`). -/
def c_Objects_typeobject_c_has_slotdef_L11933_fn (fuel : Nat) : CFunc :=
  { name := "has_slotdef"
    pyFile := "Objects/typeobject.c"
    lineStart := 11933
    lineEnd := 11941
    params := ["name"]
    body := (.seq (.seq (.assignLocal "p" (.var "slotdefs")) (.whileLoop fuel (.field (.var "p") "name_strobj") (.seq (.ifElse (.binop .eq (.field (.var "p") "name_strobj") (.var "name")) (.ret (.int 1)) .nop) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.ret (.int 0))) }

def c_Objects_typeobject_c_has_slotdef_L11933_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal),
    (((fieldVal h CVal.null "name_strobj")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_has_slotdef_L11933_fn (fuel + 2)) [a_name] h = (CVal.int 0))) ∧
    (((fieldVal h CVal.null "name_strobj")).truthy = true → ((evalBinOp .eq (fieldVal h CVal.null "name_strobj") a_name)).truthy = true → (callCFuncRet (c_Objects_typeobject_c_has_slotdef_L11933_fn (fuel + 2)) [a_name] h = (CVal.int 1))) ∧
    (((fieldVal h CVal.null "name_strobj")).truthy = true → ((evalBinOp .eq (fieldVal h CVal.null "name_strobj") a_name)).truthy = false → ((fieldVal h (evalBinOp .add CVal.null (CVal.int 1)) "name_strobj")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_has_slotdef_L11933_fn (fuel + 2)) [a_name] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_has_slotdef_L11933_thm : c_Objects_typeobject_c_has_slotdef_L11933_spec := by unfold c_Objects_typeobject_c_has_slotdef_L11933_spec c_Objects_typeobject_c_has_slotdef_L11933_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12172-12184` (`update_slots_callback`). -/
def c_Objects_typeobject_c_update_slots_callback_L12172_fn (fuel : Nat) : CFunc :=
  { name := "update_slots_callback"
    pyFile := "Objects/typeobject.c"
    lineStart := 12172
    lineEnd := 12184
    params := ["type", "data"]
    body := (.seq (.assignLocal "update_data" (.var "data")) (.seq (.assignLocal "pp" (.field (.var "update_data") "defs")) (.seq (.seq .nop (.whileLoop fuel (.unop .deref (.var "pp")) (.seq (.ifElse (.binop .lt (.call "update_one_slot" [(.var "type"), (.unop .deref (.var "pp")), (.int 0), (.field (.var "update_data") "queued_updates")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "pp" (.binop .add (.var "pp") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_update_slots_callback_L12172_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_data : Nat),
    (((evalUnOp .deref (h.fields o_data "defs"))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_slots_callback_L12172_fn (fuel + 2)) [a_type, (CVal.ptr o_data)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "update_one_slot" [a_type, (evalUnOp .deref (h.fields o_data "defs")), (CVal.int 0), (h.fields o_data "queued_updates")] h; (((evalUnOp .deref (h.fields o_data "defs"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_update_slots_callback_L12172_fn (fuel + 2)) [a_type, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "update_one_slot" [a_type, (evalUnOp .deref (h.fields o_data "defs")), (CVal.int 0), (h.fields o_data "queued_updates")] h; (((evalUnOp .deref (h.fields o_data "defs"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .deref (evalBinOp .add (h.fields o_data "defs") (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_slots_callback_L12172_fn (fuel + 2)) [a_type, (CVal.ptr o_data)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_update_slots_callback_L12172_thm : c_Objects_typeobject_c_update_slots_callback_L12172_spec := by unfold c_Objects_typeobject_c_update_slots_callback_L12172_spec c_Objects_typeobject_c_update_slots_callback_L12172_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12232-12243` (`fixup_slot_dispatchers`). -/
def c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn (fuel : Nat) : CFunc :=
  { name := "fixup_slot_dispatchers"
    pyFile := "Objects/typeobject.c"
    lineStart := 12232
    lineEnd := 12243
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "p" (.var "slotdefs")) (.whileLoop fuel (.field (.var "p") "name") (.seq (.callAssign "rv" "update_one_slot" [(.var "type"), (.var "p"), (.unop .addr (.var "p")), (.int 0)]) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))) }

def c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal),
    (((fieldVal h CVal.null "name")).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn (fuel + 2)) [a_type] h) = h)) ∧
    (let s_1 := defaultCEnv "update_one_slot" [a_type, CVal.null, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((fieldVal h CVal.null "name")).truthy = true → ((fieldVal s_1.2 CVal.null "name")).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn (fuel + 2)) [a_type] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn (fuel + 2)) [a_type] h).exc = (s_1.2).exc)))

theorem c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_thm : c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_spec := by unfold c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_spec c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12249-12271` (`update_all_slots`). -/
def c_Objects_typeobject_c_update_all_slots_L12249_fn (fuel : Nat) : CFunc :=
  { name := "update_all_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 12249
    lineEnd := 12271
    params := ["type"]
    body := (.seq (.seq (.assignLocal "p" (.var "slotdefs")) (.whileLoop fuel (.field (.var "p") "name") (.seq (.exprStmt (.call "update_slot" [(.var "type"), (.field (.var "p") "name_strobj"), (.int 0)])) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.ret (.int 0))) }

def c_Objects_typeobject_c_update_all_slots_L12249_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal),
    (((fieldVal h CVal.null "name")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_all_slots_L12249_fn (fuel + 2)) [a_type] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "update_slot" [a_type, (fieldVal h CVal.null "name_strobj"), (CVal.int 0)] h; (((fieldVal h CVal.null "name")).truthy = true → ((fieldVal s_1.2 (evalBinOp .add CVal.null (CVal.int 1)) "name")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_all_slots_L12249_fn (fuel + 2)) [a_type] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_update_all_slots_L12249_thm : c_Objects_typeobject_c_update_all_slots_L12249_spec := by unfold c_Objects_typeobject_c_update_all_slots_L12249_spec c_Objects_typeobject_c_update_all_slots_L12249_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12277-12285` (`update_all_slots`). -/
def c_Objects_typeobject_c_update_all_slots_L12277_fn (fuel : Nat) : CFunc :=
  { name := "update_all_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 12277
    lineEnd := 12285
    params := ["type"]
    body := (.seq (.seq (.assignLocal "p" (.var "slotdefs")) (.whileLoop fuel (.field (.var "p") "name") (.seq (.exprStmt (.call "update_slot" [(.var "type"), (.field (.var "p") "name_strobj"), (.int 0)])) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.ret (.int 0))) }

def c_Objects_typeobject_c_update_all_slots_L12277_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal),
    (((fieldVal h CVal.null "name")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_all_slots_L12277_fn (fuel + 2)) [a_type] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "update_slot" [a_type, (fieldVal h CVal.null "name_strobj"), (CVal.int 0)] h; (((fieldVal h CVal.null "name")).truthy = true → ((fieldVal s_1.2 (evalBinOp .add CVal.null (CVal.int 1)) "name")).truthy = false → (callCFuncRet (c_Objects_typeobject_c_update_all_slots_L12277_fn (fuel + 2)) [a_type] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_update_all_slots_L12277_thm : c_Objects_typeobject_c_update_all_slots_L12277_spec := by unfold c_Objects_typeobject_c_update_all_slots_L12277_spec c_Objects_typeobject_c_update_all_slots_L12277_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12361-12375` (`_PyType_GetSlotWrapperNames`). -/
def c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn (fuel : Nat) : CFunc :=
  { name := "_PyType_GetSlotWrapperNames"
    pyFile := "Objects/typeobject.c"
    lineStart := 12361
    lineEnd := 12375
    params := []
    body := (.seq (.assignLocal "len" (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1))) (.seq (.callAssign "names" "PyList_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "names") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "slotdef" (.unop .addr (.index (.var "slotdefs") (.var "i")))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "PyList_SET_ITEM" [(.var "names"), (.var "i"), (.call "_Py_NewRef" [(.field (.var "slotdef") "name_strobj")])])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "names"))))))) }

def c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "PyList_New" [(evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn (fuel + 2)) [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn (fuel + 2)) [] h = s_1.1)))

theorem c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_thm : c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_spec := by unfold c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_spec c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-object-reduce-ex-impl-L8430"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object___reduce_ex___impl"]
    statement := "object___reduce_ex___impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:8430-8461"
    status := .proven
    prop := ``c_Objects_typeobject_c_object___reduce_ex___impl_L8430_spec
    thm := some ``c_Objects_typeobject_c_object___reduce_ex___impl_L8430_thm },
  { id := "c-wp-Objects-typeobject-c-type-add-methods-L8732"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_add_methods"]
    statement := "type_add_methods satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:8732-8745"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_add_methods_L8732_spec
    thm := some ``c_Objects_typeobject_c_type_add_methods_L8732_thm },
  { id := "c-wp-Objects-typeobject-c-type-add-members-L8749"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_add_members"]
    statement := "type_add_members satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/typeobject.c:8749-8769"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_add_members_L8749_spec
    thm := some ``c_Objects_typeobject_c_type_add_members_L8749_thm },
  { id := "c-wp-Objects-typeobject-c-type-add-getset-L8773"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_add_getset"]
    statement := "type_add_getset satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/typeobject.c:8773-8794"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_add_getset_L8773_spec
    thm := some ``c_Objects_typeobject_c_type_add_getset_L8773_thm },
  { id := "c-wp-Objects-typeobject-c-overrides-hash-L8865"
    pyFile := "Objects/typeobject.c"
    pyFns := ["overrides_hash"]
    statement := "overrides_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:8865-8875"
    status := .proven
    prop := ``c_Objects_typeobject_c_overrides_hash_L8865_spec
    thm := some ``c_Objects_typeobject_c_overrides_hash_L8865_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-fill-dict-L9238"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_fill_dict"]
    statement := "type_ready_fill_dict satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/typeobject.c:9238-9257"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_fill_dict_L9238_spec
    thm := some ``c_Objects_typeobject_c_type_ready_fill_dict_L9238_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-add-subclasses-L9454"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_add_subclasses"]
    statement := "type_ready_add_subclasses satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:9454-9465"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_add_subclasses_L9454_spec
    thm := some ``c_Objects_typeobject_c_type_ready_add_subclasses_L9454_thm },
  { id := "c-wp-Objects-typeobject-c-add-subclass-L9793"
    pyFile := "Objects/typeobject.c"
    pyFns := ["add_subclass"]
    statement := "add_subclass satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:9793-9823"
    status := .proven
    prop := ``c_Objects_typeobject_c_add_subclass_L9793_spec
    thm := some ``c_Objects_typeobject_c_add_subclass_L9793_thm },
  { id := "c-wp-Objects-typeobject-c-add-all-subclasses-L9826"
    pyFile := "Objects/typeobject.c"
    pyFns := ["add_all_subclasses"]
    statement := "add_all_subclasses satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:9826-9839"
    status := .proven
    prop := ``c_Objects_typeobject_c_add_all_subclasses_L9826_spec
    thm := some ``c_Objects_typeobject_c_add_all_subclasses_L9826_thm },
  { id := "c-wp-Objects-typeobject-c-remove-subclass-L9873"
    pyFile := "Objects/typeobject.c"
    pyFns := ["remove_subclass"]
    statement := "remove_subclass satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:9873-9893"
    status := .proven
    prop := ``c_Objects_typeobject_c_remove_subclass_L9873_spec
    thm := some ``c_Objects_typeobject_c_remove_subclass_L9873_thm },
  { id := "c-wp-Objects-typeobject-c-remove-all-subclasses-L9896"
    pyFile := "Objects/typeobject.c"
    pyFns := ["remove_all_subclasses"]
    statement := "remove_all_subclasses satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:9896-9909"
    status := .proven
    prop := ``c_Objects_typeobject_c_remove_all_subclasses_L9896_spec
    thm := some ``c_Objects_typeobject_c_remove_all_subclasses_L9896_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-indexargfunc-L10073"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_indexargfunc"]
    statement := "wrap_indexargfunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10073-10086"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_indexargfunc_L10073_spec
    thm := some ``c_Objects_typeobject_c_wrap_indexargfunc_L10073_thm },
  { id := "c-wp-Objects-typeobject-c-getindex-L10089"
    pyFile := "Objects/typeobject.c"
    pyFns := ["getindex"]
    statement := "getindex satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:10089-10108"
    status := .proven
    prop := ``c_Objects_typeobject_c_getindex_L10089_spec
    thm := some ``c_Objects_typeobject_c_getindex_L10089_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-sq-item-L10111"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_sq_item"]
    statement := "wrap_sq_item satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10111-10127"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_sq_item_L10111_spec
    thm := some ``c_Objects_typeobject_c_wrap_sq_item_L10111_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-sq-setitem-L10130"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_sq_setitem"]
    statement := "wrap_sq_setitem satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10130-10146"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_sq_setitem_L10130_spec
    thm := some ``c_Objects_typeobject_c_wrap_sq_setitem_L10130_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-sq-delitem-L10149"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_sq_delitem"]
    statement := "wrap_sq_delitem satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10149-10166"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_sq_delitem_L10149_spec
    thm := some ``c_Objects_typeobject_c_wrap_sq_delitem_L10149_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-objobjproc-L10170"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_objobjproc"]
    statement := "wrap_objobjproc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10170-10184"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_objobjproc_L10170_spec
    thm := some ``c_Objects_typeobject_c_wrap_objobjproc_L10170_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-delitem-L10202"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_delitem"]
    statement := "wrap_delitem satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10202-10215"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_delitem_L10202_spec
    thm := some ``c_Objects_typeobject_c_wrap_delitem_L10202_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-delattr-L10301"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_delattr"]
    statement := "wrap_delattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10301-10316"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_delattr_L10301_spec
    thm := some ``c_Objects_typeobject_c_wrap_delattr_L10301_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-descr-get-L10394"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_descr_get"]
    statement := "wrap_descr_get satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:10394-10412"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_descr_get_L10394_spec
    thm := some ``c_Objects_typeobject_c_wrap_descr_get_L10394_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-buffer-L10446"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_buffer"]
    statement := "wrap_buffer satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10446-10465"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_buffer_L10446_spec
    thm := some ``c_Objects_typeobject_c_wrap_buffer_L10446_thm },
  { id := "c-wp-Objects-typeobject-c-add-tp-new-wrapper-L10600"
    pyFile := "Objects/typeobject.c"
    pyFns := ["add_tp_new_wrapper"]
    statement := "add_tp_new_wrapper satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10600-10619"
    status := .proven
    prop := ``c_Objects_typeobject_c_add_tp_new_wrapper_L10600_spec
    thm := some ``c_Objects_typeobject_c_add_tp_new_wrapper_L10600_thm },
  { id := "c-wp-Objects-typeobject-c-slot-sq-ass-item-L10761"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_sq_ass_item"]
    statement := "slot_sq_ass_item satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:10761-10788"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_sq_ass_item_L10761_spec
    thm := some ``c_Objects_typeobject_c_slot_sq_ass_item_L10761_thm },
  { id := "c-wp-Objects-typeobject-c-slot-mp-ass-subscript-L10818"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_mp_ass_subscript"]
    statement := "slot_mp_ass_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10818-10837"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_spec
    thm := some ``c_Objects_typeobject_c_slot_mp_ass_subscript_L10818_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-repr-L10988"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_repr"]
    statement := "slot_tp_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10988-10999"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_repr_L10988_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_repr_L10988_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-setattro-L11142"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_setattro"]
    statement := "slot_tp_setattro satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:11142-11160"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_setattro_L11142_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_setattro_L11142_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-descr-set-L11259"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_descr_set"]
    statement := "slot_tp_descr_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:11259-11277"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_descr_set_L11259_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_descr_set_L11259_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-new-L11297"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_new"]
    statement := "slot_tp_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:11297-11314"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_new_L11297_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_new_L11297_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-finalize-L11317"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_finalize"]
    statement := "slot_tp_finalize satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:11317-11344"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_finalize_L11317_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_finalize_L11317_thm },
  { id := "c-wp-Objects-typeobject-c-has-slotdef-L11933"
    pyFile := "Objects/typeobject.c"
    pyFns := ["has_slotdef"]
    statement := "has_slotdef satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:11933-11941"
    status := .proven
    prop := ``c_Objects_typeobject_c_has_slotdef_L11933_spec
    thm := some ``c_Objects_typeobject_c_has_slotdef_L11933_thm },
  { id := "c-wp-Objects-typeobject-c-update-slots-callback-L12172"
    pyFile := "Objects/typeobject.c"
    pyFns := ["update_slots_callback"]
    statement := "update_slots_callback satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:12172-12184"
    status := .proven
    prop := ``c_Objects_typeobject_c_update_slots_callback_L12172_spec
    thm := some ``c_Objects_typeobject_c_update_slots_callback_L12172_thm },
  { id := "c-wp-Objects-typeobject-c-fixup-slot-dispatchers-L12232"
    pyFile := "Objects/typeobject.c"
    pyFns := ["fixup_slot_dispatchers"]
    statement := "fixup_slot_dispatchers satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:12232-12243"
    status := .proven
    prop := ``c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_spec
    thm := some ``c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_thm },
  { id := "c-wp-Objects-typeobject-c-update-all-slots-L12249"
    pyFile := "Objects/typeobject.c"
    pyFns := ["update_all_slots"]
    statement := "update_all_slots satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:12249-12271"
    status := .proven
    prop := ``c_Objects_typeobject_c_update_all_slots_L12249_spec
    thm := some ``c_Objects_typeobject_c_update_all_slots_L12249_thm },
  { id := "c-wp-Objects-typeobject-c-update-all-slots-L12277"
    pyFile := "Objects/typeobject.c"
    pyFns := ["update_all_slots"]
    statement := "update_all_slots satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:12277-12285"
    status := .proven
    prop := ``c_Objects_typeobject_c_update_all_slots_L12277_spec
    thm := some ``c_Objects_typeobject_c_update_all_slots_L12277_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetSlotWrapperNames-L12361"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_GetSlotWrapperNames"]
    statement := "_PyType_GetSlotWrapperNames satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:12361-12375"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_spec
    thm := some ``c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_thm }
]

end PyLean.CWP.CWave23b
