import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29r

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/abstract.c:236-267` (`PyObject_SetItem`). -/
def c_Objects_abstract_c_PyObject_SetItem_L236_fn : CFunc :=
  { name := "PyObject_SetItem"
    pyFile := "Objects/abstract.c"
    lineStart := 236
    lineEnd := 267
    params := ["o", "key", "value"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "o") (.int 0)) (.binop .eq (.var "key") (.int 0))) (.binop .eq (.var "value") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "mp_ass_subscript")) (.seq (.callAssign "res" "mp_ass_subscript" [(.var "o"), (.var "key"), (.var "value")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") (.ifElse (.call "_PyIndex_Check" [(.var "key")]) (.seq (.callAssign "key_value" "PyNumber_AsSsize_t" [(.var "key"), (.var "PyExc_IndexError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "key_value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PySequence_SetItem" [(.var "o"), (.var "key_value"), (.var "value")])))) (.ifElse (.field (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") "sq_ass_item") (.seq (.exprStmt (.call "type_error" [(.str "sequence index must be integer, not '%.200s'"), (.var "key")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.exprStmt (.call "type_error" [(.str "'%.200s' object does not support item assignment"), (.var "o")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Objects_abstract_c_PyObject_SetItem_L236_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_o (CVal.int 0)) (evalBinOp .eq a_key (CVal.int 0))) (evalBinOp .eq a_value (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_SetItem_L236_fn [a_o, a_key, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "mp_ass_subscript" [a_o, a_key, a_value] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_o (CVal.int 0)) (evalBinOp .eq a_key (CVal.int 0))) (evalBinOp .eq a_value (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_SetItem_L236_fn [a_o, a_key, a_value] h = s_2.1)))

theorem c_Objects_abstract_c_PyObject_SetItem_L236_thm : c_Objects_abstract_c_PyObject_SetItem_L236_spec := by unfold c_Objects_abstract_c_PyObject_SetItem_L236_spec c_Objects_abstract_c_PyObject_SetItem_L236_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:270-301` (`PyObject_DelItem`). -/
def c_Objects_abstract_c_PyObject_DelItem_L270_fn : CFunc :=
  { name := "PyObject_DelItem"
    pyFile := "Objects/abstract.c"
    lineStart := 270
    lineEnd := 301
    params := ["o", "key"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "o") (.int 0)) (.binop .eq (.var "key") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "mp_ass_subscript")) (.seq (.callAssign "res" "mp_ass_subscript" [(.var "o"), (.var "key"), (.int 0)]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") (.ifElse (.call "_PyIndex_Check" [(.var "key")]) (.seq (.callAssign "key_value" "PyNumber_AsSsize_t" [(.var "key"), (.var "PyExc_IndexError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "key_value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PySequence_DelItem" [(.var "o"), (.var "key_value")])))) (.ifElse (.field (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") "sq_ass_item") (.seq (.exprStmt (.call "type_error" [(.str "sequence index must be integer, not '%.200s'"), (.var "key")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.exprStmt (.call "type_error" [(.str "'%.200s' object does not support item deletion"), (.var "o")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Objects_abstract_c_PyObject_DelItem_L270_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal),
    (((evalBinOp .or (evalBinOp .eq a_o (CVal.int 0)) (evalBinOp .eq a_key (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_DelItem_L270_fn [a_o, a_key] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "mp_ass_subscript" [a_o, a_key, (CVal.int 0)] s_1.2; (((evalBinOp .or (evalBinOp .eq a_o (CVal.int 0)) (evalBinOp .eq a_key (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_DelItem_L270_fn [a_o, a_key] h = s_2.1)))

theorem c_Objects_abstract_c_PyObject_DelItem_L270_thm : c_Objects_abstract_c_PyObject_DelItem_L270_spec := by unfold c_Objects_abstract_c_PyObject_DelItem_L270_spec c_Objects_abstract_c_PyObject_DelItem_L270_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:592-624` (`PyBuffer_SizeFromFormat`). -/
def c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_fn : CFunc :=
  { name := "PyBuffer_SizeFromFormat"
    pyFile := "Objects/abstract.c"
    lineStart := 592
    lineEnd := 624
    params := ["format"]
    body := (.seq (.assignLocal "calcsize" (.int 0)) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "fmt" (.int 0)) (.seq (.assignLocal "itemsize" (.unop .neg (.int 1))) (.seq (.callAssign "calcsize" "PyImport_ImportModuleAttrString" [(.str "struct"), (.str "calcsize")]) (.seq (.ifElse (.binop .eq (.var "calcsize") (.int 0)) .nop .nop) (.seq (.callAssign "fmt" "PyUnicode_FromString" [(.var "format")]) (.seq (.ifElse (.binop .eq (.var "fmt") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_CallFunctionObjArgs" [(.var "calcsize"), (.var "fmt"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) .nop .nop) (.seq (.callAssign "itemsize" "PyLong_AsSsize_t" [(.var "res")]) (.seq (.ifElse (.binop .lt (.var "itemsize") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "calcsize")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "fmt")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "itemsize"))))))))))))))))) }

def c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "struct"), (CVal.str "calcsize")] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_format] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunctionObjArgs" [s_1.1, s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyLong_AsSsize_t" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_fn [a_format] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "struct"), (CVal.str "calcsize")] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_format] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunctionObjArgs" [s_1.1, s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyLong_AsSsize_t" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_fn [a_format] h = s_4.1)))

theorem c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_thm : c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_spec := by unfold c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_spec c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:627-677` (`PyBuffer_FromContiguous`). -/
def c_Objects_abstract_c_PyBuffer_FromContiguous_L627_fn (fuel : Nat) : CFunc :=
  { name := "PyBuffer_FromContiguous"
    pyFile := "Objects/abstract.c"
    lineStart := 627
    lineEnd := 677
    params := ["view", "buf", "len", "order"]
    body := (.seq (.ifElse (.binop .gt (.var "len") (.field (.var "view") "len")) (.assignLocal "len" (.field (.var "view") "len")) .nop) (.seq (.ifElse (.call "PyBuffer_IsContiguous" [(.var "view"), (.var "order")]) (.seq (.exprStmt (.call "memcpy" [(.field (.var "view") "buf"), (.var "buf"), (.var "len")])) (.ret (.int 0))) .nop) (.seq (.callAssign "indices" "PyMem_Malloc" [(.binop .mul (.opaque "sizeof_Py_ssize_t" []) (.field (.var "view") "ndim"))]) (.seq (.ifElse (.binop .eq (.var "indices") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "k" (.int 0)) (.whileLoop fuel (.binop .lt (.var "k") (.field (.var "view") "ndim")) (.seq (.assignIndex (.var "indices") (.var "k") (.int 0)) (.assignLocal "k" (.binop .add (.var "k") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "order") (.int 70)) (.assignLocal "addone" (.var "_Py_add_one_to_index_F")) (.assignLocal "addone" (.var "_Py_add_one_to_index_C"))) (.seq (.assignLocal "src" (.var "buf")) (.seq (.assignLocal "elements" (.binop .div (.var "len") (.field (.var "view") "itemsize"))) (.seq (.whileLoop fuel (.binop .sub (.var "elements") (.int 1)) (.seq (.callAssign "ptr" "PyBuffer_GetPointer" [(.var "view"), (.var "indices")]) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.var "src"), (.field (.var "view") "itemsize")])) (.seq (.assignLocal "src" (.binop .add (.var "src") (.field (.var "view") "itemsize"))) (.exprStmt (.call "addone" [(.field (.var "view") "ndim"), (.var "indices"), (.field (.var "view") "shape")])))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "indices")])) (.ret (.int 0)))))))))))) }

def c_Objects_abstract_c_PyBuffer_FromContiguous_L627_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_view : Nat) (a_buf : CVal) (a_len : CVal) (a_order : CVal),
    (let s_1 := defaultCEnv "PyBuffer_IsContiguous" [(CVal.ptr o_view), a_order] h; (((evalBinOp .gt a_len (h.fields o_view "len"))).truthy = true → (s_1.1).truthy = true → (callCFuncRet (c_Objects_abstract_c_PyBuffer_FromContiguous_L627_fn (fuel + 2)) [(CVal.ptr o_view), a_buf, a_len, a_order] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBuffer_IsContiguous" [(CVal.ptr o_view), a_order] h; (((evalBinOp .gt a_len (h.fields o_view "len"))).truthy = false → (s_1.1).truthy = true → (callCFuncRet (c_Objects_abstract_c_PyBuffer_FromContiguous_L627_fn (fuel + 2)) [(CVal.ptr o_view), a_buf, a_len, a_order] h = (CVal.int 0))))

theorem c_Objects_abstract_c_PyBuffer_FromContiguous_L627_thm : c_Objects_abstract_c_PyBuffer_FromContiguous_L627_spec := by unfold c_Objects_abstract_c_PyBuffer_FromContiguous_L627_spec c_Objects_abstract_c_PyBuffer_FromContiguous_L627_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:774-814` (`PyBuffer_FillInfo`). -/
def c_Objects_abstract_c_PyBuffer_FillInfo_L774_fn : CFunc :=
  { name := "PyBuffer_FillInfo"
    pyFile := "Objects/abstract.c"
    lineStart := 774
    lineEnd := 814
    params := ["view", "obj", "buf", "len", "readonly", "flags"]
    body := (.seq (.ifElse (.binop .eq (.var "view") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_BufferError"), (.str "PyBuffer_FillInfo: view==NULL argument is obsolete")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "flags") (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.var "flags") (.int 256)) (.binop .eq (.var "flags") (.int 512))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/abstract.c"), (.int 785)])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .and (.binop .eq (.binop .band (.var "flags") (.int 1)) (.int 1)) (.binop .eq (.var "readonly") (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_BufferError"), (.str "Object is not writable.")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.assignField (.var "view") "obj" (.call "_Py_XNewRef" [(.var "obj")])) (.seq (.assignField (.var "view") "buf" (.var "buf")) (.seq (.assignField (.var "view") "len" (.var "len")) (.seq (.assignField (.var "view") "readonly" (.var "readonly")) (.seq (.assignField (.var "view") "itemsize" (.int 1)) (.seq (.assignField (.var "view") "format" (.int 0)) (.seq (.ifElse (.binop .eq (.binop .band (.var "flags") (.int 4)) (.int 4)) (.assignField (.var "view") "format" (.str "B")) .nop) (.seq (.assignField (.var "view") "ndim" (.int 1)) (.seq (.assignField (.var "view") "shape" (.int 0)) (.seq (.ifElse (.binop .eq (.binop .band (.var "flags") (.int 8)) (.int 8)) (.assignField (.var "view") "shape" (.unop .addr (.field (.var "view") "len"))) .nop) (.seq (.assignField (.var "view") "strides" (.int 0)) (.seq (.ifElse (.binop .eq (.binop .band (.var "flags") (.binop .bor (.int 16) (.int 8))) (.binop .bor (.int 16) (.int 8))) (.assignField (.var "view") "strides" (.unop .addr (.field (.var "view") "itemsize"))) .nop) (.seq (.assignField (.var "view") "suboffsets" (.int 0)) (.seq (.assignField (.var "view") "internal" (.int 0)) (.ret (.int 0)))))))))))))))))) }

def c_Objects_abstract_c_PyBuffer_FillInfo_L774_spec : Prop :=
  ∀ (h : CHeap) (o_view : Nat) (a_obj : CVal) (a_buf : CVal) (a_len : CVal) (a_readonly : CVal) (a_flags : CVal),
    (((evalBinOp .eq (CVal.ptr o_view) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyBuffer_FillInfo_L774_fn [(CVal.ptr o_view), a_obj, a_buf, a_len, a_readonly, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyBuffer_FillInfo_L774_fn [(CVal.ptr o_view), a_obj, a_buf, a_len, a_readonly, a_flags] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_view) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_flags (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_flags (CVal.int 256)) (evalBinOp .eq a_flags (CVal.int 512)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyBuffer_FillInfo_L774_fn [(CVal.ptr o_view), a_obj, a_buf, a_len, a_readonly, a_flags] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_abstract_c_PyBuffer_FillInfo_L774_thm : c_Objects_abstract_c_PyBuffer_FillInfo_L774_spec := by unfold c_Objects_abstract_c_PyBuffer_FillInfo_L774_spec c_Objects_abstract_c_PyBuffer_FillInfo_L774_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:853-909` (`PyObject_Format`). -/
def c_Objects_abstract_c_PyObject_Format_L853_fn : CFunc :=
  { name := "PyObject_Format"
    pyFile := "Objects/abstract.c"
    lineStart := 853
    lineEnd := 909
    params := ["obj", "format_spec"]
    body := (.seq (.assignLocal "empty" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "format_spec") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "format_spec")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "Format specifier must be a string, not %.200s"), (.field (.call "_Py_TYPE_impl" [(.var "format_spec")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "format_spec") (.int 0)) (.binop .eq (.call "PyUnicode_GET_LENGTH" [(.var "format_spec")]) (.int 0))) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyUnicode_Type"))]) (.ret (.call "_Py_NewRef" [(.var "obj")])) .nop) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.call "PyObject_Str" [(.var "obj")])) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "format_spec") (.int 0)) (.seq (.callAssign "empty" "Py_GetConstant" [(.int 7)]) (.assignLocal "format_spec" (.var "empty"))) .nop) (.seq (.callAssign "meth" "_PyObject_LookupSpecial" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__format__" []))]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "Type %.100s doesn't define __format__"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) .nop)) .nop) (.seq (.callAssign "result" "PyObject_CallOneArg" [(.var "meth"), (.var "format_spec")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "meth")])) (.seq (.ifElse (.binop .and (.var "result") (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__format__() must return a str, not %T"), (.var "obj"), (.var "result")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "empty")])) (.ret (.var "result"))))))))))))) }

def c_Objects_abstract_c_PyObject_Format_L853_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_format_spec : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_format_spec] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .and (evalBinOp .ne a_format_spec (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_Format_L853_fn [a_obj, a_format_spec] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyObject_Format_L853_fn [a_obj, a_format_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_format_spec] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [a_obj] s_4.2; (((evalBinOp .and (evalBinOp .ne a_format_spec (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_format_spec (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_Format_L853_fn [a_obj, a_format_spec] h = s_5.1)))

theorem c_Objects_abstract_c_PyObject_Format_L853_thm : c_Objects_abstract_c_PyObject_Format_L853_spec := by unfold c_Objects_abstract_c_PyObject_Format_L853_spec c_Objects_abstract_c_PyObject_Format_L853_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1030-1121` (`ternary_op`). -/
def c_Objects_abstract_c_ternary_op_L1030_fn : CFunc :=
  { name := "ternary_op"
    pyFile := "Objects/abstract.c"
    lineStart := 1030
    lineEnd := 1121
    params := ["v", "w", "z", "op_slot", "op_name"]
    body := (.seq (.assignLocal "mv" (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_as_number")) (.seq (.assignLocal "mw" (.field (.call "_Py_TYPE_impl" [(.var "w")]) "tp_as_number")) (.seq (.ifElse (.binop .ne (.var "mv") (.int 0)) (.assignLocal "slotv" (.unop .deref (.unop .addr (.index (.var "mv") (.var "op_slot"))))) (.assignLocal "slotv" (.int 0))) (.seq (.ifElse (.binop .and (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "w"), (.call "_Py_TYPE_impl" [(.var "v")])])) (.binop .ne (.var "mw") (.int 0))) (.seq (.assignLocal "slotw" (.unop .deref (.unop .addr (.index (.var "mw") (.var "op_slot"))))) (.ifElse (.binop .eq (.var "slotw") (.var "slotv")) (.assignLocal "slotw" (.int 0)) .nop)) (.assignLocal "slotw" (.int 0))) (.seq (.ifElse (.var "slotv") (.seq (.ifElse (.binop .and (.var "slotw") (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "w")]), (.call "_Py_TYPE_impl" [(.var "v")])])) (.seq (.callAssign "x" "slotw" [(.var "v"), (.var "w"), (.var "z")]) (.seq (.ifElse (.binop .ne (.var "x") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "x")) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "x")])) (.assignLocal "slotw" (.int 0))))) .nop) (.seq (.callAssign "x" "slotv" [(.var "v"), (.var "w"), (.var "z")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "x") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "x")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "x")])))))) .nop) (.seq (.ifElse (.var "slotw") (.seq (.callAssign "x" "slotw" [(.var "v"), (.var "w"), (.var "z")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "x") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "x")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "x")]))))) .nop) (.seq (.assignLocal "mz" (.field (.call "_Py_TYPE_impl" [(.var "z")]) "tp_as_number")) (.seq (.ifElse (.binop .ne (.var "mz") (.int 0)) (.seq (.assignLocal "slotz" (.unop .deref (.unop .addr (.index (.var "mz") (.var "op_slot"))))) (.seq (.ifElse (.binop .or (.binop .eq (.var "slotz") (.var "slotv")) (.binop .eq (.var "slotz") (.var "slotw"))) (.assignLocal "slotz" (.int 0)) .nop) (.ifElse (.var "slotz") (.seq (.callAssign "x" "slotz" [(.var "v"), (.var "w"), (.var "z")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "x") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "x")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "x")]))))) .nop))) .nop) (.seq (.ifElse (.binop .eq (.var "z") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unsupported operand type(s) for %.100s: '%.100s' and '%.100s'"), (.var "op_name"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "w")]) "tp_name")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unsupported operand type(s) for %.100s: '%.100s', '%.100s', '%.100s'"), (.var "op_name"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "w")]) "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "z")]) "tp_name")]))) (.ret (.int 0))))))))))) }

def c_Objects_abstract_c_ternary_op_L1030_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (a_z : CVal) (i_op_slot : Int) (a_op_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_w] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_w] s_4.2; let s_6 := defaultCEnv "_Py_TYPE_impl" [a_v] s_5.2; let s_7 := defaultCEnv "PyType_IsSubtype" [s_5.1, s_6.1] s_6.2; let s_8 := defaultCEnv "slotw" [a_v, a_w, a_z] s_7.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_as_number") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalUnOp .not s_4.1) (evalBinOp .ne (fieldVal s_2.2 s_2.1 "tp_as_number") (CVal.int 0)))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (indexVal s_4.2 (fieldVal s_2.2 s_2.1 "tp_as_number") (CVal.int i_op_slot)))) (evalUnOp .deref (evalUnOp .addr (indexVal s_2.2 (fieldVal s_1.2 s_1.1 "tp_as_number") (CVal.int i_op_slot)))))).truthy = true → ((evalUnOp .deref (evalUnOp .addr (indexVal s_2.2 (fieldVal s_1.2 s_1.1 "tp_as_number") (CVal.int i_op_slot))))).truthy = true → ((evalBinOp .and (CVal.int 0) s_7.1)).truthy = true → ((evalBinOp .ne s_8.1 (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_abstract_c_ternary_op_L1030_fn [a_v, a_w, a_z, (CVal.int i_op_slot), a_op_name] h = s_8.1)))

theorem c_Objects_abstract_c_ternary_op_L1030_thm : c_Objects_abstract_c_ternary_op_L1030_spec := by unfold c_Objects_abstract_c_ternary_op_L1030_spec c_Objects_abstract_c_ternary_op_L1030_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1410-1449` (`_PyNumber_Index`). -/
def c_Objects_abstract_c__PyNumber_Index_L1410_fn : CFunc :=
  { name := "_PyNumber_Index"
    pyFile := "Objects/abstract.c"
    lineStart := 1410
    lineEnd := 1449
    params := ["item"]
    body := (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "item")]), (.binop .shl (.int 1) (.int 24))]) (.ret (.call "_Py_NewRef" [(.var "item")])) .nop) (.seq (.ifElse (.unop .not (.call "_PyIndex_Check" [(.var "item")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.200s' object cannot be interpreted as an integer"), (.field (.call "_Py_TYPE_impl" [(.var "item")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "nb_index" [(.var "item")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.unop .not (.var "result")) (.call "_Py_IS_TYPE_impl" [(.var "result"), (.unop .addr (.var "PyLong_Type"))])) (.ret (.var "result")) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__index__() must return an int, not %T"), (.var "item"), (.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "%T.__index__() must return an int, not %T.  The ability to return an instance of"), (.var "item"), (.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))) }

def c_Objects_abstract_c__PyNumber_Index_L1410_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_item (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c__PyNumber_Index_L1410_fn [a_item] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_item] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_item] s_2.2; (((evalBinOp .eq a_item (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_abstract_c__PyNumber_Index_L1410_fn [a_item] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_item] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyIndex_Check" [a_item] s_2.2; (((evalBinOp .eq a_item (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_abstract_c__PyNumber_Index_L1410_fn [a_item] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c__PyNumber_Index_L1410_fn [a_item] h = (CVal.int 0))))

theorem c_Objects_abstract_c__PyNumber_Index_L1410_thm : c_Objects_abstract_c__PyNumber_Index_L1410_spec := by unfold c_Objects_abstract_c__PyNumber_Index_L1410_spec c_Objects_abstract_c__PyNumber_Index_L1410_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1519-1599` (`PyNumber_Long`). -/
def c_Objects_abstract_c_PyNumber_Long_L1519_fn : CFunc :=
  { name := "PyNumber_Long"
    pyFile := "Objects/abstract.c"
    lineStart := 1519
    lineEnd := 1599
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.call "_Py_NewRef" [(.var "o")])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_number")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "nb_int")) (.seq (.callAssign "result" "nb_int" [(.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.unop .not (.var "result")) (.call "_Py_IS_TYPE_impl" [(.var "result"), (.unop .addr (.var "PyLong_Type"))])) (.ret (.var "result")) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__int__() must return an int, not %T"), (.var "o"), (.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "%T.__int__() must return an int, not %T.  The ability to return an instance of a"), (.var "o"), (.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_PyLong_Copy" [(.var "result")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.ret (.var "result")))))))) .nop) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "nb_index")) (.ret (.call "PyNumber_Index" [(.var "o")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "o")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "PyLong_FromUnicodeObject" [(.var "o"), (.int 10)])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "o")]), (.binop .shl (.int 1) (.int 27))]) (.ret (.call "_PyLong_FromBytes" [(.call "PyBytes_AS_STRING" [(.var "o")]), (.call "PyBytes_GET_SIZE" [(.var "o")]), (.int 10)])) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "o"), (.unop .addr (.var "PyByteArray_Type"))]) (.ret (.call "_PyLong_FromBytes" [(.call "PyByteArray_AS_STRING" [(.var "o")]), (.call "PyByteArray_GET_SIZE" [(.var "o")]), (.int 10)])) .nop) (.seq (.ifElse (.binop .eq (.call "PyObject_GetBuffer" [(.var "o"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.seq (.callAssign "bytes" "PyBytes_FromStringAndSize" [(.field (.var "view") "buf"), (.field (.var "view") "len")]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "_PyLong_FromBytes" [(.call "PyBytes_AS_STRING" [(.var "bytes")]), (.call "PyBytes_GET_SIZE" [(.var "bytes")]), (.int 10)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.var "result"))))))) .nop) (.ret (.call "type_error" [(.str "int() argument must be a string, a bytes-like object or a real number, not '%.20"), (.var "o")]))))))))))) }

def c_Objects_abstract_c_PyNumber_Long_L1519_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Long_L1519_fn [a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [a_o] s_1.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Long_L1519_fn [a_o] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_o] s_1.2; let s_3 := defaultCEnv "nb_int" [a_o] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "tp_as_number") (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "tp_as_number") "nb_int"))).truthy = true → ((evalBinOp .or (evalUnOp .not s_3.1) s_4.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Long_L1519_fn [a_o] h = s_3.1)))

theorem c_Objects_abstract_c_PyNumber_Long_L1519_thm : c_Objects_abstract_c_PyNumber_Long_L1519_spec := by unfold c_Objects_abstract_c_PyNumber_Long_L1519_spec c_Objects_abstract_c_PyNumber_Long_L1519_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1602-1658` (`PyNumber_Float`). -/
def c_Objects_abstract_c_PyNumber_Float_L1602_fn : CFunc :=
  { name := "PyNumber_Float"
    pyFile := "Objects/abstract.c"
    lineStart := 1602
    lineEnd := 1658
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyFloat_Type"))]) (.ret (.call "_Py_NewRef" [(.var "o")])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_number")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "nb_float")) (.seq (.callAssign "res" "nb_float" [(.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.unop .not (.var "res")) (.call "_Py_IS_TYPE_impl" [(.var "res"), (.unop .addr (.var "PyFloat_Type"))])) (.ret (.var "res")) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "res"), (.unop .addr (.var "PyFloat_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__float__() must return a float, not %T"), (.var "o"), (.var "res")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "%T.__float__() must return a float, not %T.  The ability to return an instance o"), (.var "o"), (.var "res")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0))) .nop) (.seq (.callAssign "val" "PyFloat_AS_DOUBLE" [(.var "res")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.call "PyFloat_FromDouble" [(.var "val")]))))))))) .nop) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "nb_index")) (.seq (.callAssign "res" "_PyNumber_Index" [(.var "o")]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.int 0)) .nop) (.seq (.callAssign "val" "PyLong_AsDouble" [(.var "res")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyFloat_FromDouble" [(.var "val")]))))))) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "o"), (.unop .addr (.var "PyFloat_Type"))]) (.ret (.call "PyFloat_FromDouble" [(.call "PyFloat_AS_DOUBLE" [(.var "o")])])) .nop) (.ret (.call "PyFloat_FromString" [(.var "o")])))))))) }

def c_Objects_abstract_c_PyNumber_Float_L1602_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Float_L1602_fn [a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [a_o] s_1.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Float_L1602_fn [a_o] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_o] s_1.2; let s_3 := defaultCEnv "nb_float" [a_o] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "tp_as_number") (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "tp_as_number") "nb_float"))).truthy = true → ((evalBinOp .or (evalUnOp .not s_3.1) s_4.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Float_L1602_fn [a_o] h = s_3.1)))

