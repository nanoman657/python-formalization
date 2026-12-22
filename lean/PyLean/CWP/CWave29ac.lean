import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29ac

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/unicodeobject.c:13975-14049` (`unicode_subtype_new`). -/
def c_Objects_unicodeobject_c_unicode_subtype_new_L13975_fn : CFunc :=
  { name := "unicode_subtype_new"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13975
    lineEnd := 14049
    params := ["type", "unicode"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "unicode") "state") "kind")) (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "unicode")]) (.seq (.assignField (.var "self") "length" (.var "length")) (.seq (.assignField (.var "self") "hash" (.field (.var "unicode") "hash")) (.seq (.assignField (.field (.var "self") "state") "interned" (.int 0)) (.seq (.assignField (.field (.var "self") "state") "kind" (.var "kind")) (.seq (.assignField (.field (.var "self") "state") "compact" (.int 0)) (.seq (.assignField (.field (.var "self") "state") "ascii" (.field (.field (.var "unicode") "state") "ascii")) (.seq (.assignField (.field (.var "self") "state") "statically_allocated" (.int 0)) (.seq (.exprStmt (.call "PyUnicode_SET_UTF8_LENGTH" [(.var "self"), (.int 0)])) (.seq (.exprStmt (.call "PyUnicode_SET_UTF8" [(.var "self"), (.int 0)])) (.seq (.assignField (.field (.var "self") "data") "any" (.int 0)) (.seq (.assignLocal "share_utf8" (.int 0)) (.seq (.ifElse (.binop .eq (.var "kind") (.int 1)) (.seq (.assignLocal "char_size" (.int 1)) (.ifElse (.binop .lt (.call "PyUnicode_MAX_CHAR_VALUE" [(.var "unicode")]) (.int 128)) (.assignLocal "share_utf8" (.int 1)) .nop)) (.ifElse (.binop .eq (.var "kind") (.int 2)) (.assignLocal "char_size" (.int 2)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "char_size" (.int 4))))) (.seq (.ifElse (.binop .gt (.var "length") (.binop .sub (.binop .div (.int 9223372036854775807) (.var "char_size")) (.int 1))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "data" "PyMem_Malloc" [(.binop .mul (.binop .add (.var "length") (.int 1)) (.var "char_size"))]) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignField (.field (.var "self") "data") "any" (.var "data")) (.seq (.ifElse (.var "share_utf8") (.seq (.exprStmt (.call "PyUnicode_SET_UTF8_LENGTH" [(.var "self"), (.var "length")])) (.exprStmt (.call "PyUnicode_SET_UTF8" [(.var "self"), (.var "data")]))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "data"), (.call "_PyUnicode_DATA" [(.var "unicode")]), (.binop .mul (.var "kind") (.binop .add (.var "length") (.int 1)))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))))))))))))))))))))))))))))) }

def c_Objects_unicodeobject_c_unicode_subtype_new_L13975_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_unicode : Nat),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_subtype_new_L13975_fn [a_type, (CVal.ptr o_unicode)] h = (CVal.int 0))))

theorem c_Objects_unicodeobject_c_unicode_subtype_new_L13975_thm : c_Objects_unicodeobject_c_unicode_subtype_new_L13975_spec := by unfold c_Objects_unicodeobject_c_unicode_subtype_new_L13975_spec c_Objects_unicodeobject_c_unicode_subtype_new_L13975_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:71-110` (`unions_equal`). -/
def c_Objects_unionobject_c_unions_equal_L71_fn (fuel : Nat) : CFunc :=
  { name := "unions_equal"
    pyFile := "Objects/unionobject.c"
    lineStart := 71
    lineEnd := 110
    params := ["a", "b"]
    body := (.seq (.callAssign "result" "PyObject_RichCompareBool" [(.field (.var "a") "hashable_args"), (.field (.var "b") "hashable_args"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.field (.var "a") "unhashable_args") (.field (.var "b") "unhashable_args")) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.field (.var "a") "unhashable_args")]) (.seq (.ifElse (.binop .ne (.var "n") (.call "PyTuple_GET_SIZE" [(.field (.var "b") "unhashable_args")])) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "arg_a" (.index (.field (.field (.var "a") "unhashable_args") "ob_item") (.var "i"))) (.seq (.callAssign "result" "PySequence_Contains" [(.field (.var "b") "unhashable_args"), (.var "arg_a")]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "arg_b" (.index (.field (.field (.var "b") "unhashable_args") "ob_item") (.var "i"))) (.seq (.callAssign "result" "PySequence_Contains" [(.field (.var "a") "unhashable_args"), (.var "arg_b")]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.ifElse (.binop .or (.field (.var "a") "unhashable_args") (.field (.var "b") "unhashable_args")) (.ret (.int 0)) .nop)) (.ret (.int 1)))))) }

def c_Objects_unionobject_c_unions_equal_L71_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (o_b : Nat),
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [(h.fields o_a "hashable_args"), (h.fields o_b "hashable_args"), (CVal.int 2)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_unionobject_c_unions_equal_L71_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [(h.fields o_a "hashable_args"), (h.fields o_b "hashable_args"), (CVal.int 2)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unionobject_c_unions_equal_L71_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (CVal.int 0))))

theorem c_Objects_unionobject_c_unions_equal_L71_thm : c_Objects_unionobject_c_unions_equal_L71_spec := by unfold c_Objects_unionobject_c_unions_equal_L71_spec c_Objects_unionobject_c_unions_equal_L71_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:143-157` (`unionbuilder_init`). -/
def c_Objects_unionobject_c_unionbuilder_init_L143_fn : CFunc :=
  { name := "unionbuilder_init"
    pyFile := "Objects/unionobject.c"
    lineStart := 143
    lineEnd := 157
    params := ["ub", "is_checked"]
    body := (.seq (.assignField (.var "ub") "args" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "ub") "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ub") "hashable_args" (.call "PySet_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "ub") "hashable_args") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "ub") "args")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "ub") "unhashable_args" (.int 0)) (.seq (.assignField (.var "ub") "is_checked" (.var "is_checked")) (.ret (.int 1)))))))) }

def c_Objects_unionobject_c_unionbuilder_init_L143_spec : Prop :=
  ∀ (h : CHeap) (o_ub : Nat) (a_is_checked : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq ((s_1.2.setField o_ub "args" s_1.1).fields o_ub "args") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unionobject_c_unionbuilder_init_L143_fn [(CVal.ptr o_ub), a_is_checked] h).fields o_ub "args" = s_1.1 ∧ (∀ f' : String, f' ≠ "args" → (callCFuncHeap c_Objects_unionobject_c_unionbuilder_init_L143_fn [(CVal.ptr o_ub), a_is_checked] h).fields o_ub f' = h.fields o_ub f') ∧ callCFuncRet c_Objects_unionobject_c_unionbuilder_init_L143_fn [(CVal.ptr o_ub), a_is_checked] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PySet_New" [(CVal.int 0)] (s_1.2.setField o_ub "args" s_1.1); (((evalBinOp .eq ((s_1.2.setField o_ub "args" s_1.1).fields o_ub "args") (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_2.2.setField o_ub "hashable_args" s_2.1).fields o_ub "hashable_args") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_unionbuilder_init_L143_fn [(CVal.ptr o_ub), a_is_checked] h = (CVal.int 0))))

theorem c_Objects_unionobject_c_unionbuilder_init_L143_thm : c_Objects_unionobject_c_unionbuilder_init_L143_spec := by unfold c_Objects_unionobject_c_unionbuilder_init_L143_spec c_Objects_unionobject_c_unionbuilder_init_L143_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:280-318` (`union_repr`). -/
def c_Objects_unionobject_c_union_repr_L280_fn (fuel : Nat) : CFunc :=
  { name := "union_repr"
    pyFile := "Objects/unionobject.c"
    lineStart := 280
    lineEnd := 318
    params := ["self"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "len" "PyTuple_GET_SIZE" [(.field (.var "alias") "args")]) (.seq (.assignLocal "estimate" (.ite (.binop .le (.var "len") (.binop .div (.int 9223372036854775807) (.int 6))) (.binop .mul (.var "len") (.int 6)) (.var "len"))) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.var "estimate")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str " | "), (.int 3)]) (.int 0))) .nop .nop) (.seq (.assignLocal "p" (.index (.field (.field (.var "alias") "args") "ob_item") (.var "i"))) (.ifElse (.binop .lt (.call "_Py_typing_type_repr" [(.var "writer"), (.var "p")]) (.int 0)) .nop .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))) }

def c_Objects_unionobject_c_union_repr_L280_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "args")] h; let s_2 := defaultCEnv "PyUnicodeWriter_Create" [(if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 6)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 6)), s_1.2) else (s_1.1, s_1.2)).1] (if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 6)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 6)), s_1.2) else (s_1.1, s_1.2)).2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unionobject_c_union_repr_L280_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "args")] h; let s_2 := defaultCEnv "PyUnicodeWriter_Create" [(if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 6)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 6)), s_1.2) else (s_1.1, s_1.2)).1] (if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 6)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 6)), s_1.2) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "PyUnicodeWriter_Finish" [s_2.1] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unionobject_c_union_repr_L280_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_unionobject_c_union_repr_L280_thm : c_Objects_unionobject_c_union_repr_L280_spec := by unfold c_Objects_unionobject_c_union_repr_L280_spec c_Objects_unionobject_c_union_repr_L280_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:422-436` (`union_getattro`). -/
def c_Objects_unionobject_c_union_getattro_L422_fn (fuel : Nat) : CFunc :=
  { name := "union_getattro"
    pyFile := "Objects/unionobject.c"
    lineStart := 422
    lineEnd := 436
    params := ["self", "name"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.assignLocal "p" (.var "cls_attrs")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) .nop .nop) (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.unop .deref (.var "p"))]) (.ret (.call "PyObject_GetAttr" [(.call "_Py_TYPE_impl" [(.var "alias")]), (.var "name")])) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) .nop) (.ret (.call "PyObject_GenericGetAttr" [(.var "self"), (.var "name")])))) }

def c_Objects_unionobject_c_union_getattro_L422_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetAttr" [a_self, a_name] s_2.2; ((s_2.1).truthy = false → (callCFuncRet (c_Objects_unionobject_c_union_getattro_L422_fn (fuel + 2)) [a_self, a_name] h = s_3.1)))

theorem c_Objects_unionobject_c_union_getattro_L422_thm : c_Objects_unionobject_c_union_getattro_L422_spec := by unfold c_Objects_unionobject_c_union_getattro_L422_spec c_Objects_unionobject_c_union_getattro_L422_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:79-103` (`clear_weakref_lock_held`). -/
def c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_fn : CFunc :=
  { name := "clear_weakref_lock_held"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 79
    lineEnd := 103
    params := ["self", "callback"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "self") "wr_object") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "list" "_PyObject_GET_WEAKREFS_LISTPTR" [(.field (.var "self") "wr_object")]) (.seq (.ifElse (.binop .eq (.unop .deref (.var "list")) (.var "self")) (.exprStmt (.field (.var "self") "wr_next")) .nop) (.seq (.assignField (.var "self") "wr_object" (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.binop .ne (.field (.var "self") "wr_prev") (.int 0)) (.assignField (.field (.var "self") "wr_prev") "wr_next" (.field (.var "self") "wr_next")) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "wr_next") (.int 0)) (.assignField (.field (.var "self") "wr_next") "wr_prev" (.field (.var "self") "wr_prev")) .nop) (.seq (.assignField (.var "self") "wr_prev" (.int 0)) (.assignField (.var "self") "wr_next" (.int 0)))))))) .nop) (.ifElse (.binop .ne (.var "callback") (.int 0)) (.seq (.exprStmt (.field (.var "self") "wr_callback")) (.assignField (.var "self") "wr_callback" (.int 0))) .nop)) }

