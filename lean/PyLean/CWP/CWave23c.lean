import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:12381-12422` (`type_new_set_names`). -/
def c_Objects_typeobject_c_type_new_set_names_L12381_fn (fuel : Nat) : CFunc :=
  { name := "type_new_set_names"
    pyFile := "Objects/typeobject.c"
    lineStart := 12381
    lineEnd := 12422
    params := ["type"]
    body := (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.callAssign "names_to_set" "PyDict_Copy" [(.var "dict")]) (.seq (.ifElse (.binop .eq (.var "names_to_set") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "names_to_set"), (.unop .addr (.var "i")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.callAssign "set_name" "_PyObject_LookupSpecial" [(.var "value"), (.unop .addr (.opaque "_Py_ID:__set_name__" []))]) (.seq (.ifElse (.binop .eq (.var "set_name") (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop .nop) .nop) (.seq (.callAssign "res" "PyObject_CallFunctionObjArgs" [(.var "set_name"), (.var "type"), (.var "key"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "set_name")])) (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "_PyErr_FormatNote" [(.str "Error calling __set_name__ on '%.100s' instance %R in '%.100s'"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name"), (.var "key"), (.field (.var "type") "tp_name")])) (.exprStmt (.call "Py_DECREF" [(.var "res")])))))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names_to_set")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names_to_set")])) (.ret (.unop .neg (.int 1))))))))))) }

def c_Objects_typeobject_c_type_new_set_names_L12381_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat),
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDict_Copy" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_new_set_names_L12381_fn (fuel + 2)) [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDict_Copy" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_new_set_names_L12381_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_set_names_L12381_thm : c_Objects_typeobject_c_type_new_set_names_L12381_spec := by unfold c_Objects_typeobject_c_type_new_set_names_L12381_spec c_Objects_typeobject_c_type_new_set_names_L12381_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12427-12450` (`type_new_init_subclass`). -/
def c_Objects_typeobject_c_type_new_init_subclass_L12427_fn : CFunc :=
  { name := "type_new_init_subclass"
    pyFile := "Objects/typeobject.c"
    lineStart := 12427
    lineEnd := 12450
    params := ["type", "kwds"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.var "type"), (.var "type")])) (.seq (.callAssign "super" "PyObject_Vectorcall" [(.unop .addr (.var "PySuper_Type")), (.var "args"), (.int 2), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "super") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "func" "PyObject_GetAttr" [(.var "super"), (.unop .addr (.opaque "_Py_ID:__init_subclass__" []))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "super")])) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "result" "PyObject_VectorcallDict" [(.var "func"), (.int 0), (.int 0), (.var "kwds")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))))))))) }

def c_Objects_typeobject_c_type_new_init_subclass_L12427_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyObject_Vectorcall" [(evalUnOp .addr CVal.null), (CVal.opaque "init_list" [a_type, a_type]), (CVal.int 2), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_init_subclass_L12427_fn [a_type, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Vectorcall" [(evalUnOp .addr CVal.null), (CVal.opaque "init_list" [a_type, a_type]), (CVal.int 2), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__init_subclass__" []))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_init_subclass_L12427_fn [a_type, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Vectorcall" [(evalUnOp .addr CVal.null), (CVal.opaque "init_list" [a_type, a_type]), (CVal.int 2), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__init_subclass__" []))] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyObject_VectorcallDict" [s_2.1, (CVal.int 0), (CVal.int 0), a_kwds] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_init_subclass_L12427_fn [a_type, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Vectorcall" [(evalUnOp .addr CVal.null), (CVal.opaque "init_list" [a_type, a_type]), (CVal.int 2), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__init_subclass__" []))] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyObject_VectorcallDict" [s_2.1, (CVal.int 0), (CVal.int 0), a_kwds] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_init_subclass_L12427_fn [a_type, a_kwds] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_init_subclass_L12427_thm : c_Objects_typeobject_c_type_new_init_subclass_L12427_spec := by unfold c_Objects_typeobject_c_type_new_init_subclass_L12427_spec c_Objects_typeobject_c_type_new_init_subclass_L12427_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12468-12509` (`recurse_down_subclasses`). -/
def c_Objects_typeobject_c_recurse_down_subclasses_L12468_fn (fuel : Nat) : CFunc :=
  { name := "recurse_down_subclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 12468
    lineEnd := 12509
    params := ["type", "attr_name", "callback", "data"]
    body := (.seq (.callAssign "subclasses" "lookup_tp_subclasses" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "subclasses") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "subclasses"), (.unop .addr (.var "i")), (.int 0), (.unop .addr (.var "ref"))]) (.seq (.callAssign "subclass" "type_from_ref" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.var "subclass") (.int 0)) .nop .nop) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "subclass")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "dict") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.var "attr_name")]) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subclass")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .gt (.var "r") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "subclass")])) .nop))) .nop) (.seq (.ifElse (.binop .lt (.call "update_subclasses" [(.var "subclass"), (.var "attr_name"), (.var "callback"), (.var "data")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subclass")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "subclass")])))))))) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_recurse_down_subclasses_L12468_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (a_attr_name : CVal) (a_callback : CVal) (a_data : CVal),
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_recurse_down_subclasses_L12468_fn (fuel + 2)) [a_type, a_attr_name, a_callback, a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_type] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c_recurse_down_subclasses_L12468_fn (fuel + 2)) [a_type, a_attr_name, a_callback, a_data] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_recurse_down_subclasses_L12468_thm : c_Objects_typeobject_c_recurse_down_subclasses_L12468_spec := by unfold c_Objects_typeobject_c_recurse_down_subclasses_L12468_spec c_Objects_typeobject_c_recurse_down_subclasses_L12468_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:12611-12636` (`PyType_Freeze`). -/
def c_Objects_typeobject_c_PyType_Freeze_L12611_fn : CFunc :=
  { name := "PyType_Freeze"
    pyFile := "Objects/typeobject.c"
    lineStart := 12611
    lineEnd := 12636
    params := ["type"]
    body := (.seq (.callAssign "mro" "type_get_mro" [(.var "type"), (.int 0)]) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mro")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mro")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "unable to get the type MRO")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "check" "check_immutable_bases" [(.field (.var "type") "tp_name"), (.var "mro"), (.int 1)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mro")])) (.seq (.ifElse (.binop .lt (.var "check") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .shl (.int 1) (.int 8))])) (.seq (.exprStmt (.call "type_modified_unlocked" [(.var "type")])) (.ret (.int 0))))))))) }

def c_Objects_typeobject_c_PyType_Freeze_L12611_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (let s_1 := defaultCEnv "type_get_mro" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_Freeze_L12611_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_Freeze_L12611_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "type_get_mro" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "check_immutable_bases" [(s_3.2.fields o_type "tp_name"), s_1.1, (CVal.int 1)] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_Freeze_L12611_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "type_get_mro" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "check_immutable_bases" [(s_3.2.fields o_type "tp_name"), s_1.1, (CVal.int 1)] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_Freeze_L12611_fn [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_PyType_Freeze_L12611_thm : c_Objects_typeobject_c_PyType_Freeze_L12611_spec := by unfold c_Objects_typeobject_c_PyType_Freeze_L12611_spec c_Objects_typeobject_c_PyType_Freeze_L12611_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4418-4436` (`type_new_slots_impl`). -/
def c_Objects_typeobject_c_type_new_slots_impl_L4418_fn : CFunc :=
  { name := "type_new_slots_impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 4418
    lineEnd := 4436
    params := ["ctx", "dict"]
    body := (.seq (.ifElse (.binop .lt (.call "type_new_visit_slots" [(.var "ctx")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "new_slots" "type_new_copy_slots" [(.var "ctx"), (.var "dict")]) (.seq (.ifElse (.binop .eq (.var "new_slots") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "ctx") "slots"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "new_slots")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.assignField (.var "ctx") "nslot" (.call "PyTuple_GET_SIZE" [(.var "new_slots")])) (.seq (.exprStmt (.call "type_new_slots_bases" [(.var "ctx")])) (.ret (.int 0))))))))) }

