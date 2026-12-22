import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29w

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/object.c:2017-2116` (`_PyObject_GenericSetAttrWithDict`). -/
def c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_fn : CFunc :=
  { name := "_PyObject_GenericSetAttrWithDict"
    pyFile := "Objects/object.c"
    lineStart := 2017
    lineEnd := 2116
    params := ["obj", "name", "value", "dict"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attribute name must be string, not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "name")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.call "_PyType_IsReady" [(.var "tp")])) (.binop .lt (.call "PyType_Ready" [(.var "tp")]) (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "name")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "tp")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.exprStmt (.call "_PyType_LookupStackRefAndVersion" [(.var "tp"), (.var "name"), (.unop .addr (.field (.var "cref") "ref"))])) (.seq (.callAssign "descr" "PyStackRef_AsPyObjectBorrow" [(.field (.var "cref") "ref")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.assignLocal "f" (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_set")) (.ifElse (.binop .ne (.var "f") (.int 0)) (.callAssign "res" "f" [(.var "descr"), (.var "obj"), (.var "value")]) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.callAssign "res" "_PyObject_StoreInstanceAttribute" [(.var "obj"), (.var "name"), (.var "value")]) .nop) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 4))) (.seq (.callAssign "managed_dict" "_PyObject_ManagedDictPointer" [(.var "obj")]) (.assignLocal "dictptr" (.unop .addr (.field (.var "managed_dict") "dict")))) (.callAssign "dictptr" "_PyObject_ComputedDictPointer" [(.var "obj")])) (.ifElse (.binop .eq (.var "dictptr") (.int 0)) (.ifElse (.binop .eq (.var "descr") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_setattro") (.var "PyObject_GenericSetAttr")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object has no attribute '%U' and no __dict__ for setting new attributes"), (.field (.var "tp") "tp_name"), (.var "name")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object has no attribute '%U'"), (.field (.var "tp") "tp_name"), (.var "name")]))) (.exprStmt (.call "_PyObject_SetAttributeErrorContext" [(.var "obj"), (.var "name")]))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object attribute '%U' is read-only"), (.field (.var "tp") "tp_name"), (.var "name")]))) (.callAssign "res" "_PyObjectDict_SetItem" [(.var "tp"), (.var "obj"), (.var "dictptr"), (.var "name"), (.var "value")])))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "dict")])) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "PyDict_DelItem" [(.var "dict"), (.var "name")]) (.callAssign "res" "PyDict_SetItem" [(.var "dict"), (.var "name"), (.var "value")])) (.exprStmt (.call "Py_DECREF" [(.var "dict")]))))) (.seq (.ifElse (.binop .and (.binop .lt (.var "res") (.int 0)) (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyError")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object has no attribute '%U'"), (.field (.var "tp") "tp_name"), (.var "name")])) (.exprStmt (.call "_PyObject_SetAttributeErrorContext" [(.var "obj"), (.var "name")]))) .nop) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tp")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.var "res"))))))))))))))))))) }

def c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_value : CVal) (a_dict : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_name] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_fn [a_obj, a_name, a_value, a_dict] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_fn [a_obj, a_name, a_value, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_name] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "_PyType_IsReady" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyType_Ready" [s_1.1] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .and (evalUnOp .not s_4.1) (evalBinOp .lt s_5.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_fn [a_obj, a_name, a_value, a_dict] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_thm : c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_spec := by unfold c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_spec c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_fn; c_wp_loop

/-- Mirror of `Objects/object.c:2189-2231` (`_dir_locals`). -/
def c_Objects_object_c__dir_locals_L2189_fn : CFunc :=
  { name := "_dir_locals"
    pyFile := "Objects/object.c"
    lineStart := 2189
    lineEnd := 2231
    params := []
    body := (.seq (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.callAssign "locals" "_PyEval_GetFrameLocals" []) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "locals" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.ifElse (.binop .eq (.var "locals") (.int 0)) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.seq (.callAssign "locals" "_PyEval_GetFrameLocals" []) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.exprStmt (.call "Py_INCREF" [(.var "locals")])))))) (.seq (.ifElse (.binop .eq (.var "locals") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "names" "PyMapping_Keys" [(.var "locals")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "locals")])) (.seq (.ifElse (.unop .not (.var "names")) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "names")]), (.binop .shl (.int 1) (.int 25))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "dir(): expected keys() of locals to be a list, not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "names")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "PyList_Sort" [(.var "names")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names")])) (.ret (.int 0))) .nop) (.ret (.var "names"))))))))) }

def c_Objects_object_c__dir_locals_L2189_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "_PyEval_GetFrameLocals" [] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__dir_locals_L2189_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "_PyEval_GetFrameLocals" [] s_1.2; let s_3 := defaultCEnv "PyMapping_Keys" [s_2.1] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_object_c__dir_locals_L2189_fn [] h = (CVal.int 0))))

theorem c_Objects_object_c__dir_locals_L2189_thm : c_Objects_object_c__dir_locals_L2189_spec := by unfold c_Objects_object_c__dir_locals_L2189_spec c_Objects_object_c__dir_locals_L2189_fn; c_wp_loop

/-- Mirror of `Objects/object.c:3108-3139` (`Py_ReprEnter`). -/
def c_Objects_object_c_Py_ReprEnter_L3108_fn (fuel : Nat) : CFunc :=
  { name := "Py_ReprEnter"
    pyFile := "Objects/object.c"
    lineStart := 3108
    lineEnd := 3139
    params := ["obj"]
    body := (.seq (.callAssign "dict" "PyThreadState_GetDict" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "list" "PyDict_GetItemWithError" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:Py_Repr" []))]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "_PyDict_SetItem_Take2" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:Py_Repr" [])), (.var "list")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))) .nop) (.seq (.callAssign "i" "PyList_GET_SIZE" [(.var "list")]) (.seq (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.ifElse (.binop .eq (.index (.field (.var "list") "ob_item") (.var "i")) (.var "obj")) (.ret (.int 1)) .nop)) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.var "list"), (.var "obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Objects_object_c_Py_ReprEnter_L3108_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "PyThreadState_GetDict" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_object_c_Py_ReprEnter_L3108_fn (fuel + 2)) [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThreadState_GetDict" [] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:Py_Repr" []))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Objects_object_c_Py_ReprEnter_L3108_fn (fuel + 2)) [a_obj] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_object_c_Py_ReprEnter_L3108_thm : c_Objects_object_c_Py_ReprEnter_L3108_spec := by unfold c_Objects_object_c_Py_ReprEnter_L3108_spec c_Objects_object_c_Py_ReprEnter_L3108_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:682-716` (`_odict_add_new_node`). -/
def c_Objects_odictobject_c__odict_add_new_node_L682_fn : CFunc :=
  { name := "_odict_add_new_node"
    pyFile := "Objects/odictobject.c"
    lineStart := 682
    lineEnd := 716
    params := ["od", "key", "hash"]
    body := (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.callAssign "i" "_odict_get_index" [(.var "od"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.index (.field (.var "od") "od_fast_nodes") (.var "i")) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.callAssign "node" "PyMem_Malloc" [(.opaque "sizeof__ODictNode" [])]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.var "node") "key" (.var "key")) (.seq (.assignField (.var "node") "hash" (.var "hash")) (.seq (.exprStmt (.call "_odict_add_tail" [(.var "od"), (.var "node")])) (.seq (.assignIndex (.field (.var "od") "od_fast_nodes") (.var "i") (.var "node")) (.ret (.int 0))))))))))))) }

def c_Objects_odictobject_c__odict_add_new_node_L682_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (a_key : CVal) (a_hash : CVal),
    (let s_1 := defaultCEnv "Py_INCREF" [a_key] h; let s_2 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (indexVal s_2.2 (s_2.2.fields o_od "od_fast_nodes") s_2.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__odict_add_new_node_L682_fn [(CVal.ptr o_od), a_key, a_hash] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_INCREF" [a_key] h; let s_2 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_odictobject_c__odict_add_new_node_L682_fn [(CVal.ptr o_od), a_key, a_hash] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_odictobject_c__odict_add_new_node_L682_thm : c_Objects_odictobject_c__odict_add_new_node_L682_spec := by unfold c_Objects_odictobject_c__odict_add_new_node_L682_spec c_Objects_odictobject_c__odict_add_new_node_L682_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:795-813` (`_odict_clear_nodes`). -/
def c_Objects_odictobject_c__odict_clear_nodes_L795_fn (fuel : Nat) : CFunc :=
  { name := "_odict_clear_nodes"
    pyFile := "Objects/odictobject.c"
    lineStart := 795
    lineEnd := 813
    params := ["od"]
    body := (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "od") "od_fast_nodes")])) (.seq (.assignField (.var "od") "od_fast_nodes" (.int 0)) (.seq (.assignField (.var "od") "od_fast_nodes_size" (.int 0)) (.seq (.assignField (.var "od") "od_resize_sentinel" (.int 0)) (.seq (.assignLocal "node" (.field (.var "od") "od_first")) (.seq (.assignField (.var "od") "od_first" (.int 0)) (.seq (.assignField (.var "od") "od_last" (.int 0)) (.seq (.whileLoop fuel (.binop .ne (.var "node") (.int 0)) (.seq (.assignLocal "next" (.field (.var "node") "next")) (.seq (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "node") "key")])) (.exprStmt (.call "PyMem_Free" [(.var "node")]))) (.assignLocal "node" (.var "next"))))) (.assignField (.var "od") "od_state" (.binop .add (.field (.var "od") "od_state") (.int 1))))))))))) }