theorem c_Objects_abstract_c_PyNumber_Float_L1602_thm : c_Objects_abstract_c_PyNumber_Float_L1602_spec := by unfold c_Objects_abstract_c_PyNumber_Float_L1602_spec c_Objects_abstract_c_PyNumber_Float_L1602_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1778-1804` (`PySequence_InPlaceConcat`). -/
def c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_fn : CFunc :=
  { name := "PySequence_InPlaceConcat"
    pyFile := "Objects/abstract.c"
    lineStart := 1778
    lineEnd := 1804
    params := ["s", "o"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "s") (.int 0)) (.binop .eq (.var "o") (.int 0))) (.ret (.call "null_error" [])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_inplace_concat")) (.seq (.callAssign "res" "sq_inplace_concat" [(.var "s"), (.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_concat")) (.seq (.callAssign "res" "sq_concat" [(.var "s"), (.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .and (.call "PySequence_Check" [(.var "s")]) (.call "PySequence_Check" [(.var "o")])) (.seq (.callAssign "result" "binary_iop1" [(.var "s"), (.var "o"), (.opaque "OffsetOfExpr" []), (.opaque "OffsetOfExpr" []), (.str "+=")]) (.seq (.ifElse (.binop .ne (.var "result") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "result")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "result")])))) .nop) (.ret (.call "type_error" [(.str "'%.200s' object can't be concatenated"), (.var "s")]))))))) }

def c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_fn [a_s, a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "sq_inplace_concat" [a_s, a_o] s_1.2; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_inplace_concat"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_fn [a_s, a_o] h = s_2.1)))

theorem c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_thm : c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_spec := by unfold c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_spec c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1807-1838` (`PySequence_InPlaceRepeat`). -/
def c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_fn : CFunc :=
  { name := "PySequence_InPlaceRepeat"
    pyFile := "Objects/abstract.c"
    lineStart := 1807
    lineEnd := 1838
    params := ["o", "count"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_inplace_repeat")) (.seq (.callAssign "res" "sq_inplace_repeat" [(.var "o"), (.var "count")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_repeat")) (.seq (.callAssign "res" "sq_repeat" [(.var "o"), (.var "count")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.call "PySequence_Check" [(.var "o")]) (.seq (.callAssign "n" "PyLong_FromSsize_t" [(.var "count")]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "binary_iop1" [(.var "o"), (.var "n"), (.opaque "OffsetOfExpr" []), (.opaque "OffsetOfExpr" []), (.str "*=")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "n")])) (.seq (.ifElse (.binop .ne (.var "result") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "result")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "result")]))))))) .nop) (.ret (.call "type_error" [(.str "'%.200s' object can't be repeated"), (.var "o")]))))))) }