def c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_callback : CVal),
    (let s_1 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [(h.fields o_self "wr_object")] h; (((evalBinOp .ne (h.fields o_self "wr_object") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_1.1) (CVal.ptr o_self))).truthy = true → ((evalBinOp .ne ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_prev") (CVal.int 0))).truthy = false → ((evalBinOp .ne ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_next") (CVal.int 0))).truthy = true → ((evalBinOp .ne a_callback (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_fn [(CVal.ptr o_self), a_callback] h).fields = ((((setFieldVal (s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))) ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_next") "wr_prev" ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_prev")).setField o_self "wr_prev" (CVal.int 0)).setField o_self "wr_next" (CVal.int 0))).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_fn [(CVal.ptr o_self), a_callback] h).exc = ((((setFieldVal (s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))) ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_next") "wr_prev" ((s_1.2.setField o_self "wr_object" (evalUnOp .addr (CVal.opaque "Py_None" []))).fields o_self "wr_prev")).setField o_self "wr_prev" (CVal.int 0)).setField o_self "wr_next" (CVal.int 0))).exc)))

theorem c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_thm : c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_spec := by unfold c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_spec c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:249-273` (`weakref_richcompare`). -/
def c_Objects_weakrefobject_c_weakref_richcompare_L249_fn : CFunc :=
  { name := "weakref_richcompare"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 249
    lineEnd := 273
    params := ["self", "other", "op"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.unop .not (.binop .or (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))]))))) (.unop .not (.binop .or (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))]))))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "self")]) (.seq (.callAssign "other_obj" "_PyWeakref_GET_REF" [(.var "other")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "other_obj") (.int 0))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "other_obj")])) (.seq (.assignLocal "res" (.binop .eq (.var "self") (.var "other"))) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.assignLocal "res" (.unop .not (.var "res"))) .nop) (.ifElse (.var "res") (.ret (.unop .addr (.bool true))) (.ret (.unop .addr (.bool false)))))))) .nop) (.seq (.callAssign "res" "PyObject_RichCompare" [(.var "obj"), (.var "other_obj"), (.var "op")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "other_obj")])) (.ret (.var "res"))))))))) }

def c_Objects_weakrefobject_c_weakref_richcompare_L249_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal) (a_op : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_other, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))) (evalUnOp .not (evalBinOp .or s_1.1 (evalBinOp .or s_2.1 s_3.1)))) (evalUnOp .not (evalBinOp .or s_4.1 (evalBinOp .or s_5.1 s_6.1))))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_richcompare_L249_fn [a_self, a_other, a_op] h = (evalUnOp .addr CVal.null))))

theorem c_Objects_weakrefobject_c_weakref_richcompare_L249_thm : c_Objects_weakrefobject_c_weakref_richcompare_L249_spec := by unfold c_Objects_weakrefobject_c_weakref_richcompare_L249_spec c_Objects_weakrefobject_c_weakref_richcompare_L249_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:334-357` (`try_reuse_basic_ref`). -/
def c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_fn : CFunc :=
  { name := "try_reuse_basic_ref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 334
    lineEnd := 357
    params := ["list", "type", "callback"]
    body := (.seq (.ifElse (.binop .ne (.var "callback") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "get_basic_refs" [(.var "list"), (.unop .addr (.var "ref")), (.unop .addr (.var "proxy"))])) (.seq (.assignLocal "cand" (.int 0)) (.seq (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_RefType"))) (.assignLocal "cand" (.var "ref")) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_ProxyType"))) (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_CallableProxyType")))) (.assignLocal "cand" (.var "proxy")) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "cand") (.int 0)) (.call "_Py_TryIncref" [(.var "cand")])) (.ret (.var "cand")) .nop) (.ret (.int 0)))))))) }

def c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_spec : Prop :=
  ∀ (h : CHeap) (a_list : CVal) (a_type : CVal) (a_callback : CVal),
    (((evalBinOp .ne a_callback (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_fn [a_list, a_type, a_callback] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "get_basic_refs" [a_list, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TryIncref" [CVal.null] s_1.2; (((evalBinOp .ne a_callback (CVal.int 0))).truthy = false → ((evalBinOp .eq a_type (evalUnOp .addr CVal.null))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_fn [a_list, a_type, a_callback] h = CVal.null)))

theorem c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_thm : c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_spec := by unfold c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_spec c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:415-457` (`get_or_create_weakref`). -/
def c_Objects_weakrefobject_c_get_or_create_weakref_L415_fn : CFunc :=
  { name := "get_or_create_weakref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 415
    lineEnd := 457
    params := ["type", "obj", "callback"]
    body := (.seq (.ifElse (.unop .not (.call "_PyType_SUPPORTS_WEAKREFS" [(.call "_Py_TYPE_impl" [(.var "obj")])])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot create weak reference to '%s' object"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "callback") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "callback" (.int 0)) .nop) (.seq (.callAssign "list" "_PyObject_GET_WEAKREFS_LISTPTR" [(.var "obj")]) (.ifElse (.binop .or (.binop .or (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_RefType"))) (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_ProxyType")))) (.binop .eq (.var "type") (.unop .addr (.var "_PyWeakref_CallableProxyType")))) (.seq (.callAssign "basic_ref" "try_reuse_basic_ref" [(.unop .deref (.var "list")), (.var "type"), (.var "callback")]) (.seq (.ifElse (.binop .ne (.var "basic_ref") (.int 0)) (.ret (.var "basic_ref")) .nop) (.seq (.callAssign "newref" "allocate_weakref" [(.var "type"), (.var "obj"), (.var "callback")]) (.seq (.ifElse (.binop .eq (.var "newref") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "insert_weakref" [(.var "newref"), (.var "list")])) (.ret (.var "newref"))))))) (.seq (.callAssign "newref" "allocate_weakref" [(.var "type"), (.var "obj"), (.var "callback")]) (.seq (.ifElse (.binop .eq (.var "newref") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "insert_weakref" [(.var "newref"), (.var "list")])) (.ret (.var "newref"))))))))) }

def c_Objects_weakrefobject_c_get_or_create_weakref_L415_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_obj : CVal) (a_callback : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_get_or_create_weakref_L415_fn [a_type, a_obj, a_callback] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_get_or_create_weakref_L415_fn [a_type, a_obj, a_callback] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [a_obj] s_2.2; let s_4 := defaultCEnv "allocate_weakref" [a_type, a_obj, a_callback] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_callback (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_get_or_create_weakref_L415_fn [a_type, a_obj, a_callback] h = s_4.1)))

theorem c_Objects_weakrefobject_c_get_or_create_weakref_L415_thm : c_Objects_weakrefobject_c_get_or_create_weakref_L415_spec := by unfold c_Objects_weakrefobject_c_get_or_create_weakref_L415_spec c_Objects_weakrefobject_c_get_or_create_weakref_L415_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:1036-1117` (`PyObject_ClearWeakRefs`). -/
def c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_fn (fuel : Nat) : CFunc :=
  { name := "PyObject_ClearWeakRefs"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1036
    lineEnd := 1117
    params := ["object"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "object") (.int 0)) (.unop .not (.call "_PyType_SUPPORTS_WEAKREFS" [(.call "_Py_TYPE_impl" [(.var "object")])]))) (.binop .ne (.call "_Py_REFCNT" [(.var "object")]) (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/weakrefobject.c"), (.int 1044)])) (.ret .void)) .nop) (.seq (.callAssign "list" "_PyObject_GET_WEAKREFS_LISTPTR" [(.var "object")]) (.seq (.ifElse (.binop .eq (.unop .deref (.var "list")) (.int 0)) (.ret .void) .nop) (.seq (.seq (.assignLocal "done" (.int 0)) (.whileLoop fuel (.unop .not (.var "done")) (.seq (.ifElse (.binop .and (.binop .ne (.unop .deref (.var "list")) (.int 0)) (.call "is_basic_ref_or_proxy" [(.unop .deref (.var "list"))])) (.seq (.exprStmt (.call "clear_weakref_lock_held" [(.unop .deref (.var "list")), (.unop .addr (.var "callback"))])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.assignLocal "done" (.binop .or (.binop .eq (.unop .deref (.var "list")) (.int 0)) (.unop .not (.call "is_basic_ref_or_proxy" [(.unop .deref (.var "list"))]))))))) (.seq (.callAssign "num_weakrefs" "_PyWeakref_GetWeakrefCount" [(.var "object")]) (.seq (.ifElse (.binop .eq (.var "num_weakrefs") (.int 0)) (.ret .void) .nop) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "tuple" "PyTuple_New" [(.binop .mul (.var "num_weakrefs") (.int 2))]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.seq (.exprStmt (.call "_PyWeakref_ClearWeakRefsNoCallbacks" [(.var "object")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing object weakrefs")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret .void)))) .nop) (.seq (.assignLocal "num_items" (.int 0)) (.seq (.seq (.assignLocal "done" (.int 0)) (.whileLoop fuel (.unop .not (.var "done")) (.seq (.assignLocal "callback" (.int 0)) (.seq (.assignLocal "cur" (.unop .deref (.var "list"))) (.seq (.ifElse (.binop .ne (.var "cur") (.int 0)) (.seq (.exprStmt (.call "clear_weakref_lock_held" [(.var "cur"), (.unop .addr (.var "callback"))])) (.ifElse (.call "_Py_TryIncref" [(.var "cur")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "tuple"), (.var "num_items"), (.var "cur")])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "tuple"), (.binop .add (.var "num_items") (.int 1)), (.var "callback")])) (.seq (.assignLocal "num_items" (.binop .add (.var "num_items") (.int 2))) (.assignLocal "callback" (.int 0)))))) .nop)) .nop) (.seq (.assignLocal "done" (.binop .eq (.unop .deref (.var "list")) (.int 0))) (.exprStmt (.call "Py_XDECREF" [(.var "callback")])))))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num_items")) (.seq (.seq (.assignLocal "callback" (.index (.field (.var "tuple") "ob_item") (.binop .add (.var "i") (.int 1)))) (.ifElse (.binop .ne (.var "callback") (.int 0)) (.seq (.assignLocal "weakref" (.index (.field (.var "tuple") "ob_item") (.var "i"))) (.exprStmt (.call "handle_callback" [(.var "weakref"), (.var "callback")]))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 2)))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))))))))))))))) }

def c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_object : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_object] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_REFCNT" [a_object] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_object (CVal.int 0)) (evalUnOp .not s_2.1)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_fn (fuel + 2)) [a_object] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_object] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_REFCNT" [a_object] s_2.2; let s_4 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [a_object] s_3.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_object (CVal.int 0)) (evalUnOp .not s_2.1)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref s_4.1) (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_fn (fuel + 2)) [a_object] h = CVal.void)))

