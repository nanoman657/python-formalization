import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_abc.c:362-482` (`compute_abstract_methods`). -/
def c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel : Nat) : CFunc :=
  { name := "compute_abstract_methods"
    pyFile := "Modules/_abc.c"
    lineStart := 362
    lineEnd := 482
    params := ["self"]
    body := (.seq (.assignLocal "ret" (.unop .neg (.int 1))) (.seq (.callAssign "abstracts" "PyFrozenSet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "abstracts") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "ns" (.int 0)) (.seq (.assignLocal "items" (.int 0)) (.assignLocal "bases" (.int 0)))) (.seq (.callAssign "ns" "PyObject_GetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__dict__" []))]) (.seq (.ifElse (.unop .not (.var "ns")) .nop .nop) (.seq (.callAssign "items" "PyMapping_Items" [(.var "ns")]) (.seq (.ifElse (.unop .not (.var "items")) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "items")]), (.binop .shl (.int 1) (.int 25))])])) (.seq (.seq (.assignLocal "pos" (.int 0)) (.whileLoop fuel (.binop .lt (.var "pos") (.call "__cwp_PyList_GET_SIZE" [(.var "items")])) (.seq (.seq (.callAssign "it" "PySequence_Fast" [(.call "__cwp_PyList_GET_ITEM" [(.var "items"), (.var "pos")]), (.str "items() returned non-iterable")]) (.seq (.ifElse (.unop .not (.var "it")) .nop .nop) (.seq (.ifElse (.binop .ne (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "it")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_SIZE" [(.var "it")]) (.call "__cwp_PyTuple_GET_SIZE" [(.var "it")])) (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "items() returned item which size is not 2")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")]))) .nop) (.seq (.assignLocal "key" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "it")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "it"), (.int 0)]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "it"), (.int 0)]))) (.seq (.assignLocal "value" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "it")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "it"), (.int 1)]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "it"), (.int 1)]))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "key")])) (.seq (.callAssign "is_abstract" "_PyObject_IsAbstract" [(.var "value")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "is_abstract") (.int 0)) (.binop .and (.var "is_abstract") (.binop .lt (.call "PySet_Add" [(.var "abstracts"), (.var "key")]) (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")]))))))))))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.seq (.callAssign "bases" "PyObject_GetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__bases__" []))]) (.seq (.ifElse (.unop .not (.var "bases")) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "bases")]), (.binop .shl (.int 1) (.int 26))])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__bases__ is not tuple")])) .nop) (.seq (.seq (.assignLocal "pos" (.int 0)) (.whileLoop fuel (.binop .lt (.var "pos") (.call "__cwp_PyTuple_GET_SIZE" [(.var "bases")])) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "bases"), (.var "pos")]) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "item"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" [])), (.unop .addr (.var "base_abstracts"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "base_abstracts") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyObject_GetIter" [(.var "base_abstracts")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "base_abstracts")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "base_abstracts")])) (.seq (.whileLoop fuel (.call "PyIter_Next" [(.var "iter")]) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "self"), (.var "key"), (.unop .addr (.var "value"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iter")]))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) .nop) (.seq (.callAssign "is_abstract" "_PyObject_IsAbstract" [(.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .or (.binop .lt (.var "is_abstract") (.int 0)) (.binop .and (.var "is_abstract") (.binop .lt (.call "PySet_Add" [(.var "abstracts"), (.var "key")]) (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iter")]))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iter")])) (.ifElse (.call "PyErr_Occurred" []) .nop .nop)))))))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.seq (.ifElse (.binop .lt (.call "PyObject_SetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" [])), (.var "abstracts")]) (.int 0)) .nop .nop) (.seq (.assignLocal "ret" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "abstracts")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "ns")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "items")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "bases")])) (.ret (.var "ret")))))))))))))))))))))) }

def c_Modules__abc_c_compute_abstract_methods_L362_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel + 2)) [a_self] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] s_1.2; let s_3 := defaultCEnv "PyMapping_Items" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_TYPE" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__bases__" []))] s_6.2; let s_8 := defaultCEnv "__cwp_Py_TYPE" [s_7.1] s_7.2; let s_9 := defaultCEnv "PyType_HasFeature" [s_8.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_8.2; let s_10 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "__bases__ is not tuple")] s_9.2; let s_11 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_7.1] s_10.2; let s_12 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), s_1.1] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_6.1)).truthy = false → ((evalUnOp .not s_7.1)).truthy = true → ((evalUnOp .not s_9.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_11.1)).truthy = false → ((evalBinOp .lt s_12.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel + 2)) [a_self] h).exc.isSome = true ∧ callCFuncRet (c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel + 2)) [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] s_1.2; let s_3 := defaultCEnv "PyMapping_Items" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_TYPE" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__bases__" []))] s_6.2; let s_8 := defaultCEnv "__cwp_Py_TYPE" [s_7.1] s_7.2; let s_9 := defaultCEnv "PyType_HasFeature" [s_8.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_8.2; let s_10 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "__bases__ is not tuple")] s_9.2; let s_11 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_7.1] s_10.2; let s_12 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), s_1.1] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_6.1)).truthy = false → ((evalUnOp .not s_7.1)).truthy = true → ((evalUnOp .not s_9.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_11.1)).truthy = false → ((evalBinOp .lt s_12.1 (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel + 2)) [a_self] h).exc.isSome = true ∧ callCFuncRet (c_Modules__abc_c_compute_abstract_methods_L362_fn (fuel + 2)) [a_self] h = (CVal.int 0))))

theorem c_Modules__abc_c_compute_abstract_methods_L362_thm : c_Modules__abc_c_compute_abstract_methods_L362_spec := by unfold c_Modules__abc_c_compute_abstract_methods_L362_spec c_Modules__abc_c_compute_abstract_methods_L362_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:497-544` (`_abc__abc_init`). -/
def c_Modules__abc_c__abc__abc_init_L497_fn : CFunc :=
  { name := "_abc__abc_init"
    pyFile := "Modules/_abc.c"
    lineStart := 497
    lineEnd := 544
    params := ["module", "self"]
    body := (.seq (.callAssign "state" "get_abc_state" [(.var "module")]) (.seq (.ifElse (.binop .lt (.call "compute_abstract_methods" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "data" "abc_data_new" [(.field (.var "state") "_abc_data_type"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_SetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:_abc_impl" [])), (.var "data")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.seq (.ifElse (.call "PyType_Check" [(.var "self")]) (.seq (.assignLocal "cls" (.var "self")) (.seq (.callAssign "dict" "_PyType_GetDict" [(.var "cls")]) (.seq (.assignLocal "flags" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__abc_tpflags__" [])), (.unop .addr (.var "flags"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "flags") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "flags"), (.unop .addr (.var "PyLong_Type"))]))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "flags")])) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.callAssign "val" "PyLong_AsLong" [(.var "flags")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "flags")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "val") (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6)))) (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__abc_tpflags__ cannot be both Py_TPFLAGS_SEQUENCE and Py_TPFLAGS_MAPPING")])) (.ret (.int 0))) .nop) (.exprStmt (.call "_PyType_SetFlags" [(.var "self"), (.int 0), (.binop .band (.var "val") (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6))))]))))))))))) .nop) (.ret (.call "__cwp_Py_None" []))))))))) }

def c_Modules__abc_c__abc__abc_init_L497_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "compute_abstract_methods" [a_self] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_init_L497_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "compute_abstract_methods" [a_self] s_1.2; let s_3 := defaultCEnv "abc_data_new" [(fieldVal s_2.2 s_1.1 "_abc_data_type"), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_init_L497_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "compute_abstract_methods" [a_self] s_1.2; let s_3 := defaultCEnv "abc_data_new" [(fieldVal s_2.2 s_1.1 "_abc_data_type"), (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" [])), s_3.1] s_3.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_init_L497_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "compute_abstract_methods" [a_self] s_1.2; let s_3 := defaultCEnv "abc_data_new" [(fieldVal s_2.2 s_1.1 "_abc_data_type"), (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" [])), s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyType_Check" [a_self] s_5.2; let s_7 := defaultCEnv "_PyType_GetDict" [a_self] s_6.2; let s_8 := defaultCEnv "PyDict_Pop" [s_7.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abc_tpflags__" [])), (evalUnOp .addr (CVal.int 0))] s_7.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_init_L497_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "compute_abstract_methods" [a_self] s_1.2; let s_3 := defaultCEnv "abc_data_new" [(fieldVal s_2.2 s_1.1 "_abc_data_type"), (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" [])), s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyType_Check" [a_self] s_5.2; let s_7 := defaultCEnv "_PyType_GetDict" [a_self] s_6.2; let s_8 := defaultCEnv "PyDict_Pop" [s_7.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abc_tpflags__" [])), (evalUnOp .addr (CVal.int 0))] s_7.2; let s_9 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.int 0), (evalUnOp .addr CVal.null)] s_8.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_9.1))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_init_L497_fn [a_module, a_self] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__abc_c__abc__abc_init_L497_thm : c_Modules__abc_c__abc__abc_init_L497_spec := by unfold c_Modules__abc_c__abc__abc_init_L497_spec c_Modules__abc_c__abc__abc_init_L497_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:558-607` (`_abc__abc_register_impl`). -/
def c_Modules__abc_c__abc__abc_register_impl_L558_fn : CFunc :=
  { name := "_abc__abc_register_impl"
    pyFile := "Modules/_abc.c"
    lineStart := 558
    lineEnd := 607
    params := ["module", "self", "subclass"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "subclass")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Can only register classes")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyObject_IsSubclass" [(.var "subclass"), (.var "self")]) (.seq (.ifElse (.binop .gt (.var "result") (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "subclass")])) .nop) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_IsSubclass" [(.var "self"), (.var "subclass")]) (.seq (.ifElse (.binop .gt (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Refusing to create an inheritance cycle")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_registry")), (.var "subclass")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.seq (.exprStmt (.call "increment_invalidation_counter" [(.call "get_abc_state" [(.var "module")])])) (.seq (.ifElse (.call "PyType_Check" [(.var "self")]) (.seq (.assignLocal "collection_flag" (.binop .band (.call "PyType_GetFlags" [(.var "self")]) (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6))))) (.ifElse (.var "collection_flag") (.exprStmt (.call "_PyType_SetFlagsRecursive" [(.var "subclass"), (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6))), (.var "collection_flag")])) .nop)) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "subclass")]))))))))))))))) }

def c_Modules__abc_c__abc__abc_register_impl_L558_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal) (o_subclass : Nat),
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h).exc.isSome = true ∧ callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; let s_2 := defaultCEnv "PyObject_IsSubclass" [(CVal.ptr o_subclass), a_self] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.ptr o_subclass)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; let s_2 := defaultCEnv "PyObject_IsSubclass" [(CVal.ptr o_subclass), a_self] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; let s_2 := defaultCEnv "PyObject_IsSubclass" [(CVal.ptr o_subclass), a_self] s_1.2; let s_3 := defaultCEnv "PyObject_IsSubclass" [a_self, (CVal.ptr o_subclass)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h).exc.isSome = true ∧ callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; let s_2 := defaultCEnv "PyObject_IsSubclass" [(CVal.ptr o_subclass), a_self] s_1.2; let s_3 := defaultCEnv "PyObject_IsSubclass" [a_self, (CVal.ptr o_subclass)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_subclass)] h; let s_2 := defaultCEnv "PyObject_IsSubclass" [(CVal.ptr o_subclass), a_self] s_1.2; let s_3 := defaultCEnv "PyObject_IsSubclass" [a_self, (CVal.ptr o_subclass)] s_2.2; let s_4 := defaultCEnv "_get_impl" [a_module, a_self] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_register_impl_L558_fn [a_module, a_self, (CVal.ptr o_subclass)] h = (CVal.int 0))))