def c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_count : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_fn [a_o, a_count] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "sq_inplace_repeat" [a_o, a_count] s_1.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_inplace_repeat"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_fn [a_o, a_count] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "sq_repeat" [a_o, a_count] s_1.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_inplace_repeat"))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_fn [a_o, a_count] h = s_2.1)))

theorem c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_thm : c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_spec := by unfold c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_spec c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2732-2788` (`object_issubclass`). -/
def c_Objects_abstract_c_object_issubclass_L2732_fn (fuel : Nat) : CFunc :=
  { name := "object_issubclass"
    pyFile := "Objects/abstract.c"
    lineStart := 2732
    lineEnd := 2788
    params := ["tstate", "derived", "cls"]
    body := (.seq (.ifElse (.call "PyType_CheckExact" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "derived") (.var "cls")) (.ret (.int 1)) .nop) (.ret (.call "recursive_issubclass" [(.var "derived"), (.var "cls")]))) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "cls"), (.unop .addr (.var "_PyUnion_Type"))]) (.callAssign "cls" "_Py_union_args" [(.var "cls")]) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cls")]), (.binop .shl (.int 1) (.int 26))]) (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " in __subclasscheck__")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "cls")]) (.seq (.assignLocal "r" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "item" (.index (.field (.var "cls") "ob_item") (.var "i"))) (.seq (.callAssign "r" "object_issubclass" [(.var "tstate"), (.var "derived"), (.var "item")]) (.ifElse (.binop .ne (.var "r") (.int 0)) .nop .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "r"))))))) .nop) (.seq (.callAssign "checker" "_PyObject_LookupSpecial" [(.var "cls"), (.unop .addr (.opaque "_Py_ID:__subclasscheck__" []))]) (.seq (.ifElse (.binop .ne (.var "checker") (.int 0)) (.seq (.assignLocal "ok" (.unop .neg (.int 1))) (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " in __subclasscheck__")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "checker")])) (.ret (.var "ok"))) .nop) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.var "checker"), (.var "derived")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "checker")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.callAssign "ok" "PyObject_IsTrue" [(.var "res")]) (.exprStmt (.call "Py_DECREF" [(.var "res")]))) .nop) (.ret (.var "ok")))))))) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.call "recursive_issubclass" [(.var "derived"), (.var "cls")]))))))) }

def c_Objects_abstract_c_object_issubclass_L2732_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (a_derived : CVal) (o_cls : Nat),
    (let s_1 := defaultCEnv "PyType_CheckExact" [(CVal.ptr o_cls)] h; ((s_1.1).truthy = true → ((evalBinOp .eq a_derived (CVal.ptr o_cls))).truthy = true → (callCFuncRet (c_Objects_abstract_c_object_issubclass_L2732_fn (fuel + 2)) [a_tstate, a_derived, (CVal.ptr o_cls)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyType_CheckExact" [(CVal.ptr o_cls)] h; let s_2 := defaultCEnv "recursive_issubclass" [a_derived, (CVal.ptr o_cls)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq a_derived (CVal.ptr o_cls))).truthy = false → (callCFuncRet (c_Objects_abstract_c_object_issubclass_L2732_fn (fuel + 2)) [a_tstate, a_derived, (CVal.ptr o_cls)] h = s_2.1)))

theorem c_Objects_abstract_c_object_issubclass_L2732_thm : c_Objects_abstract_c_object_issubclass_L2732_spec := by unfold c_Objects_abstract_c_object_issubclass_L2732_spec c_Objects_abstract_c_object_issubclass_L2732_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2931-2953` (`PyIter_Send`). -/
def c_Objects_abstract_c_PyIter_Send_L2931_fn : CFunc :=
  { name := "PyIter_Send"
    pyFile := "Objects/abstract.c"
    lineStart := 2931
    lineEnd := 2953
    params := ["iter", "arg", "result"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "iter")]) "tp_as_async") (.field (.field (.call "_Py_TYPE_impl" [(.var "iter")]) "tp_as_async") "am_send")) (.seq (.callAssign "res" "am_send" [(.var "iter"), (.var "arg"), (.var "result")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.call "PyIter_Check" [(.var "iter")])) (.exprStmt (.call "tp_iternext" [(.var "iter")])) (.exprStmt (.call "PyObject_CallMethodOneArg" [(.var "iter"), (.unop .addr (.opaque "_Py_ID:send" [])), (.var "arg")]))) (.seq (.ifElse (.binop .ne (.unop .deref (.var "result")) (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .eq (.call "_PyGen_FetchStopIterationValue" [(.var "result")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int (-1))))))))) }

