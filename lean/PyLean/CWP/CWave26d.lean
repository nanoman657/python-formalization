import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/descrobject.c:1264-1275` (`mappingproxy_check_mapping`). -/
def c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn : CFunc :=
  { name := "mappingproxy_check_mapping"
    pyFile := "Objects/descrobject.c"
    lineStart := 1264
    lineEnd := 1275
    params := ["mapping"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.unop .not (.call "PyMapping_Check" [(.var "mapping")])) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mapping")]), (.binop .shl (.int 1) (.int 25))])) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mapping")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "mappingproxy() argument must be a mapping, not %s"), (.field (.call "_Py_TYPE_impl" [(.var "mapping")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_spec : Prop :=
  ∀ (h : CHeap) (a_mapping : CVal),
    (let s_1 := defaultCEnv "PyMapping_Check" [a_mapping] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_mapping] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_mapping] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_4.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) s_3.1) s_5.1)).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn [a_mapping] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn [a_mapping] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMapping_Check" [a_mapping] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_mapping] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_mapping] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_4.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) s_3.1) s_5.1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn [a_mapping] h = (CVal.int 0))))

theorem c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_thm : c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_spec := by unfold c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_spec c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:1630-1645` (`property_set_name`). -/
def c_Objects_descrobject_c_property_set_name_L1630_fn : CFunc :=
  { name := "property_set_name"
    pyFile := "Objects/descrobject.c"
    lineStart := 1630
    lineEnd := 1645
    params := ["self", "args"]
    body := (.seq (.ifElse (.binop .ne (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 2)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "__set_name__() takes 2 positional arguments but %zd were given"), (.call "PyTuple_GET_SIZE" [(.var "args")])])) (.ret (.int 0))) .nop) (.seq (.assignLocal "prop" (.var "self")) (.seq (.assignLocal "name" (.index (.field (.var "args") "ob_item") (.int 1))) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "prop") "prop_name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "name")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_descrobject_c_property_set_name_L1630_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_args : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .ne s_1.1 (CVal.int 2))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_property_set_name_L1630_fn [(CVal.ptr o_self), (CVal.ptr o_args)] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_property_set_name_L1630_fn [(CVal.ptr o_self), (CVal.ptr o_args)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .ne s_1.1 (CVal.int 2))).truthy = false → (callCFuncRet c_Objects_descrobject_c_property_set_name_L1630_fn [(CVal.ptr o_self), (CVal.ptr o_args)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_descrobject_c_property_set_name_L1630_thm : c_Objects_descrobject_c_property_set_name_L1630_spec := by unfold c_Objects_descrobject_c_property_set_name_L1630_spec c_Objects_descrobject_c_property_set_name_L1630_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:1954-1959` (`property_set__name__`). -/
def c_Objects_descrobject_c_property_set__name___L1954_fn : CFunc :=
  { name := "property_set__name__"
    pyFile := "Objects/descrobject.c"
    lineStart := 1954
    lineEnd := 1959
    params := ["op", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "prop" (.var "op")) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "prop") "prop_name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0)))) }

def c_Objects_descrobject_c_property_set__name___L1954_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    (callCFuncRet c_Objects_descrobject_c_property_set__name___L1954_fn [(CVal.ptr o_op), a_value, a__unused_ignored] h = (CVal.int 0))

theorem c_Objects_descrobject_c_property_set__name___L1954_thm : c_Objects_descrobject_c_property_set__name___L1954_spec := by unfold c_Objects_descrobject_c_property_set__name___L1954_spec c_Objects_descrobject_c_property_set__name___L1954_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:391-406` (`caller`). -/
def c_Objects_typevarobject_c_caller_L391_fn : CFunc :=
  { name := "caller"
    pyFile := "Objects/typevarobject.c"
    lineStart := 391
    lineEnd := 406
    params := []
    body := (.seq (.assignLocal "f" (.field (.call "_PyThreadState_GET" []) "current_frame")) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "f") (.int 0)) (.binop .eq (.field (.field (.var "f") "f_funcobj") "bits") (.int 1))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "r" "PyFunction_GetModule" [(.call "PyStackRef_AsPyObjectBorrow" [(.field (.var "f") "f_funcobj")])]) (.seq (.ifElse (.unop .not (.var "r")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.call "_Py_NewRef" [(.var "r")]))))))) }

def c_Objects_typevarobject_c_caller_L391_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_caller_L391_fn [] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_caller_L391_fn [] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj")] s_1.2; let s_3 := defaultCEnv "PyFunction_GetModule" [s_2.1] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_caller_L391_fn [] h).exc = none ∧ callCFuncRet c_Objects_typevarobject_c_caller_L391_fn [] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj")] s_1.2; let s_3 := defaultCEnv "PyFunction_GetModule" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [s_3.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_typevarobject_c_caller_L391_fn [] h = s_4.1)))

theorem c_Objects_typevarobject_c_caller_L391_thm : c_Objects_typevarobject_c_caller_L391_spec := by unfold c_Objects_typevarobject_c_caller_L391_spec c_Objects_typevarobject_c_caller_L391_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:427-438` (`contains_typevartuple`). -/
def c_Objects_typevarobject_c_contains_typevartuple_L427_fn (fuel : Nat) : CFunc :=
  { name := "contains_typevartuple"
    pyFile := "Objects/typevarobject.c"
    lineStart := 427
    lineEnd := 438
    params := ["params"]
    body := (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "params")]) (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "typevartuple_type")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "param" (.index (.field (.var "params") "ob_item") (.var "i"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "param"), (.var "tp")]) (.ret (.int 1)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typevarobject_c_contains_typevartuple_L427_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_params : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_contains_typevartuple_L427_fn (fuel + 2)) [(CVal.ptr o_params)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_params "ob_item") (CVal.int 0)), (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "cached_objects") "typevartuple_type")] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_contains_typevartuple_L427_fn (fuel + 2)) [(CVal.ptr o_params)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_params "ob_item") (CVal.int 0)), (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "cached_objects") "typevartuple_type")] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_contains_typevartuple_L427_fn (fuel + 2)) [(CVal.ptr o_params)] h = (CVal.int 0))))

theorem c_Objects_typevarobject_c_contains_typevartuple_L427_thm : c_Objects_typevarobject_c_contains_typevartuple_L427_spec := by unfold c_Objects_typevarobject_c_contains_typevartuple_L427_spec c_Objects_typevarobject_c_contains_typevartuple_L427_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:441-471` (`unpack_typevartuples`). -/
def c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel : Nat) : CFunc :=
  { name := "unpack_typevartuples"
    pyFile := "Objects/typevarobject.c"
    lineStart := 441
    lineEnd := 471
    params := ["params"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.call "contains_typevartuple" [(.var "params")]) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "params")]) (.seq (.callAssign "new_params" "PyTuple_New" [(.var "n")]) (.seq (.ifElse (.binop .eq (.var "new_params") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "typevartuple_type")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "param" (.index (.field (.var "params") "ob_item") (.var "i"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "param"), (.var "tp")]) (.seq (.callAssign "unpacked" "unpack" [(.var "param")]) (.seq (.ifElse (.binop .eq (.var "unpacked") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new_params")])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "new_params"), (.var "i"), (.var "unpacked")])))) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "new_params"), (.var "i"), (.call "_Py_NewRef" [(.var "param")])])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_params"))))))) (.ret (.call "_Py_NewRef" [(.var "params")])))) }

def c_Objects_typevarobject_c_unpack_typevartuples_L441_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_params : Nat),
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GET" [] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_4.2 (s_4.2.fields o_params "ob_item") (CVal.int 0)), (fieldVal s_4.2 (fieldVal s_4.2 s_4.1 "cached_objects") "typevartuple_type")] s_4.2; let s_6 := defaultCEnv "unpack" [(indexVal s_4.2 (s_4.2.fields o_params "ob_item") (CVal.int 0))] s_5.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → (s_5.1).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GET" [] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_4.2 (s_4.2.fields o_params "ob_item") (CVal.int 0)), (fieldVal s_4.2 (fieldVal s_4.2 s_4.1 "cached_objects") "typevartuple_type")] s_4.2; let s_6 := defaultCEnv "unpack" [(indexVal s_4.2 (s_4.2.fields o_params "ob_item") (CVal.int 0))] s_5.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → (s_5.1).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_params)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GET" [] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_4.2 (s_4.2.fields o_params "ob_item") (CVal.int 0)), (fieldVal s_4.2 (fieldVal s_4.2 s_4.1 "cached_objects") "typevartuple_type")] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → (s_5.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "contains_typevartuple" [(CVal.ptr o_params)] h; let s_2 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_params)] s_1.2; ((s_1.1).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_unpack_typevartuples_L441_fn (fuel + 2)) [(CVal.ptr o_params)] h = s_2.1)))

theorem c_Objects_typevarobject_c_unpack_typevartuples_L441_thm : c_Objects_typevarobject_c_unpack_typevartuples_L441_spec := by unfold c_Objects_typevarobject_c_unpack_typevartuples_L441_spec c_Objects_typevarobject_c_unpack_typevartuples_L441_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:641-676` (`typevar_alloc`). -/
def c_Objects_typevarobject_c_typevar_alloc_L641_fn : CFunc :=
  { name := "typevar_alloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 641
    lineEnd := 676
    params := ["name", "bound", "evaluate_bound", "constraints", "evaluate_constraints", "default_value", "covariant", "contravariant", "infer_variance", "module"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "typevar_type")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tv" "_PyObject_GC_New" [(.var "tp")]) (.seq (.ifElse (.binop .eq (.var "tv") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "tv") "name" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "tv") "bound" (.call "_Py_XNewRef" [(.var "bound")])) (.seq (.assignField (.var "tv") "evaluate_bound" (.call "_Py_XNewRef" [(.var "evaluate_bound")])) (.seq (.assignField (.var "tv") "constraints" (.call "_Py_XNewRef" [(.var "constraints")])) (.seq (.assignField (.var "tv") "evaluate_constraints" (.call "_Py_XNewRef" [(.var "evaluate_constraints")])) (.seq (.assignField (.var "tv") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.seq (.assignField (.var "tv") "evaluate_default" (.int 0)) (.seq (.assignField (.var "tv") "covariant" (.var "covariant")) (.seq (.assignField (.var "tv") "contravariant" (.var "contravariant")) (.seq (.assignField (.var "tv") "infer_variance" (.var "infer_variance")) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 666), (.var "tv")])) (.seq (.ifElse (.binop .ne (.var "module") (.int 0)) (.ifElse (.binop .lt (.call "PyObject_SetAttrString" [(.var "tv"), (.str "__module__"), (.var "module")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tv")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "tv")))))))))))))))))) }