theorem c_Modules__abc_c__abc__abc_register_impl_L558_thm : c_Modules__abc_c__abc__abc_register_impl_L558_spec := by unfold c_Modules__abc_c__abc__abc_register_impl_L558_spec c_Modules__abc_c__abc__abc_register_impl_L558_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:717-853` (`_abc__abc_subclasscheck_impl`). -/
def c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel : Nat) : CFunc :=
  { name := "_abc__abc_subclasscheck_impl"
    pyFile := "Modules/_abc.c"
    lineStart := 717
    lineEnd := 853
    params := ["module", "self", "subclass"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "subclass")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "issubclass() arg 1 must be a class")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "subclasses" (.int 0)) (.assignLocal "result" (.int 0))) (.seq (.assignLocal "state" (.int 0)) (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "incache" "_in_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.seq (.ifElse (.binop .lt (.var "incache") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.var "incache") (.int 0)) (.assignLocal "result" (.unop .addr (.bool true))) .nop) (.seq (.callAssign "state" "get_abc_state" [(.var "module")]) (.seq (.callAssign "invalidation_counter" "get_invalidation_counter" [(.var "state")]) (.seq (.ifElse (.binop .lt (.call "get_cache_version" [(.var "impl")]) (.var "invalidation_counter")) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "negative_cache" (.field (.var "impl") "_abc_negative_cache")) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .and (.binop .ne (.var "negative_cache") (.int 0)) (.binop .lt (.call "PySet_Clear" [(.var "negative_cache")]) (.int 0))) .nop .nop) (.exprStmt (.call "set_cache_version" [(.var "impl"), (.var "invalidation_counter")])))))) (.seq (.callAssign "incache" "_in_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_negative_cache")), (.var "subclass")]) (.seq (.ifElse (.binop .lt (.var "incache") (.int 0)) .nop .nop) (.ifElse (.binop .gt (.var "incache") (.int 0)) (.assignLocal "result" (.unop .addr (.bool false))) .nop)))) (.seq (.callAssign "ok" "PyObject_CallMethodOneArg" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__subclasshook__" [])), (.var "subclass")]) (.seq (.ifElse (.binop .eq (.var "ok") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "ok") (.unop .addr (.bool true))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ok")])) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.int 0)) .nop .nop) (.assignLocal "result" (.unop .addr (.bool true))))) .nop) (.seq (.ifElse (.binop .eq (.var "ok") (.unop .addr (.bool false))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ok")])) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_negative_cache")), (.var "subclass")]) (.int 0)) .nop .nop) (.assignLocal "result" (.unop .addr (.bool false))))) .nop) (.seq (.ifElse (.binop .ne (.var "ok") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ok")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AssertionError"), (.str "__subclasshook__ must return either False, True, or NotImplemented")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ok")])) (.seq (.ifElse (.call "PyType_IsSubtype" [(.var "subclass"), (.var "self")]) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.int 0)) .nop .nop) (.assignLocal "result" (.unop .addr (.bool true)))) .nop) (.seq (.ifElse (.call "subclasscheck_check_registry" [(.var "impl"), (.var "subclass"), (.unop .addr (.var "result"))]) .nop .nop) (.seq (.callAssign "subclasses" "PyObject_CallMethod" [(.var "self"), (.str "__subclasses__"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "subclasses") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "subclasses")]), (.binop .shl (.int 1) (.int 25))])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__subclasses__() must return a list")])) .nop) (.seq (.seq (.assignLocal "pos" (.int 0)) (.whileLoop fuel (.binop .lt (.var "pos") (.call "__cwp_PyList_GET_SIZE" [(.var "subclasses")])) (.seq (.seq (.callAssign "scls" "PyList_GetItemRef" [(.var "subclasses"), (.var "pos")]) (.seq (.ifElse (.binop .eq (.var "scls") (.int 0)) .nop .nop) (.seq (.callAssign "r" "PyObject_IsSubclass" [(.var "subclass"), (.var "scls")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "scls")])) (.seq (.ifElse (.binop .gt (.var "r") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.int 0)) .nop .nop) (.assignLocal "result" (.unop .addr (.bool true)))) .nop) (.ifElse (.binop .lt (.var "r") (.int 0)) .nop .nop)))))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_negative_cache")), (.var "subclass")]) (.int 0)) .nop .nop) (.seq (.assignLocal "result" (.unop .addr (.bool false))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "subclasses")])) (.ret (.call "__cwp_Py_XNewRef" [(.var "result")]))))))))))))))))))))))))))))) }

def c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_self : CVal) (a_subclass : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_subclass] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel + 2)) [a_module, a_self, a_subclass] h).exc.isSome = true ∧ callCFuncRet (c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel + 2)) [a_module, a_self, a_subclass] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_subclass] h; let s_2 := defaultCEnv "_get_impl" [a_module, a_self] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel + 2)) [a_module, a_self, a_subclass] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_subclass] h; let s_2 := defaultCEnv "_get_impl" [a_module, a_self] s_1.2; let s_3 := defaultCEnv "_in_weak_set" [s_2.1, (evalUnOp .addr (fieldVal s_2.2 s_2.1 "_abc_cache")), a_subclass] s_2.2; let s_4 := defaultCEnv "get_abc_state" [a_module] s_3.2; let s_5 := defaultCEnv "get_invalidation_counter" [s_4.1] s_4.2; let s_6 := defaultCEnv "get_cache_version" [s_2.1] s_5.2; let s_7 := defaultCEnv "PySet_Clear" [(fieldVal s_6.2 s_2.1 "_abc_negative_cache")] s_6.2; let s_8 := defaultCEnv "set_cache_version" [s_2.1, s_5.1] s_7.2; let s_9 := defaultCEnv "PyObject_CallMethodOneArg" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__subclasshook__" [])), a_subclass] s_8.2; let s_10 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_9.2; let s_11 := defaultCEnv "_add_to_weak_set" [s_2.1, (evalUnOp .addr (fieldVal s_10.2 s_2.1 "_abc_cache")), a_subclass] s_10.2; let s_12 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_11.2; let s_13 := defaultCEnv "_add_to_weak_set" [s_2.1, (evalUnOp .addr (fieldVal s_12.2 s_2.1 "_abc_negative_cache")), a_subclass] s_12.2; let s_14 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_13.2; let s_15 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "__subclasshook__ must return either False, True, or NotImplemented")] s_14.2; let s_16 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_15.2; let s_17 := defaultCEnv "PyType_IsSubtype" [a_subclass, a_self] s_16.2; let s_18 := defaultCEnv "subclasscheck_check_registry" [s_2.1, a_subclass, (evalUnOp .addr (evalUnOp .addr (CVal.bool false)))] s_17.2; let s_19 := defaultCEnv "PyObject_CallMethod" [a_self, (CVal.str "__subclasses__"), (CVal.int 0)] s_18.2; let s_20 := defaultCEnv "__cwp_Py_TYPE" [s_19.1] s_19.2; let s_21 := defaultCEnv "PyType_HasFeature" [s_20.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_20.2; let s_22 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "__subclasses__() must return a list")] s_21.2; let s_23 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_19.1] s_22.2; let s_24 := defaultCEnv "_add_to_weak_set" [s_2.1, (evalUnOp .addr (fieldVal s_23.2 s_2.1 "_abc_negative_cache")), a_subclass] s_23.2; let s_25 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_24.2; let s_26 := defaultCEnv "__cwp_Py_XDECREF" [s_19.1] s_25.2; let s_27 := defaultCEnv "__cwp_Py_XNewRef" [(evalUnOp .addr (CVal.bool false))] s_26.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 s_5.1)).truthy = true → ((evalBinOp .and (evalBinOp .ne (fieldVal s_6.2 s_2.1 "_abc_negative_cache") (CVal.int 0)) (evalBinOp .lt s_7.1 (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_9.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_9.1 (evalUnOp .addr (CVal.bool true)))).truthy = true → ((evalBinOp .lt s_11.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_9.1 (evalUnOp .addr (CVal.bool false)))).truthy = true → ((evalBinOp .lt s_13.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_9.1 (evalUnOp .addr CVal.null))).truthy = true → (s_17.1).truthy = false → (s_18.1).truthy = true → ((evalBinOp .eq s_19.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_21.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_23.1)).truthy = false → ((evalBinOp .lt s_24.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel + 2)) [a_module, a_self, a_subclass] h).exc.isSome = true ∧ callCFuncRet (c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn (fuel + 2)) [a_module, a_self, a_subclass] h = s_27.1)))

theorem c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_thm : c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_spec := by unfold c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_spec c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:857-919` (`subclasscheck_check_registry`). -/
def c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel : Nat) : CFunc :=
  { name := "subclasscheck_check_registry"
    pyFile := "Modules/_abc.c"
    lineStart := 857
    lineEnd := 919
    params := ["impl", "subclass", "result"]
    body := (.seq (.callAssign "ret" "_in_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_registry")), (.var "subclass")]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .gt (.var "ret") (.int 0)) (.seq (.exprStmt (.unop .addr (.bool true))) (.ret (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "registry_shared" (.field (.var "impl") "_abc_registry")) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .eq (.var "registry_shared") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "registry" "PyFrozenSet_New" [(.var "registry_shared")]) (.seq (.ifElse (.binop .eq (.var "registry") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PySet_NextEntry" [(.var "registry"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "hash"))]) (.seq (.ifElse (.binop .lt (.call "PyWeakref_GetRef" [(.var "key"), (.unop .addr (.var "rkey"))]) (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "rkey") (.int 0)) .nop .nop) (.seq (.callAssign "r" "PyObject_IsSubclass" [(.var "subclass"), (.var "rkey")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "rkey")])) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) .nop) (.ifElse (.binop .gt (.var "r") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_add_to_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.unop .addr (.bool true))) (.assignLocal "ret" (.int 1)))) .nop))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "registry")])) (.ret (.var "ret")))))))))))))) }

def c_Modules__abc_c_subclasscheck_check_registry_L857_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_impl : Nat) (a_subclass : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "_in_weak_set" [(CVal.ptr o_impl), (evalUnOp .addr (h.fields o_impl "_abc_registry")), a_subclass] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel + 2)) [(CVal.ptr o_impl), a_subclass, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_in_weak_set" [(CVal.ptr o_impl), (evalUnOp .addr (h.fields o_impl "_abc_registry")), a_subclass] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel + 2)) [(CVal.ptr o_impl), a_subclass, a_result] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_in_weak_set" [(CVal.ptr o_impl), (evalUnOp .addr (h.fields o_impl "_abc_registry")), a_subclass] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_impl "_abc_registry") (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel + 2)) [(CVal.ptr o_impl), a_subclass, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_in_weak_set" [(CVal.ptr o_impl), (evalUnOp .addr (h.fields o_impl "_abc_registry")), a_subclass] h; let s_2 := defaultCEnv "PyFrozenSet_New" [(s_1.2.fields o_impl "_abc_registry")] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_impl "_abc_registry") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel + 2)) [(CVal.ptr o_impl), a_subclass, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_in_weak_set" [(CVal.ptr o_impl), (evalUnOp .addr (h.fields o_impl "_abc_registry")), a_subclass] h; let s_2 := defaultCEnv "PyFrozenSet_New" [(s_1.2.fields o_impl "_abc_registry")] s_1.2; let s_3 := defaultCEnv "_PySet_NextEntry" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_impl "_abc_registry") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Modules__abc_c_subclasscheck_check_registry_L857_fn (fuel + 2)) [(CVal.ptr o_impl), a_subclass, a_result] h = s_1.1)))