theorem c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_thm : c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_spec := by unfold c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_spec c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:831-851` (`_PyPegen_seq_delete_starred_exprs`). -/
def c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_delete_starred_exprs"
    pyFile := "Parser/action_helpers.c"
    lineStart := 831
    lineEnd := 851
    params := ["p", "kwargs"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "kwargs") (.int 0)) (.int 0) (.field (.var "kwargs") "size"))) (.seq (.assignLocal "new_len" (.binop .sub (.var "len") (.call "_seq_number_of_starred_exprs" [(.var "kwargs")]))) (.seq (.ifElse (.binop .eq (.var "new_len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "new_seq" "_Py_asdl_keyword_seq_new" [(.var "new_len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.assignLocal "idx" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "k" (.index (.field (.var "kwargs") "elements") (.var "i"))) (.ifElse (.field (.var "k") "is_keyword") (.exprStmt (.field (.var "k") "element")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq"))))))))) }

def c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_kwargs : Nat),
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwargs "size"), h)).2; (((evalBinOp .eq (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwargs "size"), h)).1 s_1.1) (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwargs "size"), h)).2; let s_2 := defaultCEnv "_Py_asdl_keyword_seq_new" [(evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwargs "size"), h)).1 s_1.1), (s_1.2.fields o_p "arena")] s_1.2; (((evalBinOp .eq (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwargs "size"), h)).1 s_1.1) (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = (CVal.int 0))))

theorem c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_thm : c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_spec c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:874-897` (`_PyPegen_make_module`). -/
def c_Parser_action_helpers_c__PyPegen_make_module_L874_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_make_module"
    pyFile := "Parser/action_helpers.c"
    lineStart := 874
    lineEnd := 897
    params := ["p", "a"]
    body := (.seq (.assignLocal "type_ignores" (.int 0)) (.seq (.assignLocal "num" (.field (.field (.var "p") "type_ignore_comments") "num_items")) (.seq (.ifElse (.binop .gt (.var "num") (.int 0)) (.seq (.callAssign "type_ignores" "_Py_asdl_type_ignore_seq_new" [(.var "num"), (.field (.var "p") "arena")]) (.seq (.ifElse (.binop .eq (.var "type_ignores") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num")) (.seq (.seq (.callAssign "tag" "_PyPegen_new_type_comment" [(.var "p"), (.field (.index (.field (.field (.var "p") "type_ignore_comments") "items") (.var "i")) "comment")]) (.seq (.ifElse (.binop .eq (.var "tag") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "ti" "_PyAST_TypeIgnore" [(.field (.index (.field (.field (.var "p") "type_ignore_comments") "items") (.var "i")) "lineno"), (.var "tag"), (.field (.var "p") "arena")]) (.seq (.ifElse (.binop .eq (.var "ti") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.var "ti")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) .nop) (.ret (.call "_PyAST_Module" [(.var "a"), (.var "type_ignores"), (.field (.var "p") "arena")]))))) }

def c_Parser_action_helpers_c__PyPegen_make_module_L874_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (a_a : CVal),
    (let s_1 := defaultCEnv "_PyAST_Module" [a_a, (CVal.int 0), (h.fields o_p "arena")] h; (((evalBinOp .gt (fieldVal h (h.fields o_p "type_ignore_comments") "num_items") (CVal.int 0))).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_make_module_L874_fn (fuel + 2)) [(CVal.ptr o_p), a_a] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_type_ignore_seq_new" [(fieldVal h (h.fields o_p "type_ignore_comments") "num_items"), (h.fields o_p "arena")] h; (((evalBinOp .gt (fieldVal h (h.fields o_p "type_ignore_comments") "num_items") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_make_module_L874_fn (fuel + 2)) [(CVal.ptr o_p), a_a] h = (CVal.int 0))))

theorem c_Parser_action_helpers_c__PyPegen_make_module_L874_thm : c_Parser_action_helpers_c__PyPegen_make_module_L874_spec := by unfold c_Parser_action_helpers_c__PyPegen_make_module_L874_spec c_Parser_action_helpers_c__PyPegen_make_module_L874_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:60-96` (`tok_nextc`). -/
def c_Parser_lexer_lexer_c_tok_nextc_L60_fn (fuel : Nat) : CFunc :=
  { name := "tok_nextc"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 60
    lineEnd := 96
    params := ["tok"]
    body := (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.ifElse (.binop .ne (.field (.var "tok") "cur") (.field (.var "tok") "inp")) (.seq (.ifElse (.binop .ge (.field (.var "tok") "col_offset") (.int 2147483647)) (.seq (.assignField (.var "tok") "done" (.int 29)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "tok") "col_offset" (.binop .add (.field (.var "tok") "col_offset") (.int 1))) (.ret (.binop .band (.unop .deref (.binop .add (.field (.var "tok") "cur") (.int 1))) (.int 255))))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "tok") "done") (.int 10)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "rc" "underflow" [(.var "tok")]) (.seq (.ifElse (.unop .not (.var "rc")) (.seq (.assignField (.var "tok") "cur" (.field (.var "tok") "inp")) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "tok") "line_start" (.field (.var "tok") "cur")) (.ifElse (.call "contains_null_bytes" [(.field (.var "tok") "line_start"), (.binop .sub (.field (.var "tok") "inp") (.field (.var "tok") "line_start"))]) (.seq (.exprStmt (.call "_PyTokenizer_syntaxerror" [(.var "tok"), (.str "source code cannot contain null bytes")])) (.seq (.assignField (.var "tok") "cur" (.field (.var "tok") "inp")) (.ret (.unop .neg (.int 1))))) .nop)))))))) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Parser_lexer_lexer_c_tok_nextc_L60_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tok : Nat),
    (((CVal.bool true)).truthy = true → ((evalBinOp .ne (h.fields o_tok "cur") (h.fields o_tok "inp"))).truthy = false → ((evalBinOp .ne (h.fields o_tok "done") (CVal.int 10))).truthy = true → (callCFuncRet (c_Parser_lexer_lexer_c_tok_nextc_L60_fn (fuel + 2)) [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((CVal.bool true)).truthy = true → ((evalBinOp .ne (h.fields o_tok "cur") (h.fields o_tok "inp"))).truthy = true → ((evalBinOp .ge (h.fields o_tok "col_offset") (CVal.int 2147483647))).truthy = true → ((callCFuncHeap (c_Parser_lexer_lexer_c_tok_nextc_L60_fn (fuel + 2)) [(CVal.ptr o_tok)] h).fields o_tok "done" = (CVal.int 29) ∧ (∀ f' : String, f' ≠ "done" → (callCFuncHeap (c_Parser_lexer_lexer_c_tok_nextc_L60_fn (fuel + 2)) [(CVal.ptr o_tok)] h).fields o_tok f' = h.fields o_tok f') ∧ callCFuncRet (c_Parser_lexer_lexer_c_tok_nextc_L60_fn (fuel + 2)) [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Parser_lexer_lexer_c_tok_nextc_L60_thm : c_Parser_lexer_lexer_c_tok_nextc_L60_spec := by unfold c_Parser_lexer_lexer_c_tok_nextc_L60_spec c_Parser_lexer_lexer_c_tok_nextc_L60_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:114-237` (`set_ftstring_expr`). -/
def c_Parser_lexer_lexer_c_set_ftstring_expr_L114_fn (fuel : Nat) : CFunc :=
  { name := "set_ftstring_expr"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 114
    lineEnd := 237
    params := ["tok", "token", "c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "token") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "c") (.int 125)) (.binop .eq (.var "c") (.int 58))) (.binop .eq (.var "c") (.int 33)))])) (.seq (.assignLocal "tok_mode" (.unop .addr (.index (.field (.var "tok") "tok_mode_stack") (.field (.var "tok") "tok_mode_stack_index")))) (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.field (.var "tok_mode") "in_debug") (.binop .eq (.field (.var "tok_mode") "string_kind") (.int 1)))) (.field (.var "token") "metadata")) (.ret (.int 0)) .nop) (.seq (.assignLocal "expression" (.field (.var "tok_mode") "last_expr_start")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "expression") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "expression") (.field (.var "tok") "start"))])) (.seq (.assignLocal "expression_size" (.binop .sub (.field (.var "tok") "start") (.var "expression"))) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "hash_detected" (.int 0)) (.seq (.assignLocal "in_string" (.int 0)) (.seq (.assignLocal "quote_char" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "expression_size")) (.seq (.seq (.assignLocal "ch" (.index (.var "expression") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "ch") (.int 92)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "ch") (.int 34)) (.binop .eq (.var "ch") (.int 39))) (.ifElse (.unop .not (.var "in_string")) (.seq (.assignLocal "in_string" (.int 1)) (.assignLocal "quote_char" (.var "ch"))) (.ifElse (.binop .eq (.var "ch") (.var "quote_char")) (.assignLocal "in_string" (.int 0)) .nop)) .nop) (.ifElse (.binop .and (.binop .eq (.var "ch") (.int 35)) (.unop .not (.var "in_string"))) (.assignLocal "hash_detected" (.int 1)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.var "hash_detected") (.seq (.callAssign "result" "PyMem_Malloc" [(.binop .mul (.binop .add (.var "expression_size") (.int 1)) (.opaque "sizeof_char" []))]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.assignLocal "j" (.int 0)) (.seq (.assignLocal "in_string" (.int 0)) (.seq (.assignLocal "quote_char" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "expression_size")) (.seq (.assignLocal "ch" (.index (.var "expression") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "ch") (.int 92)) (.seq (.assignIndex (.var "result") (.binop .add (.var "j") (.int 1)) (.var "ch")) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 1))) (.ifElse (.binop .lt (.var "i") (.var "expression_size")) (.assignIndex (.var "result") (.binop .add (.var "j") (.int 1)) (.index (.var "expression") (.var "i"))) .nop))) (.ifElse (.binop .or (.binop .eq (.var "ch") (.int 34)) (.binop .eq (.var "ch") (.int 39))) (.seq (.ifElse (.unop .not (.var "in_string")) (.seq (.assignLocal "in_string" (.int 1)) (.assignLocal "quote_char" (.var "ch"))) (.ifElse (.binop .eq (.var "ch") (.var "quote_char")) (.assignLocal "in_string" (.int 0)) .nop)) (.assignIndex (.var "result") (.binop .add (.var "j") (.int 1)) (.var "ch"))) (.ifElse (.binop .and (.binop .eq (.var "ch") (.int 35)) (.unop .not (.var "in_string"))) (.seq (.whileLoop fuel (.binop .and (.binop .lt (.var "i") (.var "expression_size")) (.binop .ne (.index (.var "expression") (.var "i")) (.int 10))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))) (.ifElse (.binop .lt (.var "i") (.var "expression_size")) (.assignIndex (.var "result") (.binop .add (.var "j") (.int 1)) (.int 10)) .nop)) (.assignIndex (.var "result") (.binop .add (.var "j") (.int 1)) (.var "ch"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignIndex (.var "result") (.var "j") (.int 0)) (.seq (.callAssign "res" "PyUnicode_DecodeUTF8" [(.var "result"), (.var "j"), (.int 0)]) (.exprStmt (.call "PyMem_Free" [(.var "result")]))))))))))) (.callAssign "res" "PyUnicode_DecodeUTF8" [(.var "expression"), (.var "expression_size"), (.int 0)])) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "token") "metadata" (.var "res")) (.ret (.int 0)))))))))))))))))) }

def c_Parser_lexer_lexer_c_set_ftstring_expr_L114_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tok : Nat) (o_token : Nat) (a_c : CVal),
    (((evalBinOp .or (evalUnOp .not (evalBinOp .or (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))) "in_debug") (evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))) "string_kind") (CVal.int 1)))) (h.fields o_token "metadata"))).truthy = true → (callCFuncRet (c_Parser_lexer_lexer_c_set_ftstring_expr_L114_fn (fuel + 2)) [(CVal.ptr o_tok), (CVal.ptr o_token), a_c] h = (CVal.int 0)))

theorem c_Parser_lexer_lexer_c_set_ftstring_expr_L114_thm : c_Parser_lexer_lexer_c_set_ftstring_expr_L114_spec := by unfold c_Parser_lexer_lexer_c_set_ftstring_expr_L114_spec c_Parser_lexer_lexer_c_set_ftstring_expr_L114_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:263-318` (`verify_end_of_number`). -/
def c_Parser_lexer_lexer_c_verify_end_of_number_L263_fn : CFunc :=
  { name := "verify_end_of_number"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 263
    lineEnd := 318
    params := ["tok", "c", "kind"]
    body := (.seq (.ifElse (.field (.var "tok") "tok_extra_tokens") (.ret (.int 1)) .nop) (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.binop .eq (.var "c") (.int 97)) (.callAssign "r" "lookahead" [(.var "tok"), (.str "nd")]) (.ifElse (.binop .eq (.var "c") (.int 101)) (.callAssign "r" "lookahead" [(.var "tok"), (.str "lse")]) (.ifElse (.binop .eq (.var "c") (.int 102)) (.callAssign "r" "lookahead" [(.var "tok"), (.str "or")]) (.ifElse (.binop .eq (.var "c") (.int 105)) (.seq (.callAssign "c2" "tok_nextc" [(.var "tok")]) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "c2") (.int 102)) (.binop .eq (.var "c2") (.int 110))) (.binop .eq (.var "c2") (.int 115))) (.assignLocal "r" (.int 1)) .nop) (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c2")])))) (.ifElse (.binop .eq (.var "c") (.int 111)) (.callAssign "r" "lookahead" [(.var "tok"), (.str "r")]) (.ifElse (.binop .eq (.var "c") (.int 110)) (.callAssign "r" "lookahead" [(.var "tok"), (.str "ot")]) .nop)))))) (.seq (.ifElse (.var "r") (.seq (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c")])) (.seq (.ifElse (.call "_PyTokenizer_parser_warn" [(.var "tok"), (.var "PyExc_SyntaxWarning"), (.str "invalid %s literal"), (.var "kind")]) (.ret (.int 0)) .nop) (.exprStmt (.call "tok_nextc" [(.var "tok")])))) (.ifElse (.binop .and (.binop .lt (.var "c") (.int 128)) (.binop .or (.binop .or (.binop .or (.binop .or (.binop .and (.binop .ge (.var "c") (.int 97)) (.binop .le (.var "c") (.int 122))) (.binop .and (.binop .ge (.var "c") (.int 65)) (.binop .le (.var "c") (.int 90)))) (.binop .and (.binop .ge (.var "c") (.int 48)) (.binop .le (.var "c") (.int 57)))) (.binop .eq (.var "c") (.int 95))) (.binop .ge (.var "c") (.int 128)))) (.seq (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c")])) (.seq (.exprStmt (.call "_PyTokenizer_syntaxerror" [(.var "tok"), (.str "invalid %s literal"), (.var "kind")])) (.ret (.int 0)))) .nop)) (.ret (.int 1)))))) }

def c_Parser_lexer_lexer_c_verify_end_of_number_L263_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_c : CVal) (a_kind : CVal),
    (((h.fields o_tok "tok_extra_tokens")).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_verify_end_of_number_L263_fn [(CVal.ptr o_tok), a_c, a_kind] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "lookahead" [(CVal.ptr o_tok), (CVal.str "nd")] h; (((h.fields o_tok "tok_extra_tokens")).truthy = false → ((evalBinOp .eq a_c (CVal.int 97))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .lt a_c (CVal.int 128)) (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ge a_c (CVal.int 97)) (evalBinOp .le a_c (CVal.int 122))) (evalBinOp .and (evalBinOp .ge a_c (CVal.int 65)) (evalBinOp .le a_c (CVal.int 90)))) (evalBinOp .and (evalBinOp .ge a_c (CVal.int 48)) (evalBinOp .le a_c (CVal.int 57)))) (evalBinOp .eq a_c (CVal.int 95))) (evalBinOp .ge a_c (CVal.int 128))))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_verify_end_of_number_L263_fn [(CVal.ptr o_tok), a_c, a_kind] h = (CVal.int 0))))

theorem c_Parser_lexer_lexer_c_verify_end_of_number_L263_thm : c_Parser_lexer_lexer_c_verify_end_of_number_L263_spec := by unfold c_Parser_lexer_lexer_c_verify_end_of_number_L263_spec c_Parser_lexer_lexer_c_verify_end_of_number_L263_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:322-368` (`verify_identifier`). -/
def c_Parser_lexer_lexer_c_verify_identifier_L322_fn : CFunc :=
  { name := "verify_identifier"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 322
    lineEnd := 368
    params := ["tok"]
    body := (.seq (.ifElse (.field (.var "tok") "tok_extra_tokens") (.ret (.int 1)) .nop) (.seq (.ifElse (.field (.var "tok") "decoding_erred") (.ret (.int 0)) .nop) (.seq (.callAssign "s" "PyUnicode_DecodeUTF8" [(.field (.var "tok") "start"), (.binop .sub (.field (.var "tok") "cur") (.field (.var "tok") "start")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_UnicodeDecodeError")]) (.assignField (.var "tok") "done" (.int 22)) (.assignField (.var "tok") "done" (.int 17))) (.ret (.int 0))) .nop) (.seq (.callAssign "invalid" "_PyUnicode_ScanIdentifier" [(.var "s")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "invalid") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "s")]) (.int 0))])) (.seq (.ifElse (.binop .lt (.var "invalid") (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "s")])) (.seq (.callAssign "ch" "PyUnicode_READ_CHAR" [(.var "s"), (.var "invalid")]) (.seq (.ifElse (.binop .lt (.binop .add (.var "invalid") (.int 1)) (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "s")])) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "s")), (.call "PyUnicode_Substring" [(.var "s"), (.int 0), (.binop .add (.var "invalid") (.int 1))])])) (.seq (.ifElse (.binop .ne (.var "s") (.int 0)) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "s")), (.call "PyUnicode_AsUTF8String" [(.var "s")])])) .nop) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.assignField (.var "tok") "done" (.int 17)) (.ret (.int 0))) .nop) (.assignField (.var "tok") "cur" (.binop .add (.field (.var "tok") "start") (.call "__cwp_PyBytes_GET_SIZE" [(.var "s")])))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "s")])) (.seq (.ifElse (.call "_PyUnicode_IsPrintable" [(.var "ch")]) (.exprStmt (.call "_PyTokenizer_syntaxerror" [(.var "tok"), (.str "invalid character '%c' (U+%04X)"), (.var "ch"), (.var "ch")])) (.exprStmt (.call "_PyTokenizer_syntaxerror" [(.var "tok"), (.str "invalid non-printable character U+%04X"), (.var "ch")]))) (.ret (.int 0)))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "s")])) (.ret (.int 1))))))))))) }

def c_Parser_lexer_lexer_c_verify_identifier_L322_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (((h.fields o_tok "tok_extra_tokens")).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_verify_identifier_L322_fn [(CVal.ptr o_tok)] h = (CVal.int 1))) ∧
    (((h.fields o_tok "tok_extra_tokens")).truthy = false → ((h.fields o_tok "decoding_erred")).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_verify_identifier_L322_fn [(CVal.ptr o_tok)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyUnicode_DecodeUTF8" [(h.fields o_tok "start"), (evalBinOp .sub (h.fields o_tok "cur") (h.fields o_tok "start")), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_1.2; (((h.fields o_tok "tok_extra_tokens")).truthy = false → ((h.fields o_tok "decoding_erred")).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_verify_identifier_L322_fn [(CVal.ptr o_tok)] h = (CVal.int 0))))

theorem c_Parser_lexer_lexer_c_verify_identifier_L322_thm : c_Parser_lexer_lexer_c_verify_identifier_L322_spec := by unfold c_Parser_lexer_lexer_c_verify_identifier_L322_spec c_Parser_lexer_lexer_c_verify_identifier_L322_fn; c_wp_loop

/-- Mirror of `Parser/lexer/state.c:13-67` (`_PyTokenizer_tok_new`). -/
def c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_fn : CFunc :=
  { name := "_PyTokenizer_tok_new"
    pyFile := "Parser/lexer/state.c"
    lineStart := 13
    lineEnd := 67
    params := []
    body := (.seq (.callAssign "tok" "PyMem_Calloc" [(.int 1), (.opaque "sizeof_struct_tok_state" [])]) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "tok") "buf" (.int 0)) (.seq (.assignField (.var "tok") "fp_interactive" (.int 0)) (.seq (.assignField (.var "tok") "interactive_src_start" (.int 0)) (.seq (.assignField (.var "tok") "interactive_src_end" (.int 0)) (.seq (.assignField (.var "tok") "start" (.int 0)) (.seq (.assignField (.var "tok") "end" (.int 0)) (.seq (.assignField (.var "tok") "done" (.int 10)) (.seq (.assignField (.var "tok") "fp" (.int 0)) (.seq (.assignField (.var "tok") "input" (.int 0)) (.seq (.assignField (.var "tok") "tabsize" (.int 8)) (.seq (.assignField (.var "tok") "indent" (.int 0)) (.seq (.assignIndex (.field (.var "tok") "indstack") (.int 0) (.int 0)) (.seq (.assignField (.var "tok") "atbol" (.int 1)) (.seq (.assignField (.var "tok") "pendin" (.int 0)) (.seq (.assignField (.var "tok") "prompt" (.int 0)) (.seq (.assignField (.var "tok") "lineno" (.int 0)) (.seq (.assignField (.var "tok") "starting_col_offset" (.unop .neg (.int 1))) (.seq (.assignField (.var "tok") "col_offset" (.unop .neg (.int 1))) (.seq (.assignField (.var "tok") "level" (.int 0)) (.seq (.assignIndex (.field (.var "tok") "altindstack") (.int 0) (.int 0)) (.seq (.assignField (.var "tok") "decoding_state" (.int 0)) (.seq (.assignField (.var "tok") "decoding_erred" (.int 0)) (.seq (.assignField (.var "tok") "enc" (.int 0)) (.seq (.assignField (.var "tok") "encoding" (.int 0)) (.seq (.assignField (.var "tok") "cont_line" (.int 0)) (.seq (.assignField (.var "tok") "filename" (.int 0)) (.seq (.assignField (.var "tok") "module" (.int 0)) (.seq (.assignField (.var "tok") "decoding_readline" (.int 0)) (.seq (.assignField (.var "tok") "decoding_buffer" (.int 0)) (.seq (.assignField (.var "tok") "readline" (.int 0)) (.seq (.assignField (.var "tok") "type_comments" (.int 0)) (.seq (.assignField (.var "tok") "interactive_underflow" (.int 0)) (.seq (.assignField (.var "tok") "underflow" (.int 0)) (.seq (.assignField (.var "tok") "str" (.int 0)) (.seq (.assignField (.var "tok") "report_warnings" (.int 1)) (.seq (.assignField (.var "tok") "tok_extra_tokens" (.int 0)) (.seq (.assignField (.var "tok") "comment_newline" (.int 0)) (.seq (.assignField (.var "tok") "implicit_newline" (.int 0)) (.seq (.assignIndex (.field (.var "tok") "tok_mode_stack") (.int 0) (.opaque "compound_lit" [])) (.seq (.assignField (.var "tok") "tok_mode_stack_index" (.int 0)) (.ret (.var "tok")))))))))))))))))))))))))))))))))))))))))))) }

def c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMem_Calloc" [(CVal.int 1), (CVal.opaque "sizeof_struct_tok_state" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_fn [] h).exc.isSome = true ∧ callCFuncRet c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_fn [] h = (CVal.int 0))))

theorem c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_thm : c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_spec := by unfold c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_spec c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_fn; c_wp_loop

/-- Mirror of `Parser/lexer/state.c:117-137` (`_PyLexer_token_setup`). -/
def c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn : CFunc :=
  { name := "_PyLexer_token_setup"
    pyFile := "Parser/lexer/state.c"
    lineStart := 117
    lineEnd := 137
    params := ["tok", "token", "type", "start", "end"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .and (.binop .eq (.var "start") (.int 0)) (.binop .eq (.var "end") (.int 0))) (.binop .and (.binop .ne (.var "start") (.int 0)) (.binop .ne (.var "end") (.int 0))))])) (.seq (.assignField (.var "token") "level" (.field (.var "tok") "level")) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "type") (.int 3)) (.binop .eq (.var "type") (.int 60))) (.binop .eq (.var "type") (.int 63))) (.assignField (.var "token") "lineno" (.field (.var "tok") "first_lineno")) (.assignField (.var "token") "lineno" (.field (.var "tok") "lineno"))) (.seq (.assignField (.var "token") "end_lineno" (.field (.var "tok") "lineno")) (.seq (.assignField (.var "token") "col_offset" (.unop .neg (.int 1))) (.seq (.assignField (.var "token") "start" (.var "start")) (.seq (.assignField (.var "token") "end" (.var "end")) (.seq (.ifElse (.binop .and (.binop .ne (.var "start") (.int 0)) (.binop .ne (.var "end") (.int 0))) (.seq (.assignField (.var "token") "col_offset" (.field (.var "tok") "starting_col_offset")) (.assignField (.var "token") "end_col_offset" (.field (.var "tok") "col_offset"))) .nop) (.ret (.var "type")))))))))) }