def c_Objects_typevarobject_c_typevar_alloc_L641_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_bound : CVal) (a_evaluate_bound : CVal) (a_constraints : CVal) (a_evaluate_constraints : CVal) (a_default_value : CVal) (a_covariant : CVal) (a_contravariant : CVal) (a_infer_variance : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevar_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_alloc_L641_fn [a_name, a_bound, a_evaluate_bound, a_constraints, a_evaluate_constraints, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevar_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_evaluate_bound] (setFieldVal s_4.2 s_2.1 "bound" s_4.1); let s_6 := defaultCEnv "_Py_XNewRef" [a_constraints] (setFieldVal s_5.2 s_2.1 "evaluate_bound" s_5.1); let s_7 := defaultCEnv "_Py_XNewRef" [a_evaluate_constraints] (setFieldVal s_6.2 s_2.1 "constraints" s_6.1); let s_8 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal s_7.2 s_2.1 "evaluate_constraints" s_7.1); let s_9 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 666), s_2.1] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_8.2 s_2.1 "default_value" s_8.1) s_2.1 "evaluate_default" (CVal.int 0)) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_10 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_9.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_10.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_alloc_L641_fn [a_name, a_bound, a_evaluate_bound, a_constraints, a_evaluate_constraints, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevar_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_evaluate_bound] (setFieldVal s_4.2 s_2.1 "bound" s_4.1); let s_6 := defaultCEnv "_Py_XNewRef" [a_constraints] (setFieldVal s_5.2 s_2.1 "evaluate_bound" s_5.1); let s_7 := defaultCEnv "_Py_XNewRef" [a_evaluate_constraints] (setFieldVal s_6.2 s_2.1 "constraints" s_6.1); let s_8 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal s_7.2 s_2.1 "evaluate_constraints" s_7.1); let s_9 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 666), s_2.1] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_8.2 s_2.1 "default_value" s_8.1) s_2.1 "evaluate_default" (CVal.int 0)) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_10 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_9.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_10.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_alloc_L641_fn [a_name, a_bound, a_evaluate_bound, a_constraints, a_evaluate_constraints, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevar_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_alloc_L641_fn [a_name, a_bound, a_evaluate_bound, a_constraints, a_evaluate_constraints, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1)))

theorem c_Objects_typevarobject_c_typevar_alloc_L641_thm : c_Objects_typevarobject_c_typevar_alloc_L641_spec := by unfold c_Objects_typevarobject_c_typevar_alloc_L641_spec c_Objects_typevarobject_c_typevar_alloc_L641_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:1015-1024` (`paramspecargs_repr`). -/
def c_Objects_typevarobject_c_paramspecargs_repr_L1015_fn : CFunc :=
  { name := "paramspecargs_repr"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1015
    lineEnd := 1024
    params := ["self"]
    body := (.seq (.assignLocal "psa" (.var "self")) (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "paramspec_type")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "psa") "__origin__"), (.var "tp")]) (.ret (.call "PyUnicode_FromFormat" [(.str "%U.args"), (.field (.field (.var "psa") "__origin__") "name")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "%R.args"), (.field (.var "psa") "__origin__")]))))) }

def c_Objects_typevarobject_c_paramspecargs_repr_L1015_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "__origin__"), (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U.args"), (fieldVal s_2.2 (s_2.2.fields o_self "__origin__") "name")] s_2.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspecargs_repr_L1015_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "__origin__"), (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%R.args"), (s_2.2.fields o_self "__origin__")] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspecargs_repr_L1015_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_typevarobject_c_paramspecargs_repr_L1015_thm : c_Objects_typevarobject_c_paramspecargs_repr_L1015_spec := by unfold c_Objects_typevarobject_c_paramspecargs_repr_L1015_spec c_Objects_typevarobject_c_paramspecargs_repr_L1015_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:1095-1105` (`paramspeckwargs_repr`). -/
def c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_fn : CFunc :=
  { name := "paramspeckwargs_repr"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1095
    lineEnd := 1105
    params := ["self"]
    body := (.seq (.assignLocal "psk" (.var "self")) (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "paramspec_type")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "psk") "__origin__"), (.var "tp")]) (.ret (.call "PyUnicode_FromFormat" [(.str "%U.kwargs"), (.field (.field (.var "psk") "__origin__") "name")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "%R.kwargs"), (.field (.var "psk") "__origin__")]))))) }

def c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "__origin__"), (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U.kwargs"), (fieldVal s_2.2 (s_2.2.fields o_self "__origin__") "name")] s_2.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "__origin__"), (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%R.kwargs"), (s_2.2.fields o_self "__origin__")] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_thm : c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_spec := by unfold c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_spec c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:1290-1313` (`paramspec_alloc`). -/
def c_Objects_typevarobject_c_paramspec_alloc_L1290_fn : CFunc :=
  { name := "paramspec_alloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1290
    lineEnd := 1313
    params := ["name", "bound", "default_value", "covariant", "contravariant", "infer_variance", "module"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "paramspec_type")) (.seq (.callAssign "ps" "_PyObject_GC_New" [(.var "tp")]) (.seq (.ifElse (.binop .eq (.var "ps") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ps") "name" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "ps") "bound" (.call "_Py_XNewRef" [(.var "bound")])) (.seq (.assignField (.var "ps") "covariant" (.var "covariant")) (.seq (.assignField (.var "ps") "contravariant" (.var "contravariant")) (.seq (.assignField (.var "ps") "infer_variance" (.var "infer_variance")) (.seq (.assignField (.var "ps") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.seq (.assignField (.var "ps") "evaluate_default" (.int 0)) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 1305), (.var "ps")])) (.seq (.ifElse (.binop .ne (.var "module") (.int 0)) (.ifElse (.binop .lt (.call "PyObject_SetAttrString" [(.var "ps"), (.str "__module__"), (.var "module")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ps")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "ps")))))))))))))) }

def c_Objects_typevarobject_c_paramspec_alloc_L1290_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_bound : CVal) (a_default_value : CVal) (a_covariant : CVal) (a_contravariant : CVal) (a_infer_variance : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_alloc_L1290_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_4.2 s_2.1 "bound" s_4.1) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_6 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 1305), s_2.1] (setFieldVal (setFieldVal s_5.2 s_2.1 "default_value" s_5.1) s_2.1 "evaluate_default" (CVal.int 0)); let s_7 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_alloc_L1290_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_4.2 s_2.1 "bound" s_4.1) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_6 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 1305), s_2.1] (setFieldVal (setFieldVal s_5.2 s_2.1 "default_value" s_5.1) s_2.1 "evaluate_default" (CVal.int 0)); let s_7 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_alloc_L1290_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "paramspec_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_alloc_L1290_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1)))

theorem c_Objects_typevarobject_c_paramspec_alloc_L1290_thm : c_Objects_typevarobject_c_paramspec_alloc_L1290_spec := by unfold c_Objects_typevarobject_c_paramspec_alloc_L1290_spec c_Objects_typevarobject_c_paramspec_alloc_L1290_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:1575-1599` (`typevartuple_alloc`). -/
def c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn : CFunc :=
  { name := "typevartuple_alloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1575
    lineEnd := 1599
    params := ["name", "bound", "default_value", "covariant", "contravariant", "infer_variance", "module"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "typevartuple_type")) (.seq (.callAssign "tvt" "_PyObject_GC_New" [(.var "tp")]) (.seq (.ifElse (.binop .eq (.var "tvt") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "tvt") "name" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "tvt") "bound" (.call "_Py_XNewRef" [(.var "bound")])) (.seq (.assignField (.var "tvt") "covariant" (.var "covariant")) (.seq (.assignField (.var "tvt") "contravariant" (.var "contravariant")) (.seq (.assignField (.var "tvt") "infer_variance" (.var "infer_variance")) (.seq (.assignField (.var "tvt") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.seq (.assignField (.var "tvt") "evaluate_default" (.int 0)) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 1591), (.var "tvt")])) (.seq (.ifElse (.binop .ne (.var "module") (.int 0)) (.ifElse (.binop .lt (.call "PyObject_SetAttrString" [(.var "tvt"), (.str "__module__"), (.var "module")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tvt")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "tvt")))))))))))))) }

def c_Objects_typevarobject_c_typevartuple_alloc_L1575_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_bound : CVal) (a_default_value : CVal) (a_covariant : CVal) (a_contravariant : CVal) (a_infer_variance : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevartuple_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevartuple_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_4.2 s_2.1 "bound" s_4.1) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_6 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 1591), s_2.1] (setFieldVal (setFieldVal s_5.2 s_2.1 "default_value" s_5.1) s_2.1 "evaluate_default" (CVal.int 0)); let s_7 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevartuple_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_name] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [a_bound] (setFieldVal s_3.2 s_2.1 "name" s_3.1); let s_5 := defaultCEnv "_Py_XNewRef" [a_default_value] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_4.2 s_2.1 "bound" s_4.1) s_2.1 "covariant" a_covariant) s_2.1 "contravariant" a_contravariant) s_2.1 "infer_variance" a_infer_variance); let s_6 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (CVal.int 1591), s_2.1] (setFieldVal (setFieldVal s_5.2 s_2.1 "default_value" s_5.1) s_2.1 "evaluate_default" (CVal.int 0)); let s_7 := defaultCEnv "PyObject_SetAttrString" [s_2.1, (CVal.str "__module__"), a_module] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "typevartuple_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, a_module] h = s_2.1)))