def c_Objects_typeobject_c_type_new_slots_impl_L4418_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "type_new_visit_slots" [(CVal.ptr o_ctx)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_slots_impl_L4418_fn [(CVal.ptr o_ctx), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "type_new_visit_slots" [(CVal.ptr o_ctx)] h; let s_2 := defaultCEnv "type_new_copy_slots" [(CVal.ptr o_ctx), a_dict] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_slots_impl_L4418_fn [(CVal.ptr o_ctx), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "type_new_visit_slots" [(CVal.ptr o_ctx)] h; let s_2 := defaultCEnv "type_new_copy_slots" [(CVal.ptr o_ctx), a_dict] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_slots_impl_L4418_fn [(CVal.ptr o_ctx), a_dict] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_slots_impl_L4418_thm : c_Objects_typeobject_c_type_new_slots_impl_L4418_spec := by unfold c_Objects_typeobject_c_type_new_slots_impl_L4418_spec c_Objects_typeobject_c_type_new_slots_impl_L4418_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4535-4557` (`type_new_set_module`). -/
def c_Objects_typeobject_c_type_new_set_module_L4535_fn : CFunc :=
  { name := "type_new_set_module"
    pyFile := "Objects/typeobject.c"
    lineStart := 4535
    lineEnd := 4557
    params := ["dict"]
    body := (.seq (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" []))]) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "r") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "r" "PyDict_GetItemRef" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "module"))]) (.seq (.ifElse (.var "module") (.seq (.callAssign "r" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" [])), (.var "module")]) (.exprStmt (.call "Py_DECREF" [(.var "module")]))) .nop) (.ret (.var "r"))))))))) }

def c_Objects_typeobject_c_type_new_set_module_L4535_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal),
    (let s_1 := defaultCEnv "PyDict_Contains" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_module_L4535_fn [a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_Contains" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_module_L4535_fn [a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_Contains" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "PyEval_GetGlobals" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_module_L4535_fn [a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_Contains" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "PyEval_GetGlobals" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_set_module_L4535_fn [a_dict] h = s_3.1)))

theorem c_Objects_typeobject_c_type_new_set_module_L4535_thm : c_Objects_typeobject_c_type_new_set_module_L4535_spec := by unfold c_Objects_typeobject_c_type_new_set_module_L4535_spec c_Objects_typeobject_c_type_new_set_module_L4535_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4594-4625` (`type_new_set_doc`). -/
def c_Objects_typeobject_c_type_new_set_doc_L4594_fn : CFunc :=
  { name := "type_new_set_doc"
    pyFile := "Objects/typeobject.c"
    lineStart := 4594
    lineEnd := 4625
    params := ["type", "dict"]
    body := (.seq (.callAssign "doc" "PyDict_GetItemWithError" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__doc__" []))]) (.seq (.ifElse (.binop .eq (.var "doc") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "doc")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.int 0)) .nop) (.seq (.callAssign "doc_str" "PyUnicode_AsUTF8" [(.var "doc")]) (.seq (.ifElse (.binop .eq (.var "doc_str") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "size" (.binop .add (.call "strlen" [(.var "doc_str")]) (.int 1))) (.seq (.callAssign "tp_doc" "PyMem_Malloc" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "tp_doc") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "tp_doc"), (.var "doc_str"), (.var "size")])) (.seq (.assignField (.var "type") "tp_doc" (.var "tp_doc")) (.ret (.int 0)))))))))))) }

def c_Objects_typeobject_c_type_new_set_doc_L4594_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8" [s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8" [s_1.1] s_3.2; let s_5 := defaultCEnv "strlen" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_5.1 (CVal.int 1))] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8" [s_1.1] s_3.2; let s_5 := defaultCEnv "strlen" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_5.1 (CVal.int 1))] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_set_doc_L4594_fn [(CVal.ptr o_type), a_dict] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_set_doc_L4594_thm : c_Objects_typeobject_c_type_new_set_doc_L4594_spec := by unfold c_Objects_typeobject_c_type_new_set_doc_L4594_spec c_Objects_typeobject_c_type_new_set_doc_L4594_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4927-4954` (`type_new_get_slots`). -/
def c_Objects_typeobject_c_type_new_get_slots_L4927_fn : CFunc :=
  { name := "type_new_get_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 4927
    lineEnd := 4954
    params := ["ctx", "dict"]
    body := (.seq (.callAssign "slots" "PyDict_GetItemWithError" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__slots__" []))]) (.seq (.ifElse (.binop .eq (.var "slots") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "ctx") "slots" (.int 0)) (.seq (.assignField (.var "ctx") "nslot" (.int 0)) (.ret (.int 0))))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "slots")]), (.binop .shl (.int 1) (.int 28))]) (.callAssign "new_slots" "PyTuple_Pack" [(.int 1), (.var "slots")]) (.callAssign "new_slots" "PySequence_Tuple" [(.var "slots")])) (.seq (.ifElse (.binop .eq (.var "new_slots") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "ctx") "slots" (.var "new_slots")) (.seq (.assignField (.var "ctx") "nslot" (.call "PyTuple_GET_SIZE" [(.var "new_slots")])) (.ret (.int 0))))))))) }

def c_Objects_typeobject_c_type_new_get_slots_L4927_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PySequence_Tuple" [s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__slots__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PySequence_Tuple" [s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_get_slots_L4927_fn [(CVal.ptr o_ctx), a_dict] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_get_slots_L4927_thm : c_Objects_typeobject_c_type_new_get_slots_L4927_spec := by unfold c_Objects_typeobject_c_type_new_get_slots_L4927_spec c_Objects_typeobject_c_type_new_get_slots_L4927_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:6036-6057` (`get_base_by_token_recursive`). -/
def c_Objects_typeobject_c_get_base_by_token_recursive_L6036_fn (fuel : Nat) : CFunc :=
  { name := "get_base_by_token_recursive"
    pyFile := "Objects/typeobject.c"
    lineStart := 6036
    lineEnd := 6057
    params := ["bases", "token"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "bases")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "base" (.index (.field (.var "bases") "ob_item") (.var "i"))) (.seq (.ifElse (.unop .not (.call "_PyType_HasFeature" [(.var "base"), (.binop .shl (.int 1) (.int 9))])) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "base") "ht_token") (.var "token")) (.assignLocal "res" (.var "base")) .nop) (.seq (.callAssign "base" "get_base_by_token_recursive" [(.call "lookup_tp_bases" [(.var "base")]), (.var "token")]) (.ifElse (.binop .ne (.var "base") (.int 0)) (.assignLocal "res" (.var "base")) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "res")))))) }

def c_Objects_typeobject_c_get_base_by_token_recursive_L6036_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bases : Nat) (a_token : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_bases)] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_base_by_token_recursive_L6036_fn (fuel + 2)) [(CVal.ptr o_bases), a_token] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_get_base_by_token_recursive_L6036_thm : c_Objects_typeobject_c_get_base_by_token_recursive_L6036_spec := by unfold c_Objects_typeobject_c_get_base_by_token_recursive_L6036_spec c_Objects_typeobject_c_get_base_by_token_recursive_L6036_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:6531-6551` (`set_flags_recursive`). -/
def c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel : Nat) : CFunc :=
  { name := "set_flags_recursive"
    pyFile := "Objects/typeobject.c"
    lineStart := 6531
    lineEnd := 6551
    params := ["self", "mask", "flags"]
    body := (.seq (.ifElse (.binop .or (.call "PyType_HasFeature" [(.var "self"), (.binop .shl (.int 1) (.int 8))]) (.binop .eq (.binop .band (.field (.var "self") "tp_flags") (.var "mask")) (.var "flags"))) (.ret .void) .nop) (.seq (.exprStmt (.call "type_set_flags_with_mask" [(.var "self"), (.var "mask"), (.var "flags")])) (.seq (.callAssign "children" "_PyType_GetSubclasses" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "children") (.int 0)) (.ret .void) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyList_GET_SIZE" [(.var "children")])) (.seq (.seq (.assignLocal "child" (.index (.field (.var "children") "ob_item") (.var "i"))) (.exprStmt (.call "set_flags_recursive" [(.var "child"), (.var "mask"), (.var "flags")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "Py_DECREF" [(.var "children")]))))))) }

def c_Objects_typeobject_c_set_flags_recursive_L6531_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_mask : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; (((evalBinOp .or s_1.1 (evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "tp_flags") a_mask) a_flags))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; let s_2 := defaultCEnv "type_set_flags_with_mask" [(CVal.ptr o_self), a_mask, a_flags] s_1.2; let s_3 := defaultCEnv "_PyType_GetSubclasses" [(CVal.ptr o_self)] s_2.2; (((evalBinOp .or s_1.1 (evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "tp_flags") a_mask) a_flags))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; let s_2 := defaultCEnv "type_set_flags_with_mask" [(CVal.ptr o_self), a_mask, a_flags] s_1.2; let s_3 := defaultCEnv "_PyType_GetSubclasses" [(CVal.ptr o_self)] s_2.2; let s_4 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; (((evalBinOp .or s_1.1 (evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "tp_flags") a_mask) a_flags))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; let s_2 := defaultCEnv "type_set_flags_with_mask" [(CVal.ptr o_self), a_mask, a_flags] s_1.2; let s_3 := defaultCEnv "_PyType_GetSubclasses" [(CVal.ptr o_self)] s_2.2; let s_4 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_3.2; let s_5 := defaultCEnv "set_flags_recursive" [(indexVal s_4.2 (fieldVal s_4.2 s_3.1 "ob_item") (CVal.int 0)), a_mask, a_flags] s_4.2; let s_6 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_3.1] s_6.2; (((evalBinOp .or s_1.1 (evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "tp_flags") a_mask) a_flags))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_6.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_set_flags_recursive_L6531_fn (fuel + 2)) [(CVal.ptr o_self), a_mask, a_flags] h).exc = (s_7.2).exc)))

theorem c_Objects_typeobject_c_set_flags_recursive_L6531_thm : c_Objects_typeobject_c_set_flags_recursive_L6531_spec := by unfold c_Objects_typeobject_c_set_flags_recursive_L6531_spec c_Objects_typeobject_c_set_flags_recursive_L6531_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:973-980` (`_PyCodegen_EnterAnonymousScope`). -/
def c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_fn : CFunc :=
  { name := "_PyCodegen_EnterAnonymousScope"
    pyFile := "Python/codegen.c"
    lineStart := 973
    lineEnd := 980
    params := ["c", "mod"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_enter_scope" [(.var "c"), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_module" [])), (.int 0), (.var "mod"), (.int 1), (.int 0), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) }

def c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_mod : CVal),
    (let s_1 := defaultCEnv "codegen_enter_scope" [a_c, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_module" [])), (CVal.int 0), a_mod, (CVal.int 1), (CVal.int 0), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_fn [a_c, a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_enter_scope" [a_c, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_module" [])), (CVal.int 0), a_mod, (CVal.int 1), (CVal.int 0), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_fn [a_c, a_mod] h = (CVal.int 0))))

theorem c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_thm : c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_spec := by unfold c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_spec c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1023-1033` (`codegen_decorators`). -/
def c_Python_codegen_c_codegen_decorators_L1023_fn (fuel : Nat) : CFunc :=
  { name := "codegen_decorators"
    pyFile := "Python/codegen.c"
    lineStart := 1023
    lineEnd := 1033
    params := ["c", "decos"]
    body := (.seq (.ifElse (.unop .not (.var "decos")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "decos") (.int 0)) (.int 0) (.field (.var "decos") "size"))) (.seq (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.index (.field (.var "decos") "typed_elements") (.var "i"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_decorators_L1023_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_decos : Nat),
    (((evalUnOp .not (CVal.ptr o_decos))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_decorators_L1023_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_decorators_L1023_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, (indexVal (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2.fields o_decos "typed_elements") (CVal.int 0))] (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2; (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1)).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_decorators_L1023_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, (indexVal (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2.fields o_decos "typed_elements") (CVal.int 0))] (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2; (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1)).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_decos "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_decorators_L1023_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_decorators_L1023_thm : c_Python_codegen_c_codegen_decorators_L1023_spec := by unfold c_Python_codegen_c_codegen_decorators_L1023_spec c_Python_codegen_c_codegen_decorators_L1023_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1036-1047` (`codegen_apply_decorators`). -/
def c_Python_codegen_c_codegen_apply_decorators_L1036_fn (fuel : Nat) : CFunc :=
  { name := "codegen_apply_decorators"
    pyFile := "Python/codegen.c"
    lineStart := 1036
    lineEnd := 1047
    params := ["c", "decos"]
    body := (.seq (.ifElse (.unop .not (.var "decos")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.binop .sub (.ite (.binop .eq (.var "decos") (.int 0)) (.int 0) (.field (.var "decos") "size")) (.int 1))) (.whileLoop fuel (.binop .gt (.var "i") (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 50), (.int 0), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_apply_decorators_L1036_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_decos : Nat),
    (((evalUnOp .not (CVal.ptr o_decos))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_apply_decorators_L1036_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1 (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_apply_decorators_L1036_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 50), (CVal.int 0), (CVal.opaque "compound_lit" [])] s_1.2; (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1 (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_apply_decorators_L1036_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 50), (CVal.int 0), (CVal.opaque "compound_lit" [])] s_1.2; (((evalUnOp .not (CVal.ptr o_decos))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1 (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_decos) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_decos "size"), h)).1 (CVal.int 1)) (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_apply_decorators_L1036_fn (fuel + 2)) [a_c, (CVal.ptr o_decos)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_apply_decorators_L1036_thm : c_Python_codegen_c_codegen_apply_decorators_L1036_spec := by unfold c_Python_codegen_c_codegen_apply_decorators_L1036_spec c_Python_codegen_c_codegen_apply_decorators_L1036_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1050-1078` (`codegen_kwonlydefaults`). -/
def c_Python_codegen_c_codegen_kwonlydefaults_L1050_fn (fuel : Nat) : CFunc :=
  { name := "codegen_kwonlydefaults"
    pyFile := "Python/codegen.c"
    lineStart := 1050
    lineEnd := 1078
    params := ["c", "loc", "kwonlyargs", "kw_defaults"]
    body := (.seq (.assignLocal "default_count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "kwonlyargs") (.int 0)) (.int 0) (.field (.var "kwonlyargs") "size"))) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "kwonlyargs") "typed_elements") (.var "i"))) (.seq (.assignLocal "default_" (.index (.field (.var "kw_defaults") "typed_elements") (.var "i"))) (.ifElse (.var "default_") (.seq (.assignLocal "default_count" (.binop .add (.var "default_count") (.int 1))) (.seq (.callAssign "mangled" "_PyCompile_MaybeMangle" [(.var "c"), (.field (.var "arg") "arg")]) (.seq (.ifElse (.unop .not (.var "mangled")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const_new" [(.var "c"), (.var "loc"), (.var "mangled")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.var "default_")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.var "default_count") (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 45), (.var "default_count"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 1))) (.ret (.int 0))))) }

def c_Python_codegen_c_codegen_kwonlydefaults_L1050_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_kwonlyargs : Nat) (o_kw_defaults : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).1)).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_kwonlydefaults_L1050_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_kwonlyargs), (CVal.ptr o_kw_defaults)] h = (CVal.int 0)))

theorem c_Python_codegen_c_codegen_kwonlydefaults_L1050_thm : c_Python_codegen_c_codegen_kwonlydefaults_L1050_spec := by unfold c_Python_codegen_c_codegen_kwonlydefaults_L1050_spec c_Python_codegen_c_codegen_kwonlydefaults_L1050_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1081-1086` (`codegen_visit_annexpr`). -/
def c_Python_codegen_c_codegen_visit_annexpr_L1081_fn : CFunc :=
  { name := "codegen_visit_annexpr"
    pyFile := "Python/codegen.c"
    lineStart := 1081
    lineEnd := 1086
    params := ["c", "annotation"]
    body := (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const_new" [(.var "c"), (.var "loc"), (.call "_PyAST_ExprAsUnicode" [(.var "annotation")])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_visit_annexpr_L1081_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_annotation : CVal),
    (let s_1 := defaultCEnv "_PyAST_ExprAsUnicode" [a_annotation] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, (CVal.opaque "compound_lit" []), s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_visit_annexpr_L1081_fn [a_c, a_annotation] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyAST_ExprAsUnicode" [a_annotation] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, (CVal.opaque "compound_lit" []), s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_visit_annexpr_L1081_fn [a_c, a_annotation] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_visit_annexpr_L1081_thm : c_Python_codegen_c_codegen_visit_annexpr_L1081_spec := by unfold c_Python_codegen_c_codegen_visit_annexpr_L1081_spec c_Python_codegen_c_codegen_visit_annexpr_L1081_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1123-1138` (`codegen_argannotations`). -/
def c_Python_codegen_c_codegen_argannotations_L1123_fn (fuel : Nat) : CFunc :=
  { name := "codegen_argannotations"
    pyFile := "Python/codegen.c"
    lineStart := 1123
    lineEnd := 1138
    params := ["c", "args", "annotations_len", "loc"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "args") (.int 0)) (.int 0) (.field (.var "args") "size"))) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "args") "typed_elements") (.var "i"))) (.ifElse (.binop .eq (.call "codegen_argannotation" [(.var "c"), (.field (.var "arg") "arg"), (.field (.var "arg") "annotation"), (.var "annotations_len"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_codegen_c_codegen_argannotations_L1123_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_args : Nat) (a_annotations_len : CVal) (a_loc : CVal),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_argannotations_L1123_fn (fuel + 2)) [a_c, (CVal.ptr o_args), a_annotations_len, a_loc] h = (CVal.int 0)))

theorem c_Python_codegen_c_codegen_argannotations_L1123_thm : c_Python_codegen_c_codegen_argannotations_L1123_spec := by unfold c_Python_codegen_c_codegen_argannotations_L1123_spec c_Python_codegen_c_codegen_argannotations_L1123_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1292-1378` (`codegen_type_params`). -/
def c_Python_codegen_c_codegen_type_params_L1292_fn (fuel : Nat) : CFunc :=
  { name := "codegen_type_params"
    pyFile := "Python/codegen.c"
    lineStart := 1292
    lineEnd := 1378
    params := ["c", "type_params"]
    body := (.seq (.ifElse (.unop .not (.var "type_params")) (.ret (.int 0)) .nop) (.seq (.assignLocal "n" (.ite (.binop .eq (.var "type_params") (.int 0)) (.int 0) (.field (.var "type_params") "size"))) (.seq (.assignLocal "seen_default" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "typeparam" (.index (.field (.var "type_params") "typed_elements") (.var "i"))) (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.switch (.field (.var "typeparam") "kind") [(1, (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "TypeVar") "name")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "typeparam") "v") "TypeVar") "bound") (.seq (.assignLocal "bound" (.field (.field (.field (.var "typeparam") "v") "TypeVar") "bound")) (.seq (.ifElse (.binop .eq (.call "codegen_type_param_bound_or_default" [(.var "c"), (.var "bound"), (.field (.field (.field (.var "typeparam") "v") "TypeVar") "name"), (.var "typeparam"), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "intrinsic" (.ite (.binop .eq (.field (.var "bound") "kind") (.int 28)) (.int 3) (.int 2))) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 52), (.var "intrinsic"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 51), (.int 7), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.ifElse (.field (.field (.field (.var "typeparam") "v") "TypeVar") "default_value") (.seq (.assignLocal "seen_default" (.int 1)) (.seq (.assignLocal "default_" (.field (.field (.field (.var "typeparam") "v") "TypeVar") "default_value")) (.seq (.ifElse (.binop .eq (.call "codegen_type_param_bound_or_default" [(.var "c"), (.var "default_"), (.field (.field (.field (.var "typeparam") "v") "TypeVar") "name"), (.binop .add (.var "typeparam") (.int 1)), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 52), (.int 5), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.ifElse (.var "seen_default") (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "non-default type parameter '%U' follows default type parameter"), (.field (.field (.field (.var "typeparam") "v") "TypeVar") "name")])) .nop)) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 57), (.int 1), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "TypeVar") "name"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))), (3, (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "name")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 51), (.int 9), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "default_value") (.seq (.assignLocal "default_" (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "default_value")) (.seq (.ifElse (.binop .eq (.call "codegen_type_param_bound_or_default" [(.var "c"), (.var "default_"), (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "name"), (.var "typeparam"), (.int 1)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 52), (.int 5), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "seen_default" (.int 1))))) (.ifElse (.var "seen_default") (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "non-default type parameter '%U' follows default type parameter"), (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "name")])) .nop)) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 57), (.int 1), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "TypeVarTuple") "name"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))), (2, (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "name")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 51), (.int 8), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "default_value") (.seq (.assignLocal "default_" (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "default_value")) (.seq (.ifElse (.binop .eq (.call "codegen_type_param_bound_or_default" [(.var "c"), (.var "default_"), (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "name"), (.var "typeparam"), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 52), (.int 5), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "seen_default" (.int 1))))) (.ifElse (.var "seen_default") (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "non-default type parameter '%U' follows default type parameter"), (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "name")])) .nop)) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 57), (.int 1), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "typeparam") "v") "ParamSpec") "name"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))))))] .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 49), (.var "n"), (.opaque "compound_lit" [])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Python_codegen_c_codegen_type_params_L1292_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_type_params : Nat),
    (((evalUnOp .not (CVal.ptr o_type_params))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_type_params_L1292_fn (fuel + 2)) [a_c, (CVal.ptr o_type_params)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 49), (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).1, (CVal.opaque "compound_lit" [])] s_1.2; (((evalUnOp .not (CVal.ptr o_type_params))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).1)).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_type_params_L1292_fn (fuel + 2)) [a_c, (CVal.ptr o_type_params)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 49), (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).1, (CVal.opaque "compound_lit" [])] s_1.2; (((evalUnOp .not (CVal.ptr o_type_params))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_type_params "size"), h)).1)).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_type_params_L1292_fn (fuel + 2)) [a_c, (CVal.ptr o_type_params)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_type_params_L1292_thm : c_Python_codegen_c_codegen_type_params_L1292_spec := by unfold c_Python_codegen_c_codegen_type_params_L1292_spec c_Python_codegen_c_codegen_type_params_L1292_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1581-1587` (`codegen_set_type_params_in_class`). -/
def c_Python_codegen_c_codegen_set_type_params_in_class_L1581_fn : CFunc :=
  { name := "codegen_set_type_params_in_class"
    pyFile := "Python/codegen.c"
    lineStart := 1581
    lineEnd := 1587
    params := ["c", "loc"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_type_params" [])), (.int 1)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "_Py_ID:__type_params__" [])), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_set_type_params_in_class_L1581_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "codegen_nameop" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_type_params" [])), (CVal.int 1)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_set_type_params_in_class_L1581_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_nameop" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_type_params" [])), (CVal.int 1)] h; let s_2 := defaultCEnv "codegen_nameop" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), (CVal.int 2)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_set_type_params_in_class_L1581_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_nameop" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_type_params" [])), (CVal.int 1)] h; let s_2 := defaultCEnv "codegen_nameop" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), (CVal.int 2)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_set_type_params_in_class_L1581_fn [a_c, a_loc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_set_type_params_in_class_L1581_thm : c_Python_codegen_c_codegen_set_type_params_in_class_L1581_spec := by unfold c_Python_codegen_c_codegen_set_type_params_in_class_L1581_spec c_Python_codegen_c_codegen_set_type_params_in_class_L1581_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:296-304` (`codegen_addop_load_const`). -/
def c_Python_codegen_c_codegen_addop_load_const_L296_fn : CFunc :=
  { name := "codegen_addop_load_const"
    pyFile := "Python/codegen.c"
    lineStart := 296
    lineEnd := 304
    params := ["c", "loc", "o"]
    body := (.seq (.callAssign "arg" "_PyCompile_AddConst" [(.var "c"), (.var "o")]) (.seq (.ifElse (.binop .lt (.var "arg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 81), (.var "arg"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Python_codegen_c_codegen_addop_load_const_L296_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_o : CVal),
    (let s_1 := defaultCEnv "_PyCompile_AddConst" [a_c, a_o] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_load_const_L296_fn [a_c, a_loc, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_AddConst" [a_c, a_o] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 81), s_1.1, a_loc] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_load_const_L296_fn [a_c, a_loc, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_AddConst" [a_c, a_o] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 81), s_1.1, a_loc] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_addop_load_const_L296_fn [a_c, a_loc, a_o] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_addop_load_const_L296_thm : c_Python_codegen_c_codegen_addop_load_const_L296_spec := by unfold c_Python_codegen_c_codegen_addop_load_const_L296_spec c_Python_codegen_c_codegen_addop_load_const_L296_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:331-338` (`codegen_addop_o`). -/
def c_Python_codegen_c_codegen_addop_o_L331_fn : CFunc :=
  { name := "codegen_addop_o"
    pyFile := "Python/codegen.c"
    lineStart := 331
    lineEnd := 338
    params := ["c", "loc", "opcode", "dict", "o"]
    body := (.seq (.callAssign "arg" "_PyCompile_DictAddObj" [(.var "dict"), (.var "o")]) (.seq (.ifElse (.binop .eq (.var "arg") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "opcode"), (.var "arg"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Python_codegen_c_codegen_addop_o_L331_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_opcode : CVal) (a_dict : CVal) (a_o : CVal),
    (let s_1 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, a_o] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_o_L331_fn [a_c, a_loc, a_opcode, a_dict, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, a_o] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, a_opcode, s_1.1, a_loc] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_o_L331_fn [a_c, a_loc, a_opcode, a_dict, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, a_o] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, a_opcode, s_1.1, a_loc] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_addop_o_L331_fn [a_c, a_loc, a_opcode, a_dict, a_o] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_addop_o_L331_thm : c_Python_codegen_c_codegen_addop_o_L331_spec := by unfold c_Python_codegen_c_codegen_addop_o_L331_spec c_Python_codegen_c_codegen_addop_o_L331_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:364-378` (`codegen_addop_name_custom`). -/
def c_Python_codegen_c_codegen_addop_name_custom_L364_fn : CFunc :=
  { name := "codegen_addop_name_custom"
    pyFile := "Python/codegen.c"
    lineStart := 364
    lineEnd := 378
    params := ["c", "loc", "opcode", "dict", "o", "shift", "low"]
    body := (.seq (.callAssign "mangled" "_PyCompile_MaybeMangle" [(.var "c"), (.var "o")]) (.seq (.ifElse (.unop .not (.var "mangled")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "arg" "_PyCompile_DictAddObj" [(.var "dict"), (.var "mangled")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mangled")])) (.seq (.ifElse (.binop .lt (.var "arg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "opcode"), (.binop .bor (.binop .shl (.var "arg") (.var "shift")) (.var "low")), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Python_codegen_c_codegen_addop_name_custom_L364_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_opcode : CVal) (a_dict : CVal) (a_o : CVal) (a_shift : CVal) (a_low : CVal),
    (let s_1 := defaultCEnv "_PyCompile_MaybeMangle" [a_c, a_o] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_name_custom_L364_fn [a_c, a_loc, a_opcode, a_dict, a_o, a_shift, a_low] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_MaybeMangle" [a_c, a_o] h; let s_2 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, s_1.1] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_name_custom_L364_fn [a_c, a_loc, a_opcode, a_dict, a_o, a_shift, a_low] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_MaybeMangle" [a_c, a_o] h; let s_2 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_i" [s_4.1, a_opcode, (evalBinOp .bor (evalBinOp .shl s_2.1 a_shift) a_low), a_loc] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_name_custom_L364_fn [a_c, a_loc, a_opcode, a_dict, a_o, a_shift, a_low] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_MaybeMangle" [a_c, a_o] h; let s_2 := defaultCEnv "_PyCompile_DictAddObj" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_i" [s_4.1, a_opcode, (evalBinOp .bor (evalBinOp .shl s_2.1 a_shift) a_low), a_loc] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_addop_name_custom_L364_fn [a_c, a_loc, a_opcode, a_dict, a_o, a_shift, a_low] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_addop_name_custom_L364_thm : c_Python_codegen_c_codegen_addop_name_custom_L364_spec := by unfold c_Python_codegen_c_codegen_addop_name_custom_L364_spec c_Python_codegen_c_codegen_addop_name_custom_L364_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:483-490` (`codegen_call_exit_with_nones`). -/
def c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn : CFunc :=
  { name := "codegen_call_exit_with_nones"
    pyFile := "Python/codegen.c"
    lineStart := 483
    lineEnd := 490
    params := ["c", "loc"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 50), (.int 3), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_call_exit_with_nones_L483_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; let s_4 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_i" [s_4.1, (CVal.int 50), (CVal.int 3), a_loc] s_4.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; let s_4 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_i" [s_4.1, (CVal.int 50), (CVal.int 3), a_loc] s_4.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn [a_c, a_loc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_call_exit_with_nones_L483_thm : c_Python_codegen_c_codegen_call_exit_with_nones_L483_spec := by unfold c_Python_codegen_c_codegen_call_exit_with_nones_L483_spec c_Python_codegen_c_codegen_call_exit_with_nones_L483_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:518-531` (`codegen_pop_except_and_reraise`). -/
def c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn : CFunc :=
  { name := "codegen_pop_except_and_reraise"
    pyFile := "Python/codegen.c"
    lineStart := 518
    lineEnd := 531
    params := ["c", "loc"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 57), (.int 3), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 27), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 104), (.int 1), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Python_codegen_c_codegen_pop_except_and_reraise_L518_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 57), (CVal.int 3), a_loc] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 57), (CVal.int 3), a_loc] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "codegen_addop_noarg" [s_3.1, (CVal.int 27), a_loc] s_3.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 57), (CVal.int 3), a_loc] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "codegen_addop_noarg" [s_3.1, (CVal.int 27), a_loc] s_3.2; let s_5 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_4.2; let s_6 := defaultCEnv "codegen_addop_i" [s_5.1, (CVal.int 104), (CVal.int 1), a_loc] s_5.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 57), (CVal.int 3), a_loc] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "codegen_addop_noarg" [s_3.1, (CVal.int 27), a_loc] s_3.2; let s_5 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_4.2; let s_6 := defaultCEnv "codegen_addop_i" [s_5.1, (CVal.int 104), (CVal.int 1), a_loc] s_5.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn [a_c, a_loc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_pop_except_and_reraise_L518_thm : c_Python_codegen_c_codegen_pop_except_and_reraise_L518_spec := by unfold c_Python_codegen_c_codegen_pop_except_and_reraise_L518_spec c_Python_codegen_c_codegen_pop_except_and_reraise_L518_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:734-746` (`codegen_setup_annotations_scope`). -/
def c_Python_codegen_c_codegen_setup_annotations_scope_L734_fn : CFunc :=
  { name := "codegen_setup_annotations_scope"
    pyFile := "Python/codegen.c"
    lineStart := 734
    lineEnd := 746
    params := ["c", "loc", "key", "name"]
    body := (.seq (.assignLocal "umd" (.opaque "init_list" [(.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .eq (.call "codegen_enter_scope" [(.var "c"), (.var "name"), (.int 6), (.var "key"), (.field (.var "loc") "lineno"), (.int 0), (.unop .addr (.var "umd"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "codegen_emit_annotations_prologue" [(.var "c"), (.var "loc")]) (.int 0)) (.seq (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_codegen_c_codegen_setup_annotations_scope_L734_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_loc : Nat) (a_key : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "codegen_enter_scope" [a_c, a_name, (CVal.int 6), a_key, (h.fields o_loc "lineno"), (CVal.int 0), (evalUnOp .addr (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_setup_annotations_scope_L734_fn [a_c, (CVal.ptr o_loc), a_key, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_enter_scope" [a_c, a_name, (CVal.int 6), a_key, (h.fields o_loc "lineno"), (CVal.int 0), (evalUnOp .addr (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "codegen_emit_annotations_prologue" [a_c, (CVal.ptr o_loc)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_setup_annotations_scope_L734_fn [a_c, (CVal.ptr o_loc), a_key, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_enter_scope" [a_c, a_name, (CVal.int 6), a_key, (h.fields o_loc "lineno"), (CVal.int 0), (evalUnOp .addr (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "codegen_emit_annotations_prologue" [a_c, (CVal.ptr o_loc)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_setup_annotations_scope_L734_fn [a_c, (CVal.ptr o_loc), a_key, a_name] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_setup_annotations_scope_L734_thm : c_Python_codegen_c_codegen_setup_annotations_scope_L734_spec := by unfold c_Python_codegen_c_codegen_setup_annotations_scope_L734_spec c_Python_codegen_c_codegen_setup_annotations_scope_L734_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:908-912` (`_PyCodegen_Expression`). -/
def c_Python_codegen_c__PyCodegen_Expression_L908_fn : CFunc :=
  { name := "_PyCodegen_Expression"
    pyFile := "Python/codegen.c"
    lineStart := 908
    lineEnd := 912
    params := ["c", "e"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.var "e")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) }

def c_Python_codegen_c__PyCodegen_Expression_L908_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_e : CVal),
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, a_e] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_Expression_L908_fn [a_c, a_e] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, a_e] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_Expression_L908_fn [a_c, a_e] h = (CVal.int 0))))

theorem c_Python_codegen_c__PyCodegen_Expression_L908_thm : c_Python_codegen_c__PyCodegen_Expression_L908_spec := by unfold c_Python_codegen_c__PyCodegen_Expression_L908_spec c_Python_codegen_c__PyCodegen_Expression_L908_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:918-925` (`_PyCodegen_Module`). -/
def c_Python_codegen_c__PyCodegen_Module_L918_fn : CFunc :=
  { name := "_PyCodegen_Module"
    pyFile := "Python/codegen.c"
    lineStart := 918
    lineEnd := 925
    params := ["c", "loc", "stmts", "is_interactive"]
    body := (.seq (.ifElse (.field (.call "_PyCompile_SymtableEntry" [(.var "c")]) "ste_has_conditional_annotations") (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 46), (.int 0), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 115)) "flags") (.int 2)))])) (.seq (.callAssign "ret" "codegen_addop_o" [(.var "c"), (.var "loc"), (.int 115), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.unop .addr (.opaque "_Py_ID:__conditional_annotations__" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.unop .addr (.opaque "_Py_ID:__conditional_annotations__" []))])) (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))))) .nop) (.ret (.call "codegen_body" [(.var "c"), (.var "loc"), (.var "stmts"), (.var "is_interactive")]))) }

def c_Python_codegen_c__PyCodegen_Module_L918_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_stmts : CVal) (a_is_interactive : CVal),
    (let s_1 := defaultCEnv "_PyCompile_SymtableEntry" [a_c] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 46), (CVal.int 0), a_loc] s_2.2; (((fieldVal s_1.2 s_1.1 "ste_has_conditional_annotations")).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_Module_L918_fn [a_c, a_loc, a_stmts, a_is_interactive] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_SymtableEntry" [a_c] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 46), (CVal.int 0), a_loc] s_2.2; let s_4 := defaultCEnv "_PyCompile_Metadata" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_o" [a_c, a_loc, (CVal.int 115), (fieldVal s_4.2 s_4.1 "u_names"), (evalUnOp .addr (CVal.opaque "_Py_ID:__conditional_annotations__" []))] s_4.2; (((fieldVal s_1.2 s_1.1 "ste_has_conditional_annotations")).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_Module_L918_fn [a_c, a_loc, a_stmts, a_is_interactive] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_SymtableEntry" [a_c] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 46), (CVal.int 0), a_loc] s_2.2; let s_4 := defaultCEnv "_PyCompile_Metadata" [a_c] s_3.2; let s_5 := defaultCEnv "codegen_addop_o" [a_c, a_loc, (CVal.int 115), (fieldVal s_4.2 s_4.1 "u_names"), (evalUnOp .addr (CVal.opaque "_Py_ID:__conditional_annotations__" []))] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [(evalUnOp .addr (CVal.opaque "_Py_ID:__conditional_annotations__" []))] s_5.2; let s_7 := defaultCEnv "codegen_body" [a_c, a_loc, a_stmts, a_is_interactive] s_6.2; (((fieldVal s_1.2 s_1.1 "ste_has_conditional_annotations")).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_Module_L918_fn [a_c, a_loc, a_stmts, a_is_interactive] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_PyCompile_SymtableEntry" [a_c] h; let s_2 := defaultCEnv "codegen_body" [a_c, a_loc, a_stmts, a_is_interactive] s_1.2; (((fieldVal s_1.2 s_1.1 "ste_has_conditional_annotations")).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_Module_L918_fn [a_c, a_loc, a_stmts, a_is_interactive] h = s_2.1)))

theorem c_Python_codegen_c__PyCodegen_Module_L918_thm : c_Python_codegen_c__PyCodegen_Module_L918_spec := by unfold c_Python_codegen_c__PyCodegen_Module_L918_spec c_Python_codegen_c__PyCodegen_Module_L918_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3531-3540` (`assignment_helper`). -/
def c_Python_codegen_c_assignment_helper_L3531_fn (fuel : Nat) : CFunc :=
  { name := "assignment_helper"
    pyFile := "Python/codegen.c"
    lineStart := 3531
    lineEnd := 3540
    params := ["c", "loc", "elts"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.var "elts") (.int 0)) (.int 0) (.field (.var "elts") "size"))) (.seq (.ifElse (.binop .eq (.call "unpack_helper" [(.var "c"), (.var "loc"), (.var "elts")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "elts") "typed_elements") (.var "i"))) (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.ite (.binop .ne (.field (.var "elt") "kind") (.int 25)) (.var "elt") (.field (.field (.field (.var "elt") "v") "Starred") "value"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Python_codegen_c_assignment_helper_L3531_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_elts : Nat),
    (let s_1 := defaultCEnv "unpack_helper" [a_c, a_loc, (CVal.ptr o_elts)] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_assignment_helper_L3531_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "unpack_helper" [a_c, a_loc, (CVal.ptr o_elts)] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_assignment_helper_L3531_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "unpack_helper" [a_c, a_loc, (CVal.ptr o_elts)] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_visit_expr" [a_c, (if ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy then ((indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "v") "Starred") "value"), s_1.2)).1] (if ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy then ((indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "v") "Starred") "value"), s_1.2)).2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_assignment_helper_L3531_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "unpack_helper" [a_c, a_loc, (CVal.ptr o_elts)] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_visit_expr" [a_c, (if ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy then ((indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "v") "Starred") "value"), s_1.2)).1] (if ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy then ((indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)), s_1.2) else ((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_elts "typed_elements") (CVal.int 0)) "v") "Starred") "value"), s_1.2)).2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_assignment_helper_L3531_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (CVal.int 0))))

theorem c_Python_codegen_c_assignment_helper_L3531_thm : c_Python_codegen_c_assignment_helper_L3531_spec := by unfold c_Python_codegen_c_assignment_helper_L3531_spec c_Python_codegen_c_assignment_helper_L3531_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3764-3792` (`check_subscripter`). -/
def c_Python_codegen_c_check_subscripter_L3764_fn : CFunc :=
  { name := "check_subscripter"
    pyFile := "Python/codegen.c"
    lineStart := 3764
    lineEnd := 3792
    params := ["c", "e"]
    body := (.switch (.field (.var "e") "kind") [(22, (.seq (.assignLocal "v" (.field (.field (.field (.var "e") "v") "Constant") "value")) (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "v") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "v") (.unop .addr (.var "_Py_EllipsisObject")))) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 24))])) (.call "__cwp_PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))])) (.call "__cwp_PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyComplex_Type"))])) (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PySet_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.unop .addr (.var "PyFrozenSet_Type"))])))) (.ret (.int 0)) .nop))), (8, .nop)] (.ret (.int 0))) }

def c_Python_codegen_c_check_subscripter_L3764_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] s_6.2; let s_8 := defaultCEnv "PyType_IsSubtype" [s_7.1, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; ((h.fields o_e "kind") = CVal.int 22 → ((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr CVal.null))) s_2.1) s_3.1) s_4.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_5.1 s_6.1) s_8.1) s_10.1)))).truthy = true → (callCFuncRet c_Python_codegen_c_check_subscripter_L3764_fn [a_c, (CVal.ptr o_e)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value"), (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] s_6.2; let s_8 := defaultCEnv "PyType_IsSubtype" [s_7.1, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; ((h.fields o_e "kind") = CVal.int 22 → ((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr CVal.null))) s_2.1) s_3.1) s_4.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_5.1 s_6.1) s_8.1) s_10.1)))).truthy = false → ((callCFuncHeap c_Python_codegen_c_check_subscripter_L3764_fn [a_c, (CVal.ptr o_e)] h).fields = (s_10.2).fields ∧ (callCFuncHeap c_Python_codegen_c_check_subscripter_L3764_fn [a_c, (CVal.ptr o_e)] h).exc = (s_10.2).exc))) ∧
    ((h.fields o_e "kind") = CVal.int 8 → ((callCFuncHeap c_Python_codegen_c_check_subscripter_L3764_fn [a_c, (CVal.ptr o_e)] h) = h)) ∧
    ((∀ k ∈ [22, 8], (h.fields o_e "kind") ≠ CVal.int k) → (callCFuncRet c_Python_codegen_c_check_subscripter_L3764_fn [a_c, (CVal.ptr o_e)] h = (CVal.int 0)))

theorem c_Python_codegen_c_check_subscripter_L3764_thm : c_Python_codegen_c_check_subscripter_L3764_spec := by unfold c_Python_codegen_c_check_subscripter_L3764_spec c_Python_codegen_c_check_subscripter_L3764_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3795-3828` (`check_index`). -/
def c_Python_codegen_c_check_index_L3795_fn : CFunc :=
  { name := "check_index"
    pyFile := "Python/codegen.c"
    lineStart := 3795
    lineEnd := 3828
    params := ["c", "e", "s"]
    body := (.seq (.callAssign "index_type" "infer_type" [(.var "s")]) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "index_type") (.int 0)) (.call "PyType_HasFeature" [(.var "index_type"), (.binop .shl (.int 1) (.int 24))])) (.binop .eq (.var "index_type") (.unop .addr (.var "PySlice_Type")))) (.ret (.int 0)) .nop) (.switch (.field (.var "e") "kind") [(22, (.seq (.assignLocal "v" (.field (.field (.field (.var "e") "v") "Constant") "value")) (.ifElse (.unop .not (.binop .or (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 27))])) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 26))]))) (.ret (.int 0)) .nop))), (28, .nop)] (.ret (.int 0))))) }

def c_Python_codegen_c_check_index_L3795_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat) (a_s : CVal),
    (let s_1 := defaultCEnv "infer_type" [a_s] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "infer_type" [a_s] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_6.2; let s_8 := defaultCEnv "PyType_HasFeature" [s_7.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_7.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → (s_2.2.fields o_e "kind") = CVal.int 22 → ((evalUnOp .not (evalBinOp .or (evalBinOp .or s_4.1 s_6.1) s_8.1))).truthy = true → (callCFuncRet c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "infer_type" [a_s] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_e "v") "Constant") "value")] s_6.2; let s_8 := defaultCEnv "PyType_HasFeature" [s_7.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_7.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → (s_2.2.fields o_e "kind") = CVal.int 22 → ((evalUnOp .not (evalBinOp .or (evalBinOp .or s_4.1 s_6.1) s_8.1))).truthy = false → ((callCFuncHeap c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h).fields = (s_8.2).fields ∧ (callCFuncHeap c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h).exc = (s_8.2).exc))) ∧
    (let s_1 := defaultCEnv "infer_type" [a_s] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → (s_2.2.fields o_e "kind") = CVal.int 28 → ((callCFuncHeap c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "infer_type" [a_s] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null)))).truthy = false → (∀ k ∈ [22, 28], (s_2.2.fields o_e "kind") ≠ CVal.int k) → (callCFuncRet c_Python_codegen_c_check_index_L3795_fn [a_c, (CVal.ptr o_e), a_s] h = (CVal.int 0))))

theorem c_Python_codegen_c_check_index_L3795_thm : c_Python_codegen_c_check_index_L3795_spec := by unfold c_Python_codegen_c_check_index_L3795_spec c_Python_codegen_c_check_index_L3795_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3831-3846` (`is_import_originated`). -/
def c_Python_codegen_c_is_import_originated_L3831_fn : CFunc :=
  { name := "is_import_originated"
    pyFile := "Python/codegen.c"
    lineStart := 3831
    lineEnd := 3846
    params := ["c", "e"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "e") "kind") (.int 26)) (.ret (.int 0)) .nop) (.seq (.callAssign "flags" "_PyST_GetSymbol" [(.field (.call "_PyCompile_Symtable" [(.var "c")]) "st_top"), (.field (.field (.field (.var "e") "v") "Name") "id")]) (.seq (.ifElse (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.binop .band (.var "flags") (.binop .shl (.int 2) (.int 6))))))) }