def c_Parser_lexer_state_c__PyLexer_token_setup_L117_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (o_token : Nat) (a_type : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (CVal.int 3)) (evalBinOp .eq a_type (CVal.int 60))) (evalBinOp .eq a_type (CVal.int 63)))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_start (CVal.int 0)) (evalBinOp .ne a_end (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn [(CVal.ptr o_tok), (CVal.ptr o_token), a_type, a_start, a_end] h).fields o_token "level" = (h.fields o_tok "level") ∧ (callCFuncHeap c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn [(CVal.ptr o_tok), (CVal.ptr o_token), a_type, a_start, a_end] h).fields o_token "lineno" = ((h.setField o_token "level" (h.fields o_tok "level")).fields o_tok "lineno") ∧ (callCFuncHeap c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn [(CVal.ptr o_tok), (CVal.ptr o_token), a_type, a_start, a_end] h).fields o_token "end_lineno" = (((h.setField o_token "level" (h.fields o_tok "level")).setField o_token "lineno" ((h.setField o_token "level" (h.fields o_tok "level")).fields o_tok "lineno")).fields o_tok "lineno") ∧ (callCFuncHeap c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn [(CVal.ptr o_tok), (CVal.ptr o_token), a_type, a_start, a_end] h).fields o_token "col_offset" = (evalUnOp .neg (CVal.int 1)) ∧ callCFuncRet c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn [(CVal.ptr o_tok), (CVal.ptr o_token), a_type, a_start, a_end] h = a_type))