theorem c_Objects_typevarobject_c_typevartuple_alloc_L1575_thm : c_Objects_typevarobject_c_typevartuple_alloc_L1575_spec := by unfold c_Objects_typevarobject_c_typevartuple_alloc_L1575_spec c_Objects_typevarobject_c_typevartuple_alloc_L1575_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:1866-1881` (`get_type_param_default`). -/
def c_Objects_typevarobject_c_get_type_param_default_L1866_fn : CFunc :=
  { name := "get_type_param_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1866
    lineEnd := 1881
    params := ["ts", "typeparam"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "typevar_type")]) (.ret (.call "typevar_default" [(.var "typeparam"), (.int 0)])) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "paramspec_type")]) (.ret (.call "paramspec_default" [(.var "typeparam"), (.int 0)])) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "typevartuple_type")]) (.ret (.call "typevartuple_default" [(.var "typeparam"), (.int 0)])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Expected a type param, got %R"), (.var "typeparam")])) (.ret (.int 0)))))) }

def c_Objects_typevarobject_c_get_type_param_default_L1866_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (a_typeparam : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "typevar_default" [a_typeparam, (CVal.int 0)] s_1.2; ((s_1.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c_get_type_param_default_L1866_fn [(CVal.ptr o_ts), a_typeparam] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "paramspec_default" [a_typeparam, (CVal.int 0)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c_get_type_param_default_L1866_fn [(CVal.ptr o_ts), a_typeparam] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_ts "interp") "cached_objects") "typevartuple_type")] s_2.2; let s_4 := defaultCEnv "typevartuple_default" [a_typeparam, (CVal.int 0)] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c_get_type_param_default_L1866_fn [(CVal.ptr o_ts), a_typeparam] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_typeparam, (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_ts "interp") "cached_objects") "typevartuple_type")] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Objects_typevarobject_c_get_type_param_default_L1866_fn [(CVal.ptr o_ts), a_typeparam] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_get_type_param_default_L1866_fn [(CVal.ptr o_ts), a_typeparam] h = (CVal.int 0))))

theorem c_Objects_typevarobject_c_get_type_param_default_L1866_thm : c_Objects_typevarobject_c_get_type_param_default_L1866_spec := by unfold c_Objects_typevarobject_c_get_type_param_default_L1866_spec c_Objects_typevarobject_c_get_type_param_default_L1866_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2019-2060` (`typealias_check_type_params`). -/
def c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel : Nat) : CFunc :=
  { name := "typealias_check_type_params"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2019
    lineEnd := 2060
    params := ["type_params", "err"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .eq (.var "type_params") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "length" "PyTuple_GET_SIZE" [(.var "type_params")]) (.seq (.ifElse (.unop .not (.var "length")) (.ret (.int 0)) .nop) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.assignLocal "default_seen" (.int 0)) (.seq (.seq (.assignLocal "index" (.int 0)) (.whileLoop fuel (.binop .lt (.var "index") (.var "length")) (.seq (.seq (.assignLocal "type_param" (.index (.field (.var "type_params") "ob_item") (.var "index"))) (.seq (.callAssign "dflt" "get_type_param_default" [(.var "ts"), (.var "type_param")]) (.seq (.ifElse (.binop .eq (.var "dflt") (.int 0)) (.seq (.exprStmt (.int 1)) (.ret (.int 0))) .nop) (.ifElse (.binop .eq (.var "dflt") (.unop .addr (.var "_Py_NoDefaultStruct"))) (.ifElse (.var "default_seen") (.seq (.exprStmt (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "non-default type parameter '%R' follows default type parameter"), (.var "type_param")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "default_seen" (.int 1)) (.exprStmt (.call "Py_DECREF" [(.var "dflt")]))))))) (.assignLocal "index" (.binop .add (.var "index") (.int 1)))))) (.ret (.var "type_params")))))))))) }

def c_Objects_typevarobject_c_typealias_check_type_params_L2019_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type_params : Nat) (a_err : CVal),
    (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_type_params)] h; (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_type_params)] h; (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.ptr o_type_params)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_type_params)] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "get_type_param_default" [s_2.1, (indexVal s_2.2 (s_2.2.fields o_type_params "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_type_params)] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "get_type_param_default" [s_2.1, (indexVal s_2.2 (s_2.2.fields o_type_params "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))).truthy = true → ((CVal.int 0)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.ptr o_type_params)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_type_params)] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "get_type_param_default" [s_2.1, (indexVal s_2.2 (s_2.2.fields o_type_params "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .eq (CVal.ptr o_type_params) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn (fuel + 2)) [(CVal.ptr o_type_params), a_err] h = (CVal.ptr o_type_params))))

theorem c_Objects_typevarobject_c_typealias_check_type_params_L2019_thm : c_Objects_typevarobject_c_typealias_check_type_params_L2019_spec := by unfold c_Objects_typevarobject_c_typealias_check_type_params_L2019_spec c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2063-2075` (`typealias_convert_type_params`). -/
def c_Objects_typevarobject_c_typealias_convert_type_params_L2063_fn : CFunc :=
  { name := "typealias_convert_type_params"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2063
    lineEnd := 2075
    params := ["type_params"]
    body := (.ifElse (.binop .or (.binop .or (.binop .eq (.var "type_params") (.int 0)) (.binop .eq (.var "type_params") (.unop .addr (.opaque "Py_None" [])))) (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "type_params")]), (.binop .shl (.int 1) (.int 26))]) (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "type_params")]) (.int 0)))) (.ret (.int 0)) (.ret (.var "type_params"))) }

def c_Objects_typevarobject_c_typealias_convert_type_params_L2063_spec : Prop :=
  ∀ (h : CHeap) (a_type_params : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_type_params] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [a_type_params] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type_params (CVal.int 0)) (evalBinOp .eq a_type_params (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .and s_2.1 (evalBinOp .eq s_3.1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_convert_type_params_L2063_fn [a_type_params] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_type_params] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [a_type_params] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type_params (CVal.int 0)) (evalBinOp .eq a_type_params (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .and s_2.1 (evalBinOp .eq s_3.1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_convert_type_params_L2063_fn [a_type_params] h = a_type_params)))

theorem c_Objects_typevarobject_c_typealias_convert_type_params_L2063_thm : c_Objects_typevarobject_c_typealias_convert_type_params_L2063_spec := by unfold c_Objects_typevarobject_c_typealias_convert_type_params_L2063_spec c_Objects_typevarobject_c_typealias_convert_type_params_L2063_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2078-2093` (`typealias_alloc`). -/
def c_Objects_typevarobject_c_typealias_alloc_L2078_fn : CFunc :=
  { name := "typealias_alloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2078
    lineEnd := 2093
    params := ["name", "qualname", "type_params", "compute_value", "value", "module"]
    body := (.seq (.callAssign "ta" "_PyObject_GC_New" [(.unop .addr (.var "_PyTypeAlias_Type"))]) (.seq (.ifElse (.binop .eq (.var "ta") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ta") "name" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "ta") "qualname" (.call "_Py_NewRef" [(.var "qualname")])) (.seq (.assignField (.var "ta") "type_params" (.call "_Py_XNewRef" [(.var "type_params")])) (.seq (.assignField (.var "ta") "compute_value" (.call "_Py_XNewRef" [(.var "compute_value")])) (.seq (.assignField (.var "ta") "value" (.call "_Py_XNewRef" [(.var "value")])) (.seq (.assignField (.var "ta") "module" (.call "_Py_XNewRef" [(.var "module")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 2091), (.var "ta")])) (.ret (.var "ta"))))))))))) }

def c_Objects_typevarobject_c_typealias_alloc_L2078_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_qualname : CVal) (a_type_params : CVal) (a_compute_value : CVal) (a_value : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_alloc_L2078_fn [a_name, a_qualname, a_type_params, a_compute_value, a_value, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_alloc_L2078_fn [a_name, a_qualname, a_type_params, a_compute_value, a_value, a_module] h = s_1.1)))

theorem c_Objects_typevarobject_c_typealias_alloc_L2078_thm : c_Objects_typevarobject_c_typealias_alloc_L2078_spec := by unfold c_Objects_typevarobject_c_typealias_alloc_L2078_spec c_Objects_typevarobject_c_typealias_alloc_L2078_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:427-451` (`method_vectorcall_NOARGS`). -/
def c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn : CFunc :=
  { name := "method_vectorcall_NOARGS"
    pyFile := "Objects/descrobject.c"
    lineStart := 427
    lineEnd := 451
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "nargs") (.int 1)) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%U takes no arguments (%zd given)"), (.var "funcstr"), (.binop .sub (.var "nargs") (.int 1))])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.int 0)]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))))) }

def c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "meth" [(s_4.2.arr o_args 0), (CVal.int 0)] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_5.1)))

theorem c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_thm : c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_spec := by unfold c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_spec c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:454-479` (`method_vectorcall_O`). -/
def c_Objects_descrobject_c_method_vectorcall_O_L454_fn : CFunc :=
  { name := "method_vectorcall_O"
    pyFile := "Objects/descrobject.c"
    lineStart := 454
    lineEnd := 479
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "nargs") (.int 2)) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%U takes exactly one argument (%zd given)"), (.var "funcstr"), (.binop .sub (.var "nargs") (.int 1))])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.index (.var "args") (.int 1))]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))))) }

def c_Objects_descrobject_c_method_vectorcall_O_L454_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 2))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 2))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 2))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "meth" [(s_4.2.arr o_args 0), (s_4.2.arr o_args 1)] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 2))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_O_L454_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_5.1)))