def c_Objects_abstract_c_PyIter_Send_L2931_spec : Prop :=
  ∀ (h : CHeap) (a_iter : CVal) (a_arg : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_iter] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_iter] s_1.2; let s_3 := defaultCEnv "am_send" [a_iter, a_arg, a_result] s_2.2; (((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_async") (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "tp_as_async") "am_send"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyIter_Send_L2931_fn [a_iter, a_arg, a_result] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_iter] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_iter] s_1.2; let s_3 := defaultCEnv "PyIter_Check" [a_iter] s_2.2; (((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_async") (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "tp_as_async") "am_send"))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_arg (evalUnOp .addr (CVal.opaque "Py_None" []))) s_3.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyIter_Send_L2931_fn [a_iter, a_arg, a_result] h = (CVal.int 1))))

theorem c_Objects_abstract_c_PyIter_Send_L2931_thm : c_Objects_abstract_c_PyIter_Send_L2931_spec := by unfold c_Objects_abstract_c_PyIter_Send_L2931_spec c_Objects_abstract_c_PyIter_Send_L2931_fn; c_wp_loop

/-- Mirror of `Objects/bytearrayobject.c:356-390` (`PyByteArray_Concat`). -/
def c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_fn : CFunc :=
  { name := "PyByteArray_Concat"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 356
    lineEnd := 390
    params := ["a", "b"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignField (.var "va") "len" (.unop .neg (.int 1))) (.seq (.assignField (.var "vb") "len" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .or (.binop .ne (.call "PyObject_GetBuffer" [(.var "a"), (.unop .addr (.var "va")), (.int 0)]) (.int 0)) (.binop .ne (.call "PyObject_GetBuffer" [(.var "b"), (.unop .addr (.var "vb")), (.int 0)]) (.int 0))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can't concat %.100s to %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "b")]) "tp_name"), (.field (.call "__cwp_Py_TYPE" [(.var "a")]) "tp_name")])) .nop) (.seq (.ifElse (.binop .gt (.field (.var "va") "len") (.binop .sub (.binop .sub (.int 9223372036854775807) (.binop .add (.opaque "OffsetOfExpr" []) (.int 1))) (.field (.var "vb") "len"))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "result" "PyByteArray_FromStringAndSize" [(.int 0), (.binop .add (.field (.var "va") "len") (.field (.var "vb") "len"))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "result") (.int 0)) (.binop .ne (.field (.var "result") "ob_bytes") (.int 0))) (.seq (.exprStmt (.call "memcpy" [(.field (.var "result") "ob_bytes"), (.field (.var "va") "buf"), (.field (.var "va") "len")])) (.exprStmt (.call "memcpy" [(.binop .add (.field (.var "result") "ob_bytes") (.field (.var "va") "len")), (.field (.var "vb") "buf"), (.field (.var "vb") "len")]))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "va") "len") (.unop .neg (.int 1))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "va"))])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "vb") "len") (.unop .neg (.int 1))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "vb"))])) .nop) (.ret (.var "result"))))))))))) }

def c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat),
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_a), (evalUnOp .addr CVal.null), (CVal.int 0)] (setFieldVal (setFieldVal h CVal.null "len" (evalUnOp .neg (CVal.int 1))) CVal.null "len" (evalUnOp .neg (CVal.int 1))); let s_2 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_b), (evalUnOp .addr CVal.null), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "can't concat %.100s to %.100s"), (fieldVal s_2.2 (s_2.2.fields o_b "__type__") "tp_name"), (fieldVal s_2.2 (s_2.2.fields o_a "__type__") "tp_name")] s_2.2; let s_4 := defaultCEnv "PyByteArray_FromStringAndSize" [(CVal.int 0), (evalBinOp .add (fieldVal (s_3.2.setExc (some "MemoryError")) CVal.null "len") (fieldVal (s_3.2.setExc (some "MemoryError")) CVal.null "len"))] (s_3.2.setExc (some "MemoryError")); (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (CVal.int 0)))).truthy = true → ((evalBinOp .gt (fieldVal s_3.2 CVal.null "len") (evalBinOp .sub (evalBinOp .sub (CVal.int 9223372036854775807) (evalBinOp .add (CVal.opaque "OffsetOfExpr" []) (CVal.int 1))) (fieldVal s_3.2 CVal.null "len")))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_4.1 (CVal.int 0)) (evalBinOp .ne (fieldVal s_4.2 s_4.1 "ob_bytes") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 CVal.null "len") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 CVal.null "len") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h).exc.isSome = true ∧ callCFuncRet c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = s_4.1)))

theorem c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_thm : c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_spec := by unfold c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_spec c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_fn; c_wp_loop