theorem c_Parser_lexer_state_c__PyLexer_token_setup_L117_thm : c_Parser_lexer_state_c__PyLexer_token_setup_L117_spec := by unfold c_Parser_lexer_state_c__PyLexer_token_setup_L117_spec c_Parser_lexer_state_c__PyLexer_token_setup_L117_fn; c_wp_loop

/-- Mirror of `Parser/myreadline.c:41-122` (`my_fgets`). -/
def c_Parser_myreadline_c_my_fgets_L41_fn (fuel : Nat) : CFunc :=
  { name := "my_fgets"
    pyFile := "Parser/myreadline.c"
    lineStart := 41
    lineEnd := 122
    params := ["tstate", "buf", "len", "fp"]
    body := (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .and (.binop .ne (.var "PyOS_InputHook") (.int 0)) (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")])) (.exprStmt (.call "PyOS_InputHook" [])) .nop) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "clearerr" [(.var "fp")])) (.seq (.callAssign "p" "fgets" [(.var "buf"), (.var "len"), (.var "fp")]) (.seq (.ifElse (.binop .ne (.var "p") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.seq (.ifElse (.call "feof" [(.var "fp")]) (.seq (.exprStmt (.call "clearerr" [(.var "fp")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "err") (.int 4)) (.seq (.exprStmt (.call "PyEval_RestoreThread" [(.var "tstate")])) (.seq (.callAssign "s" "PyErr_CheckSignals" []) (.seq (.exprStmt (.call "PyEval_SaveThread" [])) (.ifElse (.binop .lt (.var "s") (.int 0)) (.ret (.int 1)) .nop)))) .nop) (.seq (.ifElse (.call "_PyOS_InterruptOccurred" [(.var "tstate")]) (.ret (.int 1)) .nop) (.ret (.unop .neg (.int 2))))))))))))) }

def c_Parser_myreadline_c_my_fgets_L41_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (a_buf : CVal) (a_len : CVal) (a_fp : CVal),
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "PyOS_InputHook" [] s_1.2; let s_3 := defaultCEnv "clearerr" [a_fp] s_2.2; let s_4 := defaultCEnv "fgets" [a_buf, a_len, a_fp] s_3.2; (((CVal.int 1)).truthy = true → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_1.1)).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_myreadline_c_my_fgets_L41_fn (fuel + 2)) [(CVal.ptr o_tstate), a_buf, a_len, a_fp] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "PyOS_InputHook" [] s_1.2; let s_3 := defaultCEnv "clearerr" [a_fp] s_2.2; let s_4 := defaultCEnv "fgets" [a_buf, a_len, a_fp] s_3.2; let s_5 := defaultCEnv "__errno_location" [] s_4.2; let s_6 := defaultCEnv "feof" [a_fp] s_5.2; (((CVal.int 1)).truthy = true → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_1.1)).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet (c_Parser_myreadline_c_my_fgets_L41_fn (fuel + 2)) [(CVal.ptr o_tstate), a_buf, a_len, a_fp] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Parser_myreadline_c_my_fgets_L41_thm : c_Parser_myreadline_c_my_fgets_L41_spec := by unfold c_Parser_myreadline_c_my_fgets_L41_spec c_Parser_myreadline_c_my_fgets_L41_fn; c_wp_loop

/-- Mirror of `Parser/myreadline.c:378-443` (`PyOS_Readline`). -/
def c_Parser_myreadline_c_PyOS_Readline_L378_fn : CFunc :=
  { name := "PyOS_Readline"
    pyFile := "Parser/myreadline.c"
    lineStart := 378
    lineEnd := 443
    params := ["sys_stdin", "sys_stdout", "prompt"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.call "_Py_atomic_load_ptr_relaxed" [(.unop .addr (.var "_PyOS_ReadlineTState"))]) (.var "tstate")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "can't re-enter readline")])) (.ret (.int 0))) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.var "_PyOS_ReadlineLock"))])) (.seq (.exprStmt (.call "_Py_atomic_store_ptr_relaxed" [(.unop .addr (.var "_PyOS_ReadlineTState")), (.var "tstate")])) (.seq (.ifElse (.binop .eq (.var "PyOS_ReadlineFunctionPointer") (.int 0)) (.assignLocal "PyOS_ReadlineFunctionPointer" (.var "PyOS_StdioReadline")) .nop) (.seq (.ifElse (.binop .or (.binop .or (.unop .not (.call "isatty" [(.call "fileno" [(.var "sys_stdin")])])) (.unop .not (.call "isatty" [(.call "fileno" [(.var "sys_stdout")])]))) (.unop .not (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")]))) (.callAssign "rv" "PyOS_StdioReadline" [(.var "sys_stdin"), (.var "sys_stdout"), (.var "prompt")]) (.callAssign "rv" "indirect_call" [(.var "sys_stdin"), (.var "sys_stdout"), (.var "prompt")])) (.seq (.exprStmt (.call "_Py_atomic_store_ptr_relaxed" [(.unop .addr (.var "_PyOS_ReadlineTState")), (.int 0)])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.var "_PyOS_ReadlineLock"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))))))) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "len" (.binop .add (.call "strlen" [(.var "rv")]) (.int 1))) (.seq (.callAssign "res" "PyMem_Malloc" [(.var "len")]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.exprStmt (.call "memcpy" [(.var "res"), (.var "rv"), (.var "len")])) (.exprStmt (.call "PyErr_NoMemory" []))) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "rv")])) (.ret (.var "res")))))))))) }

def c_Parser_myreadline_c_PyOS_Readline_L378_spec : Prop :=
  ∀ (h : CHeap) (a_sys_stdin : CVal) (a_sys_stdout : CVal) (a_prompt : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_ptr_relaxed" [(evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_2.1 s_1.1)).truthy = true → ((callCFuncHeap c_Parser_myreadline_c_PyOS_Readline_L378_fn [a_sys_stdin, a_sys_stdout, a_prompt] h).exc.isSome = true ∧ callCFuncRet c_Parser_myreadline_c_PyOS_Readline_L378_fn [a_sys_stdin, a_sys_stdout, a_prompt] h = (CVal.int 0))))

theorem c_Parser_myreadline_c_PyOS_Readline_L378_thm : c_Parser_myreadline_c_PyOS_Readline_L378_spec := by unfold c_Parser_myreadline_c_PyOS_Readline_L378_spec c_Parser_myreadline_c_PyOS_Readline_L378_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:163-179` (`_get_keyword_or_name_type`). -/
def c_Parser_pegen_c__get_keyword_or_name_type_L163_fn (fuel : Nat) : CFunc :=
  { name := "_get_keyword_or_name_type"
    pyFile := "Parser/pegen.c"
    lineStart := 163
    lineEnd := 179
    params := ["p", "new_token"]
    body := (.seq (.assignLocal "name_len" (.binop .sub (.field (.var "new_token") "end_col_offset") (.field (.var "new_token") "col_offset"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "name_len") (.int 0))])) (.seq (.ifElse (.binop .or (.binop .or (.binop .ge (.var "name_len") (.field (.var "p") "n_keyword_lists")) (.binop .eq (.index (.field (.var "p") "keywords") (.var "name_len")) (.int 0))) (.binop .eq (.field (.index (.field (.var "p") "keywords") (.var "name_len")) "type") (.unop .neg (.int 1)))) (.ret (.int 1)) .nop) (.seq (.seq (.assignLocal "k" (.index (.field (.var "p") "keywords") (.var "name_len"))) (.whileLoop fuel (.binop .and (.binop .ne (.var "k") (.int 0)) (.binop .ne (.field (.var "k") "type") (.unop .neg (.int 1)))) (.seq (.ifElse (.binop .eq (.call "strncmp" [(.field (.var "k") "str"), (.field (.var "new_token") "start"), (.var "name_len")]) (.int 0)) (.ret (.field (.var "k") "type")) .nop) (.assignLocal "k" (.binop .add (.var "k") (.int 1)))))) (.ret (.int 1)))))) }

def c_Parser_pegen_c__get_keyword_or_name_type_L163_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_new_token : Nat),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .ge (evalBinOp .sub (h.fields o_new_token "end_col_offset") (h.fields o_new_token "col_offset")) (h.fields o_p "n_keyword_lists")) (evalBinOp .eq (indexVal h (h.fields o_p "keywords") (evalBinOp .sub (h.fields o_new_token "end_col_offset") (h.fields o_new_token "col_offset"))) (CVal.int 0))) (evalBinOp .eq (fieldVal h (indexVal h (h.fields o_p "keywords") (evalBinOp .sub (h.fields o_new_token "end_col_offset") (h.fields o_new_token "col_offset"))) "type") (evalUnOp .neg (CVal.int 1))))).truthy = true → (callCFuncRet (c_Parser_pegen_c__get_keyword_or_name_type_L163_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_new_token)] h = (CVal.int 1)))

theorem c_Parser_pegen_c__get_keyword_or_name_type_L163_thm : c_Parser_pegen_c__get_keyword_or_name_type_L163_spec := by unfold c_Parser_pegen_c__get_keyword_or_name_type_L163_spec c_Parser_pegen_c__get_keyword_or_name_type_L163_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:342-373` (`_PyPegen_is_memoized`). -/
def c_Parser_pegen_c__PyPegen_is_memoized_L342_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_is_memoized"
    pyFile := "Parser/pegen.c"
    lineStart := 342
    lineEnd := 373
    params := ["p", "type", "pres"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "p") "mark") (.field (.var "p") "fill")) (.ifElse (.binop .lt (.call "_PyPegen_fill_token" [(.var "p")]) (.int 0)) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.assignLocal "t" (.index (.field (.var "p") "tokens") (.field (.var "p") "mark"))) (.seq (.seq (.assignLocal "m" (.field (.var "t") "memo")) (.whileLoop fuel (.binop .ne (.var "m") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "m") "type") (.var "type")) (.seq (.assignField (.var "p") "mark" (.field (.var "m") "mark")) (.seq (.exprStmt (.field (.var "m") "node")) (.ret (.int 1)))) .nop) (.assignLocal "m" (.field (.var "m") "next"))))) (.ret (.int 0))))) }

def c_Parser_pegen_c__PyPegen_is_memoized_L342_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (a_type : CVal) (a_pres : CVal),
    (((evalBinOp .eq (h.fields o_p "mark") (h.fields o_p "fill"))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h (h.fields o_p "tokens") (h.fields o_p "mark")) "memo") (CVal.int 0))).truthy = false → (callCFuncRet (c_Parser_pegen_c__PyPegen_is_memoized_L342_fn (fuel + 2)) [(CVal.ptr o_p), a_type, a_pres] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_p "mark") (h.fields o_p "fill"))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h (h.fields o_p "tokens") (h.fields o_p "mark")) "memo") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal h (fieldVal h (indexVal h (h.fields o_p "tokens") (h.fields o_p "mark")) "memo") "type") a_type)).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (indexVal h (h.fields o_p "tokens") (h.fields o_p "mark")) "memo") "next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Parser_pegen_c__PyPegen_is_memoized_L342_fn (fuel + 2)) [(CVal.ptr o_p), a_type, a_pres] h = (CVal.int 0)))