theorem c_Modules__abc_c_subclasscheck_check_registry_L857_thm : c_Modules__abc_c_subclasscheck_check_registry_L857_spec := by unfold c_Modules__abc_c_subclasscheck_check_registry_L857_spec c_Modules__abc_c_subclasscheck_check_registry_L857_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:367-398` (`call_soon`). -/
def c_Modules__asynciomodule_c_call_soon_L367_fn : CFunc :=
  { name := "call_soon"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 367
    lineEnd := 398
    params := ["state", "loop", "func", "arg", "ctx"]
    body := (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "loop"), (.var "func"), (.var "arg")])) (.seq (.assignLocal "nargsf" (.binop .bor (.int 3) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.callAssign "handle" "PyObject_VectorcallMethod" [(.unop .addr (.opaque "_Py_ID:call_soon" [])), (.var "stack"), (.var "nargsf"), (.int 0)]))) (.seq (.assignLocal "nargs" (.int 2)) (.seq (.assignIndex (.var "stack") (.int 0) (.var "loop")) (.seq (.assignIndex (.var "stack") (.int 1) (.var "func")) (.seq (.ifElse (.binop .ne (.var "arg") (.int 0)) (.seq (.assignIndex (.var "stack") (.int 2) (.var "arg")) (.assignLocal "nargs" (.binop .add (.var "nargs") (.int 1)))) .nop) (.seq (.assignIndex (.var "stack") (.var "nargs") (.var "ctx")) (.seq (.assignLocal "nargsf" (.binop .bor (.var "nargs") (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.callAssign "handle" "PyObject_VectorcallMethod" [(.unop .addr (.opaque "_Py_ID:call_soon" [])), (.var "stack"), (.var "nargsf"), (.field (.var "state") "context_kwname")])))))))) (.seq (.ifElse (.binop .eq (.var "handle") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "handle")])) (.ret (.int 0))))) }

def c_Modules__asynciomodule_c_call_soon_L367_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_loop : CVal) (a_func : CVal) (a_arg : CVal) (a_ctx : CVal),
    (let s_1 := defaultCEnv "PyObject_VectorcallMethod" [(evalUnOp .addr (CVal.opaque "_Py_ID:call_soon" [])), (CVal.opaque "init_list" [a_loop, a_func, a_arg]), (evalBinOp .bor (CVal.int 3) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] h; (((evalBinOp .eq a_ctx (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_call_soon_L367_fn [(CVal.ptr o_state), a_loop, a_func, a_arg, a_ctx] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_VectorcallMethod" [(evalUnOp .addr (CVal.opaque "_Py_ID:call_soon" [])), (CVal.opaque "init_list" [a_loop, a_func, a_arg]), (evalBinOp .bor (CVal.int 3) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] h; (((evalBinOp .eq a_ctx (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_call_soon_L367_fn [(CVal.ptr o_state), a_loop, a_func, a_arg, a_ctx] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__asynciomodule_c_call_soon_L367_thm : c_Modules__asynciomodule_c_call_soon_L367_spec := by unfold c_Modules__asynciomodule_c_call_soon_L367_spec c_Modules__asynciomodule_c_call_soon_L367_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:554-593` (`future_awaited_by_add`). -/
def c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn : CFunc :=
  { name := "future_awaited_by_add"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 554
    lineEnd := 593
    params := ["state", "fut", "thing"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "TaskType")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "thing"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "thing"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "thing"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "thing"), (.field (.var "state") "TaskType")]))])) (.seq (.ifElse (.binop .eq (.field (.var "fut") "fut_awaited_by") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "fut") "fut_awaited_by_is_set"))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "thing")])) (.seq (.assignField (.var "fut") "fut_awaited_by" (.var "thing")) (.ret (.int 0))))) .nop) (.seq (.ifElse (.field (.var "fut") "fut_awaited_by_is_set") (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "fut") "fut_awaited_by"), (.unop .addr (.var "PySet_Type"))])])) (.ret (.call "PySet_Add" [(.field (.var "fut") "fut_awaited_by"), (.var "thing")]))) .nop) (.seq (.callAssign "set" "PySet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "set") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PySet_Add" [(.var "set"), (.var "thing")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "set")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "PySet_Add" [(.var "set"), (.field (.var "fut") "fut_awaited_by")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "set")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "fut") "fut_awaited_by")), (.var "set")])) (.seq (.assignField (.var "fut") "fut_awaited_by_is_set" (.int 1)) (.ret (.int 0)))))))))))) }

def c_Modules__asynciomodule_c_future_awaited_by_add_L554_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_fut : Nat) (o_thing : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (h.fields o_state "TaskType")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (s_1.2.fields o_state "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (s_2.2.fields o_state "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (s_3.2.fields o_state "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_thing), (s_4.2.fields o_state "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_thing), (s_5.2.fields o_state "FutureType")] s_5.2; let s_7 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_thing), (s_6.2.fields o_state "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_thing), (s_7.2.fields o_state "TaskType")] s_7.2; (((evalBinOp .eq (s_8.2.fields o_fut "fut_awaited_by") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn [(CVal.ptr o_state), (CVal.ptr o_fut), (CVal.ptr o_thing)] h).fields o_fut "fut_awaited_by" = (CVal.ptr o_thing) ∧ (∀ f' : String, f' ≠ "fut_awaited_by" → (callCFuncHeap c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn [(CVal.ptr o_state), (CVal.ptr o_fut), (CVal.ptr o_thing)] h).fields o_fut f' = h.fields o_fut f') ∧ (callCFuncHeap c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn [(CVal.ptr o_state), (CVal.ptr o_fut), (CVal.ptr o_thing)] h).refcnt o_thing = h.refcnt o_thing + 1 ∧ callCFuncRet c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn [(CVal.ptr o_state), (CVal.ptr o_fut), (CVal.ptr o_thing)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_future_awaited_by_add_L554_thm : c_Modules__asynciomodule_c_future_awaited_by_add_L554_spec := by unfold c_Modules__asynciomodule_c_future_awaited_by_add_L554_spec c_Modules__asynciomodule_c_future_awaited_by_add_L554_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:596-625` (`future_awaited_by_discard`). -/
def c_Modules__asynciomodule_c_future_awaited_by_discard_L596_fn : CFunc :=
  { name := "future_awaited_by_discard"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 596
    lineEnd := 625
    params := ["state", "fut", "thing"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "TaskType")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "thing"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "thing"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "thing"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "thing"), (.field (.var "state") "TaskType")]))])) (.seq (.ifElse (.binop .eq (.field (.var "fut") "fut_awaited_by") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "fut") "fut_awaited_by") (.var "thing")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "fut") "fut_awaited_by"))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "fut") "fut_awaited_by_is_set") (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "fut") "fut_awaited_by"), (.unop .addr (.var "PySet_Type"))])])) (.seq (.callAssign "err" "PySet_Discard" [(.field (.var "fut") "fut_awaited_by"), (.var "thing")]) (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.unop .neg (.int 1))) (.ret (.int 0))))) .nop) (.ret (.int 0))))))) }

def c_Modules__asynciomodule_c_future_awaited_by_discard_L596_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_fut : Nat) (o_thing : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (h.fields o_state "TaskType")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (s_1.2.fields o_state "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (s_2.2.fields o_state "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (s_3.2.fields o_state "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_thing), (s_4.2.fields o_state "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_thing), (s_5.2.fields o_state "FutureType")] s_5.2; let s_7 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_thing), (s_6.2.fields o_state "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_thing), (s_7.2.fields o_state "TaskType")] s_7.2; (((evalBinOp .eq (s_8.2.fields o_fut "fut_awaited_by") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_future_awaited_by_discard_L596_fn [(CVal.ptr o_state), (CVal.ptr o_fut), (CVal.ptr o_thing)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_future_awaited_by_discard_L596_thm : c_Modules__asynciomodule_c_future_awaited_by_discard_L596_spec := by unfold c_Modules__asynciomodule_c_future_awaited_by_discard_L596_spec c_Modules__asynciomodule_c_future_awaited_by_discard_L596_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:653-718` (`future_set_exception`). -/
def c_Modules__asynciomodule_c_future_set_exception_L653_fn : CFunc :=
  { name := "future_set_exception"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 653
    lineEnd := 718
    params := ["state", "fut", "exc"]
    body := (.seq (.assignLocal "exc_val" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "fut") "fut_state") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "asyncio_InvalidStateError"), (.str "invalid state")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.call "PyType_Check" [(.var "exc")]) (.call "PyType_HasFeature" [(.var "exc"), (.binop .shl (.int 1) (.int 30))])) (.seq (.callAssign "exc_val" "PyObject_CallNoArgs" [(.var "exc")]) (.seq (.ifElse (.binop .eq (.var "exc_val") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .ne (.field (.var "fut") "fut_state") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc_val")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "asyncio_InvalidStateError"), (.str "invalid state")])) (.ret (.int 0)))) .nop))) (.callAssign "exc_val" "__cwp_Py_NewRef" [(.var "exc")])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "exc_val")]), (.binop .shl (.int 1) (.int 30))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc_val")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "invalid exception object")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "PyErr_GivenExceptionMatches" [(.var "exc_val"), (.var "PyExc_StopIteration")]) (.seq (.assignLocal "msg" (.str "StopIteration interacts badly with generators and cannot be raised into a Future")) (.seq (.callAssign "message" "PyUnicode_FromString" [(.var "msg")]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc_val")])) (.ret (.int 0))) .nop) (.seq (.callAssign "err" "PyObject_CallOneArg" [(.var "PyExc_RuntimeError"), (.var "message")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc_val")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "err")]), (.binop .shl (.int 1) (.int 30))])])) (.seq (.exprStmt (.call "PyException_SetCause" [(.var "err"), (.call "__cwp_Py_NewRef" [(.var "exc_val")])])) (.seq (.exprStmt (.call "PyException_SetContext" [(.var "err"), (.call "__cwp_Py_NewRef" [(.var "exc_val")])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc_val")])) (.assignLocal "exc_val" (.var "err")))))))))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "fut") "fut_exception"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "fut") "fut_exception_tb"))])) (.seq (.assignField (.var "fut") "fut_exception" (.var "exc_val")) (.seq (.assignField (.var "fut") "fut_exception_tb" (.call "PyException_GetTraceback" [(.var "exc_val")])) (.seq (.assignField (.var "fut") "fut_state" (.int 2)) (.seq (.ifElse (.binop .eq (.call "future_schedule_callbacks" [(.var "state"), (.var "fut")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignField (.var "fut") "fut_log_tb" (.int 1)) (.ret (.call "__cwp_Py_None" [])))))))))))))) }

def c_Modules__asynciomodule_c_future_set_exception_L653_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_fut : Nat) (a_exc : CVal),
    (((evalBinOp .ne (h.fields o_fut "fut_state") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_future_set_exception_L653_fn [(CVal.ptr o_state), (CVal.ptr o_fut), a_exc] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c_future_set_exception_L653_fn [(CVal.ptr o_state), (CVal.ptr o_fut), a_exc] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_exc] h; let s_2 := defaultCEnv "PyType_HasFeature" [a_exc, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [a_exc] s_2.2; (((evalBinOp .ne (h.fields o_fut "fut_state") (CVal.int 0))).truthy = false → ((evalBinOp .and s_1.1 s_2.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_future_set_exception_L653_fn [(CVal.ptr o_state), (CVal.ptr o_fut), a_exc] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_future_set_exception_L653_thm : c_Modules__asynciomodule_c_future_set_exception_L653_spec := by unfold c_Modules__asynciomodule_c_future_set_exception_L653_spec c_Modules__asynciomodule_c_future_set_exception_L653_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:862-881` (`future_cancel`). -/
def c_Modules__asynciomodule_c_future_cancel_L862_fn : CFunc :=
  { name := "future_cancel"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 862
    lineEnd := 881
    params := ["state", "fut", "msg"]
    body := (.seq (.assignField (.var "fut") "fut_log_tb" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "fut") "fut_state") (.int 0)) (.ret (.call "__cwp_Py_False" [])) .nop) (.seq (.assignField (.var "fut") "fut_state" (.int 1)) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "msg")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "fut") "fut_cancel_msg")), (.var "msg")])) (.seq (.ifElse (.binop .eq (.call "future_schedule_callbacks" [(.var "state"), (.var "fut")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_True" [])))))))) }

def c_Modules__asynciomodule_c_future_cancel_L862_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_fut : Nat) (o_msg : Nat),
    (((evalBinOp .ne ((h.setField o_fut "fut_log_tb" (CVal.int 0)).fields o_fut "fut_state") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_future_cancel_L862_fn [a_state, (CVal.ptr o_fut), (CVal.ptr o_msg)] h).fields o_fut "fut_log_tb" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "fut_log_tb" → (callCFuncHeap c_Modules__asynciomodule_c_future_cancel_L862_fn [a_state, (CVal.ptr o_fut), (CVal.ptr o_msg)] h).fields o_fut f' = h.fields o_fut f') ∧ callCFuncRet c_Modules__asynciomodule_c_future_cancel_L862_fn [a_state, (CVal.ptr o_fut), (CVal.ptr o_msg)] h = (CVal.bool false)))

theorem c_Modules__asynciomodule_c_future_cancel_L862_thm : c_Modules__asynciomodule_c_future_cancel_L862_spec := by unfold c_Modules__asynciomodule_c_future_cancel_L862_spec c_Modules__asynciomodule_c_future_cancel_L862_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1008-1037` (`_asyncio_Future_exception_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn : CFunc :=
  { name := "_asyncio_Future_exception_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1008
    lineEnd := 1037
    params := ["self", "cls"]
    body := (.seq (.ifElse (.unop .not (.call "future_is_alive" [(.var "self")])) (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "asyncio_InvalidStateError"), (.str "Future object is not initialized.")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "fut_state") (.int 1)) (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.exprStmt (.call "future_set_cancelled_error" [(.var "state"), (.var "self")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_state") (.int 2)) (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "asyncio_InvalidStateError"), (.str "Exception is not set.")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_exception") (.int 0)) (.seq (.assignField (.var "self") "fut_log_tb" (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_exception")]))) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "future_is_alive" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "fut_state") (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "future_is_alive" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn [(CVal.ptr o_self), a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "future_is_alive" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "fut_state") (CVal.int 1))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_self "fut_state") (CVal.int 2))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_self "fut_exception") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn [(CVal.ptr o_self), a_cls] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_thm : c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_spec c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1470-1515` (`_asyncio_Future__callbacks_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_fn (fuel : Nat) : CFunc :=
  { name := "_asyncio_Future__callbacks_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1470
    lineEnd := 1515
    params := ["self"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.seq (.assignLocal "len" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_callback0") (.int 0)) (.assignLocal "len" (.binop .add (.var "len") (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_callbacks") (.int 0)) (.assignLocal "len" (.binop .add (.var "len") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "self") "fut_callbacks")]))) .nop) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "callbacks" "PyList_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "callbacks") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_callback0") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "fut_context0") (.int 0))])) (.seq (.callAssign "tup0" "_PyTuple_FromPair" [(.field (.var "self") "fut_callback0"), (.field (.var "self") "fut_context0")]) (.seq (.ifElse (.binop .eq (.var "tup0") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "callbacks")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "callbacks"), (.var "i"), (.var "tup0")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "fut_callbacks") (.int 0)) (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "self") "fut_callbacks")])) (.seq (.seq (.callAssign "cb" "__cwp_PyList_GET_ITEM" [(.field (.var "self") "fut_callbacks"), (.var "j")]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "cb")])) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "callbacks"), (.var "i"), (.var "cb")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) .nop) (.ret (.var "callbacks"))))))))))))) }

def c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_thm : c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_spec c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1608-1631` (`_asyncio_Future__state_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_fn : CFunc :=
  { name := "_asyncio_Future__state_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1608
    lineEnd := 1631
    params := ["self"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.seq (.assignLocal "ret" (.int 0)) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.seq (.switch (.field (.var "self") "fut_state") [(0, (.assignLocal "ret" (.unop .addr (.opaque "_Py_ID:PENDING" [])))), (1, (.assignLocal "ret" (.unop .addr (.opaque "_Py_ID:CANCELLED" [])))), (2, (.assignLocal "ret" (.unop .addr (.opaque "_Py_ID:FINISHED" []))))] (.exprStmt (.call "__cwp_assert" [(.int 0)]))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsImmortal" [(.var "ret")])])) (.ret (.var "ret"))))))) }

def c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_thm : c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_spec c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1661-1719` (`FutureObj_finalize`). -/
def c_Modules__asynciomodule_c_FutureObj_finalize_L1661_fn : CFunc :=
  { name := "FutureObj_finalize"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1661
    lineEnd := 1719
    params := ["op"]
    body := (.seq (.assignLocal "fut" (.var "op")) (.seq (.assignLocal "message" (.int 0)) (.seq (.ifElse (.unop .not (.field (.var "fut") "fut_log_tb")) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "fut") "fut_exception") (.int 0))])) (.seq (.assignField (.var "fut") "fut_log_tb" (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "context" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) .nop .nop) (.seq (.callAssign "message" "PyUnicode_FromFormat" [(.str "%s exception was never retrieved"), (.call "_PyType_Name" [(.call "__cwp_Py_TYPE" [(.var "fut")])])]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:message" [])), (.var "message")]) (.int 0)) (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:exception" [])), (.field (.var "fut") "fut_exception")]) (.int 0))) (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:future" [])), (.var "fut")]) (.int 0))) .nop .nop) (.seq (.ifElse (.binop .ne (.field (.var "fut") "fut_source_tb") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:source_traceback" [])), (.field (.var "fut") "fut_source_tb")]) (.int 0)) .nop .nop) .nop) (.seq (.callAssign "func" "PyObject_GetAttr" [(.field (.var "fut") "fut_loop"), (.unop .addr (.opaque "_Py_ID:call_exception_handler" []))]) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.var "func"), (.var "context")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while calling asyncio function %R"), (.var "func")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")]))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "context")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "message")])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))))))))))))))))) }