theorem c_Objects_descrobject_c_method_vectorcall_O_L454_thm : c_Objects_descrobject_c_method_vectorcall_O_L454_spec := by unfold c_Objects_descrobject_c_method_vectorcall_O_L454_spec c_Objects_descrobject_c_method_vectorcall_O_L454_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:491-513` (`classmethoddescr_call`). -/
def c_Objects_descrobject_c_classmethoddescr_call_L491_fn : CFunc :=
  { name := "classmethoddescr_call"
    pyFile := "Objects/descrobject.c"
    lineStart := 491
    lineEnd := 513
    params := ["_descr", "args", "kwds"]
    body := (.seq (.assignLocal "descr" (.var "_descr")) (.seq (.callAssign "argc" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.ifElse (.binop .lt (.var "argc") (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "descriptor '%V' of '%.100s' object needs an argument"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "self" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "bound" "classmethod_get" [(.var "descr"), (.int 0), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "bound") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_VectorcallDict" [(.var "bound"), (.binop .add (.field (.var "args") "ob_item") (.int 1)), (.binop .sub (.var "argc") (.int 1)), (.var "kwds")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bound")])) (.ret (.var "res")))))))))) }

def c_Objects_descrobject_c_classmethoddescr_call_L491_spec : Prop :=
  ∀ (h : CHeap) (o__descr : Nat) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_classmethoddescr_call_L491_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_classmethoddescr_call_L491_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "classmethod_get" [(CVal.ptr o__descr), (CVal.int 0), (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_classmethoddescr_call_L491_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "classmethod_get" [(CVal.ptr o__descr), (CVal.int 0), (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyObject_VectorcallDict" [s_2.1, (evalBinOp .add (s_2.2.fields o_args "ob_item") (CVal.int 1)), (evalBinOp .sub s_1.1 (CVal.int 1)), a_kwds] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_classmethoddescr_call_L491_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = s_3.1)))

theorem c_Objects_descrobject_c_classmethoddescr_call_L491_thm : c_Objects_descrobject_c_classmethoddescr_call_L491_spec := by unfold c_Objects_descrobject_c_classmethoddescr_call_L491_spec c_Objects_descrobject_c_classmethoddescr_call_L491_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:536-573` (`wrapperdescr_call`). -/
def c_Objects_descrobject_c_wrapperdescr_call_L536_fn : CFunc :=
  { name := "wrapperdescr_call"
    pyFile := "Objects/descrobject.c"
    lineStart := 536
    lineEnd := 573
    params := ["_descr", "args", "kwds"]
    body := (.seq (.assignLocal "descr" (.var "_descr")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "argc" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.ifElse (.binop .lt (.var "argc") (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "descriptor '%V' of '%.100s' object needs an argument"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "self" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.ifElse (.unop .not (.call "_PyObject_RealIsSubclass" [(.call "_Py_TYPE_impl" [(.var "self")]), (.field (.var "descr") "d_type")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "descriptor '%V' requires a '%.100s' object but received a '%.100s'"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "args" "PyTuple_GetSlice" [(.var "args"), (.int 1), (.var "argc")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "wrapperdescr_raw_call" [(.var "descr"), (.var "self"), (.var "args"), (.var "kwds")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "result")))))))))))) }

def c_Objects_descrobject_c_wrapperdescr_call_L536_spec : Prop :=
  ∀ (h : CHeap) (o__descr : Nat) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyObject_RealIsSubclass" [s_2.1, (s_2.2.fields o__descr "d_type")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyObject_RealIsSubclass" [s_2.1, (s_2.2.fields o__descr "d_type")] s_2.2; let s_4 := defaultCEnv "PyTuple_GetSlice" [(CVal.ptr o_args), (CVal.int 1), s_1.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyObject_RealIsSubclass" [s_2.1, (s_2.2.fields o__descr "d_type")] s_2.2; let s_4 := defaultCEnv "PyTuple_GetSlice" [(CVal.ptr o_args), (CVal.int 1), s_1.1] s_3.2; let s_5 := defaultCEnv "wrapperdescr_raw_call" [(CVal.ptr o__descr), (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), s_4.1, a_kwds] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_wrapperdescr_call_L536_fn [(CVal.ptr o__descr), (CVal.ptr o_args), a_kwds] h = s_5.1)))

theorem c_Objects_descrobject_c_wrapperdescr_call_L536_thm : c_Objects_descrobject_c_wrapperdescr_call_L536_spec := by unfold c_Objects_descrobject_c_wrapperdescr_call_L536_spec c_Objects_descrobject_c_wrapperdescr_call_L536_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:593-618` (`calculate_qualname`). -/
def c_Objects_descrobject_c_calculate_qualname_L593_fn : CFunc :=
  { name := "calculate_qualname"
    pyFile := "Objects/descrobject.c"
    lineStart := 593
    lineEnd := 618
    params := ["descr"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "descr") "d_name") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "descr") "d_name")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "<descriptor>.__name__ is not a unicode object")])) (.ret (.int 0))) .nop) (.seq (.callAssign "type_qualname" "PyObject_GetAttr" [(.field (.var "descr") "d_type"), (.unop .addr (.opaque "_Py_ID:__qualname__" []))]) (.seq (.ifElse (.binop .eq (.var "type_qualname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "type_qualname")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "<descriptor>.__objclass__.__qualname__ is not a unicode object")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "type_qualname")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "%S.%S"), (.var "type_qualname"), (.field (.var "descr") "d_name")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type_qualname")])) (.ret (.var "res")))))))) }

def c_Objects_descrobject_c_calculate_qualname_L593_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_descr "d_name") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [(s_2.2.fields o_descr "d_type"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_descr "d_name") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [(s_2.2.fields o_descr "d_type"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_descr "d_name") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [(s_2.2.fields o_descr "d_type"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%S.%S"), s_3.1, (s_5.2.fields o_descr "d_name")] s_5.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_descr "d_name") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_calculate_qualname_L593_fn [(CVal.ptr o_descr)] h = s_6.1)))

theorem c_Objects_descrobject_c_calculate_qualname_L593_thm : c_Objects_descrobject_c_calculate_qualname_L593_spec := by unfold c_Objects_descrobject_c_calculate_qualname_L593_spec c_Objects_descrobject_c_calculate_qualname_L593_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:907-924` (`descr_new`). -/
def c_Objects_descrobject_c_descr_new_L907_fn : CFunc :=
  { name := "descr_new"
    pyFile := "Objects/descrobject.c"
    lineStart := 907
    lineEnd := 924
    params := ["descrtype", "type", "name"]
    body := (.seq (.callAssign "descr" "PyType_GenericAlloc" [(.var "descrtype"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "descr")])) (.seq (.assignField (.var "descr") "d_type" (.call "_Py_XNewRef" [(.var "type")])) (.seq (.assignField (.var "descr") "d_name" (.call "PyUnicode_InternFromString" [(.var "name")])) (.ifElse (.binop .eq (.field (.var "descr") "d_name") (.int 0)) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "descr"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.assignField (.var "descr") "d_qualname" (.int 0)))))) .nop) (.ret (.var "descr")))) }