/-- Mirror of `Objects/bytearrayobject.c:2246-2343` (`bytearray_extend_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_fn (fuel : Nat) : CFunc :=
  { name := "bytearray_extend_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2246
    lineEnd := 2343
    params := ["self", "iterable_of_ints"]
    body := (.seq (.seq (.assignLocal "buf_size" (.int 0)) (.assignLocal "len" (.int 0))) (.seq (.ifElse (.call "PyObject_CheckBuffer" [(.var "iterable_of_ints")]) (.seq (.ifElse (.binop .eq (.call "bytearray_setslice" [(.var "self"), (.call "__cwp_Py_SIZE" [(.var "self")]), (.call "__cwp_Py_SIZE" [(.var "self")]), (.var "iterable_of_ints")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "iterable_of_ints")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can't extend bytearray with %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "iterable_of_ints")]) "tp_name")])) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "buf_size" "PyObject_LengthHint" [(.var "iterable_of_ints"), (.int 32)]) (.seq (.ifElse (.binop .eq (.var "buf_size") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.seq (.callAssign "bytearray_obj" "PyByteArray_FromStringAndSize" [(.int 0), (.var "buf_size")]) (.seq (.ifElse (.binop .eq (.var "bytearray_obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.seq (.callAssign "buf" "__cwp_PyByteArray_AS_STRING" [(.var "bytearray_obj")]) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "it")]) (.int 0)) (.seq (.ifElse (.unop .not (.call "_getbytevalue" [(.var "item"), (.unop .addr (.var "value"))])) (.seq (.ifElse (.binop .and (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "iterable_of_ints")]), (.binop .shl (.int 1) (.int 28))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected iterable of integers; got: 'str'")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.int 0)))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .ge (.var "len") (.var "buf_size")) (.seq (.ifElse (.binop .eq (.var "len") (.binop .sub (.int 9223372036854775807) (.binop .add (.opaque "OffsetOfExpr" []) (.int 1)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.assignLocal "addition" (.ite (.var "len") (.binop .shr (.var "len") (.int 1)) (.int 1))) (.seq (.ifElse (.binop .gt (.var "addition") (.binop .sub (.binop .sub (.int 9223372036854775807) (.binop .add (.opaque "OffsetOfExpr" []) (.int 1))) (.var "len"))) (.assignLocal "buf_size" (.binop .sub (.int 9223372036854775807) (.binop .add (.opaque "OffsetOfExpr" []) (.int 1)))) (.assignLocal "buf_size" (.binop .add (.var "len") (.var "addition")))) (.seq (.ifElse (.binop .lt (.call "bytearray_resize_lock_held" [(.var "bytearray_obj"), (.var "buf_size")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.int 0)))) .nop) (.callAssign "buf" "__cwp_PyByteArray_AS_STRING" [(.var "bytearray_obj")]))))) .nop) (.assignIndex (.var "buf") (.binop .add (.var "len") (.int 1)) (.var "value")))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "bytearray_resize_lock_held" [(.var "bytearray_obj"), (.var "len")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "bytearray_setslice" [(.var "self"), (.call "__cwp_Py_SIZE" [(.var "self")]), (.call "__cwp_Py_SIZE" [(.var "self")]), (.var "bytearray_obj")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytearray_obj")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.call "__cwp_Py_None" [])))))))))))))))))) }

def c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (o_iterable_of_ints : Nat),
    (let s_1 := defaultCEnv "PyObject_CheckBuffer" [(CVal.ptr o_iterable_of_ints)] h; let s_2 := defaultCEnv "bytearray_setslice" [(CVal.ptr o_self), (s_1.2.fields o_self "__size__"), (s_1.2.fields o_self "__size__"), (CVal.ptr o_iterable_of_ints)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_iterable_of_ints)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CheckBuffer" [(CVal.ptr o_iterable_of_ints)] h; let s_2 := defaultCEnv "bytearray_setslice" [(CVal.ptr o_self), (s_1.2.fields o_self "__size__"), (s_1.2.fields o_self "__size__"), (CVal.ptr o_iterable_of_ints)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_iterable_of_ints)] h = (CVal.opaque "Py_None" []))))

theorem c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_thm : c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_spec := by unfold c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_spec c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_fn; c_wp_loop

/-- Mirror of `Objects/call.c:163-196` (`object_is_not_callable`). -/
def c_Objects_call_c_object_is_not_callable_L163_fn : CFunc :=
  { name := "object_is_not_callable"
    pyFile := "Objects/call.c"
    lineStart := 163
    lineEnd := 196
    params := ["tstate", "callable"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "callable"), (.unop .addr (.var "PyModule_Type"))]) (.seq (.callAssign "name" "PyModule_GetNameObject" [(.var "callable")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) (.seq (.callAssign "res" "PyObject_GetOptionalAttr" [(.var "callable"), (.var "name"), (.unop .addr (.var "attr"))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.binop .and (.binop .gt (.var "res") (.int 0)) (.call "PyCallable_Check" [(.var "attr")])) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "'%.200s' object is not callable. Did you mean: '%U.%U(...)'?"), (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_name"), (.var "name"), (.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attr")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret .void)))) .nop)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "attr")])) (.exprStmt (.call "Py_DECREF" [(.var "name")]))))))) .nop) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "'%.200s' object is not callable"), (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_name")]))) }

def c_Objects_call_c_object_is_not_callable_L163_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_callable, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_callable] s_1.2; let s_3 := defaultCEnv "_PyErr_Format" [a_tstate, CVal.null, (CVal.str "'%.200s' object is not callable"), (fieldVal s_2.2 s_2.1 "tp_name")] s_2.2; ((s_1.1).truthy = false → ((callCFuncHeap c_Objects_call_c_object_is_not_callable_L163_fn [a_tstate, a_callable] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_call_c_object_is_not_callable_L163_fn [a_tstate, a_callable] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_callable, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyModule_GetNameObject" [a_callable] s_1.2; let s_3 := defaultCEnv "PyObject_GetOptionalAttr" [a_callable, s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyCallable_Check" [CVal.null] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .gt s_3.1 (CVal.int 0)) s_4.1)).truthy = true → (callCFuncRet c_Objects_call_c_object_is_not_callable_L163_fn [a_tstate, a_callable] h = CVal.void)))

theorem c_Objects_call_c_object_is_not_callable_L163_thm : c_Objects_call_c_object_is_not_callable_L163_spec := by unfold c_Objects_call_c_object_is_not_callable_L163_spec c_Objects_call_c_object_is_not_callable_L163_fn; c_wp_loop

/-- Mirror of `Objects/call.c:200-253` (`_PyObject_MakeTpCall`). -/
def c_Objects_call_c__PyObject_MakeTpCall_L200_fn : CFunc :=
  { name := "_PyObject_MakeTpCall"
    pyFile := "Objects/call.c"
    lineStart := 200
    lineEnd := 253
    params := ["tstate", "callable", "args", "nargs", "keywords"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "call" (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_call")) (.seq (.ifElse (.binop .eq (.var "call") (.int 0)) (.seq (.exprStmt (.call "object_is_not_callable" [(.var "tstate"), (.var "callable")])) (.ret (.int 0))) .nop) (.seq (.callAssign "argstuple" "PyTuple_FromArray" [(.var "args"), (.var "nargs")]) (.seq (.ifElse (.binop .eq (.var "argstuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "keywords") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "keywords")]), (.binop .shl (.int 1) (.int 29))])) (.assignLocal "kwdict" (.var "keywords")) (.ifElse (.call "PyTuple_GET_SIZE" [(.var "keywords")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "kwdict" "_PyStack_AsDict" [(.binop .add (.var "args") (.var "nargs")), (.var "keywords")]) (.ifElse (.binop .eq (.var "kwdict") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "argstuple")])) (.ret (.int 0))) .nop))) (.assignLocal "keywords" (.int 0)))) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .eq (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " while calling a Python object")]) (.int 0)) (.seq (.callAssign "result" "call" [(.var "callable"), (.var "argstuple"), (.var "kwdict")]) (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")]))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "argstuple")])) (.seq (.ifElse (.binop .ne (.var "kwdict") (.var "keywords")) (.exprStmt (.call "Py_DECREF" [(.var "kwdict")])) .nop) (.ret (.call "_Py_CheckFunctionResult" [(.var "tstate"), (.var "callable"), (.var "result"), (.int 0)])))))))))))))) }

def c_Objects_call_c__PyObject_MakeTpCall_L200_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_args : CVal) (a_nargs : CVal) (a_keywords : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_callable] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_call") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_MakeTpCall_L200_fn [a_tstate, a_callable, a_args, a_nargs, a_keywords] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_callable] h; let s_2 := defaultCEnv "PyTuple_FromArray" [a_args, a_nargs] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_call") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_MakeTpCall_L200_fn [a_tstate, a_callable, a_args, a_nargs, a_keywords] h = (CVal.int 0))))

theorem c_Objects_call_c__PyObject_MakeTpCall_L200_thm : c_Objects_call_c__PyObject_MakeTpCall_L200_spec := by unfold c_Objects_call_c__PyObject_MakeTpCall_L200_spec c_Objects_call_c__PyObject_MakeTpCall_L200_fn; c_wp_loop

/-- Mirror of `Objects/call.c:517-563` (`_PyObject_CallFunctionVa`). -/
def c_Objects_call_c__PyObject_CallFunctionVa_L517_fn (fuel : Nat) : CFunc :=
  { name := "_PyObject_CallFunctionVa"
    pyFile := "Objects/call.c"
    lineStart := 517
    lineEnd := 563
    params := ["tstate", "callable", "format", "va"]
    body := (.seq (.assignLocal "small_stack_len" (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.ifElse (.binop .or (.unop .not (.var "format")) (.unop .not (.unop .deref (.var "format")))) (.ret (.call "_PyObject_CallNoArgsTstate" [(.var "tstate"), (.var "callable")])) .nop) (.seq (.callAssign "stack" "_Py_VaBuildStack" [(.var "small_stack"), (.var "small_stack_len"), (.var "format"), (.var "va"), (.unop .addr (.var "nargs"))]) (.seq (.ifElse (.binop .eq (.var "stack") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "nargs") (.int 1)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.index (.var "stack") (.int 0))]), (.binop .shl (.int 1) (.int 26))])) (.seq (.assignLocal "args" (.index (.var "stack") (.int 0))) (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.field (.var "args") "ob_item"), (.call "PyTuple_GET_SIZE" [(.var "args")]), (.int 0)])) (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.var "stack"), (.var "nargs"), (.int 0)])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.exprStmt (.call "Py_DECREF" [(.index (.var "stack") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "stack") (.var "small_stack")) (.exprStmt (.call "PyMem_Free" [(.var "stack")])) .nop) (.ret (.var "result")))))))))) }

def c_Objects_call_c__PyObject_CallFunctionVa_L517_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_format : CVal) (a_va : CVal),
    (let s_1 := defaultCEnv "null_error" [a_tstate] h; (((evalBinOp .eq a_callable (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_call_c__PyObject_CallFunctionVa_L517_fn (fuel + 2)) [a_tstate, a_callable, a_format, a_va] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallNoArgsTstate" [a_tstate, a_callable] h; (((evalBinOp .eq a_callable (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not a_format) (evalUnOp .not (evalUnOp .deref a_format)))).truthy = true → (callCFuncRet (c_Objects_call_c__PyObject_CallFunctionVa_L517_fn (fuel + 2)) [a_tstate, a_callable, a_format, a_va] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_VaBuildStack" [CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)), a_format, a_va, (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq a_callable (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not a_format) (evalUnOp .not (evalUnOp .deref a_format)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_call_c__PyObject_CallFunctionVa_L517_fn (fuel + 2)) [a_tstate, a_callable, a_format, a_va] h = (CVal.int 0))))

theorem c_Objects_call_c__PyObject_CallFunctionVa_L517_thm : c_Objects_call_c__PyObject_CallFunctionVa_L517_spec := by unfold c_Objects_call_c__PyObject_CallFunctionVa_L517_spec c_Objects_call_c__PyObject_CallFunctionVa_L517_fn; c_wp_loop

/-- Mirror of `Objects/call.c:770-829` (`object_vacall`). -/
def c_Objects_call_c_object_vacall_L770_fn (fuel : Nat) : CFunc :=
  { name := "object_vacall"
    pyFile := "Objects/call.c"
    lineStart := 770
    lineEnd := 829
    params := ["tstate", "base", "callable", "vargs"]
    body := (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "countva"), (.var "vargs")])) (.seq (.assignLocal "nargs" (.ite (.var "base") (.int 1) (.int 0))) (.seq (.whileLoop fuel (.int 1) (.seq (.assignLocal "arg" (.opaque "VAArgExpr" [])) (.seq (.ifElse (.binop .eq (.var "arg") (.int 0)) .nop .nop) (.assignLocal "nargs" (.binop .add (.var "nargs") (.int 1)))))) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "countva")])) (.seq (.ifElse (.binop .le (.var "nargs") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.assignLocal "stack" (.var "small_stack")) (.seq (.callAssign "stack" "PyMem_Malloc" [(.binop .mul (.var "nargs") (.opaque "sizeof_" []))]) (.ifElse (.binop .eq (.var "stack") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop))) (.seq (.assignLocal "i" (.int 0)) (.seq (.ifElse (.var "base") (.assignIndex (.var "stack") (.binop .add (.var "i") (.int 1)) (.var "base")) .nop) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.assignIndex (.var "stack") (.var "i") (.opaque "VAArgExpr" [])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.var "stack"), (.var "nargs"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "stack") (.var "small_stack")) (.exprStmt (.call "PyMem_Free" [(.var "stack")])) .nop) (.ret (.var "result"))))))))))))) }

def c_Objects_call_c_object_vacall_L770_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (a_base : CVal) (a_callable : CVal) (a_vargs : CVal),
    (let s_1 := defaultCEnv "null_error" [a_tstate] h; (((evalBinOp .eq a_callable (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_call_c_object_vacall_L770_fn (fuel + 2)) [a_tstate, a_base, a_callable, a_vargs] h = s_1.1)))

theorem c_Objects_call_c_object_vacall_L770_thm : c_Objects_call_c_object_vacall_L770_spec := by unfold c_Objects_call_c_object_vacall_L770_spec c_Objects_call_c_object_vacall_L770_fn; c_wp_loop

/-- Mirror of `Objects/call.c:887-934` (`PyObject_VectorcallMethod`). -/
def c_Objects_call_c_PyObject_VectorcallMethod_L887_fn : CFunc :=
  { name := "PyObject_VectorcallMethod"
    pyFile := "Objects/call.c"
    lineStart := 887
    lineEnd := 934
    params := ["name", "args", "nargsf", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.assignField (.var "self") "ref" (.call "PyStackRef_FromPyObjectBorrow" [(.index (.var "args") (.int 0))])) (.seq (.callAssign "unbound" "_PyObject_GetMethodStackRef" [(.var "tstate"), (.unop .addr (.field (.var "self") "ref")), (.var "name"), (.unop .addr (.field (.var "method") "ref"))]) (.seq (.ifElse (.binop .lt (.var "unbound") (.int 0)) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.ret (.int 0)))) .nop) (.seq (.callAssign "callable" "PyStackRef_AsPyObjectBorrow" [(.field (.var "method") "ref")]) (.seq (.callAssign "self_obj" "PyStackRef_AsPyObjectBorrow" [(.field (.var "self") "ref")]) (.seq (.ifElse (.binop .eq (.var "self_obj") (.int 0)) (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargsf") (.int 1)), (.var "kwnames")]) (.ifElse (.binop .eq (.var "self_obj") (.index (.var "args") (.int 0))) (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.var "args"), (.binop .band (.var "nargsf") (.unop .bnot (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))), (.var "kwnames")]) (.callAssign "result" "_PyObject_VectorcallPrepend" [(.var "tstate"), (.var "callable"), (.var "self_obj"), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargsf") (.int 1)), (.var "kwnames")]))) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.ret (.var "result")))))))))))))))) }

def c_Objects_call_c_PyObject_VectorcallMethod_L887_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FromPyObjectBorrow" [(s_3.2.arr o_args 0)] s_3.2; let s_5 := defaultCEnv "_PyObject_GetMethodStackRef" [s_1.1, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref")), a_name, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref"))] (setFieldVal s_4.2 CVal.null "ref" s_4.1); (((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_VectorcallMethod_L887_fn [a_name, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0))))

theorem c_Objects_call_c_PyObject_VectorcallMethod_L887_thm : c_Objects_call_c_PyObject_VectorcallMethod_L887_spec := by unfold c_Objects_call_c_PyObject_VectorcallMethod_L887_spec c_Objects_call_c_PyObject_VectorcallMethod_L887_fn; c_wp_loop

/-- Mirror of `Objects/call.c:1015-1081` (`_PyStack_UnpackDict`). -/
def c_Objects_call_c__PyStack_UnpackDict_L1015_fn (fuel : Nat) : CFunc :=
  { name := "_PyStack_UnpackDict"
    pyFile := "Objects/call.c"
    lineStart := 1015
    lineEnd := 1081
    params := ["tstate", "args", "nargs", "kwargs", "p_kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "nkwargs" "PyDict_GET_SIZE" [(.var "kwargs")]) (.seq (.assignLocal "maxnargs" (.binop .sub (.binop .div (.int 9223372036854775807) (.opaque "sizeof_" [])) (.int 1))) (.seq (.ifElse (.binop .gt (.var "nargs") (.binop .sub (.var "maxnargs") (.var "nkwargs"))) (.seq (.exprStmt (.call "_PyErr_NoMemory" [(.var "tstate")])) (.ret (.int 0))) .nop) (.seq (.callAssign "stack" "PyMem_Malloc" [(.binop .mul (.binop .add (.binop .add (.int 1) (.var "nargs")) (.var "nkwargs")) (.opaque "sizeof_" []))]) (.seq (.ifElse (.binop .eq (.var "stack") (.int 0)) (.seq (.exprStmt (.call "_PyErr_NoMemory" [(.var "tstate")])) (.ret (.int 0))) .nop) (.seq (.callAssign "kwnames" "PyTuple_New" [(.var "nkwargs")]) (.seq (.ifElse (.binop .eq (.var "kwnames") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.var "stack")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "stack" (.binop .add (.var "stack") (.int 1))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.assignIndex (.var "stack") (.var "i") (.index (.var "args") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "kwstack" (.binop .add (.var "stack") (.var "nargs"))) (.seq (.seq (.assignLocal "pos" (.int 0)) (.assignLocal "i" (.int 0))) (.seq (.assignLocal "keys_are_strings" (.binop .shl (.int 1) (.int 28))) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "kwargs"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.assignLocal "keys_are_strings" (.binop .band (.var "keys_are_strings") (.field (.call "_Py_TYPE_impl" [(.var "key")]) "tp_flags"))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "kwnames"), (.var "i"), (.call "_Py_NewRef" [(.var "key")])])) (.seq (.assignIndex (.var "kwstack") (.var "i") (.call "_Py_NewRef" [(.var "value")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.seq (.ifElse (.unop .not (.var "keys_are_strings")) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "keywords must be strings")])) (.seq (.exprStmt (.call "_PyStack_UnpackDict_Free" [(.var "stack"), (.var "nargs"), (.var "kwnames")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.var "kwnames")) (.ret (.var "stack")))))))))))))))))))) }

def c_Objects_call_c__PyStack_UnpackDict_L1015_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_args : Nat) (a_nargs : CVal) (a_kwargs : CVal) (a_p_kwnames : CVal),
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] h; (((evalBinOp .gt a_nargs (evalBinOp .sub (evalBinOp .sub (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_" [])) (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet (c_Objects_call_c__PyStack_UnpackDict_L1015_fn (fuel + 2)) [a_tstate, (CVal.ptr o_args), a_nargs, a_kwargs, a_p_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (CVal.int 1) a_nargs) s_1.1) (CVal.opaque "sizeof_" []))] s_1.2; (((evalBinOp .gt a_nargs (evalBinOp .sub (evalBinOp .sub (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_" [])) (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_call_c__PyStack_UnpackDict_L1015_fn (fuel + 2)) [a_tstate, (CVal.ptr o_args), a_nargs, a_kwargs, a_p_kwnames] h = (CVal.int 0))))

theorem c_Objects_call_c__PyStack_UnpackDict_L1015_thm : c_Objects_call_c__PyStack_UnpackDict_L1015_spec := by unfold c_Objects_call_c__PyStack_UnpackDict_L1015_spec c_Objects_call_c__PyStack_UnpackDict_L1015_fn; c_wp_loop

/-- Mirror of `Objects/capsule.c:230-283` (`PyCapsule_Import`). -/
def c_Objects_capsule_c_PyCapsule_Import_L230_fn (fuel : Nat) : CFunc :=
  { name := "PyCapsule_Import"
    pyFile := "Objects/capsule.c"
    lineStart := 230
    lineEnd := 283
    params := ["name", "no_block"]
    body := (.seq (.assignLocal "object" (.int 0)) (.seq (.assignLocal "return_value" (.int 0)) (.seq (.assignLocal "name_length" (.binop .mul (.binop .add (.call "strlen" [(.var "name")]) (.int 1)) (.opaque "sizeof_char" []))) (.seq (.callAssign "name_dup" "PyMem_Malloc" [(.var "name_length")]) (.seq (.ifElse (.unop .not (.var "name_dup")) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "name_dup"), (.var "name"), (.var "name_length")])) (.seq (.assignLocal "trace" (.var "name_dup")) (.seq (.whileLoop fuel (.var "trace") (.seq (.callAssign "dot" "strchr" [(.var "trace"), (.int 46)]) (.seq (.ifElse (.var "dot") (.exprStmt (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "object") (.int 0)) (.seq (.callAssign "object" "PyImport_ImportModule" [(.var "trace")]) (.ifElse (.unop .not (.var "object")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ImportError"), (.str "PyCapsule_Import could not import module \\\"%s\\\""), (.var "trace")])) .nop)) (.seq (.callAssign "object2" "PyObject_GetAttrString" [(.var "object"), (.var "trace")]) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "object"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "object2")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))))) (.seq (.ifElse (.unop .not (.var "object")) .nop .nop) (.assignLocal "trace" (.var "dot"))))))) (.seq (.ifElse (.call "PyCapsule_IsValid" [(.var "object"), (.var "name")]) (.seq (.assignLocal "capsule" (.var "object")) (.assignLocal "return_value" (.field (.var "capsule") "pointer"))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "PyCapsule_Import \\\"%s\\\" is not valid"), (.var "name")]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "object")])) (.seq (.ifElse (.var "name_dup") (.exprStmt (.call "PyMem_Free" [(.var "name_dup")])) .nop) (.ret (.var "return_value"))))))))))))) }

def c_Objects_capsule_c_PyCapsule_Import_L230_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal) (a_no_block : CVal),
    (let s_1 := defaultCEnv "strlen" [a_name] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_char" []))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_capsule_c_PyCapsule_Import_L230_fn (fuel + 2)) [a_name, a_no_block] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "strlen" [a_name] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_char" []))] s_1.2; let s_3 := defaultCEnv "memcpy" [s_2.1, a_name, (evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_char" []))] s_2.2; let s_4 := defaultCEnv "PyCapsule_IsValid" [(CVal.int 0), a_name] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → (s_2.1).truthy = false → (s_4.1).truthy = true → (s_2.1).truthy = false → (callCFuncRet (c_Objects_capsule_c_PyCapsule_Import_L230_fn (fuel + 2)) [a_name, a_no_block] h = (fieldVal s_4.2 (CVal.int 0) "pointer"))))

theorem c_Objects_capsule_c_PyCapsule_Import_L230_thm : c_Objects_capsule_c_PyCapsule_Import_L230_spec := by unfold c_Objects_capsule_c_PyCapsule_Import_L230_spec c_Objects_capsule_c_PyCapsule_Import_L230_fn; c_wp_loop

/-- Mirror of `Objects/cellobject.c:86-94` (`cell_compare_impl`). -/
def c_Objects_cellobject_c_cell_compare_impl_L86_fn : CFunc :=
  { name := "cell_compare_impl"
    pyFile := "Objects/cellobject.c"
    lineStart := 86
    lineEnd := 94
    params := ["a", "b", "op"]
    body := (.ifElse (.binop .and (.binop .ne (.var "a") (.int 0)) (.binop .ne (.var "b") (.int 0))) (.ret (.call "PyObject_RichCompare" [(.var "a"), (.var "b"), (.var "op")])) (.switch (.var "op") [(2, (.seq (.ifElse (.binop .eq (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false))))), (3, (.seq (.ifElse (.binop .ne (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false))))), (0, (.seq (.ifElse (.binop .lt (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false))))), (4, (.seq (.ifElse (.binop .gt (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false))))), (1, (.seq (.ifElse (.binop .le (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false))))), (5, (.seq (.ifElse (.binop .ge (.binop .eq (.var "b") (.int 0)) (.binop .eq (.var "a") (.int 0))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))))] (.exprStmt (.call "__builtin_unreachable" [])))) }

def c_Objects_cellobject_c_cell_compare_impl_L86_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (i_op : Int),
    (((evalBinOp .and (evalBinOp .ne a_a (CVal.int 0)) (evalBinOp .ne a_b (CVal.int 0)))).truthy = false → i_op = 2 → ((evalBinOp .eq (evalBinOp .eq a_b (CVal.int 0)) (evalBinOp .eq a_a (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_cellobject_c_cell_compare_impl_L86_fn [a_a, a_b, (CVal.int i_op)] h = (evalUnOp .addr (CVal.bool true)))) ∧
    (((evalBinOp .and (evalBinOp .ne a_a (CVal.int 0)) (evalBinOp .ne a_b (CVal.int 0)))).truthy = false → i_op = 3 → ((evalBinOp .ne (evalBinOp .eq a_b (CVal.int 0)) (evalBinOp .eq a_a (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_cellobject_c_cell_compare_impl_L86_fn [a_a, a_b, (CVal.int i_op)] h = (evalUnOp .addr (CVal.bool true)))) ∧
    (((evalBinOp .and (evalBinOp .ne a_a (CVal.int 0)) (evalBinOp .ne a_b (CVal.int 0)))).truthy = false → i_op = 0 → ((evalBinOp .lt (evalBinOp .eq a_b (CVal.int 0)) (evalBinOp .eq a_a (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_cellobject_c_cell_compare_impl_L86_fn [a_a, a_b, (CVal.int i_op)] h = (evalUnOp .addr (CVal.bool true))))

theorem c_Objects_cellobject_c_cell_compare_impl_L86_thm : c_Objects_cellobject_c_cell_compare_impl_L86_spec := by unfold c_Objects_cellobject_c_cell_compare_impl_L86_spec c_Objects_cellobject_c_cell_compare_impl_L86_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:91-116` (`method___reduce___impl`). -/
def c_Objects_classobject_c_method___reduce___impl_L91_fn : CFunc :=
  { name := "method___reduce___impl"
    pyFile := "Objects/classobject.c"
    lineStart := 91
    lineEnd := 116
    params := ["self"]
    body := (.seq (.callAssign "funcself" "PyMethod_GET_SELF" [(.var "self")]) (.seq (.callAssign "func" "PyMethod_GET_FUNCTION" [(.var "self")]) (.seq (.callAssign "funcname" "PyObject_GetAttr" [(.var "func"), (.unop .addr (.opaque "_Py_ID:__name__" []))]) (.seq (.ifElse (.binop .eq (.var "funcname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "_Py_IsPrivateName" [(.var "funcname")]) (.seq (.assignLocal "classname" (.ite (.call "PyType_Check" [(.var "funcself")]) (.call "PyType_GetName" [(.var "funcself")]) (.call "PyType_GetName" [(.call "_Py_TYPE_impl" [(.var "funcself")])]))) (.seq (.ifElse (.binop .eq (.var "classname") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "funcname")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "funcname"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_Mangle" [(.var "classname"), (.var "funcname")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "classname")])) (.ifElse (.binop .eq (.var "funcname") (.int 0)) (.ret (.int 0)) .nop))))) .nop) (.ret (.call "Py_BuildValue" [(.str "N(ON)"), (.call "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:getattr" []))]), (.var "funcself"), (.var "funcname")]))))))) }