def c_Modules__asynciomodule_c_FutureObj_finalize_L1661_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (h.fields o_op "fut_log_tb"))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_FutureObj_finalize_L1661_fn [(CVal.ptr o_op)] h = CVal.void))

theorem c_Modules__asynciomodule_c_FutureObj_finalize_L1661_thm : c_Modules__asynciomodule_c_FutureObj_finalize_L1661_spec := by unfold c_Modules__asynciomodule_c_FutureObj_finalize_L1661_spec c_Modules__asynciomodule_c_FutureObj_finalize_L1661_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1908-1982` (`FutureIter_throw`). -/
def c_Modules__asynciomodule_c_FutureIter_throw_L1908_fn : CFunc :=
  { name := "FutureIter_throw"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1908
    lineEnd := 1982
    params := ["op", "args", "nargs"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.seq (.assignLocal "val" (.int 0)) (.assignLocal "tb" (.int 0))) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 1) (.var "nargs")) (.binop .le (.var "nargs") (.int 3))) (.call "_PyArg_CheckPositional" [(.str "throw"), (.var "nargs"), (.int 1), (.int 3)]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.var "nargs") (.int 1)) (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "the (type, exc, tb) signature of throw() is deprecated, use the single-arg signa"), (.int 1)]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.assignLocal "type" (.index (.var "args") (.int 0))) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 3)) (.seq (.assignLocal "val" (.index (.var "args") (.int 1))) (.assignLocal "tb" (.index (.var "args") (.int 2)))) (.ifElse (.binop .eq (.var "nargs") (.int 2)) (.assignLocal "val" (.index (.var "args") (.int 1))) .nop)) (.seq (.ifElse (.binop .eq (.var "val") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "val" (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "tb") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "tb" (.int 0)) (.ifElse (.binop .and (.binop .ne (.var "tb") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "tb"), (.unop .addr (.var "PyTraceBack_Type"))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "throw() third argument must be a traceback")])) (.ret (.int 0))) .nop)) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "type")])) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "val")])) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "tb")])) (.seq (.ifElse (.binop .and (.call "PyType_Check" [(.var "type")]) (.call "PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 30))])) (.exprStmt (.call "PyErr_NormalizeException" [(.unop .addr (.var "type")), (.unop .addr (.var "val")), (.unop .addr (.var "tb"))])) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "type")]), (.binop .shl (.int 1) (.int 30))]) (.seq (.ifElse (.var "val") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "instance exception may not have a separate value")])) .nop) (.seq (.assignLocal "val" (.var "type")) (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "type")]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "type")])) (.ifElse (.binop .eq (.var "tb") (.int 0)) (.callAssign "tb" "PyException_GetTraceback" [(.var "val")]) .nop))))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "exceptions must be classes deriving BaseException or instances of such a class")])))) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "self")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "future"))])) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.exprStmt (.call "PyErr_Restore" [(.var "type"), (.var "val"), (.var "tb")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "type")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "val")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tb")])) (.ret (.int 0)))))))))))))))))))))) }

def c_Modules__asynciomodule_c_FutureIter_throw_L1908_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_args : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "throw"), a_nargs, (CVal.int 1), (CVal.int 3)] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_FutureIter_throw_L1908_fn [(CVal.ptr o_op), (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "throw"), a_nargs, (CVal.int 1), (CVal.int 3)] h; let s_2 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "the (type, exc, tb) signature of throw() is deprecated, use the single-arg signa"), (CVal.int 1)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = false → ((evalBinOp .gt a_nargs (CVal.int 1))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_FutureIter_throw_L1908_fn [(CVal.ptr o_op), (CVal.ptr o_args), a_nargs] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_FutureIter_throw_L1908_thm : c_Modules__asynciomodule_c_FutureIter_throw_L1908_spec := by unfold c_Modules__asynciomodule_c_FutureIter_throw_L1908_spec c_Modules__asynciomodule_c_FutureIter_throw_L1908_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:2862-2922` (`TaskObj_finalize`). -/
def c_Modules__asynciomodule_c_TaskObj_finalize_L2862_fn : CFunc :=
  { name := "TaskObj_finalize"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2862
    lineEnd := 2922
    params := ["op"]
    body := (.seq (.assignLocal "task" (.var "op")) (.seq (.assignLocal "message" (.int 0)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "task") "task_state") (.int 0)) (.unop .not (.field (.var "task") "task_log_destroy_pending"))) .nop .nop) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "context" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) .nop .nop) (.seq (.callAssign "message" "PyUnicode_FromString" [(.str "Task was destroyed but it is pending!")]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .or (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:message" [])), (.var "message")]) (.int 0)) (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:task" [])), (.var "task")]) (.int 0))) .nop .nop) (.seq (.ifElse (.binop .ne (.field (.var "task") "task_source_tb") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "context"), (.unop .addr (.opaque "_Py_ID:source_traceback" [])), (.field (.var "task") "task_source_tb")]) (.int 0)) .nop .nop) .nop) (.seq (.callAssign "func" "PyObject_GetAttr" [(.field (.var "task") "task_loop"), (.unop .addr (.opaque "_Py_ID:call_exception_handler" []))]) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.var "func"), (.var "context")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while calling asyncio function %R"), (.var "func")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")]))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "context")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "message")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.exprStmt (.call "FutureObj_finalize" [(.var "task")]))))))))))))))))) }

def c_Modules__asynciomodule_c_TaskObj_finalize_L2862_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [(CVal.str "Task was destroyed but it is pending!")] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:message" [])), s_3.1] s_3.2; let s_5 := defaultCEnv "PyDict_SetItem" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:task" [])), (CVal.ptr o_op)] s_4.2; let s_6 := defaultCEnv "PyDict_SetItem" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:source_traceback" [])), (s_5.2.fields o_op "task_source_tb")] s_5.2; let s_7 := defaultCEnv "PyObject_GetAttr" [(s_6.2.fields o_op "task_loop"), (evalUnOp .addr (CVal.opaque "_Py_ID:call_exception_handler" []))] s_6.2; let s_8 := defaultCEnv "__cwp_Py_XDECREF" [s_2.1] s_7.2; let s_9 := defaultCEnv "__cwp_Py_XDECREF" [s_3.1] s_8.2; let s_10 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_9.2; let s_11 := defaultCEnv "FutureObj_finalize" [(CVal.ptr o_op)] s_10.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_op "task_state") (CVal.int 0)) (evalUnOp .not (h.fields o_op "task_log_destroy_pending")))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .lt s_4.1 (CVal.int 0)) (evalBinOp .lt s_5.1 (CVal.int 0)))).truthy = true → ((evalBinOp .ne (s_5.2.fields o_op "task_source_tb") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_7.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__asynciomodule_c_TaskObj_finalize_L2862_fn [(CVal.ptr o_op)] h).fields = (s_11.2).fields ∧ (callCFuncHeap c_Modules__asynciomodule_c_TaskObj_finalize_L2862_fn [(CVal.ptr o_op)] h).exc = (s_11.2).exc)))