def c_Objects_descrobject_c_descr_new_L907_spec : Prop :=
  ∀ (h : CHeap) (a_descrtype : CVal) (a_type : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PyType_GenericAlloc" [a_descrtype, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [a_type] s_2.2; let s_4 := defaultCEnv "PyUnicode_InternFromString" [a_name] (setFieldVal s_3.2 s_1.1 "d_type" s_3.1); (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_4.2 s_1.1 "d_name" s_4.1) s_1.1 "d_name") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_descr_new_L907_fn [a_descrtype, a_type, a_name] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyType_GenericAlloc" [a_descrtype, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [a_type] s_2.2; let s_4 := defaultCEnv "PyUnicode_InternFromString" [a_name] (setFieldVal s_3.2 s_1.1 "d_type" s_3.1); (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_4.2 s_1.1 "d_name" s_4.1) s_1.1 "d_name") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_new_L907_fn [a_descrtype, a_type, a_name] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyType_GenericAlloc" [a_descrtype, (CVal.int 0)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_new_L907_fn [a_descrtype, a_type, a_name] h = s_1.1)))

theorem c_Objects_descrobject_c_descr_new_L907_thm : c_Objects_descrobject_c_descr_new_L907_spec := by unfold c_Objects_descrobject_c_descr_new_L907_spec c_Objects_descrobject_c_descr_new_L907_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:1112-1128` (`mappingproxy_get`). -/
def c_Objects_descrobject_c_mappingproxy_get_L1112_fn : CFunc :=
  { name := "mappingproxy_get"
    pyFile := "Objects/descrobject.c"
    lineStart := 1112
    lineEnd := 1128
    params := ["self", "args", "nargs"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.seq (.assignIndex (.var "newargs") (.int 0) (.field (.var "pp") "mapping")) (.seq (.assignIndex (.var "newargs") (.int 2) (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.unop .not (.call "_PyArg_UnpackStack" [(.var "args"), (.var "nargs"), (.str "get"), (.int 1), (.int 2), (.unop .addr (.index (.var "newargs") (.int 1))), (.unop .addr (.index (.var "newargs") (.int 2)))])) (.ret (.int 0)) .nop) (.ret (.call "PyObject_VectorcallMethod" [(.unop .addr (.opaque "_Py_ID:get" [])), (.var "newargs"), (.binop .bor (.int 3) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1)))), (.int 0)])))))) }

def c_Objects_descrobject_c_mappingproxy_get_L1112_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr (indexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))) CVal.null (CVal.int 1))), (evalUnOp .addr (indexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))) CVal.null (CVal.int 2)))] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))); (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_get_L1112_fn [(CVal.ptr o_self), a_args, a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr (indexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))) CVal.null (CVal.int 1))), (evalUnOp .addr (indexVal (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))) CVal.null (CVal.int 2)))] (setIndexVal (setIndexVal h CVal.null (CVal.int 0) (h.fields o_self "mapping")) CVal.null (CVal.int 2) (evalUnOp .addr (CVal.opaque "Py_None" []))); let s_2 := defaultCEnv "PyObject_VectorcallMethod" [(evalUnOp .addr (CVal.opaque "_Py_ID:get" [])), CVal.null, (evalBinOp .bor (CVal.int 3) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_get_L1112_fn [(CVal.ptr o_self), a_args, a_nargs] h = s_2.1)))

theorem c_Objects_descrobject_c_mappingproxy_get_L1112_thm : c_Objects_descrobject_c_mappingproxy_get_L1112_spec := by unfold c_Objects_descrobject_c_mappingproxy_get_L1112_spec c_Objects_descrobject_c_mappingproxy_get_L1112_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2258-2275` (`_Py_make_typealias`). -/
def c_Objects_typevarobject_c__Py_make_typealias_L2258_fn : CFunc :=
  { name := "_Py_make_typealias"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2258
    lineEnd := 2275
    params := ["unused", "args"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "name" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "type_params" "typealias_convert_type_params" [(.index (.field (.var "args") "ob_item") (.int 1))]) (.seq (.assignLocal "compute_value" (.index (.field (.var "args") "ob_item") (.int 2))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "compute_func" (.var "compute_value")) (.seq (.assignLocal "code_obj" (.field (.var "compute_func") "func_code")) (.seq (.assignLocal "qualname" (.field (.var "code_obj") "co_qualname")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "typealias_alloc" [(.var "name"), (.var "qualname"), (.var "type_params"), (.var "compute_value"), (.int 0), (.int 0)]))))))))))))) }

def c_Objects_typevarobject_c__Py_make_typealias_L2258_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (o_args : Nat),
    (let s_1 := defaultCEnv "typealias_convert_type_params" [(indexVal h (h.fields o_args "ob_item") (CVal.int 1))] h; let s_2 := defaultCEnv "typealias_alloc" [(indexVal h (h.fields o_args "ob_item") (CVal.int 0)), (fieldVal s_1.2 (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 2)) "func_code") "co_qualname"), s_1.1, (indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 2)), (CVal.int 0), (CVal.int 0)] s_1.2; (callCFuncRet c_Objects_typevarobject_c__Py_make_typealias_L2258_fn [a_unused, (CVal.ptr o_args)] h = s_2.1))

theorem c_Objects_typevarobject_c__Py_make_typealias_L2258_thm : c_Objects_typevarobject_c__Py_make_typealias_L2258_spec := by unfold c_Objects_typevarobject_c__Py_make_typealias_L2258_spec c_Objects_typevarobject_c__Py_make_typealias_L2258_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2363-2378` (`_Py_subscript_generic`). -/
def c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn : CFunc :=
  { name := "_Py_subscript_generic"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2363
    lineEnd := 2378
    params := ["unused", "params"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "cached_objects") "generic_type") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Cannot find Generic type")])) (.ret (.int 0))) .nop) (.seq (.callAssign "params" "unpack_typevartuples" [(.var "params")]) (.seq (.ifElse (.binop .eq (.var "params") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.field (.field (.var "interp") "cached_objects") "generic_type"), (.var "params")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_GenericAlias"), (.var "args"), (.int 2)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "params")])) (.ret (.var "result"))))))))) }

def c_Objects_typevarobject_c__Py_subscript_generic_L2363_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (a_params : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "generic_type") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn [a_unused, a_params] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn [a_unused, a_params] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "unpack_typevartuples" [a_params] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "generic_type") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn [a_unused, a_params] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "unpack_typevartuples" [a_params] s_1.2; let s_3 := defaultCEnv "call_typing_func_object" [(CVal.str "_GenericAlias"), (CVal.opaque "init_list" [(fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "cached_objects") "generic_type"), s_2.1]), (CVal.int 2)] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cached_objects") "generic_type") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn [a_unused, a_params] h = s_3.1)))

theorem c_Objects_typevarobject_c__Py_subscript_generic_L2363_thm : c_Objects_typevarobject_c__Py_subscript_generic_L2363_spec := by unfold c_Objects_typevarobject_c__Py_subscript_generic_L2363_spec c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn; c_wp_loop

/-- Mirror of `Objects/typevarobject.c:2450-2468` (`_Py_set_typeparam_default`). -/
def c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn : CFunc :=
  { name := "_Py_set_typeparam_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2450
    lineEnd := 2468
    params := ["ts", "typeparam", "evaluate_default"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "typevar_type")]) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "typeparam") "evaluate_default"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "evaluate_default")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "_Py_NewRef" [(.var "typeparam")]))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "paramspec_type")]) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "typeparam") "evaluate_default"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "evaluate_default")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "_Py_NewRef" [(.var "typeparam")]))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "typeparam"), (.field (.field (.field (.var "ts") "interp") "cached_objects") "typevartuple_type")]) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "typeparam") "evaluate_default"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "evaluate_default")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "_Py_NewRef" [(.var "typeparam")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Expected a type param, got %R"), (.var "typeparam")])) (.ret (.int 0)))))) }

def c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (o_typeparam : Nat) (a_evaluate_default : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_NewRef" [a_evaluate_default] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_typeparam "evaluate_default")))] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_typeparam)] s_3.2; ((s_1.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn [(CVal.ptr o_ts), (CVal.ptr o_typeparam), a_evaluate_default] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_evaluate_default] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_typeparam "evaluate_default")))] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_typeparam)] s_4.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn [(CVal.ptr o_ts), (CVal.ptr o_typeparam), a_evaluate_default] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_ts "interp") "cached_objects") "typevartuple_type")] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [a_evaluate_default] s_3.2; let s_5 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_3.2.fields o_typeparam "evaluate_default")))] s_4.2; let s_6 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_typeparam)] s_5.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn [(CVal.ptr o_ts), (CVal.ptr o_typeparam), a_evaluate_default] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal h (fieldVal h (h.fields o_ts "interp") "cached_objects") "typevar_type")] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_ts "interp") "cached_objects") "paramspec_type")] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_typeparam), (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_ts "interp") "cached_objects") "typevartuple_type")] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn [(CVal.ptr o_ts), (CVal.ptr o_typeparam), a_evaluate_default] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn [(CVal.ptr o_ts), (CVal.ptr o_typeparam), a_evaluate_default] h = (CVal.int 0))))

theorem c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_thm : c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_spec := by unfold c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_spec c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:236-252` (`cleanreturn`). -/
def c_Python_getargs_c_cleanreturn_L236_fn (fuel : Nat) : CFunc :=
  { name := "cleanreturn"
    pyFile := "Python/getargs.c"
    lineStart := 236
    lineEnd := 252
    params := ["retval", "freelist"]
    body := (.seq (.ifElse (.binop .eq (.var "retval") (.int 0)) (.seq (.assignLocal "index" (.int 0)) (.whileLoop fuel (.binop .lt (.var "index") (.field (.var "freelist") "first_available")) (.seq (.exprStmt (.call "destructor" [(.int 0), (.field (.index (.field (.var "freelist") "entries") (.var "index")) "item")])) (.assignLocal "index" (.binop .add (.var "index") (.int 1)))))) .nop) (.seq (.ifElse (.field (.var "freelist") "entries_malloced") (.exprStmt (.call "PyMem_Free" [(.field (.var "freelist") "entries")])) .nop) (.ret (.var "retval")))) }