def c_Objects_odictobject_c__odict_clear_nodes_L795_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_od : Nat),
    (((evalBinOp .ne ((((h.setField o_od "od_fast_nodes" (CVal.int 0)).setField o_od "od_fast_nodes_size" (CVal.int 0)).setField o_od "od_resize_sentinel" (CVal.int 0)).fields o_od "od_first") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_odictobject_c__odict_clear_nodes_L795_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_fast_nodes" = (CVal.int 0) ∧ (callCFuncHeap (c_Objects_odictobject_c__odict_clear_nodes_L795_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_fast_nodes_size" = (CVal.int 0) ∧ (callCFuncHeap (c_Objects_odictobject_c__odict_clear_nodes_L795_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_resize_sentinel" = (CVal.int 0) ∧ (callCFuncHeap (c_Objects_odictobject_c__odict_clear_nodes_L795_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_first" = (CVal.int 0)))

theorem c_Objects_odictobject_c__odict_clear_nodes_L795_thm : c_Objects_odictobject_c__odict_clear_nodes_L795_spec := by unfold c_Objects_odictobject_c__odict_clear_nodes_L795_spec c_Objects_odictobject_c__odict_clear_nodes_L795_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:819-863` (`_odict_keys_equal`). -/
def c_Objects_odictobject_c__odict_keys_equal_L819_fn (fuel : Nat) : CFunc :=
  { name := "_odict_keys_equal"
    pyFile := "Objects/odictobject.c"
    lineStart := 819
    lineEnd := 863
    params := ["a", "b"]
    body := (.seq (.assignLocal "state_a" (.field (.var "a") "od_state")) (.seq (.assignLocal "state_b" (.field (.var "b") "od_state")) (.seq (.assignLocal "node_a" (.field (.var "a") "od_first")) (.seq (.assignLocal "node_b" (.field (.var "b") "od_first")) (.whileLoop fuel (.int 1) (.ifElse (.binop .and (.binop .eq (.var "node_a") (.int 0)) (.binop .eq (.var "node_b") (.int 0))) (.ret (.int 1)) (.ifElse (.binop .or (.binop .eq (.var "node_a") (.int 0)) (.binop .eq (.var "node_b") (.int 0))) (.ret (.int 0)) (.seq (.callAssign "key_a" "_Py_NewRef" [(.field (.var "node_a") "key")]) (.seq (.callAssign "key_b" "_Py_NewRef" [(.field (.var "node_b") "key")]) (.seq (.callAssign "res" "PyObject_RichCompareBool" [(.var "key_a"), (.var "key_b"), (.int 2)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key_a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key_b")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.var "res")) (.ifElse (.binop .or (.binop .ne (.field (.var "a") "od_state") (.var "state_a")) (.binop .ne (.field (.var "b") "od_state") (.var "state_b"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "OrderedDict mutated during iteration")])) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop))) (.seq (.assignLocal "node_a" (.field (.var "node_a") "next")) (.assignLocal "node_b" (.field (.var "node_b") "next")))))))))))))))) }

def c_Objects_odictobject_c__odict_keys_equal_L819_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (o_b : Nat),
    (((CVal.int 1)).truthy = true → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "od_first") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "od_first") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_odictobject_c__odict_keys_equal_L819_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (CVal.int 1))) ∧
    (((CVal.int 1)).truthy = true → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "od_first") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "od_first") (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_a "od_first") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "od_first") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_odictobject_c__odict_keys_equal_L819_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (CVal.int 0)))

theorem c_Objects_odictobject_c__odict_keys_equal_L819_thm : c_Objects_odictobject_c__odict_keys_equal_L819_spec := by unfold c_Objects_odictobject_c__odict_keys_equal_L819_spec c_Objects_odictobject_c__odict_keys_equal_L819_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:897-921` (`odict_or`). -/
def c_Objects_odictobject_c_odict_or_L897_fn : CFunc :=
  { name := "odict_or"
    pyFile := "Objects/odictobject.c"
    lineStart := 897
    lineEnd := 921
    params := ["left", "right"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "left"), (.unop .addr (.var "PyODict_Type"))]) (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "left")]) (.assignLocal "other" (.var "right"))) (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "right")]) (.assignLocal "other" (.var "left")))) (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "other")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "new" "PyObject_CallOneArg" [(.var "type"), (.var "left")]) (.seq (.ifElse (.unop .not (.var "new")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "mutablemapping_update_arg" [(.var "new"), (.var "right")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.ret (.int 0))) .nop) (.ret (.var "new"))))))) }

def c_Objects_odictobject_c_odict_or_L897_spec : Prop :=
  ∀ (h : CHeap) (a_left : CVal) (a_right : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_left, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_left] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_right] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_right, (evalUnOp .addr CVal.null)] s_4.2; ((s_1.1).truthy = true → ((evalUnOp .not (evalBinOp .or s_4.1 s_5.1))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_or_L897_fn [a_left, a_right] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_left, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_right] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_left] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_left, (evalUnOp .addr CVal.null)] s_4.2; ((s_1.1).truthy = false → ((evalUnOp .not (evalBinOp .or s_4.1 s_5.1))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_or_L897_fn [a_left, a_right] h = (evalUnOp .addr CVal.null))))

theorem c_Objects_odictobject_c_odict_or_L897_thm : c_Objects_odictobject_c_odict_or_L897_spec := by unfold c_Objects_odictobject_c_odict_or_L897_spec c_Objects_odictobject_c_odict_or_L897_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:989-1022` (`OrderedDict___reduce___impl`). -/
def c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_fn : CFunc :=
  { name := "OrderedDict___reduce___impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 989
    lineEnd := 1022
    params := ["od"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "args" (.int 0)) (.seq (.callAssign "state" "_PyObject_GetState" [(.var "od")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) .nop .nop) (.seq (.callAssign "args" "PyTuple_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) .nop .nop) (.seq (.callAssign "items" "PyObject_CallMethodNoArgs" [(.var "od"), (.unop .addr (.opaque "_Py_ID:items" []))]) (.seq (.ifElse (.binop .eq (.var "items") (.int 0)) .nop .nop) (.seq (.callAssign "items_iter" "PyObject_GetIter" [(.var "items")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.seq (.ifElse (.binop .eq (.var "items_iter") (.int 0)) .nop .nop) (.seq (.callAssign "result" "PyTuple_Pack" [(.int 5), (.call "_Py_TYPE_impl" [(.var "od")]), (.var "args"), (.var "state"), (.unop .addr (.opaque "Py_None" [])), (.var "items_iter")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items_iter")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "state")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "args")])) (.ret (.var "result"))))))))))))))))) }

def c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal),
    (let s_1 := defaultCEnv "_PyObject_GetState" [a_od] h; let s_2 := defaultCEnv "PyTuple_New" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodNoArgs" [a_od, (evalUnOp .addr (CVal.opaque "_Py_ID:items" []))] s_2.2; let s_4 := defaultCEnv "PyObject_GetIter" [s_3.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "_Py_TYPE_impl" [a_od] s_5.2; let s_7 := defaultCEnv "PyTuple_Pack" [(CVal.int 5), s_6.1, s_2.1, s_1.1, (evalUnOp .addr (CVal.opaque "Py_None" [])), s_4.1] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_fn [a_od] h = s_7.1)))

theorem c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_thm : c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_spec := by unfold c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_spec c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1041-1075` (`OrderedDict_setdefault_impl`). -/
def c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_fn : CFunc :=
  { name := "OrderedDict_setdefault_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 1041
    lineEnd := 1075
    params := ["self", "key", "default_value"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyODict_Type"))]) (.seq (.callAssign "result" "PyDict_GetItemWithError" [(.var "self"), (.var "key")]) (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .ge (.call "PyODict_SetItem_LockHeld" [(.var "self"), (.var "key"), (.var "default_value")]) (.int 0)) (.callAssign "result" "_Py_NewRef" [(.var "default_value")]) .nop))) (.exprStmt (.call "Py_INCREF" [(.var "result")])))) (.seq (.callAssign "exists" "PySequence_Contains" [(.var "self"), (.var "key")]) (.ifElse (.binop .lt (.var "exists") (.int 0)) (.ret (.int 0)) (.ifElse (.var "exists") (.callAssign "result" "PyObject_GetItem" [(.var "self"), (.var "key")]) (.ifElse (.binop .ge (.call "PyObject_SetItem" [(.var "self"), (.var "key"), (.var "default_value")]) (.int 0)) (.callAssign "result" "_Py_NewRef" [(.var "default_value")]) .nop))))) (.ret (.var "result")))) }

def c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_default_value : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_self, a_key] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_fn [a_self, a_key, a_default_value] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySequence_Contains" [a_self, a_key] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_fn [a_self, a_key, a_default_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_self, a_key] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_fn [a_self, a_key, a_default_value] h = (CVal.int 0))))

theorem c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_thm : c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_spec := by unfold c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_spec c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1241-1303` (`OrderedDict_copy_impl`). -/
def c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_fn (fuel : Nat) : CFunc :=
  { name := "OrderedDict_copy_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 1241
    lineEnd := 1303
    params := ["od"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "od"), (.unop .addr (.var "PyODict_Type"))]) (.callAssign "od_copy" "PyODict_New" []) (.callAssign "od_copy" "_PyObject_CallNoArgs" [(.call "_Py_TYPE_impl" [(.var "od")])])) (.seq (.ifElse (.binop .eq (.var "od_copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "state" (.field (.var "od") "od_state")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "od"), (.unop .addr (.var "PyODict_Type"))]) (.seq (.assignLocal "node" (.field (.var "od") "od_first")) (.whileLoop fuel (.binop .ne (.var "node") (.int 0)) (.seq (.seq (.callAssign "key" "_Py_NewRef" [(.field (.var "node") "key")]) (.seq (.assignLocal "hash" (.field (.var "node") "hash")) (.seq (.callAssign "value" "PyDict_GetItemWithError" [(.var "od"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")]))) .nop) (.seq (.callAssign "res" "_PyODict_SetItem_KnownHash_LockHeld" [(.var "od_copy"), (.var "key"), (.var "value"), (.var "hash")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop) (.ifElse (.binop .ne (.field (.var "od") "od_state") (.var "state")) .nop .nop)))))))) (.assignLocal "node" (.field (.var "node") "next"))))) (.seq (.assignLocal "node" (.field (.var "od") "od_first")) (.whileLoop fuel (.binop .ne (.var "node") (.int 0)) (.seq (.seq (.callAssign "key" "_Py_NewRef" [(.field (.var "node") "key")]) (.seq (.callAssign "value" "PyObject_GetItem" [(.var "od"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "key")])) .nop) (.seq (.callAssign "res" "PyObject_SetItem" [(.var "od_copy"), (.var "key"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop) (.ifElse (.binop .ne (.field (.var "od") "od_state") (.var "state")) .nop .nop)))))))) (.assignLocal "node" (.field (.var "node") "next")))))) (.seq (.ret (.var "od_copy")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "OrderedDict mutated during iteration")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "od_copy")])) (.ret (.int 0))))))))) }

def c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_od : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_od), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyODict_New" [] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_fn (fuel + 2)) [(CVal.ptr o_od)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_od), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyODict_New" [] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_od), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .ne (s_3.2.fields o_od "od_first") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_fn (fuel + 2)) [(CVal.ptr o_od)] h = s_2.1)))

theorem c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_thm : c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_spec := by unfold c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_spec c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1504-1535` (`odict_richcompare_lock_held`). -/
def c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_fn : CFunc :=
  { name := "odict_richcompare_lock_held"
    pyFile := "Objects/odictobject.c"
    lineStart := 1504
    lineEnd := 1535
    params := ["v", "w", "op"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyODict_Type"))])) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "w")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "w"), (.unop .addr (.var "PyFrozenDict_Type"))])))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.ifElse (.binop .or (.binop .eq (.var "op") (.int 2)) (.binop .eq (.var "op") (.int 3))) (.seq (.callAssign "cmp" "tp_richcompare" [(.var "v"), (.var "w"), (.var "op")]) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "w"), (.unop .addr (.var "PyODict_Type"))])) (.ret (.var "cmp")) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "op") (.int 2)) (.binop .eq (.var "cmp") (.unop .addr (.bool false)))) (.ret (.var "cmp")) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "op") (.int 3)) (.binop .eq (.var "cmp") (.unop .addr (.bool true)))) (.ret (.var "cmp")) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cmp")])) (.seq (.callAssign "eq" "_odict_keys_equal" [(.var "v"), (.var "w")]) (.seq (.ifElse (.binop .lt (.var "eq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.ite (.binop .eq (.var "eq") (.binop .eq (.var "op") (.int 2))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.ret (.call "_Py_NewRef" [(.var "res")]))))))))))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))))) }

def c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (a_op : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_w] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_w, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not (evalBinOp .or s_3.1 s_4.1)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_fn [a_v, a_w, a_op] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_w] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_w, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "tp_richcompare" [a_v, a_w, a_op] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not (evalBinOp .or s_3.1 s_4.1)))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_op (CVal.int 2)) (evalBinOp .eq a_op (CVal.int 3)))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_fn [a_v, a_w, a_op] h = (CVal.int 0))))