theorem c_Modules__asynciomodule_c_TaskObj_finalize_L2862_thm : c_Modules__asynciomodule_c_TaskObj_finalize_L2862_spec := by unfold c_Modules__asynciomodule_c_TaskObj_finalize_L2862_spec c_Modules__asynciomodule_c_TaskObj_finalize_L2862_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3476-3533` (`task_eager_start`). -/
def c_Modules__asynciomodule_c_task_eager_start_L3476_fn : CFunc :=
  { name := "task_eager_start"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3476
    lineEnd := 3533
    params := ["ts", "state", "task"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "task") (.int 0))])) (.seq (.callAssign "prevtask" "swap_current_task" [(.var "ts"), (.field (.var "task") "task_loop"), (.var "task")]) (.seq (.ifElse (.binop .eq (.var "prevtask") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "register_task" [(.var "ts"), (.var "task")])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "task") "task_context"), (.unop .addr (.var "PyContext_Type"))])])) (.seq (.ifElse (.binop .eq (.call "_PyContext_Enter" [(.unop .addr (.field (.var "ts") "base")), (.field (.var "task") "task_context")]) (.unop .neg (.int 1))) (.seq (.assignField (.var "task") "task_log_destroy_pending" (.int 0)) (.seq (.callAssign "curtask" "swap_current_task" [(.var "ts"), (.field (.var "task") "task_loop"), (.var "prevtask")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "curtask")])) (.seq (.exprStmt (.call "unregister_task" [(.var "task")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prevtask")])) (.ret (.unop .neg (.int 1)))))))) .nop) (.seq (.assignLocal "retval" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "task")])) (.seq (.callAssign "stepres" "task_step_impl" [(.var "state"), (.var "task"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .eq (.var "stepres") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.assignLocal "retval" (.unop .neg (.int 1))))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "stepres")]))) (.seq (.callAssign "curtask" "swap_current_task" [(.var "ts"), (.field (.var "task") "task_loop"), (.var "prevtask")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prevtask")])) (.seq (.ifElse (.binop .eq (.var "curtask") (.int 0)) (.assignLocal "retval" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "curtask") (.var "task"))])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "curtask")])))) (.seq (.ifElse (.binop .eq (.call "_PyContext_Exit" [(.unop .addr (.field (.var "ts") "base")), (.field (.var "task") "task_context")]) (.unop .neg (.int 1))) (.assignLocal "retval" (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "task") "task_state") (.int 0)) (.exprStmt (.call "clear_task_coro" [(.var "task")])) .nop) (.ret (.var "retval")))))))))))))))))) }

def c_Modules__asynciomodule_c_task_eager_start_L3476_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (a_state : CVal) (o_task : Nat),
    (let s_1 := defaultCEnv "swap_current_task" [(CVal.ptr o_ts), (h.fields o_task "task_loop"), (CVal.ptr o_task)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_task_eager_start_L3476_fn [(CVal.ptr o_ts), a_state, (CVal.ptr o_task)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "swap_current_task" [(CVal.ptr o_ts), (h.fields o_task "task_loop"), (CVal.ptr o_task)] h; let s_2 := defaultCEnv "register_task" [(CVal.ptr o_ts), (CVal.ptr o_task)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_task "task_context"), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyContext_Enter" [(evalUnOp .addr (s_3.2.fields o_ts "base")), (s_3.2.fields o_task "task_context")] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_task_eager_start_L3476_fn [(CVal.ptr o_ts), a_state, (CVal.ptr o_task)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__asynciomodule_c_task_eager_start_L3476_thm : c_Modules__asynciomodule_c_task_eager_start_L3476_spec := by unfold c_Modules__asynciomodule_c_task_eager_start_L3476_spec c_Modules__asynciomodule_c_task_eager_start_L3476_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3536-3592` (`task_wakeup_lock_held`). -/
def c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_fn : CFunc :=
  { name := "task_wakeup_lock_held"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3536
    lineEnd := 3592
    params := ["task", "o"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.var "o")])) (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "task")]) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "o"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "o"), (.field (.var "state") "TaskType")])) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "o")])) (.seq (.callAssign "res" "future_awaited_by_discard" [(.var "state"), (.var "o"), (.var "task")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ifElse (.var "res") (.ret (.int 0)) .nop)))) .nop) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.field (.var "state") "FutureType")]) (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.field (.var "state") "TaskType")])) (.seq (.assignLocal "fut_result" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "o")])) (.seq (.callAssign "res" "future_get_result" [(.var "state"), (.var "o"), (.unop .addr (.var "fut_result"))]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.switch (.var "res") [(0, (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fut_result")])) (.ret (.call "task_step" [(.var "state"), (.var "task"), (.int 0)]))))] (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "res") (.int 1))])) (.seq (.callAssign "result" "task_step" [(.var "state"), (.var "task"), (.var "fut_result")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fut_result")])) (.ret (.var "result")))))))))) (.seq (.callAssign "fut_result" "PyObject_CallMethod" [(.var "o"), (.str "result"), (.int 0)]) (.ifElse (.binop .ne (.var "fut_result") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fut_result")])) (.ret (.call "task_step" [(.var "state"), (.var "task"), (.int 0)]))) .nop))) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "__cwp_assert" [(.var "exc")])) (.seq (.callAssign "result" "task_step" [(.var "state"), (.var "task"), (.var "exc")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])) (.ret (.var "result")))))))))) }

def c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_spec : Prop :=
  ∀ (h : CHeap) (a_task : CVal) (o_o : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [a_task] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_o), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_o), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_awaited_by_discard" [s_1.1, (CVal.ptr o_o), a_task] s_5.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1)).truthy = true → (s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_fn [a_task, (CVal.ptr o_o)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_thm : c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_spec := by unfold c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_spec c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3906-3949` (`_asyncio_current_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_fn (fuel : Nat) : CFunc :=
  { name := "_asyncio_current_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3906
    lineEnd := 3949
    params := ["module", "loop"]
    body := (.seq (.ifElse (.binop .eq (.var "loop") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "loop" "_asyncio_get_running_loop_impl" [(.var "module")]) (.ifElse (.binop .eq (.var "loop") (.int 0)) (.ret (.int 0)) .nop)) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "loop")]))) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "ts") "asyncio_running_loop") (.var "loop")) (.seq (.ifElse (.binop .ne (.field (.var "ts") "asyncio_running_task") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "ts") "asyncio_running_task")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.assignLocal "ret" (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "interp" (.field (.field (.var "ts") "base") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "p" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "p") (.seq (.seq (.assignLocal "ts" (.var "p")) (.ifElse (.binop .eq (.field (.var "ts") "asyncio_running_loop") (.var "loop")) (.ifElse (.binop .ne (.field (.var "ts") "asyncio_running_task") (.int 0)) (.callAssign "ret" "__cwp_Py_NewRef" [(.field (.var "ts") "asyncio_running_task")]) .nop) .nop)) (.assignLocal "p" (.field (.var "p") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.var "ret"))))))))))))) }

def c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_loop : Nat),
    (let s_1 := defaultCEnv "_asyncio_get_running_loop_impl" [a_module] h; (((evalBinOp .eq (CVal.ptr o_loop) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_fn (fuel + 2)) [a_module, (CVal.ptr o_loop)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] (h.incRef o_loop); (((evalBinOp .eq (CVal.ptr o_loop) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "asyncio_running_loop") (CVal.ptr o_loop))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 s_1.1 "asyncio_running_task") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_fn (fuel + 2)) [a_module, (CVal.ptr o_loop)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_thm : c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_spec := by unfold c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_spec c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3953-3989` (`add_one_task`). -/
def c_Modules__asynciomodule_c_add_one_task_L3953_fn : CFunc :=
  { name := "add_one_task"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3953
    lineEnd := 3989
    params := ["state", "tasks", "task", "loop"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "tasks"), (.unop .addr (.var "PySet_Type"))])])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "task"), (.field (.var "state") "TaskType")]) (.seq (.assignLocal "pending" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "task")])) (.seq (.assignLocal "pending" (.binop .and (.binop .eq (.field (.var "task") "task_state") (.int 0)) (.binop .eq (.field (.var "task") "task_loop") (.var "loop")))) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.var "pending") (.ifElse (.binop .lt (.call "PySet_Add" [(.var "tasks"), (.var "task")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0))))))) .nop) (.seq (.callAssign "done" "PyObject_CallMethodNoArgs" [(.var "task"), (.unop .addr (.opaque "_Py_ID:done" []))]) (.seq (.ifElse (.binop .eq (.var "done") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "__cwp_Py_IsTrue" [(.var "done")]) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "done")])) (.seq (.callAssign "task_loop" "get_future_loop" [(.var "state"), (.var "task")]) (.seq (.ifElse (.binop .eq (.var "task_loop") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "task_loop") (.var "loop")) (.ifElse (.binop .lt (.call "PySet_Add" [(.var "tasks"), (.var "task")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "task_loop")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "task_loop")])) (.ret (.int 0)))))))))))) }

def c_Modules__asynciomodule_c_add_one_task_L3953_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_tasks : Nat) (o_task : Nat) (a_loop : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tasks), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (s_1.2.fields o_state "TaskType")] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq (s_2.2.fields o_task "task_state") (CVal.int 0)) (evalBinOp .eq (s_2.2.fields o_task "task_loop") a_loop))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_add_one_task_L3953_fn [(CVal.ptr o_state), (CVal.ptr o_tasks), (CVal.ptr o_task), a_loop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tasks), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (s_1.2.fields o_state "TaskType")] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodNoArgs" [(CVal.ptr o_task), (evalUnOp .addr (CVal.opaque "_Py_ID:done" []))] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_add_one_task_L3953_fn [(CVal.ptr o_state), (CVal.ptr o_tasks), (CVal.ptr o_task), a_loop] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__asynciomodule_c_add_one_task_L3953_thm : c_Modules__asynciomodule_c_add_one_task_L3953_spec := by unfold c_Modules__asynciomodule_c_add_one_task_L3953_spec c_Modules__asynciomodule_c_add_one_task_L3953_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:4055-4148` (`_asyncio_all_tasks_impl`). -/
def c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_fn (fuel : Nat) : CFunc :=
  { name := "_asyncio_all_tasks_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 4055
    lineEnd := 4148
    params := ["module", "loop"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.var "loop") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "loop" "_asyncio_get_running_loop_impl" [(.var "module")]) (.ifElse (.binop .eq (.var "loop") (.int 0)) (.ret (.int 0)) .nop)) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "loop")]))) (.seq (.callAssign "tasks" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "tasks") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Extend" [(.var "tasks"), (.field (.var "state") "non_asyncio_eager_tasks")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Extend" [(.var "tasks"), (.field (.var "state") "non_asyncio_tasks")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "ts") "asyncio_running_loop") (.var "loop")) (.seq (.assignLocal "head" (.unop .addr (.field (.var "ts") "asyncio_tasks_head"))) (.ifElse (.binop .lt (.call "add_tasks_llist" [(.var "head"), (.var "tasks")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0)))) .nop)) (.seq (.assignLocal "interp" (.field (.field (.var "ts") "base") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "ret" "add_tasks_interp" [(.var "interp"), (.var "tasks")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ifElse (.binop .lt (.var "ret") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0)))) .nop)))))) (.seq (.callAssign "res" "PySet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0)))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.var "tasks")])) (.seq (.seq (.callAssign "task" "__cwp_PyList_GET_ITEM" [(.var "tasks"), (.var "i")]) (.ifElse (.binop .lt (.call "add_one_task" [(.var "state"), (.var "res"), (.var "task"), (.var "loop")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.int 0))))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tasks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loop")])) (.ret (.var "res"))))))))))))))) }