theorem c_Parser_pegen_c__PyPegen_is_memoized_L342_thm : c_Parser_pegen_c__PyPegen_is_memoized_L342_spec := by unfold c_Parser_pegen_c__PyPegen_is_memoized_L342_spec c_Parser_pegen_c__PyPegen_is_memoized_L342_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:495-562` (`_PyPegen_new_identifier`). -/
def c_Parser_pegen_c__PyPegen_new_identifier_L495_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_new_identifier"
    pyFile := "Parser/pegen.c"
    lineStart := 495
    lineEnd := 562
    params := ["p", "n"]
    body := (.seq (.callAssign "id" "PyUnicode_DecodeUTF8" [(.var "n"), (.call "strlen" [(.var "n")]), (.int 0)]) (.seq (.ifElse (.unop .not (.var "id")) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyUnicode_IS_ASCII" [(.var "id")])) (.seq (.ifElse (.unop .not (.call "init_normalization" [(.var "p")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) .nop) (.seq (.callAssign "form" "PyUnicode_InternFromString" [(.str "NFKC")]) (.seq (.ifElse (.binop .eq (.var "form") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "form"), (.var "id")])) (.seq (.callAssign "id2" "PyObject_Vectorcall" [(.field (.var "p") "normalize"), (.var "args"), (.int 2), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "form")])) (.seq (.ifElse (.unop .not (.var "id2")) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "id2")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unicodedata.normalize() must return a string, not %.200s"), (.call "_PyType_Name" [(.call "__cwp_Py_TYPE" [(.var "id2")])])])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id2")]))) .nop) (.assignLocal "id" (.var "id2"))))))))))) .nop) (.seq (.assignLocal "forbidden" (.opaque "init_list" [(.str "None"), (.str "True"), (.str "False"), (.int 0)])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.index (.var "forbidden") (.var "i")) (.int 0)) (.seq (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "id"), (.index (.var "forbidden") (.var "i"))]) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "identifier field can't represent '%s' constant"), (.index (.var "forbidden") (.var "i"))])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")]))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "id"))])) (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.field (.var "p") "arena"), (.var "id")]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) .nop) (.seq (.ret (.var "id")) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.ret (.int 0)))))))))))) }

def c_Parser_pegen_c__PyPegen_new_identifier_L495_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (a_n : CVal),
    (let s_1 := defaultCEnv "strlen" [a_n] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [a_n, s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_IS_ASCII" [s_2.1] s_2.2; let s_4 := defaultCEnv "init_normalization" [(CVal.ptr o_p)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "PyUnicode_InternFromString" [(CVal.str "NFKC")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_6.2; let s_8 := defaultCEnv "PyObject_Vectorcall" [(s_7.2.fields o_p "normalize"), (CVal.opaque "init_list" [s_6.1, s_2.1]), (CVal.int 2), (CVal.int 0)] s_7.2; let s_9 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_8.2; let s_10 := defaultCEnv "__cwp_Py_DECREF" [s_6.1] s_9.2; let s_11 := defaultCEnv "__cwp_Py_TYPE" [s_8.1] s_10.2; let s_12 := defaultCEnv "PyType_HasFeature" [s_11.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_11.2; let s_13 := defaultCEnv "__cwp_Py_TYPE" [s_8.1] s_12.2; let s_14 := defaultCEnv "_PyType_Name" [s_13.1] s_13.2; let s_15 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "unicodedata.normalize() must return a string, not %.200s"), s_14.1] s_14.2; let s_16 := defaultCEnv "__cwp_Py_DECREF" [s_8.1] s_15.2; let s_17 := defaultCEnv "_PyInterpreterState_GET" [] s_16.2; let s_18 := defaultCEnv "_PyUnicode_InternImmortal" [s_17.1, (evalUnOp .addr s_8.1)] s_17.2; let s_19 := defaultCEnv "_PyArena_AddPyObject" [(s_18.2.fields o_p "arena"), s_8.1] s_18.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_8.1)).truthy = true → ((evalUnOp .not s_12.1)).truthy = true → ((evalBinOp .ne (indexVal s_16.2 (CVal.opaque "init_list" [(CVal.str "None"), (CVal.str "True"), (CVal.str "False"), (CVal.int 0)]) (CVal.int 0)) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_19.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Parser_pegen_c__PyPegen_new_identifier_L495_fn (fuel + 2)) [(CVal.ptr o_p), a_n] h).exc.isSome = true ∧ callCFuncRet (c_Parser_pegen_c__PyPegen_new_identifier_L495_fn (fuel + 2)) [(CVal.ptr o_p), a_n] h = s_8.1)))

theorem c_Parser_pegen_c__PyPegen_new_identifier_L495_thm : c_Parser_pegen_c__PyPegen_new_identifier_L495_spec := by unfold c_Parser_pegen_c__PyPegen_new_identifier_L495_spec c_Parser_pegen_c__PyPegen_new_identifier_L495_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:615-656` (`parsenumber_raw`). -/
def c_Parser_pegen_c_parsenumber_raw_L615_fn : CFunc :=
  { name := "parsenumber_raw"
    pyFile := "Parser/pegen.c"
    lineStart := 615
    lineEnd := 656
    params := ["s"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "s") (.int 0))])) (.seq (.exprStmt (.int 0)) (.seq (.assignLocal "end" (.binop .sub (.binop .add (.var "s") (.call "strlen" [(.var "s")])) (.int 1))) (.seq (.assignLocal "imflag" (.binop .or (.binop .eq (.unop .deref (.var "end")) (.int 106)) (.binop .eq (.unop .deref (.var "end")) (.int 74)))) (.seq (.ifElse (.binop .eq (.index (.var "s") (.int 0)) (.int 48)) (.seq (.callAssign "x" "PyOS_strtoul" [(.var "s"), (.unop .addr (.var "end")), (.int 0)]) (.ifElse (.binop .and (.binop .lt (.var "x") (.int 0)) (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 0))) (.ret (.call "PyLong_FromString" [(.var "s"), (.int 0), (.int 0)])) .nop)) (.callAssign "x" "PyOS_strtol" [(.var "s"), (.unop .addr (.var "end")), (.int 0)])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "end")) (.int 0)) (.seq (.ifElse (.binop .ne (.unop .deref (.call "__errno_location" [])) (.int 0)) (.ret (.call "PyLong_FromString" [(.var "s"), (.int 0), (.int 0)])) .nop) (.ret (.call "PyLong_FromLong" [(.var "x")]))) .nop) (.seq (.ifElse (.var "imflag") (.seq (.assignField (.var "compl") "real" (.opaque "float_0" [])) (.seq (.assignField (.var "compl") "imag" (.call "PyOS_string_to_double" [(.var "s"), (.unop .addr (.var "end")), (.int 0)])) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "compl") "imag") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyComplex_FromCComplex" [(.var "compl")]))))) .nop) (.seq (.callAssign "dx" "PyOS_string_to_double" [(.var "s"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "dx") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyFloat_FromDouble" [(.var "dx")]))))))))))) }

def c_Parser_pegen_c_parsenumber_raw_L615_spec : Prop :=
  ∀ (h : CHeap) (o_s : Nat),
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_s)] h; let s_2 := defaultCEnv "PyOS_strtoul" [(CVal.ptr o_s), (evalUnOp .addr (evalBinOp .sub (evalBinOp .add (CVal.ptr o_s) s_1.1) (CVal.int 1))), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__errno_location" [] s_2.2; let s_4 := defaultCEnv "PyLong_FromString" [(CVal.ptr o_s), (CVal.int 0), (CVal.int 0)] s_3.2; (((evalBinOp .eq (s_1.2.arr o_s 0) (CVal.int 48))).truthy = true → ((evalBinOp .and (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref s_3.1) (CVal.int 0)))).truthy = true → (callCFuncRet c_Parser_pegen_c_parsenumber_raw_L615_fn [(CVal.ptr o_s)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_s)] h; let s_2 := defaultCEnv "PyOS_strtoul" [(CVal.ptr o_s), (evalUnOp .addr (evalBinOp .sub (evalBinOp .add (CVal.ptr o_s) s_1.1) (CVal.int 1))), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__errno_location" [] s_2.2; let s_4 := defaultCEnv "__errno_location" [] s_3.2; let s_5 := defaultCEnv "PyLong_FromLong" [s_2.1] s_4.2; (((evalBinOp .eq (s_1.2.arr o_s 0) (CVal.int 48))).truthy = true → ((evalBinOp .and (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref s_3.1) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .sub (evalBinOp .add (CVal.ptr o_s) s_1.1) (CVal.int 1))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref s_4.1) (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_pegen_c_parsenumber_raw_L615_fn [(CVal.ptr o_s)] h = s_5.1)))

theorem c_Parser_pegen_c_parsenumber_raw_L615_thm : c_Parser_pegen_c_parsenumber_raw_L615_spec := by unfold c_Parser_pegen_c_parsenumber_raw_L615_spec c_Parser_pegen_c_parsenumber_raw_L615_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:688-741` (`_PyPegen_number_token`). -/
def c_Parser_pegen_c__PyPegen_number_token_L688_fn : CFunc :=
  { name := "_PyPegen_number_token"
    pyFile := "Parser/pegen.c"
    lineStart := 688
    lineEnd := 741
    params := ["p"]
    body := (.seq (.callAssign "t" "_PyPegen_expect_token" [(.var "p"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "t") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "num_raw" "PyBytes_AsString" [(.field (.var "t") "bytes")]) (.seq (.ifElse (.binop .eq (.var "num_raw") (.int 0)) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .lt (.field (.var "p") "feature_version") (.int 6)) (.binop .ne (.call "strchr" [(.var "num_raw"), (.int 95)]) (.int 0))) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.ret (.call "_PyPegen_raise_error" [(.var "p"), (.var "PyExc_SyntaxError"), (.int 0), (.str "Underscores in numeric literals are only supported in Python 3.6 and greater")]))) .nop) (.seq (.callAssign "c" "parsenumber" [(.var "num_raw")]) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "tstate") "current_exception") (.int 0)) (.binop .eq (.call "__cwp_Py_TYPE" [(.field (.var "tstate") "current_exception")]) (.var "PyExc_ValueError"))) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "RAISE_ERROR_KNOWN_LOCATION" [(.var "p"), (.var "PyExc_SyntaxError"), (.field (.var "t") "lineno"), (.unop .neg (.int 1)), (.field (.var "t") "end_lineno"), (.unop .neg (.int 1)), (.str "%S - Consider hexadecimal for huge integer literals to avoid decimal conversion ")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])))) .nop) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.field (.var "p") "arena"), (.var "c")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "c")])) (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.ret (.int 0)))) .nop) (.ret (.call "_PyAST_Constant" [(.var "c"), (.int 0), (.field (.var "t") "lineno"), (.field (.var "t") "col_offset"), (.field (.var "t") "end_lineno"), (.field (.var "t") "end_col_offset"), (.field (.var "p") "arena")])))))))))) }

def c_Parser_pegen_c__PyPegen_number_token_L688_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (let s_1 := defaultCEnv "_PyPegen_expect_token" [(CVal.ptr o_p), (CVal.int 2)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_number_token_L688_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyPegen_expect_token" [(CVal.ptr o_p), (CVal.int 2)] h; let s_2 := defaultCEnv "PyBytes_AsString" [(fieldVal s_1.2 s_1.1 "bytes")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_number_token_L688_fn [(CVal.ptr o_p)] h = (CVal.int 0))))

theorem c_Parser_pegen_c__PyPegen_number_token_L688_thm : c_Parser_pegen_c__PyPegen_number_token_L688_spec := by unfold c_Parser_pegen_c__PyPegen_number_token_L688_spec c_Parser_pegen_c__PyPegen_number_token_L688_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:773-795` (`compute_parser_flags`). -/
def c_Parser_pegen_c_compute_parser_flags_L773_fn : CFunc :=
  { name := "compute_parser_flags"
    pyFile := "Parser/pegen.c"
    lineStart := 773
    lineEnd := 795
    params := ["flags"]
    body := (.seq (.assignLocal "parser_flags" (.int 0)) (.seq (.ifElse (.unop .not (.var "flags")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .band (.field (.var "flags") "cf_flags") (.int 512)) (.assignLocal "parser_flags" (.binop .bor (.var "parser_flags") (.int 2))) .nop) (.seq (.ifElse (.binop .band (.field (.var "flags") "cf_flags") (.int 2048)) (.assignLocal "parser_flags" (.binop .bor (.var "parser_flags") (.int 16))) .nop) (.seq (.ifElse (.binop .band (.field (.var "flags") "cf_flags") (.int 4194304)) (.assignLocal "parser_flags" (.binop .bor (.var "parser_flags") (.int 32))) .nop) (.seq (.ifElse (.binop .band (.field (.var "flags") "cf_flags") (.int 4096)) (.assignLocal "parser_flags" (.binop .bor (.var "parser_flags") (.int 64))) .nop) (.seq (.ifElse (.binop .band (.field (.var "flags") "cf_flags") (.int 16384)) (.assignLocal "parser_flags" (.binop .bor (.var "parser_flags") (.int 256))) .nop) (.ret (.var "parser_flags"))))))))) }

def c_Parser_pegen_c_compute_parser_flags_L773_spec : Prop :=
  ∀ (h : CHeap) (o_flags : Nat),
    (((evalUnOp .not (CVal.ptr o_flags))).truthy = true → (callCFuncRet c_Parser_pegen_c_compute_parser_flags_L773_fn [(CVal.ptr o_flags)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (CVal.ptr o_flags))).truthy = false → ((evalBinOp .band (h.fields o_flags "cf_flags") (CVal.int 512))).truthy = true → ((evalBinOp .band (h.fields o_flags "cf_flags") (CVal.int 2048))).truthy = true → ((evalBinOp .band (h.fields o_flags "cf_flags") (CVal.int 4194304))).truthy = true → ((evalBinOp .band (h.fields o_flags "cf_flags") (CVal.int 4096))).truthy = false → ((evalBinOp .band (h.fields o_flags "cf_flags") (CVal.int 16384))).truthy = false → (callCFuncRet c_Parser_pegen_c_compute_parser_flags_L773_fn [(CVal.ptr o_flags)] h = (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 0) (CVal.int 2)) (CVal.int 16)) (CVal.int 32))))