theorem c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_thm : c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_spec := by unfold c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_spec c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1939-1968` (`odictiter_new`). -/
def c_Objects_odictobject_c_odictiter_new_L1939_fn : CFunc :=
  { name := "odictiter_new"
    pyFile := "Objects/odictobject.c"
    lineStart := 1939
    lineEnd := 1968
    params := ["od", "kind"]
    body := (.seq (.assignLocal "reversed" (.binop .band (.var "kind") (.int 1))) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .eq (.binop .band (.var "kind") (.binop .bor (.int 2) (.int 4))) (.binop .bor (.int 2) (.int 4))) (.seq (.callAssign "result" "_PyTuple_FromPairSteal" [(.unop .addr (.opaque "Py_None" [])), (.unop .addr (.opaque "Py_None" []))]) (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "di" "_PyObject_GC_New" [(.unop .addr (.var "PyODictIter_Type"))]) (.seq (.ifElse (.binop .eq (.var "di") (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "di") "di_result" (.var "result")) (.seq (.assignField (.var "di") "kind" (.var "kind")) (.seq (.assignLocal "node" (.ite (.var "reversed") (.field (.var "od") "od_last") (.field (.var "od") "od_first"))) (.seq (.assignField (.var "di") "di_current" (.ite (.var "node") (.call "_Py_NewRef" [(.field (.var "node") "key")]) (.int 0))) (.seq (.assignField (.var "di") "di_size" (.call "PyDict_GET_SIZE" [(.var "od")])) (.seq (.assignField (.var "di") "di_state" (.field (.var "od") "od_state")) (.seq (.assignField (.var "di") "di_odict" (.call "_Py_NewRef" [(.var "od")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/odictobject.c"), (.int 1966), (.var "di")])) (.ret (.var "di"))))))))))))))) }

def c_Objects_odictobject_c_odictiter_new_L1939_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (a_kind : CVal),
    (let s_1 := defaultCEnv "_PyTuple_FromPairSteal" [(evalUnOp .addr (CVal.opaque "Py_None" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] h; (((evalBinOp .eq (evalBinOp .band a_kind (evalBinOp .bor (CVal.int 2) (CVal.int 4))) (evalBinOp .bor (CVal.int 2) (CVal.int 4)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictiter_new_L1939_fn [(CVal.ptr o_od), a_kind] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTuple_FromPairSteal" [(evalUnOp .addr (CVal.opaque "Py_None" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (evalBinOp .band a_kind (evalBinOp .bor (CVal.int 2) (CVal.int 4))) (evalBinOp .bor (CVal.int 2) (CVal.int 4)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictiter_new_L1939_fn [(CVal.ptr o_od), a_kind] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq (evalBinOp .band a_kind (evalBinOp .bor (CVal.int 2) (CVal.int 4))) (evalBinOp .bor (CVal.int 2) (CVal.int 4)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictiter_new_L1939_fn [(CVal.ptr o_od), a_kind] h = (CVal.int 0))))

theorem c_Objects_odictobject_c_odictiter_new_L1939_thm : c_Objects_odictobject_c_odictiter_new_L1939_spec := by unfold c_Objects_odictobject_c_odictiter_new_L1939_spec c_Objects_odictobject_c_odictiter_new_L1939_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:2284-2344` (`mutablemapping_update_arg`). -/
def c_Objects_odictobject_c_mutablemapping_update_arg_L2284_fn (fuel : Nat) : CFunc :=
  { name := "mutablemapping_update_arg"
    pyFile := "Objects/odictobject.c"
    lineStart := 2284
    lineEnd := 2344
    params := ["self", "arg"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "arg"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "arg"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.seq (.callAssign "items" "PyDict_Items" [(.var "arg")]) (.seq (.ifElse (.binop .eq (.var "items") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "mutablemapping_add_pairs" [(.var "self"), (.var "items")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ret (.var "res")))))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "arg"), (.unop .addr (.opaque "_Py_ID:keys" [])), (.unop .addr (.var "func"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.callAssign "keys" "_PyObject_CallNoArgs" [(.var "func")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "iterator" "PyObject_GetIter" [(.var "keys")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keys")])) (.seq (.ifElse (.binop .eq (.var "iterator") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.whileLoop fuel (.binop .and (.binop .eq (.var "res") (.int 0)) (.call "PyIter_Next" [(.var "iterator")])) (.seq (.callAssign "value" "PyObject_GetItem" [(.var "arg"), (.var "key")]) (.seq (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.callAssign "res" "PyObject_SetItem" [(.var "self"), (.var "key"), (.var "value")]) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) (.assignLocal "res" (.unop .neg (.int 1)))) (.exprStmt (.call "Py_DECREF" [(.var "key")]))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iterator")])) (.seq (.ifElse (.binop .or (.binop .ne (.var "res") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "arg"), (.unop .addr (.opaque "_Py_ID:items" [])), (.unop .addr (.var "func"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.callAssign "items" "_PyObject_CallNoArgs" [(.var "func")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.ifElse (.binop .eq (.var "items") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "mutablemapping_add_pairs" [(.var "self"), (.var "items")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ret (.var "res"))))))) .nop) (.seq (.callAssign "res" "mutablemapping_add_pairs" [(.var "self"), (.var "arg")]) (.ret (.var "res"))))))))) }