def c_Objects_classobject_c_method___reduce___impl_L91_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyMethod_GET_SELF" [a_self] h; let s_2 := defaultCEnv "PyMethod_GET_FUNCTION" [a_self] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_method___reduce___impl_L91_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMethod_GET_SELF" [a_self] h; let s_2 := defaultCEnv "PyMethod_GET_FUNCTION" [a_self] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_2.2; let s_4 := defaultCEnv "_Py_IsPrivateName" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:getattr" []))] s_4.2; let s_6 := defaultCEnv "Py_BuildValue" [(CVal.str "N(ON)"), s_5.1, s_1.1, s_3.1] s_5.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Objects_classobject_c_method___reduce___impl_L91_fn [a_self] h = s_6.1)))

theorem c_Objects_classobject_c_method___reduce___impl_L91_thm : c_Objects_classobject_c_method___reduce___impl_L91_spec := by unfold c_Objects_classobject_c_method___reduce___impl_L91_spec c_Objects_classobject_c_method___reduce___impl_L91_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:155-182` (`method_getattro`). -/
def c_Objects_classobject_c_method_getattro_L155_fn : CFunc :=
  { name := "method_getattro"
    pyFile := "Objects/classobject.c"
    lineStart := 155
    lineEnd := 182
    params := ["obj", "name"]
    body := (.seq (.assignLocal "im" (.var "obj")) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.assignLocal "descr" (.int 0)) (.seq (.seq (.ifElse (.unop .not (.call "_PyType_IsReady" [(.var "tp")])) (.ifElse (.binop .lt (.call "PyType_Ready" [(.var "tp")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.callAssign "descr" "_PyType_LookupRef" [(.var "tp"), (.var "name")])) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.assignLocal "f" (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_get")) (.ifElse (.binop .ne (.var "f") (.int 0)) (.seq (.callAssign "res" "f" [(.var "descr"), (.var "obj"), (.call "_Py_TYPE_impl" [(.var "obj")])]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "descr")])) (.ret (.var "res")))) (.ret (.var "descr")))) .nop) (.ret (.call "PyObject_GetAttr" [(.field (.var "im") "im_func"), (.var "name")]))))))) }

def c_Objects_classobject_c_method_getattro_L155_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Ready" [s_1.1] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_method_getattro_L155_fn [(CVal.ptr o_obj), a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyType_LookupRef" [s_1.1, a_name] s_2.2; let s_4 := defaultCEnv "PyObject_GetAttr" [(s_3.2.fields o_obj "im_func"), a_name] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_method_getattro_L155_fn [(CVal.ptr o_obj), a_name] h = s_4.1)))

theorem c_Objects_classobject_c_method_getattro_L155_thm : c_Objects_classobject_c_method_getattro_L155_spec := by unfold c_Objects_classobject_c_method_getattro_L155_spec c_Objects_classobject_c_method_getattro_L155_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:388-412` (`instancemethod_getattro`). -/
def c_Objects_classobject_c_instancemethod_getattro_L388_fn : CFunc :=
  { name := "instancemethod_getattro"
    pyFile := "Objects/classobject.c"
    lineStart := 388
    lineEnd := 412
    params := ["self", "name"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "self")]) (.seq (.assignLocal "descr" (.int 0)) (.seq (.ifElse (.unop .not (.call "_PyType_IsReady" [(.var "tp")])) (.ifElse (.binop .lt (.call "PyType_Ready" [(.var "tp")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.callAssign "descr" "_PyType_LookupRef" [(.var "tp"), (.var "name")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.assignLocal "f" (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_get")) (.ifElse (.binop .ne (.var "f") (.int 0)) (.seq (.callAssign "res" "f" [(.var "descr"), (.var "self"), (.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "descr")])) (.ret (.var "res")))) (.ret (.var "descr")))) .nop) (.ret (.call "PyObject_GetAttr" [(.call "PyInstanceMethod_GET_FUNCTION" [(.var "self")]), (.var "name")]))))))) }

def c_Objects_classobject_c_instancemethod_getattro_L388_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Ready" [s_1.1] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_getattro_L388_fn [a_self, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyType_LookupRef" [s_1.1, a_name] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_4.2 s_4.1 "tp_descr_get") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_instancemethod_getattro_L388_fn [a_self, a_name] h = s_3.1)))

theorem c_Objects_classobject_c_instancemethod_getattro_L388_thm : c_Objects_classobject_c_instancemethod_getattro_L388_spec := by unfold c_Objects_classobject_c_instancemethod_getattro_L388_spec c_Objects_classobject_c_instancemethod_getattro_L388_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:147-178` (`should_immortalize_constant`). -/
def c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel : Nat) : CFunc :=
  { name := "should_immortalize_constant"
    pyFile := "Objects/codeobject.c"
    lineStart := 147
    lineEnd := 178
    params := ["v"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.seq (.callAssign "i" "PyTuple_GET_SIZE" [(.var "v")]) (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.ifElse (.unop .not (.call "_Py_IsImmortal" [(.index (.field (.var "v") "ob_item") (.var "i"))])) (.ret (.int 0)) .nop))) (.ret (.int 1))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PySet_NextEntry" [(.var "v"), (.unop .addr (.var "pos")), (.unop .addr (.var "item")), (.unop .addr (.var "hash"))]) (.ifElse (.unop .not (.call "_Py_IsImmortal" [(.var "item")])) (.ret (.int 0)) .nop)) (.ret (.int 1)))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.assignLocal "slice" (.var "v")) (.ret (.binop .and (.binop .and (.call "_Py_IsImmortal" [(.field (.var "slice") "start")]) (.call "_Py_IsImmortal" [(.field (.var "slice") "stop")])) (.call "_Py_IsImmortal" [(.field (.var "slice") "step")])))) .nop))) (.ret (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyLong_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))])) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyComplex_Type"))])) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyBytes_Type"))])))) }

def c_Objects_codeobject_c_should_immortalize_constant_L147_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_v : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_v)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel + 2)) [(CVal.ptr o_v)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_v)] s_1.2; let s_3 := defaultCEnv "_Py_IsImmortal" [(indexVal s_2.2 (s_2.2.fields o_v "ob_item") s_2.1)] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel + 2)) [(CVal.ptr o_v)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PySet_NextEntry" [(CVal.ptr o_v), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel + 2)) [(CVal.ptr o_v)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PySet_NextEntry" [(CVal.ptr o_v), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IsImmortal" [CVal.null] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel + 2)) [(CVal.ptr o_v)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PySet_NextEntry" [(CVal.ptr o_v), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IsImmortal" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PySet_NextEntry" [(CVal.ptr o_v), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_4.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_should_immortalize_constant_L147_fn (fuel + 2)) [(CVal.ptr o_v)] h = (CVal.int 1))))

theorem c_Objects_codeobject_c_should_immortalize_constant_L147_thm : c_Objects_codeobject_c_should_immortalize_constant_L147_spec := by unfold c_Objects_codeobject_c_should_immortalize_constant_L147_spec c_Objects_codeobject_c_should_immortalize_constant_L147_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:203-304` (`intern_constants`). -/
def c_Objects_codeobject_c_intern_constants_L203_fn (fuel : Nat) : CFunc :=
  { name := "intern_constants"
    pyFile := "Objects/codeobject.c"
    lineStart := 203
    lineEnd := 304
    params := ["tuple", "modified"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.seq (.callAssign "i" "PyTuple_GET_SIZE" [(.var "tuple")]) (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.seq (.assignLocal "v" (.index (.field (.var "tuple") "ob_item") (.var "i"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyUnicode_Type"))]) (.ifElse (.call "should_intern_string" [(.var "v")]) (.seq (.assignLocal "w" (.var "v")) (.seq (.exprStmt (.call "_PyUnicode_InternMortal" [(.var "interp"), (.unop .addr (.var "v"))])) (.ifElse (.binop .ne (.var "w") (.var "v")) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "tuple"), (.var "i"), (.var "v")])) (.ifElse (.var "modified") (.exprStmt (.int 1)) .nop)) .nop))) .nop) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyTuple_Type"))]) (.ifElse (.binop .lt (.call "intern_constants" [(.var "v"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.seq (.assignLocal "w" (.var "v")) (.seq (.callAssign "tmp" "PySequence_Tuple" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "tmp_modified" (.int 0)) (.seq (.ifElse (.binop .lt (.call "intern_constants" [(.var "tmp"), (.unop .addr (.var "tmp_modified"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "tmp_modified") (.seq (.callAssign "v" "PyFrozenSet_New" [(.var "tmp")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "tuple"), (.var "i"), (.var "v")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "w")])) (.ifElse (.var "modified") (.exprStmt (.int 1)) .nop))))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "tmp")])))))))) .nop)))))) (.ret (.int 0)))) }