def c_Python_getargs_c_cleanreturn_L236_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_retval : CVal) (o_freelist : Nat),
    (((evalBinOp .eq a_retval (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (h.fields o_freelist "first_available"))).truthy = false → ((h.fields o_freelist "entries_malloced")).truthy = true → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval)) ∧
    (((evalBinOp .eq a_retval (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (h.fields o_freelist "first_available"))).truthy = false → ((h.fields o_freelist "entries_malloced")).truthy = false → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval)) ∧
    (let s_1 := defaultCEnv "destructor" [(CVal.int 0), (fieldVal h (indexVal h (h.fields o_freelist "entries") (CVal.int 0)) "item")] h; (((evalBinOp .eq a_retval (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (h.fields o_freelist "first_available"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_freelist "first_available"))).truthy = false → ((s_1.2.fields o_freelist "entries_malloced")).truthy = true → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval))) ∧
    (let s_1 := defaultCEnv "destructor" [(CVal.int 0), (fieldVal h (indexVal h (h.fields o_freelist "entries") (CVal.int 0)) "item")] h; (((evalBinOp .eq a_retval (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (h.fields o_freelist "first_available"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_freelist "first_available"))).truthy = false → ((s_1.2.fields o_freelist "entries_malloced")).truthy = false → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval))) ∧
    (((evalBinOp .eq a_retval (CVal.int 0))).truthy = false → ((h.fields o_freelist "entries_malloced")).truthy = true → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval)) ∧
    (((evalBinOp .eq a_retval (CVal.int 0))).truthy = false → ((h.fields o_freelist "entries_malloced")).truthy = false → (callCFuncRet (c_Python_getargs_c_cleanreturn_L236_fn (fuel + 2)) [a_retval, (CVal.ptr o_freelist)] h = a_retval))

theorem c_Python_getargs_c_cleanreturn_L236_thm : c_Python_getargs_c_cleanreturn_L236_spec := by unfold c_Python_getargs_c_cleanreturn_L236_spec c_Python_getargs_c_cleanreturn_L236_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:632-654` (`convertitem`). -/
def c_Python_getargs_c_convertitem_L632_fn : CFunc :=
  { name := "convertitem"
    pyFile := "Python/getargs.c"
    lineStart := 632
    lineEnd := 654
    params := ["arg", "p_format", "p_va", "flags", "levels", "msgbuf", "bufsize", "freelist"]
    body := (.seq (.assignLocal "format" (.unop .deref (.var "p_format"))) (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 40)) (.seq (.assignLocal "format" (.binop .add (.var "format") (.int 1))) (.seq (.callAssign "msg" "converttuple" [(.var "arg"), (.unop .addr (.var "format")), (.var "p_va"), (.var "flags"), (.var "levels"), (.var "msgbuf"), (.var "bufsize")]) (.ifElse (.binop .eq (.var "msg") (.int 0)) (.assignLocal "format" (.binop .add (.var "format") (.int 1))) .nop))) (.seq (.callAssign "msg" "convertsimple" [(.var "arg"), (.unop .addr (.var "format")), (.var "p_va"), (.var "flags"), (.var "msgbuf"), (.var "bufsize"), (.var "freelist")]) (.ifElse (.binop .ne (.var "msg") (.int 0)) (.assignIndex (.var "levels") (.int 0) (.int 0)) .nop))) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.exprStmt (.var "format")) .nop) (.ret (.var "msg"))))) }

def c_Python_getargs_c_convertitem_L632_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_p_format : CVal) (a_p_va : CVal) (a_flags : CVal) (o_levels : Nat) (a_msgbuf : CVal) (a_bufsize : CVal) (a_freelist : CVal),
    (let s_1 := defaultCEnv "converttuple" [a_arg, (evalUnOp .addr (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))), a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "converttuple" [a_arg, (evalUnOp .addr (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))), a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "convertsimple" [a_arg, (evalUnOp .addr (evalUnOp .deref a_p_format)), a_p_va, a_flags, a_msgbuf, a_bufsize, a_freelist] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "convertsimple" [a_arg, (evalUnOp .addr (evalUnOp .deref a_p_format)), a_p_va, a_flags, a_msgbuf, a_bufsize, a_freelist] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "convertsimple" [a_arg, (evalUnOp .addr (evalUnOp .deref a_p_format)), a_p_va, a_flags, a_msgbuf, a_bufsize, a_freelist] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "convertsimple" [a_arg, (evalUnOp .addr (evalUnOp .deref a_p_format)), a_p_va, a_flags, a_msgbuf, a_bufsize, a_freelist] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 40))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_getargs_c_convertitem_L632_fn [a_arg, a_p_format, a_p_va, a_flags, (CVal.ptr o_levels), a_msgbuf, a_bufsize, a_freelist] h = s_1.1)))

theorem c_Python_getargs_c_convertitem_L632_thm : c_Python_getargs_c_convertitem_L632_spec := by unfold c_Python_getargs_c_convertitem_L632_spec c_Python_getargs_c_convertitem_L632_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:1422-1443` (`PyArg_ParseTupleAndKeywords`). -/
def c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_fn : CFunc :=
  { name := "PyArg_ParseTupleAndKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 1422
    lineEnd := 1443
    params := ["args", "keywords", "format", "kwlist"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.binop .and (.binop .ne (.var "keywords") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])))) (.binop .eq (.var "format") (.int 0))) (.binop .eq (.var "kwlist") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 1435)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "kwlist")])) (.seq (.callAssign "retval" "vgetargskeywords" [(.var "args"), (.var "keywords"), (.var "format"), (.var "kwlist"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval")))))) }

def c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (o_keywords : Nat) (a_format : CVal) (a_kwlist : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "__builtin_va_start" [CVal.null, a_kwlist] s_2.2; let s_4 := defaultCEnv "vgetargskeywords" [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, (evalUnOp .addr CVal.null), (CVal.int 0)] s_3.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist] h = s_4.1)))

theorem c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_thm : c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_spec := by unfold c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_spec c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:1446-1468` (`_PyArg_ParseTupleAndKeywords_SizeT`). -/
def c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_fn : CFunc :=
  { name := "_PyArg_ParseTupleAndKeywords_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 1446
    lineEnd := 1468
    params := ["args", "keywords", "format", "kwlist"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.binop .and (.binop .ne (.var "keywords") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])))) (.binop .eq (.var "format") (.int 0))) (.binop .eq (.var "kwlist") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 1459)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "kwlist")])) (.seq (.callAssign "retval" "vgetargskeywords" [(.var "args"), (.var "keywords"), (.var "format"), (.var "kwlist"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval")))))) }

def c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (o_keywords : Nat) (a_format : CVal) (a_kwlist : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "__builtin_va_start" [CVal.null, a_kwlist] s_2.2; let s_4 := defaultCEnv "vgetargskeywords" [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, (evalUnOp .addr CVal.null), (CVal.int 0)] s_3.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist] h = s_4.1)))

theorem c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_thm : c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_spec := by unfold c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_spec c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:1472-1494` (`PyArg_VaParseTupleAndKeywords`). -/
def c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_fn : CFunc :=
  { name := "PyArg_VaParseTupleAndKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 1472
    lineEnd := 1494
    params := ["args", "keywords", "format", "kwlist", "va"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.binop .and (.binop .ne (.var "keywords") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])))) (.binop .eq (.var "format") (.int 0))) (.binop .eq (.var "kwlist") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 1485)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "lva"), (.var "va")])) (.seq (.callAssign "retval" "vgetargskeywords" [(.var "args"), (.var "keywords"), (.var "format"), (.var "kwlist"), (.unop .addr (.var "lva")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "lva")])) (.ret (.var "retval")))))) }

def c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (o_keywords : Nat) (a_format : CVal) (a_kwlist : CVal) (a_va : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, a_va] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "__builtin_va_copy" [CVal.null, a_va] s_2.2; let s_4 := defaultCEnv "vgetargskeywords" [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, (evalUnOp .addr CVal.null), (CVal.int 0)] s_3.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, a_va] h = s_4.1)))