def c_Objects_odictobject_c_mutablemapping_update_arg_L2284_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_arg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_arg, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Items" [a_arg] s_2.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_odictobject_c_mutablemapping_update_arg_L2284_fn (fuel + 2)) [a_self, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_arg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_arg, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetOptionalAttr" [a_arg, (evalUnOp .addr (CVal.opaque "_Py_ID:keys" [])), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_odictobject_c_mutablemapping_update_arg_L2284_fn (fuel + 2)) [a_self, a_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_odictobject_c_mutablemapping_update_arg_L2284_thm : c_Objects_odictobject_c_mutablemapping_update_arg_L2284_spec := by unfold c_Objects_odictobject_c_mutablemapping_update_arg_L2284_spec c_Objects_odictobject_c_mutablemapping_update_arg_L2284_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:2347-2383` (`mutablemapping_update`). -/
def c_Objects_odictobject_c_mutablemapping_update_L2347_fn : CFunc :=
  { name := "mutablemapping_update"
    pyFile := "Objects/odictobject.c"
    lineStart := 2347
    lineEnd := 2383
    params := ["self", "args", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "len" (.ite (.binop .ne (.var "args") (.int 0)) (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 0))) (.seq (.ifElse (.binop .gt (.var "len") (.int 1)) (.seq (.assignLocal "msg" (.str "update() takes at most 1 positional argument (%zd given)")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "msg"), (.var "len")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.var "len") (.seq (.assignLocal "other" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "other")])) (.seq (.callAssign "res" "mutablemapping_update_arg" [(.var "self"), (.var "other")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "other")])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop)))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwargs") (.int 0)) (.call "PyDict_GET_SIZE" [(.var "kwargs")])) (.seq (.callAssign "items" "PyDict_Items" [(.var "kwargs")]) (.seq (.ifElse (.binop .eq (.var "items") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "mutablemapping_add_pairs" [(.var "self"), (.var "items")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.int 0)) .nop))))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Objects_odictobject_c_mutablemapping_update_L2347_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .gt (if ((evalBinOp .ne (CVal.ptr o_args) (CVal.int 0))).truthy then (s_1.1, s_1.2) else ((CVal.int 0), h)).1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_odictobject_c_mutablemapping_update_L2347_fn [a_self, (CVal.ptr o_args), a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_odictobject_c_mutablemapping_update_L2347_fn [a_self, (CVal.ptr o_args), a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (if ((evalBinOp .ne (CVal.ptr o_args) (CVal.int 0))).truthy then (s_1.1, s_1.2) else ((CVal.int 0), h)).2; (((evalBinOp .gt (if ((evalBinOp .ne (CVal.ptr o_args) (CVal.int 0))).truthy then (s_1.1, s_1.2) else ((CVal.int 0), h)).1 (CVal.int 1))).truthy = false → ((if ((evalBinOp .ne (CVal.ptr o_args) (CVal.int 0))).truthy then (s_1.1, s_1.2) else ((CVal.int 0), h)).1).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) s_2.1)).truthy = false → (callCFuncRet c_Objects_odictobject_c_mutablemapping_update_L2347_fn [a_self, (CVal.ptr o_args), a_kwargs] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_odictobject_c_mutablemapping_update_L2347_thm : c_Objects_odictobject_c_mutablemapping_update_L2347_spec := by unfold c_Objects_odictobject_c_mutablemapping_update_L2347_spec c_Objects_odictobject_c_mutablemapping_update_L2347_fn; c_wp_loop

/-- Mirror of `Objects/picklebufobject.c:152-184` (`picklebuf_raw`). -/
def c_Objects_picklebufobject_c_picklebuf_raw_L152_fn : CFunc :=
  { name := "picklebuf_raw"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 152
    lineEnd := 184
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "view") "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "operation forbidden on released PickleBuffer object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .ne (.field (.field (.var "self") "view") "suboffsets") (.int 0)) (.unop .not (.call "PyBuffer_IsContiguous" [(.unop .addr (.field (.var "self") "view")), (.int 65)]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_BufferError"), (.str "cannot extract raw buffer from non-contiguous buffer")])) (.ret (.int 0))) .nop) (.seq (.callAssign "m" "PyMemoryView_FromObject" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "mv" (.var "m")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.field (.var "mv") "view") "format" (.str "B")) (.seq (.assignField (.field (.var "mv") "view") "ndim" (.int 1)) (.seq (.assignField (.field (.var "mv") "view") "itemsize" (.int 1)) (.seq (.assignField (.field (.var "mv") "view") "shape" (.unop .addr (.field (.field (.var "mv") "view") "len"))) (.seq (.assignField (.field (.var "mv") "view") "strides" (.unop .addr (.field (.field (.var "mv") "view") "itemsize"))) (.seq (.assignField (.var "mv") "flags" (.binop .bor (.int 2) (.int 4))) (.ret (.var "m"))))))))))))))) }

def c_Objects_picklebufobject_c_picklebuf_raw_L152_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_op "view") "obj") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_picklebuf_raw_L152_fn [(CVal.ptr o_op), a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_picklebuf_raw_L152_fn [(CVal.ptr o_op), a__unused_ignored] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyBuffer_IsContiguous" [(evalUnOp .addr (h.fields o_op "view")), (CVal.int 65)] h; (((evalBinOp .eq (fieldVal h (h.fields o_op "view") "obj") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .ne (fieldVal h (h.fields o_op "view") "suboffsets") (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_picklebuf_raw_L152_fn [(CVal.ptr o_op), a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_picklebuf_raw_L152_fn [(CVal.ptr o_op), a__unused_ignored] h = (CVal.int 0))))

theorem c_Objects_picklebufobject_c_picklebuf_raw_L152_thm : c_Objects_picklebufobject_c_picklebuf_raw_L152_spec := by unfold c_Objects_picklebufobject_c_picklebuf_raw_L152_spec c_Objects_picklebufobject_c_picklebuf_raw_L152_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:757-808` (`set_repr_lock_held`). -/
def c_Objects_setobject_c_set_repr_lock_held_L757_fn (fuel : Nat) : CFunc :=
  { name := "set_repr_lock_held"
    pyFile := "Objects/setobject.c"
    lineStart := 757
    lineEnd := 808
    params := ["so"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "status" "Py_ReprEnter" [(.var "so")]) (.seq (.ifElse (.binop .ne (.var "status") (.int 0)) (.seq (.ifElse (.binop .lt (.var "status") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "%s(...)"), (.field (.call "_Py_TYPE_impl" [(.var "so")]) "tp_name")]))) .nop) (.seq (.ifElse (.unop .not (.field (.var "so") "used")) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "so")])) (.ret (.call "PyUnicode_FromFormat" [(.str "%s()"), (.field (.call "_Py_TYPE_impl" [(.var "so")]) "tp_name")]))) .nop) (.seq (.callAssign "keys" "PyList_New" [(.field (.var "so") "used")]) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "pos" (.int 0)) (.assignLocal "idx" (.int 0))) (.seq (.whileLoop fuel (.call "set_next" [(.var "so"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.exprStmt (.call "PyList_SET_ITEM" [(.var "keys"), (.binop .add (.var "idx") (.int 1)), (.call "_Py_NewRef" [(.field (.var "entry") "key")])]))) (.seq (.callAssign "listrepr" "PyObject_Repr" [(.var "keys")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keys")])) (.seq (.ifElse (.binop .eq (.var "listrepr") (.int 0)) .nop .nop) (.seq (.callAssign "tmp" "PyUnicode_Substring" [(.var "listrepr"), (.int 1), (.binop .sub (.call "PyUnicode_GET_LENGTH" [(.var "listrepr")]) (.int 1))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "listrepr")])) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) .nop .nop) (.seq (.assignLocal "listrepr" (.var "tmp")) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "so"), (.unop .addr (.var "PySet_Type"))])) (.callAssign "result" "PyUnicode_FromFormat" [(.str "%s({%U})"), (.field (.call "_Py_TYPE_impl" [(.var "so")]) "tp_name"), (.var "listrepr")]) (.callAssign "result" "PyUnicode_FromFormat" [(.str "{%U}"), (.var "listrepr")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "listrepr")])) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "so")])) (.ret (.var "result")))))))))))))))))))) }

def c_Objects_setobject_c_set_repr_lock_held_L757_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_so : Nat),
    (let s_1 := defaultCEnv "Py_ReprEnter" [(CVal.ptr o_so)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_repr_lock_held_L757_fn (fuel + 2)) [(CVal.ptr o_so)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_ReprEnter" [(CVal.ptr o_so)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_so)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(...)"), (fieldVal s_2.2 s_2.1 "tp_name")] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_repr_lock_held_L757_fn (fuel + 2)) [(CVal.ptr o_so)] h = s_3.1)))

theorem c_Objects_setobject_c_set_repr_lock_held_L757_thm : c_Objects_setobject_c_set_repr_lock_held_L757_spec := by unfold c_Objects_setobject_c_set_repr_lock_held_L757_spec c_Objects_setobject_c_set_repr_lock_held_L757_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1187-1219` (`set_update_dict_lock_held`). -/
def c_Objects_setobject_c_set_update_dict_lock_held_L1187_fn (fuel : Nat) : CFunc :=
  { name := "set_update_dict_lock_held"
    pyFile := "Objects/setobject.c"
    lineStart := 1187
    lineEnd := 1219
    params := ["so", "other"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "dictsize" "PyDict_GET_SIZE" [(.var "other")]) (.seq (.ifElse (.binop .ge (.binop .mul (.binop .add (.field (.var "so") "fill") (.var "dictsize")) (.int 5)) (.binop .mul (.field (.var "so") "mask") (.int 3))) (.ifElse (.binop .ne (.call "set_table_resize" [(.var "so"), (.binop .mul (.binop .add (.field (.var "so") "used") (.var "dictsize")) (.int 2))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PyDict_Next" [(.var "other"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value")), (.unop .addr (.var "hash"))]) (.ifElse (.call "set_add_entry" [(.var "so"), (.var "key"), (.var "hash")]) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.int 0))))))) }

def c_Objects_setobject_c_set_update_dict_lock_held_L1187_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_so : Nat) (a_other : CVal),
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_other] h; let s_2 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ge (evalBinOp .mul (evalBinOp .add (s_1.2.fields o_so "fill") s_1.1) (CVal.int 5)) (evalBinOp .mul (s_1.2.fields o_so "mask") (CVal.int 3)))).truthy = false → (s_2.1).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_update_dict_lock_held_L1187_fn (fuel + 2)) [(CVal.ptr o_so), a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_other] h; let s_2 := defaultCEnv "set_table_resize" [(CVal.ptr o_so), (evalBinOp .mul (evalBinOp .add (s_1.2.fields o_so "used") s_1.1) (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .mul (evalBinOp .add (s_1.2.fields o_so "fill") s_1.1) (CVal.int 5)) (evalBinOp .mul (s_1.2.fields o_so "mask") (CVal.int 3)))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_update_dict_lock_held_L1187_fn (fuel + 2)) [(CVal.ptr o_so), a_other] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_setobject_c_set_update_dict_lock_held_L1187_thm : c_Objects_setobject_c_set_update_dict_lock_held_L1187_spec := by unfold c_Objects_setobject_c_set_update_dict_lock_held_L1187_spec c_Objects_setobject_c_set_update_dict_lock_held_L1187_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1284-1317` (`set_update_internal`). -/
def c_Objects_setobject_c_set_update_internal_L1284_fn : CFunc :=
  { name := "set_update_internal"
    pyFile := "Objects/setobject.c"
    lineStart := 1284
    lineEnd := 1317
    params := ["so", "other"]
    body := (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.ifElse (.binop .eq (.var "so") (.var "other")) (.ret (.int 0)) .nop) (.seq (.callAssign "rv" "set_merge_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv")))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.seq (.callAssign "rv" "set_update_dict_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.seq (.callAssign "rv" "set_update_dict_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv"))) (.seq (.callAssign "rv" "set_update_iterable_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv")))))) }

def c_Objects_setobject_c_set_update_internal_L1284_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → ((evalBinOp .eq a_so a_other)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_internal_L1284_fn [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_merge_lock_held" [a_so, a_other] s_6.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → ((evalBinOp .eq a_so a_other)).truthy = false → (callCFuncRet c_Objects_setobject_c_set_update_internal_L1284_fn [a_so, a_other] h = s_7.1)))

theorem c_Objects_setobject_c_set_update_internal_L1284_thm : c_Objects_setobject_c_set_update_internal_L1284_spec := by unfold c_Objects_setobject_c_set_update_internal_L1284_spec c_Objects_setobject_c_set_update_internal_L1284_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1674-1693` (`set_or`). -/
def c_Objects_setobject_c_set_or_L1674_fn : CFunc :=
  { name := "set_or"
    pyFile := "Objects/setobject.c"
    lineStart := 1674
    lineEnd := 1693
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "result" "set_copy" [(.var "self"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "self") (.var "other")) (.ret (.var "result")) .nop) (.seq (.ifElse (.call "set_update_local" [(.var "result"), (.var "other")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))) }

def c_Objects_setobject_c_set_or_L1674_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_or_L1674_fn [a_self, a_other] h = (evalUnOp .addr CVal.null))))

theorem c_Objects_setobject_c_set_or_L1674_thm : c_Objects_setobject_c_set_or_L1674_spec := by unfold c_Objects_setobject_c_set_or_L1674_spec c_Objects_setobject_c_set_or_L1674_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1971-2029` (`set_difference_update_internal`). -/
def c_Objects_setobject_c_set_difference_update_internal_L1971_fn (fuel : Nat) : CFunc :=
  { name := "set_difference_update_internal"
    pyFile := "Objects/setobject.c"
    lineStart := 1971
    lineEnd := 2029
    params := ["so", "other"]
    body := (.seq (.ifElse (.binop .eq (.var "so") (.var "other")) (.ret (.call "set_clear_internal" [(.var "so")])) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.assignLocal "pos" (.int 0)) (.seq (.ifElse (.binop .gt (.binop .shr (.call "PySet_GET_SIZE" [(.var "other")]) (.int 3)) (.call "PySet_GET_SIZE" [(.var "so")])) (.seq (.callAssign "other" "set_intersection" [(.var "so"), (.var "other")]) (.ifElse (.binop .eq (.var "other") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.exprStmt (.call "Py_INCREF" [(.var "other")]))) (.seq (.whileLoop fuel (.call "set_next" [(.var "other"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.seq (.assignLocal "key" (.field (.var "entry") "key")) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.ifElse (.binop .lt (.call "set_discard_entry" [(.var "so"), (.var "key"), (.field (.var "entry") "hash")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "other")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1))))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")])))))) (.exprStmt (.call "Py_DECREF" [(.var "other")]))))) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "other")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "it")]) (.int 0)) (.seq (.ifElse (.binop .lt (.call "set_discard_key" [(.var "so"), (.var "key")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1))))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")])))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop)))))) (.seq (.ifElse (.binop .le (.binop .sub (.field (.var "so") "fill") (.field (.var "so") "used")) (.binop .div (.field (.var "so") "mask") (.int 4))) (.ret (.int 0)) .nop) (.ret (.call "set_table_resize" [(.var "so"), (.ite (.binop .gt (.field (.var "so") "used") (.int 50000)) (.binop .mul (.field (.var "so") "used") (.int 2)) (.binop .mul (.field (.var "so") "used") (.int 4)))]))))) }