def c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_loop : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "_asyncio_get_running_loop_impl" [a_module] s_1.2; (((evalBinOp .eq (CVal.ptr o_loop) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_fn (fuel + 2)) [a_module, (CVal.ptr o_loop)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "_asyncio_get_running_loop_impl" [a_module] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; (((evalBinOp .eq (CVal.ptr o_loop) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_fn (fuel + 2)) [a_module, (CVal.ptr o_loop)] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_thm : c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_spec := by unfold c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_spec c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_fn; c_wp_loop

/-- Mirror of `Modules/_bisectmodule.c:53-145` (`internal_bisect_right`). -/
def c_Modules__bisectmodule_c_internal_bisect_right_L53_fn (fuel : Nat) : CFunc :=
  { name := "internal_bisect_right"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 53
    lineEnd := 145
    params := ["list", "item", "lo", "hi", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "hi") (.unop .neg (.int 1))) (.seq (.callAssign "hi" "PySequence_Size" [(.var "list")]) (.ifElse (.binop .lt (.var "hi") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.callAssign "sq_item" "get_sq_item" [(.var "list")]) (.seq (.ifElse (.binop .eq (.var "sq_item") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "Py_EnterRecursiveCall" [(.str " in _bisect.bisect_right")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "item")]) (.seq (.assignLocal "compare" (.field (.var "tp") "tp_richcompare")) (.seq (.whileLoop fuel (.binop .lt (.var "lo") (.var "hi")) (.seq (.assignLocal "mid" (.binop .div (.binop .add (.var "lo") (.var "hi")) (.int 2))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "mid") (.int 0))])) (.seq (.callAssign "litem" "sq_item" [(.var "list"), (.var "mid")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .bxor (.binop .eq (.call "PyErr_Occurred" []) (.int 0)) (.binop .eq (.var "litem") (.int 0)))])) (.seq (.ifElse (.binop .eq (.var "litem") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "key") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "newitem" "PyObject_CallOneArg" [(.var "key"), (.var "litem")]) (.seq (.ifElse (.binop .eq (.var "newitem") (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "litem")), (.var "newitem")])))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "compare") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "litem"), (.var "tp")])) (.seq (.callAssign "res_obj" "compare" [(.var "item"), (.var "litem"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.bool true))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.assignLocal "hi" (.var "mid")))) .nop) (.seq (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.bool false))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.assignLocal "lo" (.binop .add (.var "mid") (.int 1))))) .nop) (.seq (.ifElse (.binop .eq (.var "res_obj") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.assignLocal "compare" (.int 0)) (.callAssign "res" "PyObject_RichCompareBool" [(.var "item"), (.var "litem"), (.int 0)]))) (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "res_obj")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])))))))) (.callAssign "res" "PyObject_RichCompareBool" [(.var "item"), (.var "litem"), (.int 0)])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.ifElse (.var "res") (.assignLocal "hi" (.var "mid")) (.assignLocal "lo" (.binop .add (.var "mid") (.int 1)))))))))))))) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.seq (.ret (.var "lo")) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "litem")])) (.ret (.unop .neg (.int 1)))))))))))))) }

def c_Modules__bisectmodule_c_internal_bisect_right_L53_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_list : CVal) (a_item : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "PySequence_Size" [a_list] h; (((evalBinOp .eq a_hi (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__bisectmodule_c_internal_bisect_right_L53_fn (fuel + 2)) [a_list, a_item, a_lo, a_hi, a_key] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_list] h; let s_2 := defaultCEnv "get_sq_item" [a_list] s_1.2; (((evalBinOp .eq a_hi (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__bisectmodule_c_internal_bisect_right_L53_fn (fuel + 2)) [a_list, a_item, a_lo, a_hi, a_key] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__bisectmodule_c_internal_bisect_right_L53_thm : c_Modules__bisectmodule_c_internal_bisect_right_L53_spec := by unfold c_Modules__bisectmodule_c_internal_bisect_right_L53_spec c_Modules__bisectmodule_c_internal_bisect_right_L53_fn; c_wp_loop

/-- Mirror of `Modules/_bisectmodule.c:198-230` (`_bisect_insort_right_impl`). -/
def c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_fn : CFunc :=
  { name := "_bisect_insort_right_impl"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 198
    lineEnd := 230
    params := ["module", "a", "x", "lo", "hi", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.unop .addr (.opaque "Py_None" []))) (.callAssign "index" "internal_bisect_right" [(.var "a"), (.var "x"), (.var "lo"), (.var "hi"), (.var "key")]) (.seq (.callAssign "key_x" "PyObject_CallOneArg" [(.var "key"), (.var "x")]) (.seq (.ifElse (.binop .eq (.var "key_x") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "index" "internal_bisect_right" [(.var "a"), (.var "key_x"), (.var "lo"), (.var "hi"), (.var "key")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key_x")])))))) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "a"), (.unop .addr (.var "PyList_Type"))]) (.ifElse (.binop .lt (.call "PyList_Insert" [(.var "a"), (.var "index"), (.var "x")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_bisect_state" [(.var "module")]) (.seq (.callAssign "result" "_PyObject_CallMethod" [(.var "a"), (.field (.var "state") "str_insert"), (.str "nO"), (.var "index"), (.var "x")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])))))) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_a : Nat) (a_x : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [a_key, a_x] h; (((evalBinOp .eq a_key (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_fn [a_module, (CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "internal_bisect_right" [(CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h; (((evalBinOp .eq a_key (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_fn [a_module, (CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h = (CVal.int 0))))

theorem c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_thm : c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_spec := by unfold c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_spec c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_fn; c_wp_loop

/-- Mirror of `Modules/_bisectmodule.c:233-325` (`internal_bisect_left`). -/
def c_Modules__bisectmodule_c_internal_bisect_left_L233_fn (fuel : Nat) : CFunc :=
  { name := "internal_bisect_left"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 233
    lineEnd := 325
    params := ["list", "item", "lo", "hi", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "hi") (.unop .neg (.int 1))) (.seq (.callAssign "hi" "PySequence_Size" [(.var "list")]) (.ifElse (.binop .lt (.var "hi") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.callAssign "sq_item" "get_sq_item" [(.var "list")]) (.seq (.ifElse (.binop .eq (.var "sq_item") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "Py_EnterRecursiveCall" [(.str " in _bisect.bisect_left")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "item")]) (.seq (.assignLocal "compare" (.field (.var "tp") "tp_richcompare")) (.seq (.whileLoop fuel (.binop .lt (.var "lo") (.var "hi")) (.seq (.assignLocal "mid" (.binop .div (.binop .add (.var "lo") (.var "hi")) (.int 2))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "mid") (.int 0))])) (.seq (.callAssign "litem" "sq_item" [(.var "list"), (.var "mid")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .bxor (.binop .eq (.call "PyErr_Occurred" []) (.int 0)) (.binop .eq (.var "litem") (.int 0)))])) (.seq (.ifElse (.binop .eq (.var "litem") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "key") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "newitem" "PyObject_CallOneArg" [(.var "key"), (.var "litem")]) (.seq (.ifElse (.binop .eq (.var "newitem") (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "litem")), (.var "newitem")])))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "compare") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "litem"), (.var "tp")])) (.seq (.callAssign "res_obj" "compare" [(.var "litem"), (.var "item"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.bool true))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.assignLocal "lo" (.binop .add (.var "mid") (.int 1))))) .nop) (.seq (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.bool false))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.assignLocal "hi" (.var "mid")))) .nop) (.seq (.ifElse (.binop .eq (.var "res_obj") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.var "res_obj") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])) (.seq (.assignLocal "compare" (.int 0)) (.callAssign "res" "PyObject_RichCompareBool" [(.var "litem"), (.var "item"), (.int 0)]))) (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "res_obj")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res_obj")])))))))) (.callAssign "res" "PyObject_RichCompareBool" [(.var "litem"), (.var "item"), (.int 0)])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "litem")])) (.ifElse (.var "res") (.assignLocal "lo" (.binop .add (.var "mid") (.int 1))) (.assignLocal "hi" (.var "mid"))))))))))))) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.seq (.ret (.var "lo")) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "litem")])) (.ret (.unop .neg (.int 1)))))))))))))) }

def c_Modules__bisectmodule_c_internal_bisect_left_L233_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_list : CVal) (a_item : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "PySequence_Size" [a_list] h; (((evalBinOp .eq a_hi (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__bisectmodule_c_internal_bisect_left_L233_fn (fuel + 2)) [a_list, a_item, a_lo, a_hi, a_key] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_list] h; let s_2 := defaultCEnv "get_sq_item" [a_list] s_1.2; (((evalBinOp .eq a_hi (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__bisectmodule_c_internal_bisect_left_L233_fn (fuel + 2)) [a_list, a_item, a_lo, a_hi, a_key] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__bisectmodule_c_internal_bisect_left_L233_thm : c_Modules__bisectmodule_c_internal_bisect_left_L233_spec := by unfold c_Modules__bisectmodule_c_internal_bisect_left_L233_spec c_Modules__bisectmodule_c_internal_bisect_left_L233_fn; c_wp_loop

/-- Mirror of `Modules/_bisectmodule.c:380-411` (`_bisect_insort_left_impl`). -/
def c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_fn : CFunc :=
  { name := "_bisect_insort_left_impl"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 380
    lineEnd := 411
    params := ["module", "a", "x", "lo", "hi", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.unop .addr (.opaque "Py_None" []))) (.callAssign "index" "internal_bisect_left" [(.var "a"), (.var "x"), (.var "lo"), (.var "hi"), (.var "key")]) (.seq (.callAssign "key_x" "PyObject_CallOneArg" [(.var "key"), (.var "x")]) (.seq (.ifElse (.binop .eq (.var "key_x") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "index" "internal_bisect_left" [(.var "a"), (.var "key_x"), (.var "lo"), (.var "hi"), (.var "key")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key_x")])))))) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "a"), (.unop .addr (.var "PyList_Type"))]) (.ifElse (.binop .lt (.call "PyList_Insert" [(.var "a"), (.var "index"), (.var "x")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_bisect_state" [(.var "module")]) (.seq (.callAssign "result" "_PyObject_CallMethod" [(.var "a"), (.field (.var "state") "str_insert"), (.str "nO"), (.var "index"), (.var "x")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])))))) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_a : Nat) (a_x : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "PyObject_CallOneArg" [a_key, a_x] h; (((evalBinOp .eq a_key (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_fn [a_module, (CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "internal_bisect_left" [(CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h; (((evalBinOp .eq a_key (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_fn [a_module, (CVal.ptr o_a), a_x, a_lo, a_hi, a_key] h = (CVal.int 0))))

theorem c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_thm : c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_spec := by unfold c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_spec c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_fn; c_wp_loop

/-- Mirror of `Modules/_bz2module.c:335-366` (`_bz2_BZ2Compressor_impl`). -/
def c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_fn : CFunc :=
  { name := "_bz2_BZ2Compressor_impl"
    pyFile := "Modules/_bz2module.c"
    lineStart := 335
    lineEnd := 366
    params := ["type", "compresslevel"]
    body := (.seq (.ifElse (.unop .not (.binop .and (.binop .le (.int 1) (.var "compresslevel")) (.binop .le (.var "compresslevel") (.int 9)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "compresslevel must be between 1 and 9")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.field (.var "self") "bzs") "opaque" (.int 0)) (.seq (.assignField (.field (.var "self") "bzs") "bzalloc" (.var "BZ2_Malloc")) (.seq (.assignField (.field (.var "self") "bzs") "bzfree" (.var "BZ2_Free")) (.seq (.callAssign "bzerror" "BZ2_bzCompressInit" [(.unop .addr (.field (.var "self") "bzs")), (.var "compresslevel"), (.int 0), (.int 0)]) (.seq (.ifElse (.call "catch_bz2_error" [(.var "bzerror")]) .nop .nop) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0)))))))))))))) }

def c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_compresslevel : CVal),
    (((evalUnOp .not (evalBinOp .and (evalBinOp .le (CVal.int 1) a_compresslevel) (evalBinOp .le a_compresslevel (CVal.int 9))))).truthy = true → ((callCFuncHeap c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_fn [a_type, a_compresslevel] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_fn [a_type, a_compresslevel] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalUnOp .not (evalBinOp .and (evalBinOp .le (CVal.int 1) a_compresslevel) (evalBinOp .le a_compresslevel (CVal.int 9))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_fn [a_type, a_compresslevel] h = (CVal.int 0))))

theorem c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_thm : c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_spec := by unfold c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_spec c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_fn; c_wp_loop

/-- Mirror of `Modules/_bz2module.c:471-581` (`decompress`). -/
def c_Modules__bz2module_c_decompress_L471_fn : CFunc :=
  { name := "decompress"
    pyFile := "Modules/_bz2module.c"
    lineStart := 471
    lineEnd := 581
    params := ["d", "data", "len", "max_length"]
    body := (.seq (.assignLocal "bzs" (.unop .addr (.field (.var "d") "bzs"))) (.seq (.ifElse (.binop .ne (.field (.var "bzs") "next_in") (.int 0)) (.seq (.assignLocal "avail_now" (.binop .sub (.binop .add (.field (.var "d") "input_buffer") (.field (.var "d") "input_buffer_size")) (.binop .add (.field (.var "bzs") "next_in") (.field (.var "d") "bzs_avail_in_real")))) (.seq (.assignLocal "avail_total" (.binop .sub (.field (.var "d") "input_buffer_size") (.field (.var "d") "bzs_avail_in_real"))) (.seq (.ifElse (.binop .lt (.var "avail_total") (.var "len")) (.seq (.assignLocal "offset" (.binop .sub (.field (.var "bzs") "next_in") (.field (.var "d") "input_buffer"))) (.seq (.assignLocal "new_size" (.binop .sub (.binop .add (.field (.var "d") "input_buffer_size") (.var "len")) (.var "avail_now"))) (.seq (.callAssign "tmp" "PyMem_Realloc" [(.field (.var "d") "input_buffer"), (.var "new_size")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_MemoryError")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "d") "input_buffer" (.var "tmp")) (.seq (.assignField (.var "d") "input_buffer_size" (.var "new_size")) (.assignField (.var "bzs") "next_in" (.binop .add (.field (.var "d") "input_buffer") (.var "offset"))))))))) (.ifElse (.binop .lt (.var "avail_now") (.var "len")) (.seq (.exprStmt (.call "memmove" [(.field (.var "d") "input_buffer"), (.field (.var "bzs") "next_in"), (.field (.var "d") "bzs_avail_in_real")])) (.assignField (.var "bzs") "next_in" (.field (.var "d") "input_buffer"))) .nop)) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.field (.var "bzs") "next_in") (.field (.var "d") "bzs_avail_in_real")), (.var "data"), (.var "len")])) (.seq (.assignField (.var "d") "bzs_avail_in_real" (.binop .add (.field (.var "d") "bzs_avail_in_real") (.var "len"))) (.assignLocal "input_buffer_in_use" (.int 1))))))) (.seq (.assignField (.var "bzs") "next_in" (.var "data")) (.seq (.assignField (.var "d") "bzs_avail_in_real" (.var "len")) (.assignLocal "input_buffer_in_use" (.int 0))))) (.seq (.callAssign "result" "decompress_buf" [(.var "d"), (.var "max_length")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.assignField (.var "bzs") "next_in" (.int 0)) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "d") "eof") (.seq (.assignField (.var "d") "needs_input" (.int 0)) (.ifElse (.binop .gt (.field (.var "d") "bzs_avail_in_real") (.int 0)) (.seq (.callAssign "unused_data" "PyBytes_FromStringAndSize" [(.field (.var "bzs") "next_in"), (.field (.var "d") "bzs_avail_in_real")]) (.seq (.ifElse (.binop .eq (.var "unused_data") (.int 0)) .nop .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "d") "unused_data"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "unused_data")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))))) .nop)) (.ifElse (.binop .eq (.field (.var "d") "bzs_avail_in_real") (.int 0)) (.seq (.assignField (.var "bzs") "next_in" (.int 0)) (.assignField (.var "d") "needs_input" (.int 1))) (.seq (.assignField (.var "d") "needs_input" (.int 0)) (.ifElse (.unop .not (.var "input_buffer_in_use")) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "d") "input_buffer") (.int 0)) (.binop .lt (.field (.var "d") "input_buffer_size") (.field (.var "d") "bzs_avail_in_real"))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "d") "input_buffer")])) (.assignField (.var "d") "input_buffer" (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "d") "input_buffer") (.int 0)) (.seq (.assignField (.var "d") "input_buffer" (.call "PyMem_Malloc" [(.field (.var "d") "bzs_avail_in_real")])) (.seq (.ifElse (.binop .eq (.field (.var "d") "input_buffer") (.int 0)) (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_MemoryError")])) .nop) (.assignField (.var "d") "input_buffer_size" (.field (.var "d") "bzs_avail_in_real")))) .nop) (.seq (.exprStmt (.call "memcpy" [(.field (.var "d") "input_buffer"), (.field (.var "bzs") "next_in"), (.field (.var "d") "bzs_avail_in_real")])) (.assignField (.var "bzs") "next_in" (.field (.var "d") "input_buffer"))))) .nop)))) (.seq (.ret (.var "result")) (.seq (.assignField (.var "bzs") "next_in" (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.int 0)))))))))) }

def c_Modules__bz2module_c_decompress_L471_spec : Prop :=
  ∀ (h : CHeap) (o_d : Nat) (a_data : CVal) (a_len : CVal) (a_max_length : CVal),
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_d "input_buffer"), (evalBinOp .sub (evalBinOp .add (h.fields o_d "input_buffer_size") a_len) (evalBinOp .sub (evalBinOp .add (h.fields o_d "input_buffer") (h.fields o_d "input_buffer_size")) (evalBinOp .add (fieldVal h (evalUnOp .addr (h.fields o_d "bzs")) "next_in") (h.fields o_d "bzs_avail_in_real"))))] h; (((evalBinOp .ne (fieldVal h (evalUnOp .addr (h.fields o_d "bzs")) "next_in") (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_d "input_buffer_size") (h.fields o_d "bzs_avail_in_real")) a_len)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__bz2module_c_decompress_L471_fn [(CVal.ptr o_d), a_data, a_len, a_max_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c_decompress_L471_fn [(CVal.ptr o_d), a_data, a_len, a_max_length] h = (CVal.int 0))))