def c_Objects_codeobject_c_intern_constants_L203_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tuple : Nat) (a_modified : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] s_1.2; (((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_intern_constants_L203_fn (fuel + 2)) [(CVal.ptr o_tuple), a_modified] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_intern_constants_L203_thm : c_Objects_codeobject_c_intern_constants_L203_spec := by unfold c_Objects_codeobject_c_intern_constants_L203_spec c_Objects_codeobject_c_intern_constants_L203_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:349-373` (`init_co_cached`). -/
def c_Objects_codeobject_c_init_co_cached_L349_fn : CFunc :=
  { name := "init_co_cached"
    pyFile := "Objects/codeobject.c"
    lineStart := 349
    lineEnd := 373
    params := ["self"]
    body := (.seq (.assignLocal "cached" (.field (.var "self") "_co_cached")) (.seq (.ifElse (.binop .ne (.var "cached") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "cached" (.field (.var "self") "_co_cached")) (.ifElse (.binop .eq (.var "cached") (.int 0)) (.seq (.assignLocal "cached" (.ite (.binop .gt (.int 1) (.binop .div (.int 9223372036854775807) (.opaque "sizeof__PyCoCached" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.int 1) (.opaque "sizeof__PyCoCached" []))]))) (.ifElse (.binop .eq (.var "cached") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.assignField (.var "cached") "_co_code" (.int 0)) (.seq (.assignField (.var "cached") "_co_cellvars" (.int 0)) (.seq (.assignField (.var "cached") "_co_freevars" (.int 0)) (.seq (.assignField (.var "cached") "_co_varnames" (.int 0)) (.assignField (.var "self") "_co_cached" (.var "cached")))))))) .nop)) (.ret (.ite (.binop .ne (.var "cached") (.int 0)) (.int 0) (.unop .neg (.int 1))))))) }

def c_Objects_codeobject_c_init_co_cached_L349_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .ne (h.fields o_self "_co_cached") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_init_co_cached_L349_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.int 1) (CVal.opaque "sizeof__PyCoCached" []))] h; (((evalBinOp .ne (h.fields o_self "_co_cached") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "_co_cached") (CVal.int 0))).truthy = true → ((evalBinOp .eq (if ((evalBinOp .gt (CVal.int 1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__PyCoCached" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_init_co_cached_L349_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Objects_codeobject_c_init_co_cached_L349_fn [(CVal.ptr o_self)] h = (if ((evalBinOp .ne (if ((evalBinOp .gt (CVal.int 1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__PyCoCached" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy then ((CVal.int 0), ((if ((evalBinOp .gt (CVal.int 1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__PyCoCached" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.setExc (some "MemoryError"))) else ((evalUnOp .neg (CVal.int 1)), ((if ((evalBinOp .gt (CVal.int 1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__PyCoCached" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.setExc (some "MemoryError")))).1))) ∧
    (((evalBinOp .ne (h.fields o_self "_co_cached") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "_co_cached") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_init_co_cached_L349_fn [(CVal.ptr o_self)] h = (if ((evalBinOp .ne (h.fields o_self "_co_cached") (CVal.int 0))).truthy then ((CVal.int 0), h) else ((evalUnOp .neg (CVal.int 1)), h)).1))

theorem c_Objects_codeobject_c_init_co_cached_L349_thm : c_Objects_codeobject_c_init_co_cached_L349_spec := by unfold c_Objects_codeobject_c_init_co_cached_L349_spec c_Objects_codeobject_c_init_co_cached_L349_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-abstract-c-PyObject-SetItem-L236"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_SetItem"]
    statement := "PyObject_SetItem satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/abstract.c:236-267"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_SetItem_L236_spec
    thm := some ``c_Objects_abstract_c_PyObject_SetItem_L236_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-DelItem-L270"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_DelItem"]
    statement := "PyObject_DelItem satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/abstract.c:270-301"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_DelItem_L270_spec
    thm := some ``c_Objects_abstract_c_PyObject_DelItem_L270_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-SizeFromFormat-L592"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyBuffer_SizeFromFormat"]
    statement := "PyBuffer_SizeFromFormat satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/abstract.c:592-624"
    status := .proven
    prop := ``c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_spec
    thm := some ``c_Objects_abstract_c_PyBuffer_SizeFromFormat_L592_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-FromContiguous-L627"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyBuffer_FromContiguous"]
    statement := "PyBuffer_FromContiguous satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/abstract.c:627-677"
    status := .proven
    prop := ``c_Objects_abstract_c_PyBuffer_FromContiguous_L627_spec
    thm := some ``c_Objects_abstract_c_PyBuffer_FromContiguous_L627_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-FillInfo-L774"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyBuffer_FillInfo"]
    statement := "PyBuffer_FillInfo satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/abstract.c:774-814"
    status := .proven
    prop := ``c_Objects_abstract_c_PyBuffer_FillInfo_L774_spec
    thm := some ``c_Objects_abstract_c_PyBuffer_FillInfo_L774_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-Format-L853"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_Format"]
    statement := "PyObject_Format satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/abstract.c:853-909"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_Format_L853_spec
    thm := some ``c_Objects_abstract_c_PyObject_Format_L853_thm },
  { id := "c-wp-Objects-abstract-c-ternary-op-L1030"
    pyFile := "Objects/abstract.c"
    pyFns := ["ternary_op"]
    statement := "ternary_op satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/abstract.c:1030-1121"
    status := .proven
    prop := ``c_Objects_abstract_c_ternary_op_L1030_spec
    thm := some ``c_Objects_abstract_c_ternary_op_L1030_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Index-L1410"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyNumber_Index"]
    statement := "_PyNumber_Index satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/abstract.c:1410-1449"
    status := .proven
    prop := ``c_Objects_abstract_c__PyNumber_Index_L1410_spec
    thm := some ``c_Objects_abstract_c__PyNumber_Index_L1410_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Long-L1519"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Long"]
    statement := "PyNumber_Long satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/abstract.c:1519-1599"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_Long_L1519_spec
    thm := some ``c_Objects_abstract_c_PyNumber_Long_L1519_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Float-L1602"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Float"]
    statement := "PyNumber_Float satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/abstract.c:1602-1658"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_Float_L1602_spec
    thm := some ``c_Objects_abstract_c_PyNumber_Float_L1602_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-InPlaceConcat-L1778"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_InPlaceConcat"]
    statement := "PySequence_InPlaceConcat satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/abstract.c:1778-1804"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_spec
    thm := some ``c_Objects_abstract_c_PySequence_InPlaceConcat_L1778_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-InPlaceRepeat-L1807"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_InPlaceRepeat"]
    statement := "PySequence_InPlaceRepeat satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/abstract.c:1807-1838"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_spec
    thm := some ``c_Objects_abstract_c_PySequence_InPlaceRepeat_L1807_thm },
  { id := "c-wp-Objects-abstract-c-object-issubclass-L2732"
    pyFile := "Objects/abstract.c"
    pyFns := ["object_issubclass"]
    statement := "object_issubclass satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/abstract.c:2732-2788"
    status := .proven
    prop := ``c_Objects_abstract_c_object_issubclass_L2732_spec
    thm := some ``c_Objects_abstract_c_object_issubclass_L2732_thm },
  { id := "c-wp-Objects-abstract-c-PyIter-Send-L2931"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyIter_Send"]
    statement := "PyIter_Send satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/abstract.c:2931-2953"
    status := .proven
    prop := ``c_Objects_abstract_c_PyIter_Send_L2931_spec
    thm := some ``c_Objects_abstract_c_PyIter_Send_L2931_thm },
  { id := "c-wp-Objects-bytearrayobject-c-PyByteArray-Concat-L356"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["PyByteArray_Concat"]
    statement := "PyByteArray_Concat satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/bytearrayobject.c:356-390"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_spec
    thm := some ``c_Objects_bytearrayobject_c_PyByteArray_Concat_L356_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-extend-impl-L2246"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_extend_impl"]
    statement := "bytearray_extend_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/bytearrayobject.c:2246-2343"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_extend_impl_L2246_thm },
  { id := "c-wp-Objects-call-c-object-is-not-callable-L163"
    pyFile := "Objects/call.c"
    pyFns := ["object_is_not_callable"]
    statement := "object_is_not_callable satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/call.c:163-196"
    status := .proven
    prop := ``c_Objects_call_c_object_is_not_callable_L163_spec
    thm := some ``c_Objects_call_c_object_is_not_callable_L163_thm },
  { id := "c-wp-Objects-call-c-PyObject-MakeTpCall-L200"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_MakeTpCall"]
    statement := "_PyObject_MakeTpCall satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/call.c:200-253"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_MakeTpCall_L200_spec
    thm := some ``c_Objects_call_c__PyObject_MakeTpCall_L200_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallFunctionVa-L517"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallFunctionVa"]
    statement := "_PyObject_CallFunctionVa satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Objects/call.c:517-563"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallFunctionVa_L517_spec
    thm := some ``c_Objects_call_c__PyObject_CallFunctionVa_L517_thm },
  { id := "c-wp-Objects-call-c-object-vacall-L770"
    pyFile := "Objects/call.c"
    pyFns := ["object_vacall"]
    statement := "object_vacall satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/call.c:770-829"
    status := .proven
    prop := ``c_Objects_call_c_object_vacall_L770_spec
    thm := some ``c_Objects_call_c_object_vacall_L770_thm },
  { id := "c-wp-Objects-call-c-PyObject-VectorcallMethod-L887"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_VectorcallMethod"]
    statement := "PyObject_VectorcallMethod satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/call.c:887-934"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_VectorcallMethod_L887_spec
    thm := some ``c_Objects_call_c_PyObject_VectorcallMethod_L887_thm },
  { id := "c-wp-Objects-call-c-PyStack-UnpackDict-L1015"
    pyFile := "Objects/call.c"
    pyFns := ["_PyStack_UnpackDict"]
    statement := "_PyStack_UnpackDict satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/call.c:1015-1081"
    status := .proven
    prop := ``c_Objects_call_c__PyStack_UnpackDict_L1015_spec
    thm := some ``c_Objects_call_c__PyStack_UnpackDict_L1015_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-Import-L230"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_Import"]
    statement := "PyCapsule_Import satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/capsule.c:230-283"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_Import_L230_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_Import_L230_thm },
  { id := "c-wp-Objects-cellobject-c-cell-compare-impl-L86"
    pyFile := "Objects/cellobject.c"
    pyFns := ["cell_compare_impl"]
    statement := "cell_compare_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/cellobject.c:86-94"
    status := .proven
    prop := ``c_Objects_cellobject_c_cell_compare_impl_L86_spec
    thm := some ``c_Objects_cellobject_c_cell_compare_impl_L86_thm },
  { id := "c-wp-Objects-classobject-c-method-reduce-impl-L91"
    pyFile := "Objects/classobject.c"
    pyFns := ["method___reduce___impl"]
    statement := "method___reduce___impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/classobject.c:91-116"
    status := .proven
    prop := ``c_Objects_classobject_c_method___reduce___impl_L91_spec
    thm := some ``c_Objects_classobject_c_method___reduce___impl_L91_thm },
  { id := "c-wp-Objects-classobject-c-method-getattro-L155"
    pyFile := "Objects/classobject.c"
    pyFns := ["method_getattro"]
    statement := "method_getattro satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/classobject.c:155-182"
    status := .proven
    prop := ``c_Objects_classobject_c_method_getattro_L155_spec
    thm := some ``c_Objects_classobject_c_method_getattro_L155_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-getattro-L388"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_getattro"]
    statement := "instancemethod_getattro satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/classobject.c:388-412"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_getattro_L388_spec
    thm := some ``c_Objects_classobject_c_instancemethod_getattro_L388_thm },
  { id := "c-wp-Objects-codeobject-c-should-immortalize-constant-L147"
    pyFile := "Objects/codeobject.c"
    pyFns := ["should_immortalize_constant"]
    statement := "should_immortalize_constant satisfies universal fuel bounded-unroll postconditions on 5 bounded loop path(s)"
    source := "Objects/codeobject.c:147-178"
    status := .proven
    prop := ``c_Objects_codeobject_c_should_immortalize_constant_L147_spec
    thm := some ``c_Objects_codeobject_c_should_immortalize_constant_L147_thm },
  { id := "c-wp-Objects-codeobject-c-intern-constants-L203"
    pyFile := "Objects/codeobject.c"
    pyFns := ["intern_constants"]
    statement := "intern_constants satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/codeobject.c:203-304"
    status := .proven
    prop := ``c_Objects_codeobject_c_intern_constants_L203_spec
    thm := some ``c_Objects_codeobject_c_intern_constants_L203_thm },
  { id := "c-wp-Objects-codeobject-c-init-co-cached-L349"
    pyFile := "Objects/codeobject.c"
    pyFns := ["init_co_cached"]
    statement := "init_co_cached satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/codeobject.c:349-373"
    status := .proven
    prop := ``c_Objects_codeobject_c_init_co_cached_L349_spec
    thm := some ``c_Objects_codeobject_c_init_co_cached_L349_thm }
]

end PyLean.CWP.CWave29r