def c_Objects_setobject_c_set_difference_update_internal_L1971_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_so : Nat) (a_other : CVal),
    (let s_1 := defaultCEnv "set_clear_internal" [(CVal.ptr o_so)] h; (((evalBinOp .eq (CVal.ptr o_so) a_other)).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_update_internal_L1971_fn (fuel + 2)) [(CVal.ptr o_so), a_other] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "PySet_GET_SIZE" [a_other] s_6.2; let s_8 := defaultCEnv "PySet_GET_SIZE" [(CVal.ptr o_so)] s_7.2; let s_9 := defaultCEnv "set_intersection" [(CVal.ptr o_so), a_other] s_8.2; (((evalBinOp .eq (CVal.ptr o_so) a_other)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → ((evalBinOp .gt (evalBinOp .shr s_7.1 (CVal.int 3)) s_8.1)).truthy = true → ((evalBinOp .eq s_9.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_update_internal_L1971_fn (fuel + 2)) [(CVal.ptr o_so), a_other] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_setobject_c_set_difference_update_internal_L1971_thm : c_Objects_setobject_c_set_difference_update_internal_L1971_spec := by unfold c_Objects_setobject_c_set_difference_update_internal_L1971_spec c_Objects_setobject_c_set_difference_update_internal_L1971_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2074-2147` (`set_difference_untracked`). -/
def c_Objects_setobject_c_set_difference_untracked_L2074_fn (fuel : Nat) : CFunc :=
  { name := "set_difference_untracked"
    pyFile := "Objects/setobject.c"
    lineStart := 2074
    lineEnd := 2147
    params := ["so", "other"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.callAssign "other_size" "PySet_GET_SIZE" [(.var "other")]) (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.callAssign "other_size" "PyDict_GET_SIZE" [(.var "other")]) (.ret (.call "set_copy_and_difference_untracked" [(.var "so"), (.var "other")])))) (.seq (.ifElse (.binop .gt (.binop .shr (.call "PySet_GET_SIZE" [(.var "so")]) (.int 2)) (.var "other_size")) (.ret (.call "set_copy_and_difference_untracked" [(.var "so"), (.var "other")])) .nop) (.seq (.callAssign "result" "make_new_set_basetype_untracked" [(.call "_Py_TYPE_impl" [(.var "so")]), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.seq (.whileLoop fuel (.call "set_next" [(.var "so"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.seq (.assignLocal "key" (.field (.var "entry") "key")) (.seq (.assignLocal "hash" (.field (.var "entry") "hash")) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.callAssign "rv" "_PyDict_Contains_KnownHash" [(.var "other"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.unop .not (.var "rv")) (.ifElse (.call "set_add_entry" [(.var "result"), (.var "key"), (.var "hash")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.int 0)))) .nop) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")]))))))))) (.ret (.var "result"))) .nop) (.seq (.whileLoop fuel (.call "set_next" [(.var "so"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.seq (.assignLocal "key" (.field (.var "entry") "key")) (.seq (.assignLocal "hash" (.field (.var "entry") "hash")) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.callAssign "rv" "set_contains_entry" [(.var "other"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.unop .not (.var "rv")) (.ifElse (.call "set_add_entry" [(.var "result"), (.var "key"), (.var "hash")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.int 0)))) .nop) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")]))))))))) (.ret (.var "result"))))))))) }

def c_Objects_setobject_c_set_difference_untracked_L2074_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "PySet_GET_SIZE" [a_other] s_6.2; let s_8 := defaultCEnv "PySet_GET_SIZE" [a_so] s_7.2; let s_9 := defaultCEnv "set_copy_and_difference_untracked" [a_so, a_other] s_8.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → ((evalBinOp .gt (evalBinOp .shr s_8.1 (CVal.int 2)) s_7.1)).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_untracked_L2074_fn (fuel + 2)) [a_so, a_other] h = s_9.1)))

theorem c_Objects_setobject_c_set_difference_untracked_L2074_thm : c_Objects_setobject_c_set_difference_untracked_L2074_spec := by unfold c_Objects_setobject_c_set_difference_untracked_L2074_spec c_Objects_setobject_c_set_difference_untracked_L2074_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2295-2334` (`set_symmetric_difference_update_impl`). -/
def c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_fn : CFunc :=
  { name := "set_symmetric_difference_update_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2295
    lineEnd := 2334
    params := ["so", "other"]
    body := (.seq (.ifElse (.binop .eq (.var "so") (.var "other")) (.ret (.call "set_clear" [(.var "so"), (.int 0)])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.callAssign "rv" "set_symmetric_difference_update_dict" [(.var "so"), (.var "other")]) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.callAssign "rv" "set_symmetric_difference_update_dict" [(.var "so"), (.var "other")]) (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.callAssign "rv" "set_symmetric_difference_update_set" [(.var "so"), (.var "other")]) (.seq (.callAssign "otherset" "make_new_set_basetype" [(.call "_Py_TYPE_impl" [(.var "so")]), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "otherset") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rv" "set_symmetric_difference_update_set" [(.var "so"), (.var "otherset")]) (.exprStmt (.call "Py_DECREF" [(.var "otherset")])))))))) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "set_clear" [a_so, (CVal.int 0)] h; (((evalBinOp .eq a_so a_other)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_fn [a_so, a_other] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "set_symmetric_difference_update_dict" [a_so, a_other] s_1.2; (((evalBinOp .eq a_so a_other)).truthy = false → (s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_fn [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "set_symmetric_difference_update_dict" [a_so, a_other] s_1.2; (((evalBinOp .eq a_so a_other)).truthy = false → (s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_fn [a_so, a_other] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_thm : c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_spec := by unfold c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_spec c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2404-2436` (`set_issubset_impl`). -/
def c_Objects_setobject_c_set_issubset_impl_L2404_fn (fuel : Nat) : CFunc :=
  { name := "set_issubset_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2404
    lineEnd := 2436
    params := ["so", "other"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.callAssign "tmp" "set_intersection" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "result" (.binop .eq (.call "PySet_GET_SIZE" [(.var "tmp")]) (.call "PySet_GET_SIZE" [(.var "so")]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.call "PyBool_FromLong" [(.var "result")])))))) .nop) (.seq (.ifElse (.binop .gt (.call "PySet_GET_SIZE" [(.var "so")]) (.call "PySet_GET_SIZE" [(.var "other")])) (.ret (.unop .addr (.bool false))) .nop) (.seq (.whileLoop fuel (.call "set_next" [(.var "so"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.seq (.assignLocal "key" (.field (.var "entry") "key")) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.callAssign "rv" "set_contains_entry" [(.var "other"), (.var "key"), (.field (.var "entry") "hash")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.unop .not (.var "rv")) (.ret (.unop .addr (.bool false))) .nop))))))) (.ret (.unop .addr (.bool true))))))) }

def c_Objects_setobject_c_set_issubset_impl_L2404_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_intersection" [a_so, a_other] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_issubset_impl_L2404_fn (fuel + 2)) [a_so, a_other] h = (CVal.int 0))))

theorem c_Objects_setobject_c_set_issubset_impl_L2404_thm : c_Objects_setobject_c_set_issubset_impl_L2404_spec := by unfold c_Objects_setobject_c_set_issubset_impl_L2404_spec c_Objects_setobject_c_set_issubset_impl_L2404_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2449-2477` (`set_issuperset_impl`). -/
def c_Objects_setobject_c_set_issuperset_impl_L2449_fn (fuel : Nat) : CFunc :=
  { name := "set_issuperset_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2449
    lineEnd := 2477
    params := ["so", "other"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.ret (.call "set_issubset" [(.var "other"), (.var "so")])) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "other")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "it")]) (.int 0)) (.seq (.callAssign "rv" "set_contains_key" [(.var "so"), (.var "key")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.ifElse (.unop .not (.var "rv")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.unop .addr (.bool false)))) .nop))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.unop .addr (.bool true))))))))) }

def c_Objects_setobject_c_set_issuperset_impl_L2449_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_issubset" [a_other, a_so] s_6.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_issuperset_impl_L2449_fn (fuel + 2)) [a_so, a_other] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "PyObject_GetIter" [a_other] s_6.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_issuperset_impl_L2449_fn (fuel + 2)) [a_so, a_other] h = (CVal.int 0))))

theorem c_Objects_setobject_c_set_issuperset_impl_L2449_thm : c_Objects_setobject_c_set_issuperset_impl_L2449_spec := by unfold c_Objects_setobject_c_set_issuperset_impl_L2449_spec c_Objects_setobject_c_set_issuperset_impl_L2449_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2480-2521` (`set_richcompare`). -/
def c_Objects_setobject_c_set_richcompare_L2480_fn : CFunc :=
  { name := "set_richcompare"
    pyFile := "Objects/setobject.c"
    lineStart := 2480
    lineEnd := 2521
    params := ["self", "w", "op"]
    body := (.seq (.assignLocal "v" (.var "self")) (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "w"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "w"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "w")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "w")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.switch (.var "op") [(2, (.seq (.ifElse (.binop .ne (.call "PySet_GET_SIZE" [(.var "v")]) (.call "PySet_GET_SIZE" [(.var "w")])) (.ret (.unop .addr (.bool false))) .nop) (.seq (.assignLocal "v_hash" (.field (.var "v") "hash")) (.seq (.assignLocal "w_hash" (.field (.var "w") "hash")) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "v_hash") (.unop .neg (.int 1))) (.binop .ne (.var "w_hash") (.unop .neg (.int 1)))) (.binop .ne (.var "v_hash") (.var "w_hash"))) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "set_issubset" [(.var "v"), (.var "w")]))))))), (3, (.seq (.callAssign "r1" "set_richcompare" [(.var "v"), (.var "w"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "r1") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "r2" "PyObject_IsTrue" [(.var "r1")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r1")])) (.seq (.ifElse (.binop .lt (.var "r2") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyBool_FromLong" [(.unop .not (.var "r2"))])))))))), (1, (.ret (.call "set_issubset" [(.var "v"), (.var "w")]))), (5, (.ret (.call "set_issuperset" [(.var "v"), (.var "w")]))), (0, (.seq (.ifElse (.binop .ge (.call "PySet_GET_SIZE" [(.var "v")]) (.call "PySet_GET_SIZE" [(.var "w")])) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "set_issubset" [(.var "v"), (.var "w")])))), (4, (.seq (.ifElse (.binop .le (.call "PySet_GET_SIZE" [(.var "v")]) (.call "PySet_GET_SIZE" [(.var "w")])) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "set_issuperset" [(.var "v"), (.var "w")]))))] .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))))) }