theorem c_Modules__bz2module_c_decompress_L471_thm : c_Modules__bz2module_c_decompress_L471_spec := by unfold c_Modules__bz2module_c_decompress_L471_spec c_Modules__bz2module_c_decompress_L471_fn; c_wp_loop

/-- Mirror of `Modules/_collectionsmodule.c:1664-1740` (`deque_richcompare`). -/
def c_Modules__collectionsmodule_c_deque_richcompare_L1664_fn (fuel : Nat) : CFunc :=
  { name := "deque_richcompare"
    pyFile := "Modules/_collectionsmodule.c"
    lineStart := 1664
    lineEnd := 1740
    params := ["v", "w", "op"]
    body := (.seq (.seq (.assignLocal "it1" (.int 0)) (.assignLocal "it2" (.int 0))) (.seq (.assignLocal "cmp" (.unop .neg (.int 1))) (.seq (.callAssign "state" "find_module_state_by_def" [(.call "__cwp_Py_TYPE" [(.var "v")])]) (.seq (.ifElse (.binop .or (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "deque_type")])) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "w"), (.field (.var "state") "deque_type")]))) (.ret (.call "__cwp_Py_NotImplemented" [])) .nop) (.seq (.callAssign "vs" "__cwp_Py_SIZE" [(.var "v")]) (.seq (.callAssign "ws" "__cwp_Py_SIZE" [(.var "w")]) (.seq (.ifElse (.binop .eq (.var "op") (.int 2)) (.seq (.ifElse (.binop .eq (.var "v") (.var "w")) (.ret (.call "__cwp_Py_True" [])) .nop) (.ifElse (.binop .ne (.var "vs") (.var "ws")) (.ret (.call "__cwp_Py_False" [])) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.seq (.ifElse (.binop .eq (.var "v") (.var "w")) (.ret (.call "__cwp_Py_False" [])) .nop) (.ifElse (.binop .ne (.var "vs") (.var "ws")) (.ret (.call "__cwp_Py_True" [])) .nop)) .nop) (.seq (.callAssign "it1" "PyObject_GetIter" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "it1") (.int 0)) .nop .nop) (.seq (.callAssign "it2" "PyObject_GetIter" [(.var "w")]) (.seq (.ifElse (.binop .eq (.var "it2") (.int 0)) .nop .nop) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "x" "PyIter_Next" [(.var "it1")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.int 0)) (.call "PyErr_Occurred" [])) .nop .nop) (.seq (.callAssign "y" "PyIter_Next" [(.var "it2")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "x") (.int 0)) (.binop .eq (.var "y") (.int 0))) .nop .nop) (.seq (.callAssign "b" "PyObject_RichCompareBool" [(.var "x"), (.var "y"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "b") (.int 0)) (.seq (.callAssign "cmp" "PyObject_RichCompareBool" [(.var "x"), (.var "y"), (.var "op")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "x")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "y")])))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "x")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "y")])) (.ifElse (.binop .lt (.var "b") (.int 0)) .nop .nop))))))))))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "x")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "y")])) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.switch (.var "op") [(0, (.assignLocal "cmp" (.binop .ne (.var "y") (.int 0)))), (1, (.assignLocal "cmp" (.binop .eq (.var "x") (.int 0)))), (2, (.assignLocal "cmp" (.binop .eq (.var "x") (.var "y")))), (3, (.assignLocal "cmp" (.binop .ne (.var "x") (.var "y")))), (4, (.assignLocal "cmp" (.binop .ne (.var "x") (.int 0)))), (5, (.assignLocal "cmp" (.binop .eq (.var "y") (.int 0))))] .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "it1")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "it2")])) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 1)) (.ret (.call "__cwp_Py_True" [])) .nop) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 0)) (.ret (.call "__cwp_Py_False" [])) .nop) (.ret (.int 0))))))))))))))))))))))) }