theorem c_Parser_pegen_c_compute_parser_flags_L773_thm : c_Parser_pegen_c_compute_parser_flags_L773_spec := by unfold c_Parser_pegen_c_compute_parser_flags_L773_spec c_Parser_pegen_c_compute_parser_flags_L773_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:800-857` (`_PyPegen_Parser_New`). -/
def c_Parser_pegen_c__PyPegen_Parser_New_L800_fn : CFunc :=
  { name := "_PyPegen_Parser_New"
    pyFile := "Parser/pegen.c"
    lineStart := 800
    lineEnd := 857
    params := ["tok", "start_rule", "flags", "feature_version", "errcode", "source", "arena"]
    body := (.seq (.callAssign "p" "PyMem_Malloc" [(.opaque "sizeof_Parser" [])]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tok") (.int 0))])) (.seq (.assignField (.var "tok") "type_comments" (.binop .gt (.binop .band (.var "flags") (.int 64)) (.int 0))) (.seq (.assignField (.var "p") "tok" (.var "tok")) (.seq (.assignField (.var "p") "keywords" (.int 0)) (.seq (.assignField (.var "p") "n_keyword_lists" (.unop .neg (.int 1))) (.seq (.assignField (.var "p") "soft_keywords" (.int 0)) (.seq (.assignField (.var "p") "tokens" (.call "PyMem_Malloc" [(.opaque "sizeof_Token__" [])])) (.seq (.ifElse (.unop .not (.field (.var "p") "tokens")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "p")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.assignIndex (.field (.var "p") "tokens") (.int 0) (.call "PyMem_Calloc" [(.int 1), (.opaque "sizeof_Token" [])])) (.seq (.ifElse (.unop .not (.index (.field (.var "p") "tokens") (.int 0))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "p") "tokens")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "p")])) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.unop .not (.call "growable_comment_array_init" [(.unop .addr (.field (.var "p") "type_ignore_comments")), (.int 10)])) (.seq (.exprStmt (.call "PyMem_Free" [(.index (.field (.var "p") "tokens") (.int 0))])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "p") "tokens")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "p")])) (.ret (.call "PyErr_NoMemory" []))))) .nop) (.seq (.assignField (.var "p") "mark" (.int 0)) (.seq (.assignField (.var "p") "fill" (.int 0)) (.seq (.assignField (.var "p") "size" (.int 1)) (.seq (.assignField (.var "p") "errcode" (.var "errcode")) (.seq (.assignField (.var "p") "arena" (.var "arena")) (.seq (.assignField (.var "p") "start_rule" (.var "start_rule")) (.seq (.assignField (.var "p") "parsing_started" (.int 0)) (.seq (.assignField (.var "p") "normalize" (.int 0)) (.seq (.assignField (.var "p") "error_indicator" (.int 0)) (.seq (.assignField (.var "p") "starting_lineno" (.int 0)) (.seq (.assignField (.var "p") "starting_col_offset" (.int 0)) (.seq (.assignField (.var "p") "flags" (.var "flags")) (.seq (.assignField (.var "p") "feature_version" (.var "feature_version")) (.seq (.assignField (.var "p") "known_err_token" (.int 0)) (.seq (.assignField (.var "p") "level" (.int 0)) (.seq (.assignField (.var "p") "call_invalid_rules" (.int 0)) (.seq (.assignField (.field (.var "p") "last_stmt_location") "lineno" (.int 0)) (.seq (.assignField (.field (.var "p") "last_stmt_location") "col_offset" (.int 0)) (.seq (.assignField (.field (.var "p") "last_stmt_location") "end_lineno" (.int 0)) (.seq (.assignField (.field (.var "p") "last_stmt_location") "end_col_offset" (.int 0)) (.ret (.var "p"))))))))))))))))))))))))))))))))))) }

def c_Parser_pegen_c__PyPegen_Parser_New_L800_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_start_rule : CVal) (a_flags : CVal) (a_feature_version : CVal) (a_errcode : CVal) (a_source : CVal) (a_arena : CVal),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_Parser" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_Parser_New_L800_fn [(CVal.ptr o_tok), a_start_rule, a_flags, a_feature_version, a_errcode, a_source, a_arena] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_Parser" [])] h; let s_2 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_Token__" [])] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (s_1.2.setField o_tok "type_comments" (evalBinOp .gt (evalBinOp .band a_flags (CVal.int 64)) (CVal.int 0))) s_1.1 "tok" (CVal.ptr o_tok)) s_1.1 "keywords" (CVal.int 0)) s_1.1 "n_keyword_lists" (evalUnOp .neg (CVal.int 1))) s_1.1 "soft_keywords" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_2.2 s_1.1 "tokens" s_2.1) s_1.1 "tokens"))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_Parser_New_L800_fn [(CVal.ptr o_tok), a_start_rule, a_flags, a_feature_version, a_errcode, a_source, a_arena] h = CVal.null)))

theorem c_Parser_pegen_c__PyPegen_Parser_New_L800_thm : c_Parser_pegen_c__PyPegen_Parser_New_L800_spec := by unfold c_Parser_pegen_c__PyPegen_Parser_New_L800_spec c_Parser_pegen_c__PyPegen_Parser_New_L800_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:895-937` (`_PyPegen_set_syntax_error_metadata`). -/
def c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_fn : CFunc :=
  { name := "_PyPegen_set_syntax_error_metadata"
    pyFile := "Parser/pegen.c"
    lineStart := 895
    lineEnd := 937
    params := ["p"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .or (.unop .not (.var "exc")) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "exc"), (.var "PyExc_SyntaxError")]))) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret .void)) .nop) (.seq (.assignLocal "source" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.field (.var "p") "tok") "str") (.int 0)) (.assignLocal "source" (.field (.field (.var "p") "tok") "str")) .nop) (.seq (.ifElse (.binop .and (.binop .and (.unop .not (.var "source")) (.field (.field (.var "p") "tok") "fp_interactive")) (.field (.field (.var "p") "tok") "interactive_src_start")) (.assignLocal "source" (.field (.field (.var "p") "tok") "interactive_src_start")) .nop) (.seq (.assignLocal "the_source" (.int 0)) (.seq (.ifElse (.var "source") (.ifElse (.binop .eq (.field (.field (.var "p") "tok") "encoding") (.int 0)) (.callAssign "the_source" "PyUnicode_FromString" [(.var "source")]) (.callAssign "the_source" "PyUnicode_Decode" [(.var "source"), (.call "strlen" [(.var "source")]), (.field (.field (.var "p") "tok") "encoding"), (.int 0)])) .nop) (.seq (.ifElse (.unop .not (.var "the_source")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.assignLocal "the_source" (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "the_source")])))) .nop) (.seq (.callAssign "metadata" "Py_BuildValue" [(.str "(iiN)"), (.field (.field (.var "p") "last_stmt_location") "lineno"), (.field (.field (.var "p") "last_stmt_location") "col_offset"), (.var "the_source")]) (.seq (.ifElse (.unop .not (.var "metadata")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret .void))) .nop) (.seq (.assignLocal "syntax_error" (.var "exc")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "syntax_error") "metadata")])) (.seq (.assignField (.var "syntax_error") "metadata" (.var "metadata")) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")]))))))))))))))) }

def c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [s_1.1, CVal.null] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_fn [(CVal.ptr o_p)] h = CVal.void)))

theorem c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_thm : c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_spec := by unfold c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_spec c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:940-992` (`_PyPegen_run_parser`). -/
def c_Parser_pegen_c__PyPegen_run_parser_L940_fn : CFunc :=
  { name := "_PyPegen_run_parser"
    pyFile := "Parser/pegen.c"
    lineStart := 940
    lineEnd := 992
    params := ["p"]
    body := (.seq (.callAssign "res" "_PyPegen_parse" [(.var "p")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "p") "level") (.int 0))])) (.seq (.ifElse (.binop .and (.binop .ne (.var "res") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.ifElse (.binop .and (.binop .band (.field (.var "p") "flags") (.int 256)) (.call "_is_end_of_source" [(.var "p")])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.call "_PyPegen_raise_error" [(.var "p"), (.unop .addr (.var "_PyExc_IncompleteInputError")), (.int 0), (.str "incomplete input")]))) .nop) (.seq (.ifElse (.binop .and (.call "PyErr_Occurred" []) (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_SyntaxError")]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "last_token" (.index (.field (.var "p") "tokens") (.binop .sub (.field (.var "p") "fill") (.int 1)))) (.seq (.exprStmt (.call "reset_parser_state_for_error_pass" [(.var "p")])) (.seq (.exprStmt (.call "_PyPegen_parse" [(.var "p")])) (.seq (.exprStmt (.call "_Pypegen_set_syntax_error" [(.var "p"), (.var "last_token")])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_SyntaxError")]) (.exprStmt (.call "_PyPegen_set_syntax_error_metadata" [(.var "p")])) .nop) (.ret (.int 0))))))))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "p") "start_rule") (.int 256)) (.call "bad_single_statement" [(.var "p")])) (.seq (.assignField (.field (.var "p") "tok") "done" (.int 27)) (.ret (.call "_PyPegen_raise_error" [(.var "p"), (.var "PyExc_SyntaxError"), (.int 0), (.str "multiple statements found while compiling a single statement")]))) .nop) (.ret (.var "res"))))))) }

def c_Parser_pegen_c__PyPegen_run_parser_L940_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (let s_1 := defaultCEnv "_PyPegen_parse" [(CVal.ptr o_p)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_run_parser_L940_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyPegen_parse" [(CVal.ptr o_p)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "bad_single_statement" [(CVal.ptr o_p)] s_2.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (s_2.2.fields o_p "start_rule") (CVal.int 256)) s_3.1)).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_run_parser_L940_fn [(CVal.ptr o_p)] h = s_1.1)))

theorem c_Parser_pegen_c__PyPegen_run_parser_L940_thm : c_Parser_pegen_c__PyPegen_run_parser_L940_spec := by unfold c_Parser_pegen_c__PyPegen_run_parser_L940_spec c_Parser_pegen_c__PyPegen_run_parser_L940_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:995-1049` (`_PyPegen_run_parser_from_file_pointer`). -/
def c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_fn : CFunc :=
  { name := "_PyPegen_run_parser_from_file_pointer"
    pyFile := "Parser/pegen.c"
    lineStart := 995
    lineEnd := 1049
    params := ["fp", "start_rule", "filename_ob", "enc", "ps1", "ps2", "flags", "errcode", "interactive_src", "arena"]
    body := (.seq (.callAssign "parser_flags" "compute_parser_flags" [(.var "flags")]) (.seq (.callAssign "tok" "_PyTokenizer_FromFile" [(.var "fp"), (.var "enc"), (.var "ps1"), (.var "ps2")]) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.exprStmt (.call "_PyTokenizer_raise_init_error" [(.var "filename_ob")])) (.exprStmt (.call "PyErr_NoMemory" []))) (.ret (.int 0))) .nop) (.seq (.assignField (.var "tok") "barry_as_bdfl" (.binop .band (.var "parser_flags") (.int 32))) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.unop .not (.field (.var "tok") "fp")) (.binop .ne (.var "ps1") (.int 0))) (.binop .ne (.var "ps2") (.int 0))) (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "filename_ob"), (.str "<stdin>")]) (.int 0))) (.assignField (.var "tok") "fp_interactive" (.int 1)) .nop) (.seq (.assignField (.var "tok") "filename" (.call "__cwp_Py_NewRef" [(.var "filename_ob")])) (.seq (.assignLocal "result" (.int 0)) (.seq (.assignField (.var "tok") "module" (.call "PyUnicode_FromString" [(.str "__main__")])) (.seq (.ifElse (.binop .eq (.field (.var "tok") "module") (.int 0)) .nop .nop) (.seq (.callAssign "p" "_PyPegen_Parser_New" [(.var "tok"), (.var "start_rule"), (.var "parser_flags"), (.int 15), (.var "errcode"), (.int 0), (.var "arena")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) .nop .nop) (.seq (.callAssign "result" "_PyPegen_run_parser" [(.var "p")]) (.seq (.exprStmt (.call "_PyPegen_Parser_Free" [(.var "p")])) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.field (.var "tok") "fp_interactive") (.field (.var "tok") "interactive_src_start")) (.var "result")) (.binop .ne (.var "interactive_src") (.int 0))) (.seq (.exprStmt (.call "PyUnicode_FromString" [(.field (.var "tok") "interactive_src_start")])) (.ifElse (.binop .or (.unop .not (.unop .deref (.var "interactive_src"))) (.binop .lt (.call "_PyArena_AddPyObject" [(.var "arena"), (.unop .deref (.var "interactive_src"))]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.unop .deref (.var "interactive_src"))])) (.assignLocal "result" (.int 0))) .nop)) .nop) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.ret (.var "result"))))))))))))))))) }