def c_Objects_setobject_c_set_richcompare_L2480_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_w : Nat) (i_op : Int),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_w)] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_w)] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_richcompare_L2480_fn [(CVal.ptr o_self), (CVal.ptr o_w), (CVal.int i_op)] h = (evalUnOp .addr CVal.null))))

theorem c_Objects_setobject_c_set_richcompare_L2480_thm : c_Objects_setobject_c_set_richcompare_L2480_spec := by unfold c_Objects_setobject_c_set_richcompare_L2480_spec c_Objects_setobject_c_set_richcompare_L2480_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2641-2665` (`set_remove_impl`). -/
def c_Objects_setobject_c_set_remove_impl_L2641_fn : CFunc :=
  { name := "set_remove_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2641
    lineEnd := 2665
    params := ["so", "key"]
    body := (.seq (.callAssign "rv" "set_discard_key" [(.var "so"), (.var "key")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "key"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "key")]), (.unop .addr (.var "PySet_Type"))]))) (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "hash" "frozenset_hash_impl" [(.var "key")]) (.seq (.callAssign "rv" "set_discard_entry" [(.var "so"), (.var "key"), (.var "hash")]) (.ifElse (.binop .lt (.var "rv") (.int 0)) (.ret (.int 0)) .nop))))) .nop) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetKeyError" [(.var "key")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_setobject_c_set_remove_impl_L2641_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_remove_impl_L2641_fn [a_so, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_remove_impl_L2641_fn [a_so, a_key] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_key] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalUnOp .not (evalBinOp .or s_2.1 s_4.1)) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_remove_impl_L2641_fn [a_so, a_key] h = (CVal.int 0))))

theorem c_Objects_setobject_c_set_remove_impl_L2641_thm : c_Objects_setobject_c_set_remove_impl_L2641_spec := by unfold c_Objects_setobject_c_set_remove_impl_L2641_spec c_Objects_setobject_c_set_remove_impl_L2641_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2711-2731` (`set___reduce___impl`). -/
def c_Objects_setobject_c_set___reduce___impl_L2711_fn : CFunc :=
  { name := "set___reduce___impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2711
    lineEnd := 2731
    params := ["so"]
    body := (.seq (.seq (.assignLocal "keys" (.int 0)) (.seq (.assignLocal "args" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.assignLocal "state" (.int 0))))) (.seq (.callAssign "keys" "PySequence_List" [(.var "so")]) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) .nop .nop) (.seq (.callAssign "args" "PyTuple_Pack" [(.int 1), (.var "keys")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) .nop .nop) (.seq (.callAssign "state" "_PyObject_GetState" [(.var "so")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) .nop .nop) (.seq (.callAssign "result" "PyTuple_Pack" [(.int 3), (.call "_Py_TYPE_impl" [(.var "so")]), (.var "args"), (.var "state")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "keys")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "state")])) (.ret (.var "result"))))))))))))) }

def c_Objects_setobject_c_set___reduce___impl_L2711_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal),
    (let s_1 := defaultCEnv "PySequence_List" [a_so] h; let s_2 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_GetState" [a_so] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_so] s_3.2; let s_5 := defaultCEnv "PyTuple_Pack" [(CVal.int 3), s_4.1, s_2.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set___reduce___impl_L2711_fn [a_so] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PySequence_List" [a_so] h; let s_2 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_GetState" [a_so] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_so] s_3.2; let s_5 := defaultCEnv "PyTuple_Pack" [(CVal.int 3), s_4.1, s_2.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set___reduce___impl_L2711_fn [a_so] h = s_5.1)))

theorem c_Objects_setobject_c_set___reduce___impl_L2711_thm : c_Objects_setobject_c_set___reduce___impl_L2711_spec := by unfold c_Objects_setobject_c_set___reduce___impl_L2711_spec c_Objects_setobject_c_set___reduce___impl_L2711_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2753-2779` (`set_init`). -/
def c_Objects_setobject_c_set_init_L2753_fn : CFunc :=
  { name := "set_init"
    pyFile := "Objects/setobject.c"
    lineStart := 2753
    lineEnd := 2779
    params := ["so", "args", "kwds"]
    body := (.seq (.assignLocal "self" (.var "so")) (.seq (.assignLocal "iterable" (.int 0)) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "set"), (.var "kwds")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.int 0), (.int 1), (.unop .addr (.var "iterable"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.call "_PyObject_IsUniquelyReferenced" [(.var "self")]) (.binop .eq (.field (.var "self") "fill") (.int 0))) (.seq (.assignField (.var "self") "hash" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "iterable") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "set_update_local" [(.var "self"), (.var "iterable")])))) .nop) (.seq (.seq (.ifElse (.field (.var "self") "fill") (.exprStmt (.call "set_clear_internal" [(.var "self")])) .nop) (.assignField (.var "self") "hash" (.unop .neg (.int 1)))) (.seq (.ifElse (.binop .eq (.var "iterable") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "set_update_internal" [(.var "self"), (.var "iterable")]))))))))) }

def c_Objects_setobject_c_set_init_L2753_spec : Prop :=
  ∀ (h : CHeap) (o_so : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "set"), a_kwds] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_init_L2753_fn [(CVal.ptr o_so), a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "set"), a_kwds] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_so)] s_1.2; let s_3 := defaultCEnv "PyArg_UnpackTuple" [a_args, (fieldVal s_2.2 s_2.1 "tp_name"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_init_L2753_fn [(CVal.ptr o_so), a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_setobject_c_set_init_L2753_thm : c_Objects_setobject_c_set_init_L2753_spec := by unfold c_Objects_setobject_c_set_init_L2753_spec c_Objects_setobject_c_set_init_L2753_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/codecs.h:22-252` (`stringlib_utf8_decode`). -/
def c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_utf8_decode"
    pyFile := "Objects/stringlib/codecs.h"
    lineStart := 22
    lineEnd := 252
    params := ["inptr", "end", "dest", "outpos"]
    body := (.seq (.assignLocal "s" (.unop .deref (.var "inptr"))) (.seq (.assignLocal "p" (.binop .add (.var "dest") (.unop .deref (.var "outpos")))) (.seq (.whileLoop fuel (.binop .lt (.var "s") (.var "end")) (.seq (.assignLocal "ch" (.unop .deref (.var "s"))) (.seq (.ifElse (.binop .lt (.var "ch") (.int 128)) (.seq (.ifElse (.unop .not (.binop .band (.var "s") (.binop .sub (.int 8) (.int 1)))) (.seq (.assignLocal "_s" (.var "s")) (.seq (.assignLocal "_p" (.var "p")) (.seq (.whileLoop fuel (.binop .le (.binop .add (.var "_s") (.int 8)) (.var "end")) (.seq (.assignLocal "value" (.unop .deref (.var "_s"))) (.seq (.ifElse (.binop .band (.var "value") (.int 9259542123273814144)) .nop .nop) (.seq (.assignIndex (.var "_p") (.int 0) (.binop .band (.var "value") (.int 255))) (.seq (.assignIndex (.var "_p") (.int 1) (.binop .band (.binop .shr (.var "value") (.int 8)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 2) (.binop .band (.binop .shr (.var "value") (.int 16)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 3) (.binop .band (.binop .shr (.var "value") (.int 24)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 4) (.binop .band (.binop .shr (.var "value") (.int 32)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 5) (.binop .band (.binop .shr (.var "value") (.int 40)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 6) (.binop .band (.binop .shr (.var "value") (.int 48)) (.int 255))) (.seq (.assignIndex (.var "_p") (.int 7) (.binop .band (.binop .shr (.var "value") (.int 56)) (.int 255))) (.seq (.assignLocal "_s" (.binop .add (.var "_s") (.int 8))) (.assignLocal "_p" (.binop .add (.var "_p") (.int 8))))))))))))))) (.seq (.assignLocal "s" (.var "_s")) (.seq (.assignLocal "p" (.var "_p")) (.seq (.ifElse (.binop .eq (.var "s") (.var "end")) .nop .nop) (.assignLocal "ch" (.unop .deref (.var "s"))))))))) .nop) (.ifElse (.binop .lt (.var "ch") (.int 128)) (.seq (.assignLocal "s" (.binop .add (.var "s") (.int 1))) (.exprStmt (.var "ch"))) .nop)) .nop) (.seq (.ifElse (.binop .lt (.var "ch") (.int 224)) (.seq (.ifElse (.binop .lt (.var "ch") (.int 194)) .nop .nop) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 2)) .nop .nop) (.seq (.assignLocal "ch2" (.index (.var "s") (.int 1))) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch2") (.int 128)) (.binop .lt (.var "ch2") (.int 192)))) .nop .nop) (.seq (.assignLocal "ch" (.binop .sub (.binop .add (.binop .shl (.var "ch") (.int 6)) (.var "ch2")) (.binop .add (.binop .shl (.int 192) (.int 6)) (.int 128)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "ch") (.int 127)) (.binop .le (.var "ch") (.int 2047)))])) (.seq (.assignLocal "s" (.binop .add (.var "s") (.int 2))) (.seq (.ifElse (.binop .or (.binop .le (.int 127) (.int 127)) (.binop .and (.binop .lt (.int 127) (.int 2047)) (.binop .gt (.var "ch") (.int 127)))) .nop .nop) (.exprStmt (.var "ch")))))))))) .nop) (.seq (.ifElse (.binop .lt (.var "ch") (.int 240)) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 3)) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 2)) .nop .nop) (.seq (.assignLocal "ch2" (.index (.var "s") (.int 1))) (.ifElse (.binop .or (.unop .not (.binop .and (.binop .ge (.var "ch2") (.int 128)) (.binop .lt (.var "ch2") (.int 192)))) (.ite (.binop .lt (.var "ch2") (.int 160)) (.binop .eq (.var "ch") (.int 224)) (.binop .eq (.var "ch") (.int 237)))) .nop .nop))) .nop) (.seq (.assignLocal "ch2" (.index (.var "s") (.int 1))) (.seq (.assignLocal "ch3" (.index (.var "s") (.int 2))) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch2") (.int 128)) (.binop .lt (.var "ch2") (.int 192)))) .nop .nop) (.seq (.ifElse (.binop .eq (.var "ch") (.int 224)) (.ifElse (.binop .lt (.var "ch2") (.int 160)) .nop .nop) (.ifElse (.binop .and (.binop .eq (.var "ch") (.int 237)) (.binop .ge (.var "ch2") (.int 160))) .nop .nop)) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch3") (.int 128)) (.binop .lt (.var "ch3") (.int 192)))) .nop .nop) (.seq (.assignLocal "ch" (.binop .sub (.binop .add (.binop .add (.binop .shl (.var "ch") (.int 12)) (.binop .shl (.var "ch2") (.int 6))) (.var "ch3")) (.binop .add (.binop .add (.binop .shl (.int 224) (.int 12)) (.binop .shl (.int 128) (.int 6))) (.int 128)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "ch") (.int 2047)) (.binop .le (.var "ch") (.int 65535)))])) (.seq (.assignLocal "s" (.binop .add (.var "s") (.int 3))) (.seq (.ifElse (.binop .or (.binop .le (.int 127) (.int 2047)) (.binop .and (.binop .lt (.int 127) (.int 65535)) (.binop .gt (.var "ch") (.int 127)))) .nop .nop) (.exprStmt (.var "ch")))))))))))) .nop) (.ifElse (.binop .lt (.var "ch") (.int 245)) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 4)) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 2)) .nop .nop) (.seq (.assignLocal "ch2" (.index (.var "s") (.int 1))) (.seq (.ifElse (.binop .or (.unop .not (.binop .and (.binop .ge (.var "ch2") (.int 128)) (.binop .lt (.var "ch2") (.int 192)))) (.ite (.binop .lt (.var "ch2") (.int 144)) (.binop .eq (.var "ch") (.int 240)) (.binop .eq (.var "ch") (.int 244)))) .nop .nop) (.seq (.ifElse (.binop .lt (.binop .sub (.var "end") (.var "s")) (.int 3)) .nop .nop) (.seq (.assignLocal "ch3" (.index (.var "s") (.int 2))) (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch3") (.int 128)) (.binop .lt (.var "ch3") (.int 192)))) .nop .nop)))))) .nop) (.seq (.assignLocal "ch2" (.index (.var "s") (.int 1))) (.seq (.assignLocal "ch3" (.index (.var "s") (.int 2))) (.seq (.assignLocal "ch4" (.index (.var "s") (.int 3))) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch2") (.int 128)) (.binop .lt (.var "ch2") (.int 192)))) .nop .nop) (.seq (.ifElse (.binop .eq (.var "ch") (.int 240)) (.ifElse (.binop .lt (.var "ch2") (.int 144)) .nop .nop) (.ifElse (.binop .and (.binop .eq (.var "ch") (.int 244)) (.binop .ge (.var "ch2") (.int 144))) .nop .nop)) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch3") (.int 128)) (.binop .lt (.var "ch3") (.int 192)))) .nop .nop) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "ch4") (.int 128)) (.binop .lt (.var "ch4") (.int 192)))) .nop .nop) (.seq (.assignLocal "ch" (.binop .sub (.binop .add (.binop .add (.binop .add (.binop .shl (.var "ch") (.int 18)) (.binop .shl (.var "ch2") (.int 12))) (.binop .shl (.var "ch3") (.int 6))) (.var "ch4")) (.binop .add (.binop .add (.binop .add (.binop .shl (.int 240) (.int 18)) (.binop .shl (.int 128) (.int 12))) (.binop .shl (.int 128) (.int 6))) (.int 128)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "ch") (.int 65535)) (.binop .le (.var "ch") (.int 1114111)))])) (.seq (.assignLocal "s" (.binop .add (.var "s") (.int 4))) (.seq (.ifElse (.binop .or (.binop .le (.int 127) (.int 65535)) (.binop .and (.binop .lt (.int 127) (.int 1114111)) (.binop .gt (.var "ch") (.int 127)))) .nop .nop) (.exprStmt (.var "ch")))))))))))))) .nop)))))) (.seq (.assignLocal "ch" (.int 0)) (.seq (.exprStmt (.var "s")) (.seq (.exprStmt (.binop .sub (.var "p") (.var "dest"))) (.seq (.ret (.var "ch")) (.seq (.assignLocal "ch" (.int 1)) (.seq (.assignLocal "ch" (.int 2)) (.seq (.assignLocal "ch" (.int 3)) (.assignLocal "ch" (.int 4)))))))))))) }