def c_Modules__collectionsmodule_c_deque_richcompare_L1664_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_v : Nat) (o_w : Nat) (i_op : Int),
    (let s_1 := defaultCEnv "find_module_state_by_def" [(h.fields o_v "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "deque_type")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_w), (fieldVal s_2.2 s_1.1 "deque_type")] s_2.2; (((evalBinOp .or (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet (c_Modules__collectionsmodule_c_deque_richcompare_L1664_fn (fuel + 2)) [(CVal.ptr o_v), (CVal.ptr o_w), (CVal.int i_op)] h = (CVal.opaque "Py_NotImplemented" [])))) ∧
    (let s_1 := defaultCEnv "find_module_state_by_def" [(h.fields o_v "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "deque_type")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_w), (fieldVal s_2.2 s_1.1 "deque_type")] s_2.2; (((evalBinOp .or (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .eq (CVal.int i_op) (CVal.int 2))).truthy = true → ((evalBinOp .eq (CVal.ptr o_v) (CVal.ptr o_w))).truthy = true → (callCFuncRet (c_Modules__collectionsmodule_c_deque_richcompare_L1664_fn (fuel + 2)) [(CVal.ptr o_v), (CVal.ptr o_w), (CVal.int i_op)] h = (CVal.bool true))))

theorem c_Modules__collectionsmodule_c_deque_richcompare_L1664_thm : c_Modules__collectionsmodule_c_deque_richcompare_L1664_spec := by unfold c_Modules__collectionsmodule_c_deque_richcompare_L1664_spec c_Modules__collectionsmodule_c_deque_richcompare_L1664_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:185-197` (`_DictRemover_call`). -/
def c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn : CFunc :=
  { name := "_DictRemover_call"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 185
    lineEnd := 197
    params := ["myself", "args", "kw"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.ifElse (.binop .and (.field (.var "self") "key") (.field (.var "self") "dict")) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PyDict_DelItem" [(.field (.var "self") "dict"), (.field (.var "self") "key")])) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while calling _ctypes.DictRemover")])) .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "key"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "dict"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__ctypes__ctypes_c__DictRemover_call_L185_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_args : CVal) (a_kw : CVal),
    (let s_1 := defaultCEnv "PyDict_DelItem" [(h.fields o_myself "dict"), (h.fields o_myself "key")] h; let s_2 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while calling _ctypes.DictRemover")] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key")))] s_2.2; (((evalBinOp .and (h.fields o_myself "key") (h.fields o_myself "dict"))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_3.2.fields o_myself "dict"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn [(CVal.ptr o_myself), a_args, a_kw] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyDict_DelItem" [(h.fields o_myself "dict"), (h.fields o_myself "key")] h; let s_2 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while calling _ctypes.DictRemover")] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key")))] s_2.2; (((evalBinOp .and (h.fields o_myself "key") (h.fields o_myself "dict"))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_3.2.fields o_myself "dict"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn [(CVal.ptr o_myself), a_args, a_kw] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyDict_DelItem" [(h.fields o_myself "dict"), (h.fields o_myself "key")] h; let s_2 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while calling _ctypes.DictRemover")] s_1.2; (((evalBinOp .and (h.fields o_myself "key") (h.fields o_myself "dict"))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "dict"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn [(CVal.ptr o_myself), a_args, a_kw] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyDict_DelItem" [(h.fields o_myself "dict"), (h.fields o_myself "key")] h; let s_2 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while calling _ctypes.DictRemover")] s_1.2; (((evalBinOp .and (h.fields o_myself "key") (h.fields o_myself "dict"))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "key"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "dict"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn [(CVal.ptr o_myself), a_args, a_kw] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyDict_DelItem" [(h.fields o_myself "dict"), (h.fields o_myself "key")] h; let s_2 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_myself "key")))] s_1.2; (((evalBinOp .and (h.fields o_myself "key") (h.fields o_myself "dict"))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_myself "key"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_myself "dict"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn [(CVal.ptr o_myself), a_args, a_kw] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__ctypes__ctypes_c__DictRemover_call_L185_thm : c_Modules__ctypes__ctypes_c__DictRemover_call_L185_spec := by unfold c_Modules__ctypes__ctypes_c__DictRemover_call_L185_spec c_Modules__ctypes__ctypes_c__DictRemover_call_L185_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:270-322` (`_ctypes_alloc_format_string_for_type`). -/
def c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn : CFunc :=
  { name := "_ctypes_alloc_format_string_for_type"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 270
    lineEnd := 322
    params := ["code", "big_endian"]
    body := (.seq (.assignLocal "pep_code" (.int 0)) (.seq (.switch (.index (.var "code") (.int 0)) [(105, (.assignLocal "pep_code" (.str "i"))), (73, (.assignLocal "pep_code" (.str "I"))), (108, (.assignLocal "pep_code" (.str "q"))), (76, (.assignLocal "pep_code" (.str "Q"))), (63, (.assignLocal "pep_code" (.str "?")))] (.assignLocal "pep_code" (.var "code"))) (.seq (.callAssign "result" "PyMem_Malloc" [(.binop .add (.binop .add (.int 1) (.call "strlen" [(.var "pep_code")])) (.int 1))]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignIndex (.var "result") (.int 0) (.ite (.var "big_endian") (.int 62) (.int 60))) (.seq (.exprStmt (.call "strcpy" [(.binop .add (.var "result") (.int 1)), (.var "pep_code")])) (.ret (.var "result")))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_big_endian : CVal),
    (let s_1 := defaultCEnv "strlen" [(CVal.str "i")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 105 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "i")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 105 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "I")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 73 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "I")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 73 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "q")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 108 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "q")] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add (CVal.int 1) s_1.1) (CVal.int 1))] s_1.2; ((h.arr o_code 0) = CVal.int 108 → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn [(CVal.ptr o_code), a_big_endian] h = s_2.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_thm : c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_spec c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-abc-c-compute-abstract-methods-L362"
    pyFile := "Modules/_abc.c"
    pyFns := ["compute_abstract_methods"]
    statement := "compute_abstract_methods satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/_abc.c:362-482"
    status := .proven
    prop := ``c_Modules__abc_c_compute_abstract_methods_L362_spec
    thm := some ``c_Modules__abc_c_compute_abstract_methods_L362_thm },
  { id := "c-wp-Modules-abc-c-abc-abc-init-L497"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__abc_init"]
    statement := "_abc__abc_init satisfies exact postconditions on 5 concrete branch path(s)"
    source := "Modules/_abc.c:497-544"
    status := .proven
    prop := ``c_Modules__abc_c__abc__abc_init_L497_spec
    thm := some ``c_Modules__abc_c__abc__abc_init_L497_thm },
  { id := "c-wp-Modules-abc-c-abc-abc-register-impl-L558"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__abc_register_impl"]
    statement := "_abc__abc_register_impl satisfies exact postconditions on 6 concrete branch path(s)"
    source := "Modules/_abc.c:558-607"
    status := .proven
    prop := ``c_Modules__abc_c__abc__abc_register_impl_L558_spec
    thm := some ``c_Modules__abc_c__abc__abc_register_impl_L558_thm },
  { id := "c-wp-Modules-abc-c-abc-abc-subclasscheck-impl-L717"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__abc_subclasscheck_impl"]
    statement := "_abc__abc_subclasscheck_impl satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/_abc.c:717-853"
    status := .proven
    prop := ``c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_spec
    thm := some ``c_Modules__abc_c__abc__abc_subclasscheck_impl_L717_thm },
  { id := "c-wp-Modules-abc-c-subclasscheck-check-registry-L857"
    pyFile := "Modules/_abc.c"
    pyFns := ["subclasscheck_check_registry"]
    statement := "subclasscheck_check_registry satisfies universal fuel bounded-unroll postconditions on 5 bounded loop path(s)"
    source := "Modules/_abc.c:857-919"
    status := .proven
    prop := ``c_Modules__abc_c_subclasscheck_check_registry_L857_spec
    thm := some ``c_Modules__abc_c_subclasscheck_check_registry_L857_thm },
  { id := "c-wp-Modules-asynciomodule-c-call-soon-L367"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["call_soon"]
    statement := "call_soon satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_asynciomodule.c:367-398"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_call_soon_L367_spec
    thm := some ``c_Modules__asynciomodule_c_call_soon_L367_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-awaited-by-add-L554"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_awaited_by_add"]
    statement := "future_awaited_by_add satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_asynciomodule.c:554-593"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_awaited_by_add_L554_spec
    thm := some ``c_Modules__asynciomodule_c_future_awaited_by_add_L554_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-awaited-by-discard-L596"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_awaited_by_discard"]
    statement := "future_awaited_by_discard satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_asynciomodule.c:596-625"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_awaited_by_discard_L596_spec
    thm := some ``c_Modules__asynciomodule_c_future_awaited_by_discard_L596_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-set-exception-L653"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_set_exception"]
    statement := "future_set_exception satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:653-718"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_set_exception_L653_spec
    thm := some ``c_Modules__asynciomodule_c_future_set_exception_L653_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-cancel-L862"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_cancel"]
    statement := "future_cancel satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_asynciomodule.c:862-881"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_cancel_L862_spec
    thm := some ``c_Modules__asynciomodule_c_future_cancel_L862_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-exception-impl-L1008"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_exception_impl"]
    statement := "_asyncio_Future_exception_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_asynciomodule.c:1008-1037"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_exception_impl_L1008_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-callbacks-get-impl-L1470"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__callbacks_get_impl"]
    statement := "_asyncio_Future__callbacks_get_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_asynciomodule.c:1470-1515"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__callbacks_get_impl_L1470_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-state-get-impl-L1608"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__state_get_impl"]
    statement := "_asyncio_Future__state_get_impl satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_asynciomodule.c:1608-1631"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__state_get_impl_L1608_thm },
  { id := "c-wp-Modules-asynciomodule-c-FutureObj-finalize-L1661"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["FutureObj_finalize"]
    statement := "FutureObj_finalize satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:1661-1719"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_FutureObj_finalize_L1661_spec
    thm := some ``c_Modules__asynciomodule_c_FutureObj_finalize_L1661_thm },
  { id := "c-wp-Modules-asynciomodule-c-FutureIter-throw-L1908"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["FutureIter_throw"]
    statement := "FutureIter_throw satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:1908-1982"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_FutureIter_throw_L1908_spec
    thm := some ``c_Modules__asynciomodule_c_FutureIter_throw_L1908_thm },
  { id := "c-wp-Modules-asynciomodule-c-TaskObj-finalize-L2862"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["TaskObj_finalize"]
    statement := "TaskObj_finalize satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:2862-2922"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_TaskObj_finalize_L2862_spec
    thm := some ``c_Modules__asynciomodule_c_TaskObj_finalize_L2862_thm },
  { id := "c-wp-Modules-asynciomodule-c-task-eager-start-L3476"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["task_eager_start"]
    statement := "task_eager_start satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:3476-3533"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_task_eager_start_L3476_spec
    thm := some ``c_Modules__asynciomodule_c_task_eager_start_L3476_thm },
  { id := "c-wp-Modules-asynciomodule-c-task-wakeup-lock-held-L3536"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["task_wakeup_lock_held"]
    statement := "task_wakeup_lock_held satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_asynciomodule.c:3536-3592"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_spec
    thm := some ``c_Modules__asynciomodule_c_task_wakeup_lock_held_L3536_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-current-task-impl-L3906"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_current_task_impl"]
    statement := "_asyncio_current_task_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_asynciomodule.c:3906-3949"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_current_task_impl_L3906_thm },
  { id := "c-wp-Modules-asynciomodule-c-add-one-task-L3953"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["add_one_task"]
    statement := "add_one_task satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:3953-3989"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_add_one_task_L3953_spec
    thm := some ``c_Modules__asynciomodule_c_add_one_task_L3953_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-all-tasks-impl-L4055"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_all_tasks_impl"]
    statement := "_asyncio_all_tasks_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_asynciomodule.c:4055-4148"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_all_tasks_impl_L4055_thm },
  { id := "c-wp-Modules-bisectmodule-c-internal-bisect-right-L53"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["internal_bisect_right"]
    statement := "internal_bisect_right satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_bisectmodule.c:53-145"
    status := .proven
    prop := ``c_Modules__bisectmodule_c_internal_bisect_right_L53_spec
    thm := some ``c_Modules__bisectmodule_c_internal_bisect_right_L53_thm },
  { id := "c-wp-Modules-bisectmodule-c-bisect-insort-right-impl-L198"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["_bisect_insort_right_impl"]
    statement := "_bisect_insort_right_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_bisectmodule.c:198-230"
    status := .proven
    prop := ``c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_spec
    thm := some ``c_Modules__bisectmodule_c__bisect_insort_right_impl_L198_thm },
  { id := "c-wp-Modules-bisectmodule-c-internal-bisect-left-L233"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["internal_bisect_left"]
    statement := "internal_bisect_left satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_bisectmodule.c:233-325"
    status := .proven
    prop := ``c_Modules__bisectmodule_c_internal_bisect_left_L233_spec
    thm := some ``c_Modules__bisectmodule_c_internal_bisect_left_L233_thm },
  { id := "c-wp-Modules-bisectmodule-c-bisect-insort-left-impl-L380"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["_bisect_insort_left_impl"]
    statement := "_bisect_insort_left_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_bisectmodule.c:380-411"
    status := .proven
    prop := ``c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_spec
    thm := some ``c_Modules__bisectmodule_c__bisect_insort_left_impl_L380_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-BZ2Compressor-impl-L335"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_BZ2Compressor_impl"]
    statement := "_bz2_BZ2Compressor_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_bz2module.c:335-366"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_spec
    thm := some ``c_Modules__bz2module_c__bz2_BZ2Compressor_impl_L335_thm },
  { id := "c-wp-Modules-bz2module-c-decompress-L471"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["decompress"]
    statement := "decompress satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_bz2module.c:471-581"
    status := .proven
    prop := ``c_Modules__bz2module_c_decompress_L471_spec
    thm := some ``c_Modules__bz2module_c_decompress_L471_thm },
  { id := "c-wp-Modules-collectionsmodule-c-deque-richcompare-L1664"
    pyFile := "Modules/_collectionsmodule.c"
    pyFns := ["deque_richcompare"]
    statement := "deque_richcompare satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_collectionsmodule.c:1664-1740"
    status := .proven
    prop := ``c_Modules__collectionsmodule_c_deque_richcompare_L1664_spec
    thm := some ``c_Modules__collectionsmodule_c_deque_richcompare_L1664_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-DictRemover-call-L185"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_DictRemover_call"]
    statement := "_DictRemover_call satisfies exact postconditions on 5 concrete branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:185-197"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__DictRemover_call_L185_spec
    thm := some ``c_Modules__ctypes__ctypes_c__DictRemover_call_L185_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-alloc-format-string-for-type-L270"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_alloc_format_string_for_type"]
    statement := "_ctypes_alloc_format_string_for_type satisfies exact postconditions on 6 concrete branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:270-322"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_for_type_L270_thm }
]

end PyLean.CWP.CWave29a