def c_Python_codegen_c_is_import_originated_L3831_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    (((evalBinOp .ne (h.fields o_e "kind") (CVal.int 26))).truthy = true → (callCFuncRet c_Python_codegen_c_is_import_originated_L3831_fn [a_c, (CVal.ptr o_e)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyCompile_Symtable" [a_c] h; let s_2 := defaultCEnv "_PyST_GetSymbol" [(fieldVal s_1.2 s_1.1 "st_top"), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Name") "id")] s_1.2; (((evalBinOp .ne (h.fields o_e "kind") (CVal.int 26))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_is_import_originated_L3831_fn [a_c, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_Symtable" [a_c] h; let s_2 := defaultCEnv "_PyST_GetSymbol" [(fieldVal s_1.2 s_1.1 "st_top"), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Name") "id")] s_1.2; (((evalBinOp .ne (h.fields o_e "kind") (CVal.int 26))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_is_import_originated_L3831_fn [a_c, (CVal.ptr o_e)] h = (evalBinOp .band s_2.1 (evalBinOp .shl (CVal.int 2) (CVal.int 6))))))

theorem c_Python_codegen_c_is_import_originated_L3831_thm : c_Python_codegen_c_is_import_originated_L3831_spec := by unfold c_Python_codegen_c_is_import_originated_L3831_spec c_Python_codegen_c_is_import_originated_L3831_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:4149-4165` (`codegen_validate_keywords`). -/
def c_Python_codegen_c_codegen_validate_keywords_L4149_fn (fuel : Nat) : CFunc :=
  { name := "codegen_validate_keywords"
    pyFile := "Python/codegen.c"
    lineStart := 4149
    lineEnd := 4165
    params := ["c", "keywords"]
    body := (.seq (.assignLocal "nkeywords" (.ite (.binop .eq (.var "keywords") (.int 0)) (.int 0) (.field (.var "keywords") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkeywords")) (.seq (.seq (.assignLocal "key" (.index (.field (.var "keywords") "typed_elements") (.var "i"))) (.seq (.ifElse (.binop .eq (.field (.var "key") "arg") (.int 0)) .nop .nop) (.seq (.assignLocal "j" (.binop .add (.var "i") (.int 1))) (.whileLoop fuel (.binop .lt (.var "j") (.var "nkeywords")) (.seq (.seq (.assignLocal "other" (.index (.field (.var "keywords") "typed_elements") (.var "j"))) (.ifElse (.binop .and (.field (.var "other") "arg") (.unop .not (.call "PyUnicode_Compare" [(.field (.var "key") "arg"), (.field (.var "other") "arg")]))) (.ret (.call "_PyCompile_Error" [(.var "c"), (.opaque "compound_lit" []), (.str "keyword argument repeated: %U"), (.field (.var "key") "arg")])) .nop)) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_validate_keywords_L4149_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_keywords : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_validate_keywords_L4149_fn (fuel + 2)) [a_c, (CVal.ptr o_keywords)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = true → ((evalBinOp .eq (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg") (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_validate_keywords_L4149_fn (fuel + 2)) [a_c, (CVal.ptr o_keywords)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = true → ((evalBinOp .eq (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_validate_keywords_L4149_fn (fuel + 2)) [a_c, (CVal.ptr o_keywords)] h = (CVal.int 0)))

theorem c_Python_codegen_c_codegen_validate_keywords_L4149_thm : c_Python_codegen_c_codegen_validate_keywords_L4149_spec := by unfold c_Python_codegen_c_codegen_validate_keywords_L4149_spec c_Python_codegen_c_codegen_validate_keywords_L4149_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:4358-4372` (`codegen_call_simple_kw_helper`). -/
def c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel : Nat) : CFunc :=
  { name := "codegen_call_simple_kw_helper"
    pyFile := "Python/codegen.c"
    lineStart := 4358
    lineEnd := 4372
    params := ["c", "loc", "keywords", "nkwelts"]
    body := (.seq (.callAssign "names" "PyTuple_New" [(.var "nkwelts")]) (.seq (.ifElse (.binop .eq (.var "names") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkwelts")) (.seq (.seq (.assignLocal "kw" (.index (.field (.var "keywords") "typed_elements") (.var "i"))) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "names"), (.var "i"), (.call "__cwp_Py_NewRef" [(.field (.var "kw") "arg")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const_new" [(.var "c"), (.var "loc"), (.var "names")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_keywords : Nat) (a_nkwelts : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [a_nkwelts] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_keywords), a_nkwelts] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_nkwelts] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, a_loc, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nkwelts)).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_keywords), a_nkwelts] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_nkwelts] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, a_loc, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nkwelts)).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_keywords), a_nkwelts] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_nkwelts] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_keywords "typed_elements") (CVal.int 0)) "arg")] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "codegen_addop_load_const_new" [a_c, a_loc, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nkwelts)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_nkwelts)).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_keywords), a_nkwelts] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_nkwelts] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_keywords "typed_elements") (CVal.int 0)) "arg")] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "codegen_addop_load_const_new" [a_c, a_loc, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nkwelts)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_nkwelts)).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_keywords), a_nkwelts] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_thm : c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_spec := by unfold c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_spec c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:4901-4910` (`push_inlined_comprehension_state`). -/
def c_Python_codegen_c_push_inlined_comprehension_state_L4901_fn : CFunc :=
  { name := "push_inlined_comprehension_state"
    pyFile := "Python/codegen.c"
    lineStart := 4901
    lineEnd := 4910
    params := ["c", "loc", "comp", "state"]
    body := (.seq (.ifElse (.binop .eq (.call "_PyCompile_TweakInlinedComprehensionScopes" [(.var "c"), (.var "loc"), (.var "comp"), (.var "state")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_push_inlined_comprehension_locals" [(.var "c"), (.var "loc"), (.var "comp"), (.var "state")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_push_inlined_comprehension_state_L4901_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_comp : CVal) (a_state : CVal),
    (let s_1 := defaultCEnv "_PyCompile_TweakInlinedComprehensionScopes" [a_c, a_loc, a_comp, a_state] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_push_inlined_comprehension_state_L4901_fn [a_c, a_loc, a_comp, a_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_TweakInlinedComprehensionScopes" [a_c, a_loc, a_comp, a_state] h; let s_2 := defaultCEnv "codegen_push_inlined_comprehension_locals" [a_c, a_loc, a_comp, a_state] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_push_inlined_comprehension_state_L4901_fn [a_c, a_loc, a_comp, a_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_TweakInlinedComprehensionScopes" [a_c, a_loc, a_comp, a_state] h; let s_2 := defaultCEnv "codegen_push_inlined_comprehension_locals" [a_c, a_loc, a_comp, a_state] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_push_inlined_comprehension_state_L4901_fn [a_c, a_loc, a_comp, a_state] h = (CVal.int 0))))

theorem c_Python_codegen_c_push_inlined_comprehension_state_L4901_thm : c_Python_codegen_c_push_inlined_comprehension_state_L4901_spec := by unfold c_Python_codegen_c_push_inlined_comprehension_state_L4901_spec c_Python_codegen_c_push_inlined_comprehension_state_L4901_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:4913-4932` (`restore_inlined_comprehension_locals`). -/
def c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel : Nat) : CFunc :=
  { name := "restore_inlined_comprehension_locals"
    pyFile := "Python/codegen.c"
    lineStart := 4913
    lineEnd := 4932
    params := ["c", "loc", "state"]
    body := (.seq (.callAssign "npops" "__cwp_PyList_GET_SIZE" [(.field (.var "state") "pushed_locals")]) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 116), (.binop .add (.var "npops") (.int 1)), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "npops") (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.callAssign "k" "PyList_GetItem" [(.field (.var "state") "pushed_locals"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_name" [(.var "c"), (.var "loc"), (.int 266), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_varnames"), (.var "k")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_state : Nat),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_state "pushed_locals")] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 116), (evalBinOp .add s_1.1 (CVal.int 1)), a_loc] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_state "pushed_locals")] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 116), (evalBinOp .add s_1.1 (CVal.int 1)), a_loc] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_state "pushed_locals")] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 116), (evalBinOp .add s_1.1 (CVal.int 1)), a_loc] s_2.2; let s_4 := defaultCEnv "PyList_GetItem" [(s_3.2.fields o_state "pushed_locals"), (evalBinOp .sub s_1.1 (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_state "pushed_locals")] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 116), (evalBinOp .add s_1.1 (CVal.int 1)), a_loc] s_2.2; let s_4 := defaultCEnv "PyList_GetItem" [(s_3.2.fields o_state "pushed_locals"), (evalBinOp .sub s_1.1 (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "_PyCompile_Metadata" [a_c] s_4.2; let s_6 := defaultCEnv "codegen_addop_name" [a_c, a_loc, (CVal.int 266), (fieldVal s_5.2 s_5.1 "u_varnames"), s_4.1] s_5.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_state "pushed_locals")] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_i" [s_2.1, (CVal.int 116), (evalBinOp .add s_1.1 (CVal.int 1)), a_loc] s_2.2; let s_4 := defaultCEnv "PyList_GetItem" [(s_3.2.fields o_state "pushed_locals"), (evalBinOp .sub s_1.1 (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "_PyCompile_Metadata" [a_c] s_4.2; let s_6 := defaultCEnv "codegen_addop_name" [a_c, a_loc, (CVal.int 266), (fieldVal s_5.2 s_5.1 "u_varnames"), s_4.1] s_5.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_state)] h = (CVal.int 0))))

theorem c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_thm : c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_spec := by unfold c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_spec c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:4962-4968` (`pop_inlined_comprehension_state`). -/
def c_Python_codegen_c_pop_inlined_comprehension_state_L4962_fn : CFunc :=
  { name := "pop_inlined_comprehension_state"
    pyFile := "Python/codegen.c"
    lineStart := 4962
    lineEnd := 4968
    params := ["c", "loc", "state"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_pop_inlined_comprehension_locals" [(.var "c"), (.var "loc"), (.var "state")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "_PyCompile_RevertInlinedComprehensionScopes" [(.var "c"), (.var "loc"), (.var "state")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_pop_inlined_comprehension_state_L4962_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_state : CVal),
    (let s_1 := defaultCEnv "codegen_pop_inlined_comprehension_locals" [a_c, a_loc, a_state] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_pop_inlined_comprehension_state_L4962_fn [a_c, a_loc, a_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_pop_inlined_comprehension_locals" [a_c, a_loc, a_state] h; let s_2 := defaultCEnv "_PyCompile_RevertInlinedComprehensionScopes" [a_c, a_loc, a_state] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_pop_inlined_comprehension_state_L4962_fn [a_c, a_loc, a_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_pop_inlined_comprehension_locals" [a_c, a_loc, a_state] h; let s_2 := defaultCEnv "_PyCompile_RevertInlinedComprehensionScopes" [a_c, a_loc, a_state] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_pop_inlined_comprehension_state_L4962_fn [a_c, a_loc, a_state] h = (CVal.int 0))))

theorem c_Python_codegen_c_pop_inlined_comprehension_state_L4962_thm : c_Python_codegen_c_pop_inlined_comprehension_state_L4962_spec := by unfold c_Python_codegen_c_pop_inlined_comprehension_state_L4962_spec c_Python_codegen_c_pop_inlined_comprehension_state_L4962_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-type-new-set-names-L12381"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_names"]
    statement := "type_new_set_names satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:12381-12422"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_names_L12381_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_names_L12381_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-init-subclass-L12427"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_init_subclass"]
    statement := "type_new_init_subclass satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:12427-12450"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_init_subclass_L12427_spec
    thm := some ``c_Objects_typeobject_c_type_new_init_subclass_L12427_thm },
  { id := "c-wp-Objects-typeobject-c-recurse-down-subclasses-L12468"
    pyFile := "Objects/typeobject.c"
    pyFns := ["recurse_down_subclasses"]
    statement := "recurse_down_subclasses satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:12468-12509"
    status := .proven
    prop := ``c_Objects_typeobject_c_recurse_down_subclasses_L12468_spec
    thm := some ``c_Objects_typeobject_c_recurse_down_subclasses_L12468_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Freeze-L12611"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_Freeze"]
    statement := "PyType_Freeze satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:12611-12636"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_Freeze_L12611_spec
    thm := some ``c_Objects_typeobject_c_PyType_Freeze_L12611_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-slots-impl-L4418"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_slots_impl"]
    statement := "type_new_slots_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:4418-4436"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_slots_impl_L4418_spec
    thm := some ``c_Objects_typeobject_c_type_new_slots_impl_L4418_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-set-module-L4535"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_module"]
    statement := "type_new_set_module satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:4535-4557"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_module_L4535_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_module_L4535_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-set-doc-L4594"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_doc"]
    statement := "type_new_set_doc satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/typeobject.c:4594-4625"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_doc_L4594_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_doc_L4594_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-get-slots-L4927"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_get_slots"]
    statement := "type_new_get_slots satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/typeobject.c:4927-4954"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_get_slots_L4927_spec
    thm := some ``c_Objects_typeobject_c_type_new_get_slots_L4927_thm },
  { id := "c-wp-Objects-typeobject-c-get-base-by-token-recursive-L6036"
    pyFile := "Objects/typeobject.c"
    pyFns := ["get_base_by_token_recursive"]
    statement := "get_base_by_token_recursive satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/typeobject.c:6036-6057"
    status := .proven
    prop := ``c_Objects_typeobject_c_get_base_by_token_recursive_L6036_spec
    thm := some ``c_Objects_typeobject_c_get_base_by_token_recursive_L6036_thm },
  { id := "c-wp-Objects-typeobject-c-set-flags-recursive-L6531"
    pyFile := "Objects/typeobject.c"
    pyFns := ["set_flags_recursive"]
    statement := "set_flags_recursive satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:6531-6551"
    status := .proven
    prop := ``c_Objects_typeobject_c_set_flags_recursive_L6531_spec
    thm := some ``c_Objects_typeobject_c_set_flags_recursive_L6531_thm },
  { id := "c-wp-Python-codegen-c-PyCodegen-EnterAnonymousScope-L973"
    pyFile := "Python/codegen.c"
    pyFns := ["_PyCodegen_EnterAnonymousScope"]
    statement := "_PyCodegen_EnterAnonymousScope satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:973-980"
    status := .proven
    prop := ``c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_spec
    thm := some ``c_Python_codegen_c__PyCodegen_EnterAnonymousScope_L973_thm },
  { id := "c-wp-Python-codegen-c-codegen-decorators-L1023"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_decorators"]
    statement := "codegen_decorators satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/codegen.c:1023-1033"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_decorators_L1023_spec
    thm := some ``c_Python_codegen_c_codegen_decorators_L1023_thm },
  { id := "c-wp-Python-codegen-c-codegen-apply-decorators-L1036"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_apply_decorators"]
    statement := "codegen_apply_decorators satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/codegen.c:1036-1047"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_apply_decorators_L1036_spec
    thm := some ``c_Python_codegen_c_codegen_apply_decorators_L1036_thm },
  { id := "c-wp-Python-codegen-c-codegen-kwonlydefaults-L1050"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_kwonlydefaults"]
    statement := "codegen_kwonlydefaults satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/codegen.c:1050-1078"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_kwonlydefaults_L1050_spec
    thm := some ``c_Python_codegen_c_codegen_kwonlydefaults_L1050_thm },
  { id := "c-wp-Python-codegen-c-codegen-visit-annexpr-L1081"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_visit_annexpr"]
    statement := "codegen_visit_annexpr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:1081-1086"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_visit_annexpr_L1081_spec
    thm := some ``c_Python_codegen_c_codegen_visit_annexpr_L1081_thm },
  { id := "c-wp-Python-codegen-c-codegen-argannotations-L1123"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_argannotations"]
    statement := "codegen_argannotations satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/codegen.c:1123-1138"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_argannotations_L1123_spec
    thm := some ``c_Python_codegen_c_codegen_argannotations_L1123_thm },
  { id := "c-wp-Python-codegen-c-codegen-type-params-L1292"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_type_params"]
    statement := "codegen_type_params satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/codegen.c:1292-1378"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_type_params_L1292_spec
    thm := some ``c_Python_codegen_c_codegen_type_params_L1292_thm },
  { id := "c-wp-Python-codegen-c-codegen-set-type-params-in-class-L1581"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_set_type_params_in_class"]
    statement := "codegen_set_type_params_in_class satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:1581-1587"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_set_type_params_in_class_L1581_spec
    thm := some ``c_Python_codegen_c_codegen_set_type_params_in_class_L1581_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-load-const-L296"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_load_const"]
    statement := "codegen_addop_load_const satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:296-304"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_load_const_L296_spec
    thm := some ``c_Python_codegen_c_codegen_addop_load_const_L296_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-o-L331"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_o"]
    statement := "codegen_addop_o satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:331-338"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_o_L331_spec
    thm := some ``c_Python_codegen_c_codegen_addop_o_L331_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-name-custom-L364"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_name_custom"]
    statement := "codegen_addop_name_custom satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/codegen.c:364-378"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_name_custom_L364_spec
    thm := some ``c_Python_codegen_c_codegen_addop_name_custom_L364_thm },
  { id := "c-wp-Python-codegen-c-codegen-call-exit-with-nones-L483"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_call_exit_with_nones"]
    statement := "codegen_call_exit_with_nones satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/codegen.c:483-490"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_call_exit_with_nones_L483_spec
    thm := some ``c_Python_codegen_c_codegen_call_exit_with_nones_L483_thm },
  { id := "c-wp-Python-codegen-c-codegen-pop-except-and-reraise-L518"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_pop_except_and_reraise"]
    statement := "codegen_pop_except_and_reraise satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/codegen.c:518-531"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_pop_except_and_reraise_L518_spec
    thm := some ``c_Python_codegen_c_codegen_pop_except_and_reraise_L518_thm },
  { id := "c-wp-Python-codegen-c-codegen-setup-annotations-scope-L734"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_setup_annotations_scope"]
    statement := "codegen_setup_annotations_scope satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:734-746"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_setup_annotations_scope_L734_spec
    thm := some ``c_Python_codegen_c_codegen_setup_annotations_scope_L734_thm },
  { id := "c-wp-Python-codegen-c-PyCodegen-Expression-L908"
    pyFile := "Python/codegen.c"
    pyFns := ["_PyCodegen_Expression"]
    statement := "_PyCodegen_Expression satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:908-912"
    status := .proven
    prop := ``c_Python_codegen_c__PyCodegen_Expression_L908_spec
    thm := some ``c_Python_codegen_c__PyCodegen_Expression_L908_thm },
  { id := "c-wp-Python-codegen-c-PyCodegen-Module-L918"
    pyFile := "Python/codegen.c"
    pyFns := ["_PyCodegen_Module"]
    statement := "_PyCodegen_Module satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/codegen.c:918-925"
    status := .proven
    prop := ``c_Python_codegen_c__PyCodegen_Module_L918_spec
    thm := some ``c_Python_codegen_c__PyCodegen_Module_L918_thm },
  { id := "c-wp-Python-codegen-c-assignment-helper-L3531"
    pyFile := "Python/codegen.c"
    pyFns := ["assignment_helper"]
    statement := "assignment_helper satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/codegen.c:3531-3540"
    status := .proven
    prop := ``c_Python_codegen_c_assignment_helper_L3531_spec
    thm := some ``c_Python_codegen_c_assignment_helper_L3531_thm },
  { id := "c-wp-Python-codegen-c-check-subscripter-L3764"
    pyFile := "Python/codegen.c"
    pyFns := ["check_subscripter"]
    statement := "check_subscripter satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/codegen.c:3764-3792"
    status := .proven
    prop := ``c_Python_codegen_c_check_subscripter_L3764_spec
    thm := some ``c_Python_codegen_c_check_subscripter_L3764_thm },
  { id := "c-wp-Python-codegen-c-check-index-L3795"
    pyFile := "Python/codegen.c"
    pyFns := ["check_index"]
    statement := "check_index satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/codegen.c:3795-3828"
    status := .proven
    prop := ``c_Python_codegen_c_check_index_L3795_spec
    thm := some ``c_Python_codegen_c_check_index_L3795_thm },
  { id := "c-wp-Python-codegen-c-is-import-originated-L3831"
    pyFile := "Python/codegen.c"
    pyFns := ["is_import_originated"]
    statement := "is_import_originated satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:3831-3846"
    status := .proven
    prop := ``c_Python_codegen_c_is_import_originated_L3831_spec
    thm := some ``c_Python_codegen_c_is_import_originated_L3831_thm },
  { id := "c-wp-Python-codegen-c-codegen-validate-keywords-L4149"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_validate_keywords"]
    statement := "codegen_validate_keywords satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/codegen.c:4149-4165"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_validate_keywords_L4149_spec
    thm := some ``c_Python_codegen_c_codegen_validate_keywords_L4149_thm },
  { id := "c-wp-Python-codegen-c-codegen-call-simple-kw-helper-L4358"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_call_simple_kw_helper"]
    statement := "codegen_call_simple_kw_helper satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/codegen.c:4358-4372"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_spec
    thm := some ``c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_thm },
  { id := "c-wp-Python-codegen-c-push-inlined-comprehension-state-L4901"
    pyFile := "Python/codegen.c"
    pyFns := ["push_inlined_comprehension_state"]
    statement := "push_inlined_comprehension_state satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:4901-4910"
    status := .proven
    prop := ``c_Python_codegen_c_push_inlined_comprehension_state_L4901_spec
    thm := some ``c_Python_codegen_c_push_inlined_comprehension_state_L4901_thm },
  { id := "c-wp-Python-codegen-c-restore-inlined-comprehension-locals-L4913"
    pyFile := "Python/codegen.c"
    pyFns := ["restore_inlined_comprehension_locals"]
    statement := "restore_inlined_comprehension_locals satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/codegen.c:4913-4932"
    status := .proven
    prop := ``c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_spec
    thm := some ``c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_thm },
  { id := "c-wp-Python-codegen-c-pop-inlined-comprehension-state-L4962"
    pyFile := "Python/codegen.c"
    pyFns := ["pop_inlined_comprehension_state"]
    statement := "pop_inlined_comprehension_state satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:4962-4968"
    status := .proven
    prop := ``c_Python_codegen_c_pop_inlined_comprehension_state_L4962_spec
    thm := some ``c_Python_codegen_c_pop_inlined_comprehension_state_L4962_thm }
]

end PyLean.CWP.CWave23c