theorem c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_thm : c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_spec := by unfold c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_spec c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:1497-1520` (`_PyArg_VaParseTupleAndKeywords_SizeT`). -/
def c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_fn : CFunc :=
  { name := "_PyArg_VaParseTupleAndKeywords_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 1497
    lineEnd := 1520
    params := ["args", "keywords", "format", "kwlist", "va"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.binop .and (.binop .ne (.var "keywords") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])))) (.binop .eq (.var "format") (.int 0))) (.binop .eq (.var "kwlist") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 1510)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "lva"), (.var "va")])) (.seq (.callAssign "retval" "vgetargskeywords" [(.var "args"), (.var "keywords"), (.var "format"), (.var "kwlist"), (.unop .addr (.var "lva")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "lva")])) (.ret (.var "retval")))))) }

def c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (o_keywords : Nat) (a_format : CVal) (a_kwlist : CVal) (a_va : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, a_va] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "__builtin_va_copy" [CVal.null, a_va] s_2.2; let s_4 := defaultCEnv "vgetargskeywords" [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, (evalUnOp .addr CVal.null), (CVal.int 0)] s_3.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1))) (evalBinOp .eq a_format (CVal.int 0))) (evalBinOp .eq a_kwlist (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_format, a_kwlist, a_va] h = s_4.1)))

theorem c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_thm : c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_spec := by unfold c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_spec c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:1657-1668` (`find_keyword_str`). -/
def c_Python_getargs_c_find_keyword_str_L1657_fn (fuel : Nat) : CFunc :=
  { name := "find_keyword_str"
    pyFile := "Python/getargs.c"
    lineStart := 1657
    lineEnd := 1668
    params := ["kwnames", "kwstack", "key"]
    body := (.seq (.callAssign "nkwargs" "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkwargs")) (.seq (.seq (.callAssign "kwname" "__cwp_PyTuple_GET_ITEM" [(.var "kwnames"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwname")]), (.binop .shl (.int 1) (.int 28))])])) (.ifElse (.call "PyUnicode_EqualToUTF8" [(.var "kwname"), (.var "key")]) (.ret (.call "__cwp_Py_NewRef" [(.index (.var "kwstack") (.var "i"))])) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_getargs_c_find_keyword_str_L1657_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_kwnames : CVal) (o_kwstack : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_kwnames] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Python_getargs_c_find_keyword_str_L1657_fn (fuel + 2)) [a_kwnames, (CVal.ptr o_kwstack), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_kwnames] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_kwnames, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_EqualToUTF8" [s_2.1, a_key] s_4.2; let s_6 := defaultCEnv "__cwp_Py_NewRef" [(s_5.2.arr o_kwstack 0)] s_5.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_5.1).truthy = true → (callCFuncRet (c_Python_getargs_c_find_keyword_str_L1657_fn (fuel + 2)) [a_kwnames, (CVal.ptr o_kwstack), a_key] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_kwnames] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_kwnames, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_EqualToUTF8" [s_2.1, a_key] s_4.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_5.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Python_getargs_c_find_keyword_str_L1657_fn (fuel + 2)) [a_kwnames, (CVal.ptr o_kwstack), a_key] h = (CVal.int 0))))

theorem c_Python_getargs_c_find_keyword_str_L1657_thm : c_Python_getargs_c_find_keyword_str_L1657_spec := by unfold c_Python_getargs_c_find_keyword_str_L1657_spec c_Python_getargs_c_find_keyword_str_L1657_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2128-2147` (`new_kwtuple`). -/
def c_Python_getargs_c_new_kwtuple_L2128_fn (fuel : Nat) : CFunc :=
  { name := "new_kwtuple"
    pyFile := "Python/getargs.c"
    lineStart := 2128
    lineEnd := 2147
    params := ["keywords", "total", "pos"]
    body := (.seq (.assignLocal "nkw" (.binop .sub (.var "total") (.var "pos"))) (.seq (.callAssign "kwtuple" "PyTuple_New" [(.var "nkw")]) (.seq (.ifElse (.binop .eq (.var "kwtuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "keywords" (.binop .add (.var "keywords") (.var "pos"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkw")) (.seq (.seq (.callAssign "str" "PyUnicode_FromString" [(.index (.var "keywords") (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "kwtuple")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "str"))])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "kwtuple"), (.var "i"), (.var "str")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "kwtuple"))))))) }

def c_Python_getargs_c_new_kwtuple_L2128_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_keywords : Nat) (a_total : CVal) (a_pos : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .sub a_total a_pos)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c_new_kwtuple_L2128_fn (fuel + 2)) [(CVal.ptr o_keywords), a_total, a_pos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .sub a_total a_pos)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_total a_pos))).truthy = false → (callCFuncRet (c_Python_getargs_c_new_kwtuple_L2128_fn (fuel + 2)) [(CVal.ptr o_keywords), a_total, a_pos] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .sub a_total a_pos)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(indexVal s_1.2 (evalBinOp .add (CVal.ptr o_keywords) a_pos) (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_total a_pos))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c_new_kwtuple_L2128_fn (fuel + 2)) [(CVal.ptr o_keywords), a_total, a_pos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .sub a_total a_pos)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(indexVal s_1.2 (evalBinOp .add (CVal.ptr o_keywords) a_pos) (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_total a_pos))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .sub a_total a_pos))).truthy = false → (callCFuncRet (c_Python_getargs_c_new_kwtuple_L2128_fn (fuel + 2)) [(CVal.ptr o_keywords), a_total, a_pos] h = s_1.1)))

theorem c_Python_getargs_c_new_kwtuple_L2128_thm : c_Python_getargs_c_new_kwtuple_L2128_spec := by unfold c_Python_getargs_c_new_kwtuple_L2128_spec c_Python_getargs_c_new_kwtuple_L2128_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2254-2277` (`find_keyword`). -/
def c_Python_getargs_c_find_keyword_L2254_fn (fuel : Nat) : CFunc :=
  { name := "find_keyword"
    pyFile := "Python/getargs.c"
    lineStart := 2254
    lineEnd := 2277
    params := ["kwnames", "kwstack", "key"]
    body := (.seq (.callAssign "nkwargs" "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkwargs")) (.seq (.seq (.callAssign "kwname" "__cwp_PyTuple_GET_ITEM" [(.var "kwnames"), (.var "i")]) (.ifElse (.binop .eq (.var "kwname") (.var "key")) (.ret (.call "__cwp_Py_NewRef" [(.index (.var "kwstack") (.var "i"))])) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkwargs")) (.seq (.seq (.callAssign "kwname" "__cwp_PyTuple_GET_ITEM" [(.var "kwnames"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwname")]), (.binop .shl (.int 1) (.int 28))])])) (.ifElse (.call "_PyUnicode_Equal" [(.var "kwname"), (.var "key")]) (.ret (.call "__cwp_Py_NewRef" [(.index (.var "kwstack") (.var "i"))])) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Python_getargs_c_find_keyword_L2254_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_kwnames : CVal) (o_kwstack : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_kwnames] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Python_getargs_c_find_keyword_L2254_fn (fuel + 2)) [a_kwnames, (CVal.ptr o_kwstack), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_kwnames] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_kwnames, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.arr o_kwstack 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 a_key)).truthy = true → (callCFuncRet (c_Python_getargs_c_find_keyword_L2254_fn (fuel + 2)) [a_kwnames, (CVal.ptr o_kwstack), a_key] h = s_3.1)))