def c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_start_rule : CVal) (o_filename_ob : Nat) (a_enc : CVal) (a_ps1 : CVal) (a_ps2 : CVal) (a_flags : CVal) (a_errcode : CVal) (a_interactive_src : CVal) (a_arena : CVal),
    (let s_1 := defaultCEnv "compute_parser_flags" [a_flags] h; let s_2 := defaultCEnv "_PyTokenizer_FromFile" [a_fp, a_enc, a_ps1, a_ps2] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_fn [a_fp, a_start_rule, (CVal.ptr o_filename_ob), a_enc, a_ps1, a_ps2, a_flags, a_errcode, a_interactive_src, a_arena] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "compute_parser_flags" [a_flags] h; let s_2 := defaultCEnv "_PyTokenizer_FromFile" [a_fp, a_enc, a_ps1, a_ps2] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = false → ((callCFuncHeap c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_fn [a_fp, a_start_rule, (CVal.ptr o_filename_ob), a_enc, a_ps1, a_ps2, a_flags, a_errcode, a_interactive_src, a_arena] h).exc.isSome = true ∧ callCFuncRet c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_fn [a_fp, a_start_rule, (CVal.ptr o_filename_ob), a_enc, a_ps1, a_ps2, a_flags, a_errcode, a_interactive_src, a_arena] h = (CVal.int 0))))

theorem c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_thm : c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_spec := by unfold c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_spec c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-unicodeobject-c-unicode-subtype-new-L13975"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_subtype_new"]
    statement := "unicode_subtype_new satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/unicodeobject.c:13975-14049"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_subtype_new_L13975_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_subtype_new_L13975_thm },
  { id := "c-wp-Objects-unionobject-c-unions-equal-L71"
    pyFile := "Objects/unionobject.c"
    pyFns := ["unions_equal"]
    statement := "unions_equal satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/unionobject.c:71-110"
    status := .proven
    prop := ``c_Objects_unionobject_c_unions_equal_L71_spec
    thm := some ``c_Objects_unionobject_c_unions_equal_L71_thm },
  { id := "c-wp-Objects-unionobject-c-unionbuilder-init-L143"
    pyFile := "Objects/unionobject.c"
    pyFns := ["unionbuilder_init"]
    statement := "unionbuilder_init satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/unionobject.c:143-157"
    status := .proven
    prop := ``c_Objects_unionobject_c_unionbuilder_init_L143_spec
    thm := some ``c_Objects_unionobject_c_unionbuilder_init_L143_thm },
  { id := "c-wp-Objects-unionobject-c-union-repr-L280"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_repr"]
    statement := "union_repr satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/unionobject.c:280-318"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_repr_L280_spec
    thm := some ``c_Objects_unionobject_c_union_repr_L280_thm },
  { id := "c-wp-Objects-unionobject-c-union-getattro-L422"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_getattro"]
    statement := "union_getattro satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/unionobject.c:422-436"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_getattro_L422_spec
    thm := some ``c_Objects_unionobject_c_union_getattro_L422_thm },
  { id := "c-wp-Objects-weakrefobject-c-clear-weakref-lock-held-L79"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["clear_weakref_lock_held"]
    statement := "clear_weakref_lock_held satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/weakrefobject.c:79-103"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_spec
    thm := some ``c_Objects_weakrefobject_c_clear_weakref_lock_held_L79_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-richcompare-L249"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref_richcompare"]
    statement := "weakref_richcompare satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/weakrefobject.c:249-273"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref_richcompare_L249_spec
    thm := some ``c_Objects_weakrefobject_c_weakref_richcompare_L249_thm },
  { id := "c-wp-Objects-weakrefobject-c-try-reuse-basic-ref-L334"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["try_reuse_basic_ref"]
    statement := "try_reuse_basic_ref satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/weakrefobject.c:334-357"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_spec
    thm := some ``c_Objects_weakrefobject_c_try_reuse_basic_ref_L334_thm },
  { id := "c-wp-Objects-weakrefobject-c-get-or-create-weakref-L415"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["get_or_create_weakref"]
    statement := "get_or_create_weakref satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/weakrefobject.c:415-457"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_get_or_create_weakref_L415_spec
    thm := some ``c_Objects_weakrefobject_c_get_or_create_weakref_L415_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyObject-ClearWeakRefs-L1036"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyObject_ClearWeakRefs"]
    statement := "PyObject_ClearWeakRefs satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/weakrefobject.c:1036-1117"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_spec
    thm := some ``c_Objects_weakrefobject_c_PyObject_ClearWeakRefs_L1036_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-delete-starred-exprs-L831"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_delete_starred_exprs"]
    statement := "_PyPegen_seq_delete_starred_exprs satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/action_helpers.c:831-851"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_delete_starred_exprs_L831_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-make-module-L874"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_make_module"]
    statement := "_PyPegen_make_module satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/action_helpers.c:874-897"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_make_module_L874_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_make_module_L874_thm },
  { id := "c-wp-Parser-lexer-lexer-c-tok-nextc-L60"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["tok_nextc"]
    statement := "tok_nextc satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/lexer/lexer.c:60-96"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_tok_nextc_L60_spec
    thm := some ``c_Parser_lexer_lexer_c_tok_nextc_L60_thm },
  { id := "c-wp-Parser-lexer-lexer-c-set-ftstring-expr-L114"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["set_ftstring_expr"]
    statement := "set_ftstring_expr satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Parser/lexer/lexer.c:114-237"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_set_ftstring_expr_L114_spec
    thm := some ``c_Parser_lexer_lexer_c_set_ftstring_expr_L114_thm },
  { id := "c-wp-Parser-lexer-lexer-c-verify-end-of-number-L263"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["verify_end_of_number"]
    statement := "verify_end_of_number satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Parser/lexer/lexer.c:263-318"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_verify_end_of_number_L263_spec
    thm := some ``c_Parser_lexer_lexer_c_verify_end_of_number_L263_thm },
  { id := "c-wp-Parser-lexer-lexer-c-verify-identifier-L322"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["verify_identifier"]
    statement := "verify_identifier satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Parser/lexer/lexer.c:322-368"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_verify_identifier_L322_spec
    thm := some ``c_Parser_lexer_lexer_c_verify_identifier_L322_thm },
  { id := "c-wp-Parser-lexer-state-c-PyTokenizer-tok-new-L13"
    pyFile := "Parser/lexer/state.c"
    pyFns := ["_PyTokenizer_tok_new"]
    statement := "_PyTokenizer_tok_new satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Parser/lexer/state.c:13-67"
    status := .proven
    prop := ``c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_spec
    thm := some ``c_Parser_lexer_state_c__PyTokenizer_tok_new_L13_thm },
  { id := "c-wp-Parser-lexer-state-c-PyLexer-token-setup-L117"
    pyFile := "Parser/lexer/state.c"
    pyFns := ["_PyLexer_token_setup"]
    statement := "_PyLexer_token_setup satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Parser/lexer/state.c:117-137"
    status := .proven
    prop := ``c_Parser_lexer_state_c__PyLexer_token_setup_L117_spec
    thm := some ``c_Parser_lexer_state_c__PyLexer_token_setup_L117_thm },
  { id := "c-wp-Parser-myreadline-c-my-fgets-L41"
    pyFile := "Parser/myreadline.c"
    pyFns := ["my_fgets"]
    statement := "my_fgets satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/myreadline.c:41-122"
    status := .proven
    prop := ``c_Parser_myreadline_c_my_fgets_L41_spec
    thm := some ``c_Parser_myreadline_c_my_fgets_L41_thm },
  { id := "c-wp-Parser-myreadline-c-PyOS-Readline-L378"
    pyFile := "Parser/myreadline.c"
    pyFns := ["PyOS_Readline"]
    statement := "PyOS_Readline satisfies exact postconditions on 1 branch path(s)"
    source := "Parser/myreadline.c:378-443"
    status := .proven
    prop := ``c_Parser_myreadline_c_PyOS_Readline_L378_spec
    thm := some ``c_Parser_myreadline_c_PyOS_Readline_L378_thm },
  { id := "c-wp-Parser-pegen-c-get-keyword-or-name-type-L163"
    pyFile := "Parser/pegen.c"
    pyFns := ["_get_keyword_or_name_type"]
    statement := "_get_keyword_or_name_type satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Parser/pegen.c:163-179"
    status := .proven
    prop := ``c_Parser_pegen_c__get_keyword_or_name_type_L163_spec
    thm := some ``c_Parser_pegen_c__get_keyword_or_name_type_L163_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-is-memoized-L342"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_is_memoized"]
    statement := "_PyPegen_is_memoized satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/pegen.c:342-373"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_is_memoized_L342_spec
    thm := some ``c_Parser_pegen_c__PyPegen_is_memoized_L342_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-new-identifier-L495"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_new_identifier"]
    statement := "_PyPegen_new_identifier satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Parser/pegen.c:495-562"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_new_identifier_L495_spec
    thm := some ``c_Parser_pegen_c__PyPegen_new_identifier_L495_thm },
  { id := "c-wp-Parser-pegen-c-parsenumber-raw-L615"
    pyFile := "Parser/pegen.c"
    pyFns := ["parsenumber_raw"]
    statement := "parsenumber_raw satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Parser/pegen.c:615-656"
    status := .proven
    prop := ``c_Parser_pegen_c_parsenumber_raw_L615_spec
    thm := some ``c_Parser_pegen_c_parsenumber_raw_L615_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-number-token-L688"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_number_token"]
    statement := "_PyPegen_number_token satisfies exact postconditions on 2 branch path(s)"
    source := "Parser/pegen.c:688-741"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_number_token_L688_spec
    thm := some ``c_Parser_pegen_c__PyPegen_number_token_L688_thm },
  { id := "c-wp-Parser-pegen-c-compute-parser-flags-L773"
    pyFile := "Parser/pegen.c"
    pyFns := ["compute_parser_flags"]
    statement := "compute_parser_flags satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Parser/pegen.c:773-795"
    status := .proven
    prop := ``c_Parser_pegen_c_compute_parser_flags_L773_spec
    thm := some ``c_Parser_pegen_c_compute_parser_flags_L773_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-Parser-New-L800"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_Parser_New"]
    statement := "_PyPegen_Parser_New satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Parser/pegen.c:800-857"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_Parser_New_L800_spec
    thm := some ``c_Parser_pegen_c__PyPegen_Parser_New_L800_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-set-syntax-error-metadata-L895"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_set_syntax_error_metadata"]
    statement := "_PyPegen_set_syntax_error_metadata satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Parser/pegen.c:895-937"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_spec
    thm := some ``c_Parser_pegen_c__PyPegen_set_syntax_error_metadata_L895_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-run-parser-L940"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_run_parser"]
    statement := "_PyPegen_run_parser satisfies exact postconditions on 2 branch path(s)"
    source := "Parser/pegen.c:940-992"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_run_parser_L940_spec
    thm := some ``c_Parser_pegen_c__PyPegen_run_parser_L940_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-run-parser-from-file-pointer-L995"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_run_parser_from_file_pointer"]
    statement := "_PyPegen_run_parser_from_file_pointer satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Parser/pegen.c:995-1049"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_spec
    thm := some ``c_Parser_pegen_c__PyPegen_run_parser_from_file_pointer_L995_thm }
]

end PyLean.CWP.CWave29ac