def c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_inptr : CVal) (a_end : CVal) (a_dest : CVal) (a_outpos : CVal),
    (((evalBinOp .lt (evalUnOp .deref a_inptr) a_end)).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_fn (fuel + 2)) [a_inptr, a_end, a_dest, a_outpos] h = (CVal.int 0)))

theorem c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_thm : c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_spec := by unfold c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_spec c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/codecs.h:512-624` (`stringlib_utf16_decode`). -/
def c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_utf16_decode"
    pyFile := "Objects/stringlib/codecs.h"
    lineStart := 512
    lineEnd := 624
    params := ["inptr", "e", "dest", "outpos", "native_ordering"]
    body := (.seq (.assignLocal "q" (.unop .deref (.var "inptr"))) (.seq (.assignLocal "p" (.binop .add (.var "dest") (.unop .deref (.var "outpos")))) (.seq (.seq (.assignLocal "ihi" (.unop .not (.unop .not (.var "native_ordering")))) (.assignLocal "ilo" (.unop .not (.var "native_ordering")))) (.seq (.assignLocal "e" (.binop .sub (.var "e") (.int 1))) (.seq (.whileLoop fuel (.binop .lt (.var "q") (.var "e")) (.seq (.ifElse (.unop .not (.binop .band (.var "q") (.binop .sub (.int 8) (.int 1)))) (.seq (.assignLocal "_q" (.var "q")) (.seq (.whileLoop fuel (.binop .le (.binop .add (.var "_q") (.int 8)) (.var "e")) (.seq (.assignLocal "block" (.unop .deref (.var "_q"))) (.seq (.ifElse (.var "native_ordering") (.ifElse (.binop .band (.var "block") (.binop .mul (.int 281479271743489) (.binop .band (.int 65535) (.unop .bnot (.int 127))))) .nop .nop) (.seq (.ifElse (.binop .band (.var "block") (.binop .bor (.binop .band (.binop .shr (.binop .mul (.int 281479271743489) (.binop .band (.int 65535) (.unop .bnot (.int 127)))) (.int 8)) (.binop .mul (.int 281479271743489) (.int 255))) (.binop .shl (.binop .band (.binop .mul (.int 281479271743489) (.binop .band (.int 65535) (.unop .bnot (.int 127)))) (.binop .mul (.int 281479271743489) (.int 255))) (.int 8)))) .nop .nop) (.assignLocal "block" (.binop .shr (.var "block") (.int 8))))) (.seq (.assignIndex (.var "p") (.int 0) (.binop .band (.var "block") (.int 65535))) (.seq (.assignIndex (.var "p") (.int 1) (.binop .band (.binop .shr (.var "block") (.int 16)) (.int 65535))) (.seq (.assignIndex (.var "p") (.int 2) (.binop .band (.binop .shr (.var "block") (.int 32)) (.int 65535))) (.seq (.assignIndex (.var "p") (.int 3) (.binop .shr (.var "block") (.int 48))) (.seq (.assignLocal "_q" (.binop .add (.var "_q") (.int 8))) (.assignLocal "p" (.binop .add (.var "p") (.binop .div (.int 8) (.int 2)))))))))))) (.seq (.assignLocal "q" (.var "_q")) (.ifElse (.binop .ge (.var "q") (.var "e")) .nop .nop)))) .nop) (.seq (.assignLocal "ch" (.binop .bor (.binop .shl (.index (.var "q") (.var "ihi")) (.int 8)) (.index (.var "q") (.var "ilo")))) (.seq (.assignLocal "q" (.binop .add (.var "q") (.int 2))) (.seq (.ifElse (.unop .not (.call "Py_UNICODE_IS_SURROGATE" [(.var "ch")])) (.seq (.ifElse (.binop .gt (.var "ch") (.int 127)) .nop .nop) (.exprStmt (.var "ch"))) .nop) (.seq (.ifElse (.unop .not (.call "Py_UNICODE_IS_HIGH_SURROGATE" [(.var "ch")])) .nop .nop) (.seq (.ifElse (.binop .ge (.var "q") (.var "e")) .nop .nop) (.seq (.assignLocal "ch2" (.binop .bor (.binop .shl (.index (.var "q") (.var "ihi")) (.int 8)) (.index (.var "q") (.var "ilo")))) (.seq (.assignLocal "q" (.binop .add (.var "q") (.int 2))) (.seq (.ifElse (.unop .not (.call "Py_UNICODE_IS_LOW_SURROGATE" [(.var "ch2")])) .nop .nop) (.callAssign "ch" "Py_UNICODE_JOIN_SURROGATES" [(.var "ch"), (.var "ch2")]))))))))))) (.seq (.assignLocal "ch" (.int 0)) (.seq (.exprStmt (.var "q")) (.seq (.exprStmt (.binop .sub (.var "p") (.var "dest"))) (.seq (.ret (.var "ch")) (.seq (.assignLocal "ch" (.int 1)) (.seq (.assignLocal "ch" (.int 2)) (.assignLocal "ch" (.int 3))))))))))))) }

def c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_inptr : CVal) (a_e : CVal) (a_dest : CVal) (a_outpos : CVal) (a_native_ordering : CVal),
    (((evalBinOp .lt (evalUnOp .deref a_inptr) (evalBinOp .sub a_e (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_fn (fuel + 2)) [a_inptr, a_e, a_dest, a_outpos, a_native_ordering] h = (CVal.int 0)))

theorem c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_thm : c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_spec := by unfold c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_spec c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-object-c-PyObject-GenericSetAttrWithDict-L2017"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_GenericSetAttrWithDict"]
    statement := "_PyObject_GenericSetAttrWithDict satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/object.c:2017-2116"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_spec
    thm := some ``c_Objects_object_c__PyObject_GenericSetAttrWithDict_L2017_thm },
  { id := "c-wp-Objects-object-c-dir-locals-L2189"
    pyFile := "Objects/object.c"
    pyFns := ["_dir_locals"]
    statement := "_dir_locals satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/object.c:2189-2231"
    status := .proven
    prop := ``c_Objects_object_c__dir_locals_L2189_spec
    thm := some ``c_Objects_object_c__dir_locals_L2189_thm },
  { id := "c-wp-Objects-object-c-Py-ReprEnter-L3108"
    pyFile := "Objects/object.c"
    pyFns := ["Py_ReprEnter"]
    statement := "Py_ReprEnter satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/object.c:3108-3139"
    status := .proven
    prop := ``c_Objects_object_c_Py_ReprEnter_L3108_spec
    thm := some ``c_Objects_object_c_Py_ReprEnter_L3108_thm },
  { id := "c-wp-Objects-odictobject-c-odict-add-new-node-L682"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_add_new_node"]
    statement := "_odict_add_new_node satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/odictobject.c:682-716"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_add_new_node_L682_spec
    thm := some ``c_Objects_odictobject_c__odict_add_new_node_L682_thm },
  { id := "c-wp-Objects-odictobject-c-odict-clear-nodes-L795"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_clear_nodes"]
    statement := "_odict_clear_nodes satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/odictobject.c:795-813"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_clear_nodes_L795_spec
    thm := some ``c_Objects_odictobject_c__odict_clear_nodes_L795_thm },
  { id := "c-wp-Objects-odictobject-c-odict-keys-equal-L819"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_keys_equal"]
    statement := "_odict_keys_equal satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/odictobject.c:819-863"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_keys_equal_L819_spec
    thm := some ``c_Objects_odictobject_c__odict_keys_equal_L819_thm },
  { id := "c-wp-Objects-odictobject-c-odict-or-L897"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_or"]
    statement := "odict_or satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/odictobject.c:897-921"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_or_L897_spec
    thm := some ``c_Objects_odictobject_c_odict_or_L897_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-reduce-impl-L989"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict___reduce___impl"]
    statement := "OrderedDict___reduce___impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/odictobject.c:989-1022"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict___reduce___impl_L989_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-setdefault-impl-L1041"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_setdefault_impl"]
    statement := "OrderedDict_setdefault_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/odictobject.c:1041-1075"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_setdefault_impl_L1041_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-copy-impl-L1241"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_copy_impl"]
    statement := "OrderedDict_copy_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/odictobject.c:1241-1303"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_copy_impl_L1241_thm },
  { id := "c-wp-Objects-odictobject-c-odict-richcompare-lock-held-L1504"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_richcompare_lock_held"]
    statement := "odict_richcompare_lock_held satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/odictobject.c:1504-1535"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_spec
    thm := some ``c_Objects_odictobject_c_odict_richcompare_lock_held_L1504_thm },
  { id := "c-wp-Objects-odictobject-c-odictiter-new-L1939"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictiter_new"]
    statement := "odictiter_new satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/odictobject.c:1939-1968"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictiter_new_L1939_spec
    thm := some ``c_Objects_odictobject_c_odictiter_new_L1939_thm },
  { id := "c-wp-Objects-odictobject-c-mutablemapping-update-arg-L2284"
    pyFile := "Objects/odictobject.c"
    pyFns := ["mutablemapping_update_arg"]
    statement := "mutablemapping_update_arg satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/odictobject.c:2284-2344"
    status := .proven
    prop := ``c_Objects_odictobject_c_mutablemapping_update_arg_L2284_spec
    thm := some ``c_Objects_odictobject_c_mutablemapping_update_arg_L2284_thm },
  { id := "c-wp-Objects-odictobject-c-mutablemapping-update-L2347"
    pyFile := "Objects/odictobject.c"
    pyFns := ["mutablemapping_update"]
    statement := "mutablemapping_update satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/odictobject.c:2347-2383"
    status := .proven
    prop := ``c_Objects_odictobject_c_mutablemapping_update_L2347_spec
    thm := some ``c_Objects_odictobject_c_mutablemapping_update_L2347_thm },
  { id := "c-wp-Objects-picklebufobject-c-picklebuf-raw-L152"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["picklebuf_raw"]
    statement := "picklebuf_raw satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/picklebufobject.c:152-184"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_picklebuf_raw_L152_spec
    thm := some ``c_Objects_picklebufobject_c_picklebuf_raw_L152_thm },
  { id := "c-wp-Objects-setobject-c-set-repr-lock-held-L757"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_repr_lock_held"]
    statement := "set_repr_lock_held satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/setobject.c:757-808"
    status := .proven
    prop := ``c_Objects_setobject_c_set_repr_lock_held_L757_spec
    thm := some ``c_Objects_setobject_c_set_repr_lock_held_L757_thm },
  { id := "c-wp-Objects-setobject-c-set-update-dict-lock-held-L1187"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_update_dict_lock_held"]
    statement := "set_update_dict_lock_held satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/setobject.c:1187-1219"
    status := .proven
    prop := ``c_Objects_setobject_c_set_update_dict_lock_held_L1187_spec
    thm := some ``c_Objects_setobject_c_set_update_dict_lock_held_L1187_thm },
  { id := "c-wp-Objects-setobject-c-set-update-internal-L1284"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_update_internal"]
    statement := "set_update_internal satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/setobject.c:1284-1317"
    status := .proven
    prop := ``c_Objects_setobject_c_set_update_internal_L1284_spec
    thm := some ``c_Objects_setobject_c_set_update_internal_L1284_thm },
  { id := "c-wp-Objects-setobject-c-set-or-L1674"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_or"]
    statement := "set_or satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/setobject.c:1674-1693"
    status := .proven
    prop := ``c_Objects_setobject_c_set_or_L1674_spec
    thm := some ``c_Objects_setobject_c_set_or_L1674_thm },
  { id := "c-wp-Objects-setobject-c-set-difference-update-internal-L1971"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_difference_update_internal"]
    statement := "set_difference_update_internal satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/setobject.c:1971-2029"
    status := .proven
    prop := ``c_Objects_setobject_c_set_difference_update_internal_L1971_spec
    thm := some ``c_Objects_setobject_c_set_difference_update_internal_L1971_thm },
  { id := "c-wp-Objects-setobject-c-set-difference-untracked-L2074"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_difference_untracked"]
    statement := "set_difference_untracked satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/setobject.c:2074-2147"
    status := .proven
    prop := ``c_Objects_setobject_c_set_difference_untracked_L2074_spec
    thm := some ``c_Objects_setobject_c_set_difference_untracked_L2074_thm },
  { id := "c-wp-Objects-setobject-c-set-symmetric-difference-update-impl-L2295"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_symmetric_difference_update_impl"]
    statement := "set_symmetric_difference_update_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/setobject.c:2295-2334"
    status := .proven
    prop := ``c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_spec
    thm := some ``c_Objects_setobject_c_set_symmetric_difference_update_impl_L2295_thm },
  { id := "c-wp-Objects-setobject-c-set-issubset-impl-L2404"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_issubset_impl"]
    statement := "set_issubset_impl satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/setobject.c:2404-2436"
    status := .proven
    prop := ``c_Objects_setobject_c_set_issubset_impl_L2404_spec
    thm := some ``c_Objects_setobject_c_set_issubset_impl_L2404_thm },
  { id := "c-wp-Objects-setobject-c-set-issuperset-impl-L2449"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_issuperset_impl"]
    statement := "set_issuperset_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/setobject.c:2449-2477"
    status := .proven
    prop := ``c_Objects_setobject_c_set_issuperset_impl_L2449_spec
    thm := some ``c_Objects_setobject_c_set_issuperset_impl_L2449_thm },
  { id := "c-wp-Objects-setobject-c-set-richcompare-L2480"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_richcompare"]
    statement := "set_richcompare satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/setobject.c:2480-2521"
    status := .proven
    prop := ``c_Objects_setobject_c_set_richcompare_L2480_spec
    thm := some ``c_Objects_setobject_c_set_richcompare_L2480_thm },
  { id := "c-wp-Objects-setobject-c-set-remove-impl-L2641"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_remove_impl"]
    statement := "set_remove_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/setobject.c:2641-2665"
    status := .proven
    prop := ``c_Objects_setobject_c_set_remove_impl_L2641_spec
    thm := some ``c_Objects_setobject_c_set_remove_impl_L2641_thm },
  { id := "c-wp-Objects-setobject-c-set-reduce-impl-L2711"
    pyFile := "Objects/setobject.c"
    pyFns := ["set___reduce___impl"]
    statement := "set___reduce___impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/setobject.c:2711-2731"
    status := .proven
    prop := ``c_Objects_setobject_c_set___reduce___impl_L2711_spec
    thm := some ``c_Objects_setobject_c_set___reduce___impl_L2711_thm },
  { id := "c-wp-Objects-setobject-c-set-init-L2753"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_init"]
    statement := "set_init satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/setobject.c:2753-2779"
    status := .proven
    prop := ``c_Objects_setobject_c_set_init_L2753_spec
    thm := some ``c_Objects_setobject_c_set_init_L2753_thm },
  { id := "c-wp-Objects-stringlib-codecs-h-stringlib-utf8-decode-L22"
    pyFile := "Objects/stringlib/codecs.h"
    pyFns := ["stringlib_utf8_decode"]
    statement := "stringlib_utf8_decode satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/stringlib/codecs.h:22-252"
    status := .proven
    prop := ``c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_spec
    thm := some ``c_Objects_stringlib_codecs_h_stringlib_utf8_decode_L22_thm },
  { id := "c-wp-Objects-stringlib-codecs-h-stringlib-utf16-decode-L512"
    pyFile := "Objects/stringlib/codecs.h"
    pyFns := ["stringlib_utf16_decode"]
    statement := "stringlib_utf16_decode satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/stringlib/codecs.h:512-624"
    status := .proven
    prop := ``c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_spec
    thm := some ``c_Objects_stringlib_codecs_h_stringlib_utf16_decode_L512_thm }
]

end PyLean.CWP.CWave29w