theorem c_Python_getargs_c_find_keyword_L2254_thm : c_Python_getargs_c_find_keyword_L2254_spec := by unfold c_Python_getargs_c_find_keyword_L2254_spec c_Python_getargs_c_find_keyword_L2254_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2495-2513` (`vgetargskeywordsfast`). -/
def c_Python_getargs_c_vgetargskeywordsfast_L2495_fn : CFunc :=
  { name := "vgetargskeywordsfast"
    pyFile := "Python/getargs.c"
    lineStart := 2495
    lineEnd := 2513
    params := ["args", "keywords", "parser", "p_va", "flags"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.binop .and (.binop .ne (.var "keywords") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2505)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "stack" (.field (.var "args") "ob_item")) (.seq (.callAssign "nargs" "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.ret (.call "vgetargskeywordsfast_impl" [(.var "stack"), (.var "nargs"), (.var "keywords"), (.int 0), (.var "parser"), (.var "p_va"), (.var "flags")]))))) }

def c_Python_getargs_c_vgetargskeywordsfast_L2495_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (o_keywords : Nat) (a_parser : CVal) (a_p_va : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1)))).truthy = true → (callCFuncRet c_Python_getargs_c_vgetargskeywordsfast_L2495_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_parser, a_p_va, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_keywords "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "vgetargskeywordsfast_impl" [(s_2.2.fields o_args "ob_item"), (s_2.2.fields o_args "__size__"), (CVal.ptr o_keywords), (CVal.int 0), a_parser, a_p_va, a_flags] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_args) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .and (evalBinOp .ne (CVal.ptr o_keywords) (CVal.int 0)) (evalUnOp .not s_2.1)))).truthy = false → (callCFuncRet c_Python_getargs_c_vgetargskeywordsfast_L2495_fn [(CVal.ptr o_args), (CVal.ptr o_keywords), a_parser, a_p_va, a_flags] h = s_3.1)))

theorem c_Python_getargs_c_vgetargskeywordsfast_L2495_thm : c_Python_getargs_c_vgetargskeywordsfast_L2495_spec := by unfold c_Python_getargs_c_vgetargskeywordsfast_L2495_spec c_Python_getargs_c_vgetargskeywordsfast_L2495_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-descrobject-c-mappingproxy-check-mapping-L1264"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_check_mapping"]
    statement := "mappingproxy_check_mapping satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1264-1275"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_thm },
  { id := "c-wp-Objects-descrobject-c-property-set-name-L1630"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_set_name"]
    statement := "property_set_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1630-1645"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_set_name_L1630_spec
    thm := some ``c_Objects_descrobject_c_property_set_name_L1630_thm },
  { id := "c-wp-Objects-descrobject-c-property-set-name-L1954"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_set__name__"]
    statement := "property_set__name__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1954-1959"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_set__name___L1954_spec
    thm := some ``c_Objects_descrobject_c_property_set__name___L1954_thm },
  { id := "c-wp-Objects-typevarobject-c-caller-L391"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["caller"]
    statement := "caller satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:391-406"
    status := .proven
    prop := ``c_Objects_typevarobject_c_caller_L391_spec
    thm := some ``c_Objects_typevarobject_c_caller_L391_thm },
  { id := "c-wp-Objects-typevarobject-c-contains-typevartuple-L427"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["contains_typevartuple"]
    statement := "contains_typevartuple satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typevarobject.c:427-438"
    status := .proven
    prop := ``c_Objects_typevarobject_c_contains_typevartuple_L427_spec
    thm := some ``c_Objects_typevarobject_c_contains_typevartuple_L427_thm },
  { id := "c-wp-Objects-typevarobject-c-unpack-typevartuples-L441"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["unpack_typevartuples"]
    statement := "unpack_typevartuples satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/typevarobject.c:441-471"
    status := .proven
    prop := ``c_Objects_typevarobject_c_unpack_typevartuples_L441_spec
    thm := some ``c_Objects_typevarobject_c_unpack_typevartuples_L441_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-alloc-L641"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_alloc"]
    statement := "typevar_alloc satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:641-676"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_alloc_L641_spec
    thm := some ``c_Objects_typevarobject_c_typevar_alloc_L641_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspecargs-repr-L1015"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspecargs_repr"]
    statement := "paramspecargs_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1015-1024"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspecargs_repr_L1015_spec
    thm := some ``c_Objects_typevarobject_c_paramspecargs_repr_L1015_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspeckwargs-repr-L1095"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspeckwargs_repr"]
    statement := "paramspeckwargs_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1095-1105"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_spec
    thm := some ``c_Objects_typevarobject_c_paramspeckwargs_repr_L1095_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-alloc-L1290"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_alloc"]
    statement := "paramspec_alloc satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1290-1313"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_alloc_L1290_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_alloc_L1290_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-alloc-L1575"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_alloc"]
    statement := "typevartuple_alloc satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1575-1599"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_alloc_L1575_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_alloc_L1575_thm },
  { id := "c-wp-Objects-typevarobject-c-get-type-param-default-L1866"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["get_type_param_default"]
    statement := "get_type_param_default satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1866-1881"
    status := .proven
    prop := ``c_Objects_typevarobject_c_get_type_param_default_L1866_spec
    thm := some ``c_Objects_typevarobject_c_get_type_param_default_L1866_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-check-type-params-L2019"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_check_type_params"]
    statement := "typealias_check_type_params satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/typevarobject.c:2019-2060"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_check_type_params_L2019_spec
    thm := some ``c_Objects_typevarobject_c_typealias_check_type_params_L2019_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-convert-type-params-L2063"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_convert_type_params"]
    statement := "typealias_convert_type_params satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:2063-2075"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_convert_type_params_L2063_spec
    thm := some ``c_Objects_typevarobject_c_typealias_convert_type_params_L2063_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-alloc-L2078"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_alloc"]
    statement := "typealias_alloc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:2078-2093"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_alloc_L2078_spec
    thm := some ``c_Objects_typevarobject_c_typealias_alloc_L2078_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-NOARGS-L427"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_NOARGS"]
    statement := "method_vectorcall_NOARGS satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/descrobject.c:427-451"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_NOARGS_L427_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-O-L454"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_O"]
    statement := "method_vectorcall_O satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/descrobject.c:454-479"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_O_L454_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_O_L454_thm },
  { id := "c-wp-Objects-descrobject-c-classmethoddescr-call-L491"
    pyFile := "Objects/descrobject.c"
    pyFns := ["classmethoddescr_call"]
    statement := "classmethoddescr_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:491-513"
    status := .proven
    prop := ``c_Objects_descrobject_c_classmethoddescr_call_L491_spec
    thm := some ``c_Objects_descrobject_c_classmethoddescr_call_L491_thm },
  { id := "c-wp-Objects-descrobject-c-wrapperdescr-call-L536"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapperdescr_call"]
    statement := "wrapperdescr_call satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:536-573"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapperdescr_call_L536_spec
    thm := some ``c_Objects_descrobject_c_wrapperdescr_call_L536_thm },
  { id := "c-wp-Objects-descrobject-c-calculate-qualname-L593"
    pyFile := "Objects/descrobject.c"
    pyFns := ["calculate_qualname"]
    statement := "calculate_qualname satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:593-618"
    status := .proven
    prop := ``c_Objects_descrobject_c_calculate_qualname_L593_spec
    thm := some ``c_Objects_descrobject_c_calculate_qualname_L593_thm },
  { id := "c-wp-Objects-descrobject-c-descr-new-L907"
    pyFile := "Objects/descrobject.c"
    pyFns := ["descr_new"]
    statement := "descr_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:907-924"
    status := .proven
    prop := ``c_Objects_descrobject_c_descr_new_L907_spec
    thm := some ``c_Objects_descrobject_c_descr_new_L907_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-get-L1112"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_get"]
    statement := "mappingproxy_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1112-1128"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_get_L1112_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_get_L1112_thm },
  { id := "c-wp-Objects-typevarobject-c-Py-make-typealias-L2258"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_make_typealias"]
    statement := "_Py_make_typealias satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:2258-2275"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_make_typealias_L2258_spec
    thm := some ``c_Objects_typevarobject_c__Py_make_typealias_L2258_thm },
  { id := "c-wp-Objects-typevarobject-c-Py-subscript-generic-L2363"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_subscript_generic"]
    statement := "_Py_subscript_generic satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:2363-2378"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_subscript_generic_L2363_spec
    thm := some ``c_Objects_typevarobject_c__Py_subscript_generic_L2363_thm },
  { id := "c-wp-Objects-typevarobject-c-Py-set-typeparam-default-L2450"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_set_typeparam_default"]
    statement := "_Py_set_typeparam_default satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:2450-2468"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_spec
    thm := some ``c_Objects_typevarobject_c__Py_set_typeparam_default_L2450_thm },
  { id := "c-wp-Python-getargs-c-cleanreturn-L236"
    pyFile := "Python/getargs.c"
    pyFns := ["cleanreturn"]
    statement := "cleanreturn satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Python/getargs.c:236-252"
    status := .proven
    prop := ``c_Python_getargs_c_cleanreturn_L236_spec
    thm := some ``c_Python_getargs_c_cleanreturn_L236_thm },
  { id := "c-wp-Python-getargs-c-convertitem-L632"
    pyFile := "Python/getargs.c"
    pyFns := ["convertitem"]
    statement := "convertitem satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/getargs.c:632-654"
    status := .proven
    prop := ``c_Python_getargs_c_convertitem_L632_spec
    thm := some ``c_Python_getargs_c_convertitem_L632_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTupleAndKeywords-L1422"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_ParseTupleAndKeywords"]
    statement := "PyArg_ParseTupleAndKeywords satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:1422-1443"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_spec
    thm := some ``c_Python_getargs_c_PyArg_ParseTupleAndKeywords_L1422_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTupleAndKeywords-SizeT-L1446"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseTupleAndKeywords_SizeT"]
    statement := "_PyArg_ParseTupleAndKeywords_SizeT satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:1446-1468"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseTupleAndKeywords_SizeT_L1446_thm },
  { id := "c-wp-Python-getargs-c-PyArg-VaParseTupleAndKeywords-L1472"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_VaParseTupleAndKeywords"]
    statement := "PyArg_VaParseTupleAndKeywords satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:1472-1494"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_spec
    thm := some ``c_Python_getargs_c_PyArg_VaParseTupleAndKeywords_L1472_thm },
  { id := "c-wp-Python-getargs-c-PyArg-VaParseTupleAndKeywords-SizeT-L1497"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_VaParseTupleAndKeywords_SizeT"]
    statement := "_PyArg_VaParseTupleAndKeywords_SizeT satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:1497-1520"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_spec
    thm := some ``c_Python_getargs_c__PyArg_VaParseTupleAndKeywords_SizeT_L1497_thm },
  { id := "c-wp-Python-getargs-c-find-keyword-str-L1657"
    pyFile := "Python/getargs.c"
    pyFns := ["find_keyword_str"]
    statement := "find_keyword_str satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/getargs.c:1657-1668"
    status := .proven
    prop := ``c_Python_getargs_c_find_keyword_str_L1657_spec
    thm := some ``c_Python_getargs_c_find_keyword_str_L1657_thm },
  { id := "c-wp-Python-getargs-c-new-kwtuple-L2128"
    pyFile := "Python/getargs.c"
    pyFns := ["new_kwtuple"]
    statement := "new_kwtuple satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/getargs.c:2128-2147"
    status := .proven
    prop := ``c_Python_getargs_c_new_kwtuple_L2128_spec
    thm := some ``c_Python_getargs_c_new_kwtuple_L2128_thm },
  { id := "c-wp-Python-getargs-c-find-keyword-L2254"
    pyFile := "Python/getargs.c"
    pyFns := ["find_keyword"]
    statement := "find_keyword satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/getargs.c:2254-2277"
    status := .proven
    prop := ``c_Python_getargs_c_find_keyword_L2254_spec
    thm := some ``c_Python_getargs_c_find_keyword_L2254_thm },
  { id := "c-wp-Python-getargs-c-vgetargskeywordsfast-L2495"
    pyFile := "Python/getargs.c"
    pyFns := ["vgetargskeywordsfast"]
    statement := "vgetargskeywordsfast satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:2495-2513"
    status := .proven
    prop := ``c_Python_getargs_c_vgetargskeywordsfast_L2495_spec
    thm := some ``c_Python_getargs_c_vgetargskeywordsfast_L2495_thm }
]

end PyLean.CWP.CWave26d
