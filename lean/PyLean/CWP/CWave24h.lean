import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24h

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/dictobject.c:6361-6373` (`dictiter_reduce`). -/
def c_Objects_dictobject_c_dictiter_reduce_L6361_fn : CFunc :=
  { name := "dictiter_reduce"
    pyFile := "Objects/dictobject.c"
    lineStart := 6361
    lineEnd := 6373
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "di" (.var "self")) (.seq (.assignLocal "tmp" (.unop .deref (.var "di"))) (.seq (.exprStmt (.call "Py_XINCREF" [(.field (.var "tmp") "di_dict")])) (.seq (.callAssign "list" "PySequence_List" [(.unop .addr (.var "tmp"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "tmp") "di_dict")])) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "N(N)"), (.call "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]), (.var "list")])))))))) }

def c_Objects_dictobject_c_dictiter_reduce_L6361_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_self) "di_dict")] h; let s_2 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_self))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictiter_reduce_L6361_fn [a_self, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_self) "di_dict")] h; let s_2 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_self))] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(fieldVal s_2.2 (evalUnOp .deref a_self) "di_dict")] s_2.2; let s_4 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "N(N)"), s_4.1, s_2.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictiter_reduce_L6361_fn [a_self, a__unused_ignored] h = s_5.1)))

theorem c_Objects_dictobject_c_dictiter_reduce_L6361_thm : c_Objects_dictobject_c_dictiter_reduce_L6361_spec := by unfold c_Objects_dictobject_c_dictiter_reduce_L6361_spec c_Objects_dictobject_c_dictiter_reduce_L6361_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6434-6454` (`_PyDictView_New`). -/
def c_Objects_dictobject_c__PyDictView_New_L6434_fn : CFunc :=
  { name := "_PyDictView_New"
    pyFile := "Objects/dictobject.c"
    lineStart := 6434
    lineEnd := 6454
    params := ["dict", "type"]
    body := (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 6438)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "dict"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%s() requires a dict argument, not '%s'"), (.field (.var "type") "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "dict")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "dv" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "dv") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "dv") "dv_dict" (.call "_Py_NewRef" [(.var "dict")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 6452), (.var "dv")])) (.ret (.var "dv")))))))) }

def c_Objects_dictobject_c__PyDictView_New_L6434_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (o_type : Nat),
    (((evalBinOp .eq a_dict (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDictView_New_L6434_fn [a_dict, (CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_2.1 s_3.1))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c__PyDictView_New_L6434_fn [a_dict, (CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c__PyDictView_New_L6434_fn [a_dict, (CVal.ptr o_type)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyObject_GC_New" [(CVal.ptr o_type)] s_3.2; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_2.1 s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDictView_New_L6434_fn [a_dict, (CVal.ptr o_type)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyObject_GC_New" [(CVal.ptr o_type)] s_3.2; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_2.1 s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictView_New_L6434_fn [a_dict, (CVal.ptr o_type)] h = s_4.1)))

theorem c_Objects_dictobject_c__PyDictView_New_L6434_thm : c_Objects_dictobject_c__PyDictView_New_L6434_spec := by unfold c_Objects_dictobject_c__PyDictView_New_L6434_spec c_Objects_dictobject_c__PyDictView_New_L6434_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6566-6587` (`dictview_repr`). -/
def c_Objects_dictobject_c_dictview_repr_L6566_fn : CFunc :=
  { name := "dictview_repr"
    pyFile := "Objects/dictobject.c"
    lineStart := 6566
    lineEnd := 6587
    params := ["self"]
    body := (.seq (.assignLocal "dv" (.var "self")) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "rc" "Py_ReprEnter" [(.var "dv")]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.ret (.ite (.binop .gt (.var "rc") (.int 0)) (.call "PyUnicode_FromString" [(.str "...")]) (.int 0))) .nop) (.seq (.callAssign "seq" "PySequence_List" [(.var "dv")]) (.seq (.ifElse (.binop .eq (.var "seq") (.int 0)) .nop .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "%s(%R)"), (.field (.call "_Py_TYPE_impl" [(.var "dv")]) "tp_name"), (.var "seq")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "seq")])) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "dv")])) (.ret (.var "result"))))))))))) }

def c_Objects_dictobject_c_dictview_repr_L6566_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "Py_ReprEnter" [a_self] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "...")] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictview_repr_L6566_fn [a_self] h = (if ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((CVal.int 0), s_1.2)).1))) ∧
    (let s_1 := defaultCEnv "Py_ReprEnter" [a_self] h; let s_2 := defaultCEnv "PySequence_List" [a_self] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), (fieldVal s_3.2 s_3.1 "tp_name"), s_2.1] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictview_repr_L6566_fn [a_self] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "Py_ReprEnter" [a_self] h; let s_2 := defaultCEnv "PySequence_List" [a_self] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), (fieldVal s_3.2 s_3.1 "tp_name"), s_2.1] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictview_repr_L6566_fn [a_self] h = s_4.1)))

theorem c_Objects_dictobject_c_dictview_repr_L6566_thm : c_Objects_dictobject_c_dictview_repr_L6566_spec := by unfold c_Objects_dictobject_c_dictview_repr_L6566_spec c_Objects_dictobject_c_dictview_repr_L6566_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6625-6636` (`dictviews_to_set`). -/
def c_Objects_dictobject_c_dictviews_to_set_L6625_fn : CFunc :=
  { name := "dictviews_to_set"
    pyFile := "Objects/dictobject.c"
    lineStart := 6625
    lineEnd := 6636
    params := ["self"]
    body := (.seq (.assignLocal "left" (.var "self")) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyDictKeys_Type"))]) (.seq (.assignLocal "dict" (.field (.var "self") "dv_dict")) (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "dict"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "dict"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.assignLocal "left" (.var "dict")) .nop)) .nop) (.ret (.call "PySet_New" [(.var "left")])))) }

def c_Objects_dictobject_c_dictviews_to_set_L6625_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "dv_dict"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "dv_dict"), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PySet_New" [(s_1.2.fields o_self "dv_dict")] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_to_set_L6625_fn [(CVal.ptr o_self)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "dv_dict"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_self "dv_dict"), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PySet_New" [(CVal.ptr o_self)] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .or s_2.1 s_3.1)).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictviews_to_set_L6625_fn [(CVal.ptr o_self)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySet_New" [(CVal.ptr o_self)] s_1.2; ((s_1.1).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictviews_to_set_L6625_fn [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Objects_dictobject_c_dictviews_to_set_L6625_thm : c_Objects_dictobject_c_dictviews_to_set_L6625_spec := by unfold c_Objects_dictobject_c_dictviews_to_set_L6625_spec c_Objects_dictobject_c_dictviews_to_set_L6625_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6639-6655` (`dictviews_sub`). -/
def c_Objects_dictobject_c_dictviews_sub_L6639_fn : CFunc :=
  { name := "dictviews_sub"
    pyFile := "Objects/dictobject.c"
    lineStart := 6639
    lineEnd := 6655
    params := ["self", "other"]
    body := (.seq (.callAssign "result" "dictviews_to_set" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tmp" "PyObject_CallMethodOneArg" [(.var "result"), (.unop .addr (.opaque "_Py_ID:difference_update" [])), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.var "result"))))))) }

def c_Objects_dictobject_c_dictviews_sub_L6639_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "dictviews_to_set" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_sub_L6639_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "dictviews_to_set" [a_self] h; let s_2 := defaultCEnv "PyObject_CallMethodOneArg" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:difference_update" [])), a_other] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_sub_L6639_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "dictviews_to_set" [a_self] h; let s_2 := defaultCEnv "PyObject_CallMethodOneArg" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:difference_update" [])), a_other] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictviews_sub_L6639_fn [a_self, a_other] h = s_1.1)))

theorem c_Objects_dictobject_c_dictviews_sub_L6639_thm : c_Objects_dictobject_c_dictviews_sub_L6639_spec := by unfold c_Objects_dictobject_c_dictviews_sub_L6639_spec c_Objects_dictobject_c_dictviews_sub_L6639_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6863-6882` (`dictviews_xor`). -/
def c_Objects_dictobject_c_dictviews_xor_L6863_fn : CFunc :=
  { name := "dictviews_xor"
    pyFile := "Objects/dictobject.c"
    lineStart := 6863
    lineEnd := 6882
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .and (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyDictItems_Type"))]) (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "PyDictItems_Type"))])) (.ret (.call "dictitems_xor" [(.var "self"), (.var "other")])) .nop) (.seq (.callAssign "result" "dictviews_to_set" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tmp" "PyObject_CallMethodOneArg" [(.var "result"), (.unop .addr (.opaque "_Py_ID:symmetric_difference_update" [])), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.var "result")))))))) }

def c_Objects_dictobject_c_dictviews_xor_L6863_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "dictitems_xor" [a_self, a_other] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_xor_L6863_fn [a_self, a_other] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "dictviews_to_set" [a_self] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_xor_L6863_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "dictviews_to_set" [a_self] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:symmetric_difference_update" [])), a_other] s_3.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_xor_L6863_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "dictviews_to_set" [a_self] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:symmetric_difference_update" [])), a_other] s_3.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictviews_xor_L6863_fn [a_self, a_other] h = s_3.1)))

theorem c_Objects_dictobject_c_dictviews_xor_L6863_thm : c_Objects_dictobject_c_dictviews_xor_L6863_spec := by unfold c_Objects_dictobject_c_dictviews_xor_L6863_spec c_Objects_dictobject_c_dictviews_xor_L6863_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7039-7056` (`dictitems_contains`). -/
def c_Objects_dictobject_c_dictitems_contains_L7039_fn : CFunc :=
  { name := "dictitems_contains"
    pyFile := "Objects/dictobject.c"
    lineStart := 7039
    lineEnd := 7056
    params := ["self", "obj"]
    body := (.seq (.assignLocal "dv" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 26))])) (.binop .ne (.call "PyTuple_GET_SIZE" [(.var "obj")]) (.int 2))) (.ret (.int 0)) .nop) (.seq (.assignLocal "key" (.index (.field (.var "obj") "ob_item") (.int 0))) (.seq (.assignLocal "value" (.index (.field (.var "obj") "ob_item") (.int 1))) (.seq (.callAssign "result" "PyDict_GetItemRef" [(.field (.var "dv") "dv_dict"), (.var "key"), (.unop .addr (.var "found"))]) (.seq (.ifElse (.binop .eq (.var "result") (.int 1)) (.seq (.callAssign "result" "PyObject_RichCompareBool" [(.var "found"), (.var "value"), (.int 2)]) (.exprStmt (.call "Py_DECREF" [(.var "found")]))) .nop) (.ret (.var "result"))))))))) }

def c_Objects_dictobject_c_dictitems_contains_L7039_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_obj : Nat),
    (((evalBinOp .eq (h.fields o_self "dv_dict") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictitems_contains_L7039_fn [(CVal.ptr o_self), (CVal.ptr o_obj)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_obj)] s_2.2; (((evalBinOp .eq (h.fields o_self "dv_dict") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not s_2.1) (evalBinOp .ne s_3.1 (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictitems_contains_L7039_fn [(CVal.ptr o_self), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(s_3.2.fields o_self "dv_dict"), (indexVal s_3.2 (s_3.2.fields o_obj "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyObject_RichCompareBool" [CVal.null, (indexVal s_3.2 (s_3.2.fields o_obj "ob_item") (CVal.int 1)), (CVal.int 2)] s_4.2; (((evalBinOp .eq (h.fields o_self "dv_dict") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not s_2.1) (evalBinOp .ne s_3.1 (CVal.int 2)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictitems_contains_L7039_fn [(CVal.ptr o_self), (CVal.ptr o_obj)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(s_3.2.fields o_self "dv_dict"), (indexVal s_3.2 (s_3.2.fields o_obj "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq (h.fields o_self "dv_dict") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not s_2.1) (evalBinOp .ne s_3.1 (CVal.int 2)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictitems_contains_L7039_fn [(CVal.ptr o_self), (CVal.ptr o_obj)] h = s_4.1)))

theorem c_Objects_dictobject_c_dictitems_contains_L7039_thm : c_Objects_dictobject_c_dictitems_contains_L7039_spec := by unfold c_Objects_dictobject_c_dictitems_contains_L7039_spec c_Objects_dictobject_c_dictitems_contains_L7039_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7298-7311` (`make_dict_from_instance_attributes`). -/
def c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn (fuel : Nat) : CFunc :=
  { name := "make_dict_from_instance_attributes"
    pyFile := "Objects/dictobject.c"
    lineStart := 7298
    lineEnd := 7311
    params := ["keys", "values"]
    body := (.seq (.exprStmt (.call "dictkeys_incref" [(.var "keys")])) (.seq (.assignLocal "used" (.int 0)) (.seq (.callAssign "size" "shared_keys_usable_size" [(.var "keys")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.assignLocal "val" (.index (.field (.var "values") "values") (.var "i"))) (.ifElse (.binop .ne (.var "val") (.int 0)) (.assignLocal "used" (.binop .add (.var "used") (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "new_dict" [(.var "keys"), (.var "values"), (.var "used"), (.int 0)]) (.ret (.var "res"))))))) }

def c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_keys : CVal) (o_values : Nat),
    (let s_1 := defaultCEnv "dictkeys_incref" [a_keys] h; let s_2 := defaultCEnv "shared_keys_usable_size" [a_keys] s_1.2; let s_3 := defaultCEnv "new_dict" [a_keys, (CVal.ptr o_values), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn (fuel + 2)) [a_keys, (CVal.ptr o_values)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "dictkeys_incref" [a_keys] h; let s_2 := defaultCEnv "shared_keys_usable_size" [a_keys] s_1.2; let s_3 := defaultCEnv "new_dict" [a_keys, (CVal.ptr o_values), (evalBinOp .add (CVal.int 0) (CVal.int 1)), (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .ne (indexVal s_2.2 (s_2.2.fields o_values "values") (CVal.int 0)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn (fuel + 2)) [a_keys, (CVal.ptr o_values)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "dictkeys_incref" [a_keys] h; let s_2 := defaultCEnv "shared_keys_usable_size" [a_keys] s_1.2; let s_3 := defaultCEnv "new_dict" [a_keys, (CVal.ptr o_values), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .ne (indexVal s_2.2 (s_2.2.fields o_values "values") (CVal.int 0)) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn (fuel + 2)) [a_keys, (CVal.ptr o_values)] h = s_3.1)))

theorem c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_thm : c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_spec := by unfold c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_spec c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7361-7388` (`_PyDict_SetItem_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn : CFunc :=
  { name := "_PyDict_SetItem_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 7361
    lineEnd := 7388
    params := ["dict", "name", "value"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "dict"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "frozendict object does not support item deletion")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "frozendict object does not support item assignment")]))) (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 7373)]))) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "dict_unhashable_type" [(.var "dict"), (.var "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyDict_DelItem_KnownHash_LockHeld" [(.var "dict"), (.var "name"), (.var "hash")])))) (.ret (.call "setitem_lock_held" [(.var "dict"), (.var "name"), (.var "value")])))) }

def c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = true → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = true → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_dict, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_PyObject_HashFast" [a_name] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_PyObject_HashFast" [a_name] s_2.2; let s_4 := defaultCEnv "_PyDict_DelItem_KnownHash_LockHeld" [a_dict, a_name, s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dict] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "setitem_lock_held" [a_dict, a_name, a_value] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn [a_dict, a_name, a_value] h = s_3.1)))

theorem c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_thm : c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_spec := by unfold c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_spec c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn; c_wp_loop

/-- Mirror of `Python/gc.c:257-272` (`gc_list_move`). -/
def c_Python_gc_c_gc_list_move_L257_fn : CFunc :=
  { name := "gc_list_move"
    pyFile := "Python/gc.c"
    lineStart := 257
    lineEnd := 272
    params := ["node", "list"]
    body := (.seq (.callAssign "from_prev" "_PyGCHead_PREV" [(.var "node")]) (.seq (.callAssign "from_next" "_PyGCHead_NEXT" [(.var "node")]) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "from_prev"), (.var "from_next")])) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "from_next"), (.var "from_prev")])) (.seq (.assignLocal "to_prev" (.field (.var "list") "_gc_prev")) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "node"), (.var "to_prev")])) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "to_prev"), (.var "node")])) (.seq (.assignField (.var "list") "_gc_prev" (.var "node")) (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "node"), (.var "list")])))))))))) }

def c_Python_gc_c_gc_list_move_L257_spec : Prop :=
  ∀ (h : CHeap) (a_node : CVal) (o_list : Nat),
    (let s_1 := defaultCEnv "_PyGCHead_PREV" [a_node] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [a_node] s_1.2; let s_3 := defaultCEnv "_PyGCHead_SET_NEXT" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyGCHead_SET_PREV" [s_2.1, s_1.1] s_3.2; let s_5 := defaultCEnv "_PyGCHead_SET_PREV" [a_node, (s_4.2.fields o_list "_gc_prev")] s_4.2; let s_6 := defaultCEnv "_PyGCHead_SET_NEXT" [(s_4.2.fields o_list "_gc_prev"), a_node] s_5.2; let s_7 := defaultCEnv "_PyGCHead_SET_NEXT" [a_node, (CVal.ptr o_list)] (s_6.2.setField o_list "_gc_prev" a_node); ((callCFuncHeap c_Python_gc_c_gc_list_move_L257_fn [a_node, (CVal.ptr o_list)] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_gc_c_gc_list_move_L257_fn [a_node, (CVal.ptr o_list)] h).exc = (s_7.2).exc))

theorem c_Python_gc_c_gc_list_move_L257_thm : c_Python_gc_c_gc_list_move_L257_spec := by unfold c_Python_gc_c_gc_list_move_L257_spec c_Python_gc_c_gc_list_move_L257_fn; c_wp_loop

/-- Mirror of `Python/gc.c:276-293` (`gc_list_merge`). -/
def c_Python_gc_c_gc_list_merge_L276_fn : CFunc :=
  { name := "gc_list_merge"
    pyFile := "Python/gc.c"
    lineStart := 276
    lineEnd := 293
    params := ["from", "to"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "from") (.var "to"))])) (.seq (.ifElse (.unop .not (.call "gc_list_is_empty" [(.var "from")])) (.seq (.callAssign "to_tail" "_PyGCHead_PREV" [(.var "to")]) (.seq (.callAssign "from_head" "_PyGCHead_NEXT" [(.var "from")]) (.seq (.callAssign "from_tail" "_PyGCHead_PREV" [(.var "from")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "from_head") (.var "from"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "from_tail") (.var "from"))])) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "to_tail"), (.var "from_head")])) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "from_head"), (.var "to_tail")])) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "from_tail"), (.var "to")])) (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "to"), (.var "from_tail")])))))))))) .nop) (.exprStmt (.call "gc_list_init" [(.var "from")])))) }

def c_Python_gc_c_gc_list_merge_L276_spec : Prop :=
  ∀ (h : CHeap) (a_from : CVal) (a_to : CVal),
    (let s_1 := defaultCEnv "gc_list_is_empty" [a_from] h; let s_2 := defaultCEnv "_PyGCHead_PREV" [a_to] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [a_from] s_2.2; let s_4 := defaultCEnv "_PyGCHead_PREV" [a_from] s_3.2; let s_5 := defaultCEnv "_PyGCHead_SET_NEXT" [s_2.1, s_3.1] s_4.2; let s_6 := defaultCEnv "_PyGCHead_SET_PREV" [s_3.1, s_2.1] s_5.2; let s_7 := defaultCEnv "_PyGCHead_SET_NEXT" [s_4.1, a_to] s_6.2; let s_8 := defaultCEnv "_PyGCHead_SET_PREV" [a_to, s_4.1] s_7.2; let s_9 := defaultCEnv "gc_list_init" [a_from] s_8.2; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_gc_c_gc_list_merge_L276_fn [a_from, a_to] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Python_gc_c_gc_list_merge_L276_fn [a_from, a_to] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "gc_list_is_empty" [a_from] h; let s_2 := defaultCEnv "gc_list_init" [a_from] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((callCFuncHeap c_Python_gc_c_gc_list_merge_L276_fn [a_from, a_to] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_gc_c_gc_list_merge_L276_fn [a_from, a_to] h).exc = (s_2.2).exc)))

theorem c_Python_gc_c_gc_list_merge_L276_thm : c_Python_gc_c_gc_list_merge_L276_spec := by unfold c_Python_gc_c_gc_list_merge_L276_spec c_Python_gc_c_gc_list_merge_L276_fn; c_wp_loop

/-- Mirror of `Python/gc.c:296-304` (`gc_list_size`). -/
def c_Python_gc_c_gc_list_size_L296_fn (fuel : Nat) : CFunc :=
  { name := "gc_list_size"
    pyFile := "Python/gc.c"
    lineStart := 296
    lineEnd := 304
    params := ["list"]
    body := (.seq (.assignLocal "n" (.int 0)) (.seq (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "list")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "list")) (.seq (.assignLocal "n" (.binop .add (.var "n") (.int 1))) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) (.ret (.var "n")))) }

def c_Python_gc_c_gc_list_size_L296_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_list : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_list] h; (((evalBinOp .ne s_1.1 a_list)).truthy = false → (callCFuncRet (c_Python_gc_c_gc_list_size_L296_fn (fuel + 2)) [a_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_list] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_1.2; (((evalBinOp .ne s_1.1 a_list)).truthy = true → ((evalBinOp .ne s_2.1 a_list)).truthy = false → (callCFuncRet (c_Python_gc_c_gc_list_size_L296_fn (fuel + 2)) [a_list] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))))

theorem c_Python_gc_c_gc_list_size_L296_thm : c_Python_gc_c_gc_list_size_L296_spec := by unfold c_Python_gc_c_gc_list_size_L296_spec c_Python_gc_c_gc_list_size_L296_fn; c_wp_loop

/-- Mirror of `Python/gc.c:308-314` (`gc_list_clear_collecting`). -/
def c_Python_gc_c_gc_list_clear_collecting_L308_fn (fuel : Nat) : CFunc :=
  { name := "gc_list_clear_collecting"
    pyFile := "Python/gc.c"
    lineStart := 308
    lineEnd := 314
    params := ["collectable"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "collectable")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "collectable")) (.seq (.exprStmt (.call "gc_clear_collecting" [(.var "gc")])) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) }

def c_Python_gc_c_gc_list_clear_collecting_L308_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_collectable : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_collectable] h; (((evalBinOp .ne s_1.1 a_collectable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_gc_list_clear_collecting_L308_fn (fuel + 2)) [a_collectable] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_gc_list_clear_collecting_L308_fn (fuel + 2)) [a_collectable] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_collectable] h; let s_2 := defaultCEnv "gc_clear_collecting" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_2.2; (((evalBinOp .ne s_1.1 a_collectable)).truthy = true → ((evalBinOp .ne s_3.1 a_collectable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_gc_list_clear_collecting_L308_fn (fuel + 2)) [a_collectable] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_gc_c_gc_list_clear_collecting_L308_fn (fuel + 2)) [a_collectable] h).exc = (s_3.2).exc)))

theorem c_Python_gc_c_gc_list_clear_collecting_L308_thm : c_Python_gc_c_gc_list_clear_collecting_L308_spec := by unfold c_Python_gc_c_gc_list_clear_collecting_L308_spec c_Python_gc_c_gc_list_clear_collecting_L308_fn; c_wp_loop

/-- Mirror of `Python/gc.c:320-332` (`append_objects`). -/
def c_Python_gc_c_append_objects_L320_fn (fuel : Nat) : CFunc :=
  { name := "append_objects"
    pyFile := "Python/gc.c"
    lineStart := 320
    lineEnd := 332
    params := ["py_list", "gc_list"]
    body := (.seq (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc_list")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "gc_list")) (.seq (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.ifElse (.binop .ne (.var "op") (.var "py_list")) (.ifElse (.call "PyList_Append" [(.var "py_list"), (.var "op")]) (.ret (.unop .neg (.int 1))) .nop) .nop)) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) (.ret (.int 0))) }

def c_Python_gc_c_append_objects_L320_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_py_list : CVal) (a_gc_list : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_gc_list] h; (((evalBinOp .ne s_1.1 a_gc_list)).truthy = false → (callCFuncRet (c_Python_gc_c_append_objects_L320_fn (fuel + 2)) [a_py_list, a_gc_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_gc_list] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyList_Append" [a_py_list, s_2.1] s_2.2; (((evalBinOp .ne s_1.1 a_gc_list)).truthy = true → ((evalBinOp .ne s_2.1 a_py_list)).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Python_gc_c_append_objects_L320_fn (fuel + 2)) [a_py_list, a_gc_list] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_gc_list] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyList_Append" [a_py_list, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_3.2; (((evalBinOp .ne s_1.1 a_gc_list)).truthy = true → ((evalBinOp .ne s_2.1 a_py_list)).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne s_4.1 a_gc_list)).truthy = false → (callCFuncRet (c_Python_gc_c_append_objects_L320_fn (fuel + 2)) [a_py_list, a_gc_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_gc_list] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_2.2; (((evalBinOp .ne s_1.1 a_gc_list)).truthy = true → ((evalBinOp .ne s_2.1 a_py_list)).truthy = false → ((evalBinOp .ne s_3.1 a_gc_list)).truthy = false → (callCFuncRet (c_Python_gc_c_append_objects_L320_fn (fuel + 2)) [a_py_list, a_gc_list] h = (CVal.int 0))))

theorem c_Python_gc_c_append_objects_L320_thm : c_Python_gc_c_append_objects_L320_spec := by unfold c_Python_gc_c_append_objects_L320_spec c_Python_gc_c_append_objects_L320_fn; c_wp_loop

/-- Mirror of `Python/gc.c:397-436` (`update_refs`). -/
def c_Python_gc_c_update_refs_L397_fn (fuel : Nat) : CFunc :=
  { name := "update_refs"
    pyFile := "Python/gc.c"
    lineStart := 397
    lineEnd := 436
    params := ["containers"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "containers")]) (.seq (.assignLocal "candidates" (.int 0)) (.seq (.whileLoop fuel (.binop .ne (.var "gc") (.var "containers")) (.seq (.callAssign "next" "_PyGCHead_NEXT" [(.var "gc")]) (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.ifElse (.call "_Py_IsImmortal" [(.var "op")]) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_Py_IsStaticImmortal" [(.var "op")]))])) (.seq (.exprStmt (.call "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 408), (.var "op")])) (.assignLocal "gc" (.var "next")))) .nop) (.seq (.exprStmt (.call "gc_reset_refs" [(.var "gc"), (.call "__cwp_Py_REFCNT" [(.var "op")])])) (.seq (.assignLocal "gc" (.var "next")) (.assignLocal "candidates" (.binop .add (.var "candidates") (.int 1))))))))) (.ret (.var "candidates"))))) }

def c_Python_gc_c_update_refs_L397_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_containers : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_containers] h; (((evalBinOp .ne s_1.1 a_containers)).truthy = false → (callCFuncRet (c_Python_gc_c_update_refs_L397_fn (fuel + 2)) [a_containers] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_containers] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_2.2; let s_4 := defaultCEnv "_Py_IsImmortal" [s_3.1] s_3.2; (((evalBinOp .ne s_1.1 a_containers)).truthy = true → (s_4.1).truthy = true → ((evalBinOp .ne s_2.1 a_containers)).truthy = false → (callCFuncRet (c_Python_gc_c_update_refs_L397_fn (fuel + 2)) [a_containers] h = (evalBinOp .add (CVal.int 0) (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_containers] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_2.2; let s_4 := defaultCEnv "_Py_IsImmortal" [s_3.1] s_3.2; (((evalBinOp .ne s_1.1 a_containers)).truthy = true → (s_4.1).truthy = false → ((evalBinOp .ne s_2.1 a_containers)).truthy = false → (callCFuncRet (c_Python_gc_c_update_refs_L397_fn (fuel + 2)) [a_containers] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))))

theorem c_Python_gc_c_update_refs_L397_thm : c_Python_gc_c_update_refs_L397_spec := by unfold c_Python_gc_c_update_refs_L397_spec c_Python_gc_c_update_refs_L397_fn; c_wp_loop

/-- Mirror of `Python/gc.c:459-470` (`_PyGC_VisitStackRef`). -/
def c_Python_gc_c__PyGC_VisitStackRef_L459_fn : CFunc :=
  { name := "_PyGC_VisitStackRef"
    pyFile := "Python/gc.c"
    lineStart := 459
    lineEnd := 470
    params := ["ref", "visit", "arg"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyStackRef_IsTaggedInt" [(.unop .deref (.var "ref"))]))])) (.seq (.ifElse (.binop .and (.unop .not (.call "PyStackRef_RefcountOnObject" [(.unop .deref (.var "ref"))])) (.binop .eq (.var "visit") (.var "visit_decref"))) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyStackRef_AsPyObjectBorrow" [(.unop .deref (.var "ref"))]) (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.call "PyStackRef_AsPyObjectBorrow" [(.unop .deref (.var "ref"))])]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.ret (.int 0))))) }

def c_Python_gc_c__PyGC_VisitStackRef_L459_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal) (a_visit : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref a_ref)] h; let s_2 := defaultCEnv "PyStackRef_RefcountOnObject" [(evalUnOp .deref a_ref)] s_1.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .eq a_visit CVal.null))).truthy = true → (callCFuncRet c_Python_gc_c__PyGC_VisitStackRef_L459_fn [a_ref, a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref a_ref)] h; let s_2 := defaultCEnv "PyStackRef_RefcountOnObject" [(evalUnOp .deref a_ref)] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(evalUnOp .deref a_ref)] s_2.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .eq a_visit CVal.null))).truthy = false → (s_3.1).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet c_Python_gc_c__PyGC_VisitStackRef_L459_fn [a_ref, a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref a_ref)] h; let s_2 := defaultCEnv "PyStackRef_RefcountOnObject" [(evalUnOp .deref a_ref)] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(evalUnOp .deref a_ref)] s_2.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .eq a_visit CVal.null))).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Python_gc_c__PyGC_VisitStackRef_L459_fn [a_ref, a_visit, a_arg] h = (CVal.int 0))))

theorem c_Python_gc_c__PyGC_VisitStackRef_L459_thm : c_Python_gc_c__PyGC_VisitStackRef_L459_spec := by unfold c_Python_gc_c__PyGC_VisitStackRef_L459_spec c_Python_gc_c__PyGC_VisitStackRef_L459_fn; c_wp_loop

/-- Mirror of `Python/gc.c:473-483` (`_PyGC_VisitFrameStack`). -/
def c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel : Nat) : CFunc :=
  { name := "_PyGC_VisitFrameStack"
    pyFile := "Python/gc.c"
    lineStart := 473
    lineEnd := 483
    params := ["frame", "visit", "arg"]
    body := (.seq (.callAssign "ref" "_PyFrame_GetLocalsArray" [(.var "frame")]) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "ref") (.field (.var "frame") "stackpointer")) (.seq (.ifElse (.unop .not (.call "PyStackRef_IsTaggedInt" [(.unop .deref (.var "ref"))])) (.ifElse (.unop .not (.binop .or (.binop .eq (.field (.unop .deref (.var "ref")) "bits") (.int 1)) (.call "PyStackRef_IsTaggedInt" [(.unop .deref (.var "ref"))]))) (.seq (.callAssign "vret" "_PyGC_VisitStackRef" [(.unop .addr (.unop .deref (.var "ref"))), (.var "visit"), (.var "arg")]) (.ifElse (.var "vret") (.ret (.var "vret")) .nop)) .nop) .nop) (.assignLocal "ref" (.binop .add (.var "ref") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_gc_c__PyGC_VisitFrameStack_L473_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_frame : Nat) (a_visit : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_frame)] h; (((evalBinOp .lt s_1.1 (s_1.2.fields o_frame "stackpointer"))).truthy = false → (callCFuncRet (c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel + 2)) [(CVal.ptr o_frame), a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_1.2; let s_3 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_2.2; let s_4 := defaultCEnv "_PyGC_VisitStackRef" [(evalUnOp .addr (evalUnOp .deref s_1.1)), a_visit, a_arg] s_3.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_frame "stackpointer"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq (fieldVal s_2.2 (evalUnOp .deref s_1.1) "bits") (CVal.int 1)) s_3.1))).truthy = true → (s_4.1).truthy = true → (callCFuncRet (c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel + 2)) [(CVal.ptr o_frame), a_visit, a_arg] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_1.2; let s_3 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_2.2; let s_4 := defaultCEnv "_PyGC_VisitStackRef" [(evalUnOp .addr (evalUnOp .deref s_1.1)), a_visit, a_arg] s_3.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_frame "stackpointer"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq (fieldVal s_2.2 (evalUnOp .deref s_1.1) "bits") (CVal.int 1)) s_3.1))).truthy = true → (s_4.1).truthy = false → ((evalBinOp .lt (evalBinOp .add s_1.1 (CVal.int 1)) (s_4.2.fields o_frame "stackpointer"))).truthy = false → (callCFuncRet (c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel + 2)) [(CVal.ptr o_frame), a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_1.2; let s_3 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_2.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_frame "stackpointer"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq (fieldVal s_2.2 (evalUnOp .deref s_1.1) "bits") (CVal.int 1)) s_3.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add s_1.1 (CVal.int 1)) (s_3.2.fields o_frame "stackpointer"))).truthy = false → (callCFuncRet (c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel + 2)) [(CVal.ptr o_frame), a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyStackRef_IsTaggedInt" [(evalUnOp .deref s_1.1)] s_1.2; (((evalBinOp .lt s_1.1 (s_1.2.fields o_frame "stackpointer"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add s_1.1 (CVal.int 1)) (s_2.2.fields o_frame "stackpointer"))).truthy = false → (callCFuncRet (c_Python_gc_c__PyGC_VisitFrameStack_L473_fn (fuel + 2)) [(CVal.ptr o_frame), a_visit, a_arg] h = (CVal.int 0))))

theorem c_Python_gc_c__PyGC_VisitFrameStack_L473_thm : c_Python_gc_c__PyGC_VisitFrameStack_L473_spec := by unfold c_Python_gc_c__PyGC_VisitFrameStack_L473_spec c_Python_gc_c__PyGC_VisitFrameStack_L473_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7508-7555` (`_PyObject_StoreInstanceAttribute`). -/
def c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn : CFunc :=
  { name := "_PyObject_StoreInstanceAttribute"
    pyFile := "Objects/dictobject.c"
    lineStart := 7508
    lineEnd := 7555
    params := ["obj", "name", "value"]
    body := (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.ifElse (.unop .not (.field (.var "values") "valid")) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.callAssign "dict" "PyObject_GenericGetDict" [(.var "obj"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "store_instance_attr_dict" [(.var "obj"), (.var "dict"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "res")))))) .nop) (.ret (.call "store_instance_attr_dict" [(.var "obj"), (.var "dict"), (.var "name"), (.var "value")])))) .nop) (.ret (.call "store_instance_attr_lock_held" [(.var "obj"), (.var "values"), (.var "name"), (.var "value")])))) }

def c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetDict" [a_obj, (CVal.int 0)] s_2.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn [a_obj, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetDict" [a_obj, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "store_instance_attr_dict" [a_obj, s_3.1, a_name, a_value] s_3.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn [a_obj, a_name, a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "store_instance_attr_dict" [a_obj, s_2.1, a_name, a_value] s_2.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn [a_obj, a_name, a_value] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "store_instance_attr_lock_held" [a_obj, s_1.1, a_name, a_value] s_1.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn [a_obj, a_name, a_value] h = s_2.1)))

theorem c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_thm : c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_spec := by unfold c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_spec c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7591-7667` (`_PyObject_TryGetInstanceAttribute`). -/
def c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_fn : CFunc :=
  { name := "_PyObject_TryGetInstanceAttribute"
    pyFile := "Objects/dictobject.c"
    lineStart := 7591
    lineEnd := 7667
    params := ["obj", "name", "attr"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.ifElse (.unop .not (.field (.var "values") "valid")) (.ret (.int 0)) .nop) (.seq (.assignLocal "keys" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "ht_cached_keys")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ix" "_PyDictKeys_StringLookupSplit" [(.var "keys"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 1))) (.seq (.exprStmt (.int 0)) (.ret (.int 1))) .nop) (.seq (.assignLocal "value" (.index (.field (.var "values") "values") (.var "ix"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "value")])) (.ret (.int 1))))))))))) }

def c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_attr : CVal),
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_fn [a_obj, a_name, a_attr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyDictKeys_StringLookupSplit" [(fieldVal s_2.2 s_2.1 "ht_cached_keys"), a_name] s_2.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_fn [a_obj, a_name, a_attr] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_obj] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyDictKeys_StringLookupSplit" [(fieldVal s_2.2 s_2.1 "ht_cached_keys"), a_name] s_2.2; (((evalUnOp .not (fieldVal s_1.2 s_1.1 "valid"))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_fn [a_obj, a_name, a_attr] h = (CVal.int 1))))

theorem c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_thm : c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_spec := by unfold c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_spec c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7828-7907` (`_PyObject_SetManagedDict`). -/
def c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn : CFunc :=
  { name := "_PyObject_SetManagedDict"
    pyFile := "Objects/dictobject.c"
    lineStart := 7828
    lineEnd := 7907
    params := ["obj", "new_dict"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "err" (.int 0)) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "set_dict_inline_values" [(.var "obj"), (.var "new_dict")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "_PyDict_DetachFromObject" [(.var "dict"), (.var "obj")]) (.int 0)) (.seq (.assignField (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict" (.call "_Py_XNewRef" [(.var "new_dict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .neg (.int 1))))))) (.seq (.seq (.assignLocal "dict" (.field (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict")) (.assignField (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict" (.call "_Py_XNewRef" [(.var "new_dict")]))) (.exprStmt (.call "decref_maybe_delay" [(.var "dict"), (.int 1)])))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "err")))))))) }

def c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_new_dict : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn [a_obj, a_new_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyDict_DetachFromObject" [s_2.1, a_obj] s_2.2; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn [a_obj, a_new_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyDict_DetachFromObject" [s_2.1, a_obj] s_2.2; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn [a_obj, a_new_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn [a_obj, a_new_dict] h = (CVal.int 0))))

theorem c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_thm : c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_spec := by unfold c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_spec c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:8058-8074` (`PyObject_GenericGetDict`). -/
def c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn : CFunc :=
  { name := "PyObject_GenericGetDict"
    pyFile := "Objects/dictobject.c"
    lineStart := 8058
    lineEnd := 8074
    params := ["obj", "context"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.ifElse (.call "_PyType_HasFeature" [(.var "tp"), (.binop .shl (.int 1) (.int 4))]) (.ret (.call "_Py_XNewRef" [(.call "ensure_managed_dict" [(.var "obj")])])) (.seq (.callAssign "dictptr" "_PyObject_ComputedDictPointer" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "dictptr") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "This object has no __dict__")])) (.ret (.int 0))) .nop) (.ret (.call "_Py_XNewRef" [(.call "ensure_nonmanaged_dict" [(.var "obj"), (.var "dictptr")])])))))) }

def c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 4))] s_1.2; let s_3 := defaultCEnv "ensure_managed_dict" [a_obj] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [s_3.1] s_3.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn [a_obj, a_context] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 4))] s_1.2; let s_3 := defaultCEnv "_PyObject_ComputedDictPointer" [a_obj] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn [a_obj, a_context] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn [a_obj, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 4))] s_1.2; let s_3 := defaultCEnv "_PyObject_ComputedDictPointer" [a_obj] s_2.2; let s_4 := defaultCEnv "ensure_nonmanaged_dict" [a_obj, s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_XNewRef" [s_4.1] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn [a_obj, a_context] h = s_5.1)))

theorem c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_thm : c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_spec := by unfold c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_spec c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:8225-8239` (`PyDict_ClearWatcher`). -/
def c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_fn : CFunc :=
  { name := "PyDict_ClearWatcher"
    pyFile := "Objects/dictobject.c"
    lineStart := 8225
    lineEnd := 8239
    params := ["watcher_id"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.assignLocal "res" (.unop .neg (.int 1))) .nop) (.seq (.assignIndex (.field (.field (.var "interp") "dict_state") "watchers") (.var "watcher_id") (.int 0)) (.ret (.var "res")))))) }

def c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_spec : Prop :=
  ∀ (h : CHeap) (i_watcher_id : Int),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "validate_watcher_id" [s_1.1, (CVal.int i_watcher_id)] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "validate_watcher_id" [s_1.1, (CVal.int i_watcher_id)] s_1.2; ((s_2.1).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_fn [(CVal.int i_watcher_id)] h = (CVal.int 0))))

theorem c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_thm : c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_spec := by unfold c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_spec c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:8403-8449` (`frozendict_hash`). -/
def c_Objects_dictobject_c_frozendict_hash_L8403_fn (fuel : Nat) : CFunc :=
  { name := "frozendict_hash"
    pyFile := "Objects/dictobject.c"
    lineStart := 8403
    lineEnd := 8449
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "shash" (.field (.var "self") "ma_hash")) (.seq (.ifElse (.binop .ne (.var "shash") (.unop .neg (.int 1))) (.ret (.var "shash")) .nop) (.seq (.assignLocal "mp" (.var "op")) (.seq (.assignLocal "hash" (.int 0)) (.seq (.ifElse (.call "_Py_EnterRecursiveCall" [(.str " while hashing a frozendict")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PyDict_Next" [(.var "op"), (.unop .addr (.var "pos")), (.int 0), (.unop .addr (.var "value")), (.unop .addr (.var "key_hash"))]) (.seq (.callAssign "pair_hash" "frozendict_pair_hash" [(.var "key_hash"), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "pair_hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.ret (.unop .neg (.int 1)))) .nop) (.assignLocal "hash" (.binop .bxor (.var "hash") (.call "_shuffle_bits" [(.var "pair_hash")])))))) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.binop .mul (.binop .add (.field (.var "mp") "ma_used") (.int 1)) (.int 1927868237)))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.binop .bxor (.binop .shr (.var "hash") (.int 11)) (.binop .shr (.var "hash") (.int 25))))) (.seq (.assignLocal "hash" (.binop .add (.binop .mul (.var "hash") (.int 69069)) (.int 907133923))) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.assignLocal "hash" (.int 590923713)) .nop) (.seq (.assignField (.var "self") "ma_hash" (.var "hash")) (.ret (.var "hash")))))))))))))))) }

def c_Objects_dictobject_c_frozendict_hash_L8403_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat),
    (((evalBinOp .ne (h.fields o_op "ma_hash") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_dictobject_c_frozendict_hash_L8403_fn (fuel + 2)) [(CVal.ptr o_op)] h = (h.fields o_op "ma_hash"))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " while hashing a frozendict")] h; (((evalBinOp .ne (h.fields o_op "ma_hash") (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = true → (callCFuncRet (c_Objects_dictobject_c_frozendict_hash_L8403_fn (fuel + 2)) [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " while hashing a frozendict")] h; let s_2 := defaultCEnv "_PyDict_Next" [(CVal.ptr o_op), (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "frozendict_pair_hash" [CVal.null, CVal.null] s_2.2; (((evalBinOp .ne (h.fields o_op "ma_hash") (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_dictobject_c_frozendict_hash_L8403_fn (fuel + 2)) [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_dictobject_c_frozendict_hash_L8403_thm : c_Objects_dictobject_c_frozendict_hash_L8403_spec := by unfold c_Objects_dictobject_c_frozendict_hash_L8403_spec c_Objects_dictobject_c_frozendict_hash_L8403_fn; c_wp_loop

/-- Mirror of `Python/gc.c:133-153` (`_PyGC_Init`). -/
def c_Python_gc_c__PyGC_Init_L133_fn : CFunc :=
  { name := "_PyGC_Init"
    pyFile := "Python/gc.c"
    lineStart := 133
    lineEnd := 153
    params := ["interp"]
    body := (.seq (.assignLocal "gcstate" (.unop .addr (.field (.var "interp") "gc"))) (.seq (.assignField (.var "gcstate") "generation_stats" (.call "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof_struct_gc_stats" [])])) (.seq (.ifElse (.binop .eq (.field (.var "gcstate") "generation_stats") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.assignField (.var "gcstate") "garbage" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "gcstate") "garbage") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.assignField (.var "gcstate") "callbacks" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "gcstate") "callbacks") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.ret (.opaque "compound_lit" []))))))))) }

def c_Python_gc_c__PyGC_Init_L133_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_struct_gc_stats" [])] h; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1) (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyGC_Init_L133_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_struct_gc_stats" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1) (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "gc")) "garbage" s_2.1) (evalUnOp .addr (h.fields o_interp "gc")) "garbage") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyGC_Init_L133_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_struct_gc_stats" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1); let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "gc")) "garbage" s_2.1); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1) (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "gc")) "garbage" s_2.1) (evalUnOp .addr (h.fields o_interp "gc")) "garbage") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 (evalUnOp .addr (h.fields o_interp "gc")) "callbacks" s_3.1) (evalUnOp .addr (h.fields o_interp "gc")) "callbacks") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyGC_Init_L133_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_struct_gc_stats" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1); let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "gc")) "garbage" s_2.1); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats" s_1.1) (evalUnOp .addr (h.fields o_interp "gc")) "generation_stats") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "gc")) "garbage" s_2.1) (evalUnOp .addr (h.fields o_interp "gc")) "garbage") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 (evalUnOp .addr (h.fields o_interp "gc")) "callbacks" s_3.1) (evalUnOp .addr (h.fields o_interp "gc")) "callbacks") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_gc_c__PyGC_Init_L133_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_gc_c__PyGC_Init_L133_thm : c_Python_gc_c__PyGC_Init_L133_spec := by unfold c_Python_gc_c__PyGC_Init_L133_spec c_Python_gc_c__PyGC_Init_L133_fn; c_wp_loop

/-- Mirror of `Python/gc.c:490-501` (`subtract_refs`). -/
def c_Python_gc_c_subtract_refs_L490_fn (fuel : Nat) : CFunc :=
  { name := "subtract_refs"
    pyFile := "Python/gc.c"
    lineStart := 490
    lineEnd := 501
    params := ["containers"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "containers")]) (.seq .nop (.whileLoop fuel (.binop .ne (.var "gc") (.var "containers")) (.seq (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.assignLocal "traverse" (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_traverse")) (.exprStmt (.call "traverse" [(.var "op"), (.var "visit_decref"), (.var "op")])))) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")]))))) }

def c_Python_gc_c_subtract_refs_L490_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_containers : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_containers] h; (((evalBinOp .ne s_1.1 a_containers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_subtract_refs_L490_fn (fuel + 2)) [a_containers] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_subtract_refs_L490_fn (fuel + 2)) [a_containers] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_containers] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "traverse" [s_2.1, CVal.null, s_2.1] s_3.2; let s_5 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_4.2; (((evalBinOp .ne s_1.1 a_containers)).truthy = true → ((evalBinOp .ne s_5.1 a_containers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_subtract_refs_L490_fn (fuel + 2)) [a_containers] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_gc_c_subtract_refs_L490_fn (fuel + 2)) [a_containers] h).exc = (s_5.2).exc)))

theorem c_Python_gc_c_subtract_refs_L490_thm : c_Python_gc_c_subtract_refs_L490_spec := by unfold c_Python_gc_c_subtract_refs_L490_spec c_Python_gc_c_subtract_refs_L490_fn; c_wp_loop

/-- Mirror of `Python/gc.c:505-564` (`visit_reachable`). -/
def c_Python_gc_c_visit_reachable_L505_fn : CFunc :=
  { name := "visit_reachable"
    pyFile := "Python/gc.c"
    lineStart := 505
    lineEnd := 564
    params := ["op", "arg"]
    body := (.seq (.assignLocal "reachable" (.var "arg")) (.seq (.ifElse (.unop .not (.call "_PyObject_IS_GC" [(.var "op")])) (.ret (.int 0)) .nop) (.seq (.callAssign "gc" "_Py_AS_GC" [(.var "op")]) (.seq (.callAssign "gc_refs" "gc_get_refs" [(.var "gc")]) (.seq (.ifElse (.unop .not (.call "gc_is_collecting" [(.var "gc")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .band (.field (.var "gc") "_gc_next") (.int 1)) (.seq (.callAssign "prev" "_PyGCHead_PREV" [(.var "gc")]) (.seq (.assignLocal "next" (.binop .band (.field (.var "gc") "_gc_next") (.unop .bnot (.int 1)))) (.seq (.assignField (.var "prev") "_gc_next" (.field (.var "gc") "_gc_next")) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "next"), (.var "prev")])) (.seq (.exprStmt (.call "gc_list_append" [(.var "gc"), (.var "reachable")])) (.exprStmt (.call "gc_set_refs" [(.var "gc"), (.int 1)]))))))) (.ifElse (.binop .eq (.var "gc_refs") (.int 0)) (.exprStmt (.call "gc_set_refs" [(.var "gc"), (.int 1)])) .nop)) (.ret (.int 0)))))))) }

def c_Python_gc_c_visit_reachable_L505_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyObject_IS_GC" [a_op] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_gc_c_visit_reachable_L505_fn [a_op, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_IS_GC" [a_op] h; let s_2 := defaultCEnv "_Py_AS_GC" [a_op] s_1.2; let s_3 := defaultCEnv "gc_get_refs" [s_2.1] s_2.2; let s_4 := defaultCEnv "gc_is_collecting" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Python_gc_c_visit_reachable_L505_fn [a_op, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_IS_GC" [a_op] h; let s_2 := defaultCEnv "_Py_AS_GC" [a_op] s_1.2; let s_3 := defaultCEnv "gc_get_refs" [s_2.1] s_2.2; let s_4 := defaultCEnv "gc_is_collecting" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .band (fieldVal s_4.2 s_2.1 "_gc_next") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_gc_c_visit_reachable_L505_fn [a_op, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_IS_GC" [a_op] h; let s_2 := defaultCEnv "_Py_AS_GC" [a_op] s_1.2; let s_3 := defaultCEnv "gc_get_refs" [s_2.1] s_2.2; let s_4 := defaultCEnv "gc_is_collecting" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .band (fieldVal s_4.2 s_2.1 "_gc_next") (CVal.int 1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c_visit_reachable_L505_fn [a_op, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_IS_GC" [a_op] h; let s_2 := defaultCEnv "_Py_AS_GC" [a_op] s_1.2; let s_3 := defaultCEnv "gc_get_refs" [s_2.1] s_2.2; let s_4 := defaultCEnv "gc_is_collecting" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .band (fieldVal s_4.2 s_2.1 "_gc_next") (CVal.int 1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_gc_c_visit_reachable_L505_fn [a_op, a_arg] h = (CVal.int 0))))

theorem c_Python_gc_c_visit_reachable_L505_thm : c_Python_gc_c_visit_reachable_L505_spec := by unfold c_Python_gc_c_visit_reachable_L505_spec c_Python_gc_c_visit_reachable_L505_fn; c_wp_loop

/-- Mirror of `Python/gc.c:665-676` (`untrack_tuples`). -/
def c_Python_gc_c_untrack_tuples_L665_fn (fuel : Nat) : CFunc :=
  { name := "untrack_tuples"
    pyFile := "Python/gc.c"
    lineStart := 665
    lineEnd := 676
    params := ["head"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "head")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "head")) (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.callAssign "next" "_PyGCHead_NEXT" [(.var "gc")]) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "op"), (.unop .addr (.var "PyTuple_Type"))]) (.exprStmt (.call "_PyTuple_MaybeUntrack" [(.var "op")])) .nop) (.assignLocal "gc" (.var "next"))))))) }

def c_Python_gc_c_untrack_tuples_L665_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_head : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_head] h; (((evalBinOp .ne s_1.1 a_head)).truthy = false → ((callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_head] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyTuple_MaybeUntrack" [s_2.1] s_4.2; (((evalBinOp .ne s_1.1 a_head)).truthy = true → (s_4.1).truthy = true → ((evalBinOp .ne s_3.1 a_head)).truthy = false → ((callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_head] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .ne s_1.1 a_head)).truthy = true → (s_4.1).truthy = false → ((evalBinOp .ne s_3.1 a_head)).truthy = false → ((callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_gc_c_untrack_tuples_L665_fn (fuel + 2)) [a_head] h).exc = (s_4.2).exc)))

theorem c_Python_gc_c_untrack_tuples_L665_thm : c_Python_gc_c_untrack_tuples_L665_spec := by unfold c_Python_gc_c_untrack_tuples_L665_spec c_Python_gc_c_untrack_tuples_L665_fn; c_wp_loop

/-- Mirror of `Python/gc.c:691-713` (`move_legacy_finalizers`). -/
def c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel : Nat) : CFunc :=
  { name := "move_legacy_finalizers"
    pyFile := "Python/gc.c"
    lineStart := 691
    lineEnd := 713
    params := ["unreachable", "finalizers"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "unreachable")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "unreachable")) (.seq (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.assignField (.var "gc") "_gc_next" (.binop .band (.field (.var "gc") "_gc_next") (.unop .bnot (.int 1)))) (.seq (.assignLocal "next" (.field (.var "gc") "_gc_next")) (.ifElse (.call "has_legacy_finalizer" [(.var "op")]) (.seq (.exprStmt (.call "gc_clear_collecting" [(.var "gc")])) (.exprStmt (.call "gc_list_move" [(.var "gc"), (.var "finalizers")]))) .nop)))) (.assignLocal "gc" (.var "next"))))) }

def c_Python_gc_c_move_legacy_finalizers_L691_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_unreachable : CVal) (a_finalizers : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_unreachable] h; (((evalBinOp .ne s_1.1 a_unreachable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_unreachable] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "has_legacy_finalizer" [s_2.1] (setFieldVal s_2.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_2.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1)))); let s_4 := defaultCEnv "gc_clear_collecting" [s_1.1] s_3.2; let s_5 := defaultCEnv "gc_list_move" [s_1.1, a_finalizers] s_4.2; (((evalBinOp .ne s_1.1 a_unreachable)).truthy = true → (s_3.1).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal s_2.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_2.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1)))) s_1.1 "_gc_next") a_unreachable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_unreachable] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "has_legacy_finalizer" [s_2.1] (setFieldVal s_2.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_2.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1)))); (((evalBinOp .ne s_1.1 a_unreachable)).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne (fieldVal (setFieldVal s_2.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_2.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1)))) s_1.1 "_gc_next") a_unreachable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_gc_c_move_legacy_finalizers_L691_fn (fuel + 2)) [a_unreachable, a_finalizers] h).exc = (s_3.2).exc)))

theorem c_Python_gc_c_move_legacy_finalizers_L691_thm : c_Python_gc_c_move_legacy_finalizers_L691_spec := by unfold c_Python_gc_c_move_legacy_finalizers_L691_spec c_Python_gc_c_move_legacy_finalizers_L691_fn; c_wp_loop

/-- Mirror of `Python/gc.c:716-733` (`clear_unreachable_mask`). -/
def c_Python_gc_c_clear_unreachable_mask_L716_fn (fuel : Nat) : CFunc :=
  { name := "clear_unreachable_mask"
    pyFile := "Python/gc.c"
    lineStart := 716
    lineEnd := 733
    params := ["unreachable"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "unreachable")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "unreachable")) (.seq (.seq (.assignField (.var "gc") "_gc_next" (.binop .band (.field (.var "gc") "_gc_next") (.unop .bnot (.int 1)))) (.assignLocal "next" (.field (.var "gc") "_gc_next"))) (.assignLocal "gc" (.var "next"))))) }

def c_Python_gc_c_clear_unreachable_mask_L716_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_unreachable : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_unreachable] h; (((evalBinOp .ne s_1.1 a_unreachable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_clear_unreachable_mask_L716_fn (fuel + 2)) [a_unreachable] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_clear_unreachable_mask_L716_fn (fuel + 2)) [a_unreachable] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_unreachable] h; (((evalBinOp .ne s_1.1 a_unreachable)).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal s_1.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_1.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1)))) s_1.1 "_gc_next") a_unreachable)).truthy = false → ((callCFuncHeap (c_Python_gc_c_clear_unreachable_mask_L716_fn (fuel + 2)) [a_unreachable] h).fields = ((setFieldVal s_1.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_1.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1))))).fields ∧ (callCFuncHeap (c_Python_gc_c_clear_unreachable_mask_L716_fn (fuel + 2)) [a_unreachable] h).exc = ((setFieldVal s_1.2 s_1.1 "_gc_next" (evalBinOp .band (fieldVal s_1.2 s_1.1 "_gc_next") (evalUnOp .bnot (CVal.int 1))))).exc)))

theorem c_Python_gc_c_clear_unreachable_mask_L716_thm : c_Python_gc_c_clear_unreachable_mask_L716_spec := by unfold c_Python_gc_c_clear_unreachable_mask_L716_spec c_Python_gc_c_clear_unreachable_mask_L716_fn; c_wp_loop

/-- Mirror of `Python/gc.c:755-766` (`move_legacy_finalizer_reachable`). -/
def c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn (fuel : Nat) : CFunc :=
  { name := "move_legacy_finalizer_reachable"
    pyFile := "Python/gc.c"
    lineStart := 755
    lineEnd := 766
    params := ["finalizers"]
    body := (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "finalizers")]) (.seq .nop (.whileLoop fuel (.binop .ne (.var "gc") (.var "finalizers")) (.seq (.seq (.assignLocal "traverse" (.field (.call "__cwp_Py_TYPE" [(.call "_Py_FROM_GC" [(.var "gc")])]) "tp_traverse")) (.exprStmt (.call "traverse" [(.call "_Py_FROM_GC" [(.var "gc")]), (.var "visit_move"), (.var "finalizers")]))) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")]))))) }

def c_Python_gc_c_move_legacy_finalizer_reachable_L755_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_finalizers : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] h; (((evalBinOp .ne s_1.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn (fuel + 2)) [a_finalizers] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn (fuel + 2)) [a_finalizers] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_3.2; let s_5 := defaultCEnv "traverse" [s_4.1, CVal.null, a_finalizers] s_4.2; let s_6 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_5.2; (((evalBinOp .ne s_1.1 a_finalizers)).truthy = true → ((evalBinOp .ne s_6.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn (fuel + 2)) [a_finalizers] h).fields = (s_6.2).fields ∧ (callCFuncHeap (c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn (fuel + 2)) [a_finalizers] h).exc = (s_6.2).exc)))

theorem c_Python_gc_c_move_legacy_finalizer_reachable_L755_thm : c_Python_gc_c_move_legacy_finalizer_reachable_L755_spec := by unfold c_Python_gc_c_move_legacy_finalizer_reachable_L755_spec c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1019-1039` (`handle_legacy_finalizers`). -/
def c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel : Nat) : CFunc :=
  { name := "handle_legacy_finalizers"
    pyFile := "Python/gc.c"
    lineStart := 1019
    lineEnd := 1039
    params := ["tstate", "gcstate", "finalizers", "old"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "gcstate") "garbage") (.int 0))])) (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "finalizers")]) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.var "gc") (.var "finalizers")) (.seq (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.ifElse (.binop .or (.binop .band (.field (.var "gcstate") "debug") (.binop .shl (.int 1) (.int 5))) (.call "has_legacy_finalizer" [(.var "op")])) (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "gcstate") "garbage"), (.var "op")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) .nop)) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) (.exprStmt (.call "gc_list_merge" [(.var "finalizers"), (.var "old")])))))) }

def c_Python_gc_c_handle_legacy_finalizers_L1019_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_gcstate : Nat) (a_finalizers : CVal) (a_old : CVal),
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] s_1.2; let s_3 := defaultCEnv "gc_list_merge" [a_finalizers, a_old] s_2.2; (((evalBinOp .ne s_2.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] s_1.2; let s_3 := defaultCEnv "_Py_FROM_GC" [s_2.1] s_2.2; let s_4 := defaultCEnv "has_legacy_finalizer" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyList_Append" [(s_4.2.fields o_gcstate "garbage"), s_3.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Clear" [a_tstate] s_5.2; let s_7 := defaultCEnv "_PyGCHead_NEXT" [s_2.1] s_6.2; let s_8 := defaultCEnv "gc_list_merge" [a_finalizers, a_old] s_7.2; (((evalBinOp .ne s_2.1 a_finalizers)).truthy = true → ((evalBinOp .or (evalBinOp .band (s_3.2.fields o_gcstate "debug") (evalBinOp .shl (CVal.int 1) (CVal.int 5))) s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_7.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).fields = (s_8.2).fields ∧ (callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).exc = (s_8.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] s_1.2; let s_3 := defaultCEnv "_Py_FROM_GC" [s_2.1] s_2.2; let s_4 := defaultCEnv "has_legacy_finalizer" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyList_Append" [(s_4.2.fields o_gcstate "garbage"), s_3.1] s_4.2; let s_6 := defaultCEnv "_PyGCHead_NEXT" [s_2.1] s_5.2; let s_7 := defaultCEnv "gc_list_merge" [a_finalizers, a_old] s_6.2; (((evalBinOp .ne s_2.1 a_finalizers)).truthy = true → ((evalBinOp .or (evalBinOp .band (s_3.2.fields o_gcstate "debug") (evalBinOp .shl (CVal.int 1) (CVal.int 5))) s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_6.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyGCHead_NEXT" [a_finalizers] s_1.2; let s_3 := defaultCEnv "_Py_FROM_GC" [s_2.1] s_2.2; let s_4 := defaultCEnv "has_legacy_finalizer" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyGCHead_NEXT" [s_2.1] s_4.2; let s_6 := defaultCEnv "gc_list_merge" [a_finalizers, a_old] s_5.2; (((evalBinOp .ne s_2.1 a_finalizers)).truthy = true → ((evalBinOp .or (evalBinOp .band (s_3.2.fields o_gcstate "debug") (evalBinOp .shl (CVal.int 1) (CVal.int 5))) s_4.1)).truthy = false → ((evalBinOp .ne s_5.1 a_finalizers)).truthy = false → ((callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).fields = (s_6.2).fields ∧ (callCFuncHeap (c_Python_gc_c_handle_legacy_finalizers_L1019_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_finalizers, a_old] h).exc = (s_6.2).exc)))

theorem c_Python_gc_c_handle_legacy_finalizers_L1019_thm : c_Python_gc_c_handle_legacy_finalizers_L1019_spec := by unfold c_Python_gc_c_handle_legacy_finalizers_L1019_spec c_Python_gc_c_handle_legacy_finalizers_L1019_fn; c_wp_loop

/-- Mirror of `Python/gc.c:2032-2048` (`_PyObject_GC_New`). -/
def c_Python_gc_c__PyObject_GC_New_L2032_fn : CFunc :=
  { name := "_PyObject_GC_New"
    pyFile := "Python/gc.c"
    lineStart := 2032
    lineEnd := 2048
    params := ["tp"]
    body := (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.var "tp")]) (.seq (.callAssign "size" "_PyObject_SIZE" [(.var "tp")]) (.seq (.ifElse (.call "_PyType_HasFeature" [(.var "tp"), (.binop .shl (.int 1) (.int 2))]) (.assignLocal "size" (.binop .add (.var "size") (.call "_PyInlineValuesSize" [(.var "tp")]))) .nop) (.seq (.callAssign "op" "gc_alloc" [(.var "tp"), (.var "size"), (.var "presize")]) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_Init" [(.var "op"), (.var "tp")])) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.exprStmt (.call "_PyObject_InitInlineValues" [(.var "op"), (.var "tp")])) .nop) (.ret (.var "op"))))))))) }

def c_Python_gc_c__PyObject_GC_New_L2032_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat),
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyInlineValuesSize" [(CVal.ptr o_tp)] s_3.2; let s_5 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), (evalBinOp .add s_2.1 s_4.1), s_1.1] s_4.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyInlineValuesSize" [(CVal.ptr o_tp)] s_3.2; let s_5 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), (evalBinOp .add s_2.1 s_4.1), s_1.1] s_4.2; let s_6 := defaultCEnv "_PyObject_Init" [s_5.1, (CVal.ptr o_tp)] s_5.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (s_6.2.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyInlineValuesSize" [(CVal.ptr o_tp)] s_3.2; let s_5 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), (evalBinOp .add s_2.1 s_4.1), s_1.1] s_4.2; let s_6 := defaultCEnv "_PyObject_Init" [s_5.1, (CVal.ptr o_tp)] s_5.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (s_6.2.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), s_2.1, s_1.1] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), s_2.1, s_1.1] s_3.2; let s_5 := defaultCEnv "_PyObject_Init" [s_4.1, (CVal.ptr o_tp)] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (s_5.2.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [(CVal.ptr o_tp)] s_1.2; let s_3 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "gc_alloc" [(CVal.ptr o_tp), s_2.1, s_1.1] s_3.2; let s_5 := defaultCEnv "_PyObject_Init" [s_4.1, (CVal.ptr o_tp)] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (s_5.2.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → (callCFuncRet c_Python_gc_c__PyObject_GC_New_L2032_fn [(CVal.ptr o_tp)] h = s_4.1)))

theorem c_Python_gc_c__PyObject_GC_New_L2032_thm : c_Python_gc_c__PyObject_GC_New_L2032_spec := by unfold c_Python_gc_c__PyObject_GC_New_L2032_spec c_Python_gc_c__PyObject_GC_New_L2032_fn; c_wp_loop

/-- Mirror of `Python/gc.c:2084-2100` (`_PyObject_GC_Resize`). -/
def c_Python_gc_c__PyObject_GC_Resize_L2084_fn : CFunc :=
  { name := "_PyObject_GC_Resize"
    pyFile := "Python/gc.c"
    lineStart := 2084
    lineEnd := 2100
    params := ["op", "nitems"]
    body := (.seq (.callAssign "basicsize" "_PyObject_VAR_SIZE" [(.call "__cwp_Py_TYPE" [(.var "op")]), (.var "nitems")]) (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.call "__cwp_Py_TYPE" [(.var "op")])]) (.seq (.ifElse (.binop .gt (.var "basicsize") (.binop .sub (.int 9223372036854775807) (.var "presize"))) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignLocal "mem" (.binop .sub (.var "op") (.var "presize"))) (.seq (.callAssign "mem" "_PyObject_ReallocWithType" [(.call "__cwp_Py_TYPE" [(.var "op")]), (.var "mem"), (.binop .add (.var "presize") (.var "basicsize"))]) (.seq (.ifElse (.binop .eq (.var "mem") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignLocal "op" (.binop .add (.var "mem") (.var "presize"))) (.seq (.exprStmt (.call "__cwp_Py_SET_SIZE" [(.var "op"), (.var "nitems")])) (.ret (.var "op")))))))))) }

def c_Python_gc_c__PyObject_GC_Resize_L2084_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_nitems : CVal),
    (let s_1 := defaultCEnv "_PyObject_VAR_SIZE" [(h.fields o_op "__type__"), a_nitems] h; let s_2 := defaultCEnv "_PyType_PreHeaderSize" [(s_1.2.fields o_op "__type__")] s_1.2; (((evalBinOp .gt s_1.1 (evalBinOp .sub (CVal.int 9223372036854775807) s_2.1))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_Resize_L2084_fn [(CVal.ptr o_op), a_nitems] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyObject_VAR_SIZE" [(h.fields o_op "__type__"), a_nitems] h; let s_2 := defaultCEnv "_PyType_PreHeaderSize" [(s_1.2.fields o_op "__type__")] s_1.2; let s_3 := defaultCEnv "_PyObject_ReallocWithType" [(s_2.2.fields o_op "__type__"), (evalBinOp .sub (CVal.ptr o_op) s_2.1), (evalBinOp .add s_2.1 s_1.1)] s_2.2; (((evalBinOp .gt s_1.1 (evalBinOp .sub (CVal.int 9223372036854775807) s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_Resize_L2084_fn [(CVal.ptr o_op), a_nitems] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyObject_VAR_SIZE" [(h.fields o_op "__type__"), a_nitems] h; let s_2 := defaultCEnv "_PyType_PreHeaderSize" [(s_1.2.fields o_op "__type__")] s_1.2; let s_3 := defaultCEnv "_PyObject_ReallocWithType" [(s_2.2.fields o_op "__type__"), (evalBinOp .sub (CVal.ptr o_op) s_2.1), (evalBinOp .add s_2.1 s_1.1)] s_2.2; (((evalBinOp .gt s_1.1 (evalBinOp .sub (CVal.int 9223372036854775807) s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_gc_c__PyObject_GC_Resize_L2084_fn [(CVal.ptr o_op), a_nitems] h = (evalBinOp .add s_3.1 s_2.1))))

theorem c_Python_gc_c__PyObject_GC_Resize_L2084_thm : c_Python_gc_c__PyObject_GC_Resize_L2084_spec := by unfold c_Python_gc_c__PyObject_GC_Resize_L2084_spec c_Python_gc_c__PyObject_GC_Resize_L2084_fn; c_wp_loop

/-- Mirror of `Python/gc.c:2103-2129` (`PyObject_GC_Del`). -/
def c_Python_gc_c_PyObject_GC_Del_L2103_fn : CFunc :=
  { name := "PyObject_GC_Del"
    pyFile := "Python/gc.c"
    lineStart := 2103
    lineEnd := 2129
    params := ["op"]
    body := (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.call "__cwp_Py_TYPE" [(.var "op")])]) (.seq (.callAssign "g" "_Py_AS_GC" [(.var "op")]) (.seq (.ifElse (.call "_PyObject_GC_IS_TRACKED" [(.var "op")]) (.seq (.exprStmt (.call "gc_list_remove" [(.var "g")])) (.seq (.callAssign "gcstate" "get_gc_state" []) (.assignField (.var "gcstate") "heap_size" (.binop .sub (.field (.var "gcstate") "heap_size") (.int 1))))) .nop) (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.ifElse (.binop .gt (.field (.index (.field (.var "gcstate") "generations") (.int 0)) "count") (.int 0)) (.assignField (.index (.field (.var "gcstate") "generations") (.int 0)) "count" (.binop .sub (.field (.index (.field (.var "gcstate") "generations") (.int 0)) "count") (.int 1))) .nop) (.exprStmt (.call "PyObject_Free" [(.binop .sub (.var "op") (.var "presize"))]))))))) }

def c_Python_gc_c_PyObject_GC_Del_L2103_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_Py_AS_GC" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "gc_list_remove" [s_2.1] s_3.2; let s_5 := defaultCEnv "get_gc_state" [] s_4.2; let s_6 := defaultCEnv "get_gc_state" [] (setFieldVal s_5.2 s_5.1 "heap_size" (evalBinOp .sub (fieldVal s_5.2 s_5.1 "heap_size") (CVal.int 1))); ((s_3.1).truthy = true → ((evalBinOp .gt (fieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).fields = ((setFieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count" (evalBinOp .sub (fieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).exc = ((setFieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count" (evalBinOp .sub (fieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count") (CVal.int 1)))).exc))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_Py_AS_GC" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "gc_list_remove" [s_2.1] s_3.2; let s_5 := defaultCEnv "get_gc_state" [] s_4.2; let s_6 := defaultCEnv "get_gc_state" [] (setFieldVal s_5.2 s_5.1 "heap_size" (evalBinOp .sub (fieldVal s_5.2 s_5.1 "heap_size") (CVal.int 1))); ((s_3.1).truthy = true → ((evalBinOp .gt (fieldVal s_6.2 (indexVal s_6.2 (fieldVal s_6.2 s_6.1 "generations") (CVal.int 0)) "count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_Py_AS_GC" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "get_gc_state" [] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .gt (fieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).fields = ((setFieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count" (evalBinOp .sub (fieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).exc = ((setFieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count" (evalBinOp .sub (fieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count") (CVal.int 1)))).exc))) ∧
    (let s_1 := defaultCEnv "_PyType_PreHeaderSize" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_Py_AS_GC" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "get_gc_state" [] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .gt (fieldVal s_4.2 (indexVal s_4.2 (fieldVal s_4.2 s_4.1 "generations") (CVal.int 0)) "count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Del_L2103_fn [(CVal.ptr o_op)] h).exc = (s_4.2).exc)))

theorem c_Python_gc_c_PyObject_GC_Del_L2103_thm : c_Python_gc_c_PyObject_GC_Del_L2103_spec := by unfold c_Python_gc_c_PyObject_GC_Del_L2103_spec c_Python_gc_c_PyObject_GC_Del_L2103_fn; c_wp_loop

/-- Mirror of `Python/gc.c:2150-2164` (`visit_generation`). -/
def c_Python_gc_c_visit_generation_L2150_fn (fuel : Nat) : CFunc :=
  { name := "visit_generation"
    pyFile := "Python/gc.c"
    lineStart := 2150
    lineEnd := 2164
    params := ["callback", "arg", "gen"]
    body := (.seq (.assignLocal "gc_list" (.unop .addr (.field (.var "gen") "head"))) (.seq (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc_list")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "gc_list")) (.seq (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "op")])) (.seq (.callAssign "res" "callback" [(.var "op"), (.var "arg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "op")])) (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop))))) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) (.ret (.int 0)))) }

def c_Python_gc_c_visit_generation_L2150_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_callback : CVal) (a_arg : CVal) (o_gen : Nat),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [(evalUnOp .addr (h.fields o_gen "head"))] h; (((evalBinOp .ne s_1.1 (evalUnOp .addr (h.fields o_gen "head")))).truthy = false → (callCFuncRet (c_Python_gc_c_visit_generation_L2150_fn (fuel + 2)) [a_callback, a_arg, (CVal.ptr o_gen)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [(evalUnOp .addr (h.fields o_gen "head"))] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "callback" [s_2.1, a_arg] s_3.2; (((evalBinOp .ne s_1.1 (evalUnOp .addr (h.fields o_gen "head")))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Python_gc_c_visit_generation_L2150_fn (fuel + 2)) [a_callback, a_arg, (CVal.ptr o_gen)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [(evalUnOp .addr (h.fields o_gen "head"))] h; let s_2 := defaultCEnv "_Py_FROM_GC" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "callback" [s_2.1, a_arg] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "_PyGCHead_NEXT" [s_1.1] s_5.2; (((evalBinOp .ne s_1.1 (evalUnOp .addr (h.fields o_gen "head")))).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .ne s_6.1 (evalUnOp .addr (h.fields o_gen "head")))).truthy = false → (callCFuncRet (c_Python_gc_c_visit_generation_L2150_fn (fuel + 2)) [a_callback, a_arg, (CVal.ptr o_gen)] h = (CVal.int 0))))

theorem c_Python_gc_c_visit_generation_L2150_thm : c_Python_gc_c_visit_generation_L2150_spec := by unfold c_Python_gc_c_visit_generation_L2150_spec c_Python_gc_c_visit_generation_L2150_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-dictobject-c-dictiter-reduce-L6361"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictiter_reduce"]
    statement := "dictiter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:6361-6373"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictiter_reduce_L6361_spec
    thm := some ``c_Objects_dictobject_c_dictiter_reduce_L6361_thm },
  { id := "c-wp-Objects-dictobject-c-PyDictView-New-L6434"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDictView_New"]
    statement := "_PyDictView_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:6434-6454"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDictView_New_L6434_spec
    thm := some ``c_Objects_dictobject_c__PyDictView_New_L6434_thm },
  { id := "c-wp-Objects-dictobject-c-dictview-repr-L6566"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictview_repr"]
    statement := "dictview_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:6566-6587"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictview_repr_L6566_spec
    thm := some ``c_Objects_dictobject_c_dictview_repr_L6566_thm },
  { id := "c-wp-Objects-dictobject-c-dictviews-to-set-L6625"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictviews_to_set"]
    statement := "dictviews_to_set satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:6625-6636"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictviews_to_set_L6625_spec
    thm := some ``c_Objects_dictobject_c_dictviews_to_set_L6625_thm },
  { id := "c-wp-Objects-dictobject-c-dictviews-sub-L6639"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictviews_sub"]
    statement := "dictviews_sub satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:6639-6655"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictviews_sub_L6639_spec
    thm := some ``c_Objects_dictobject_c_dictviews_sub_L6639_thm },
  { id := "c-wp-Objects-dictobject-c-dictviews-xor-L6863"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictviews_xor"]
    statement := "dictviews_xor satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:6863-6882"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictviews_xor_L6863_spec
    thm := some ``c_Objects_dictobject_c_dictviews_xor_L6863_thm },
  { id := "c-wp-Objects-dictobject-c-dictitems-contains-L7039"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictitems_contains"]
    statement := "dictitems_contains satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:7039-7056"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictitems_contains_L7039_spec
    thm := some ``c_Objects_dictobject_c_dictitems_contains_L7039_thm },
  { id := "c-wp-Objects-dictobject-c-make-dict-from-instance-attributes-L7298"
    pyFile := "Objects/dictobject.c"
    pyFns := ["make_dict_from_instance_attributes"]
    statement := "make_dict_from_instance_attributes satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/dictobject.c:7298-7311"
    status := .proven
    prop := ``c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_spec
    thm := some ``c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItem-LockHeld-L7361"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SetItem_LockHeld"]
    statement := "_PyDict_SetItem_LockHeld satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/dictobject.c:7361-7388"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_thm },
  { id := "c-wp-Python-gc-c-gc-list-move-L257"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_move"]
    statement := "gc_list_move satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:257-272"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_move_L257_spec
    thm := some ``c_Python_gc_c_gc_list_move_L257_thm },
  { id := "c-wp-Python-gc-c-gc-list-merge-L276"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_merge"]
    statement := "gc_list_merge satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:276-293"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_merge_L276_spec
    thm := some ``c_Python_gc_c_gc_list_merge_L276_thm },
  { id := "c-wp-Python-gc-c-gc-list-size-L296"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_size"]
    statement := "gc_list_size satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:296-304"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_size_L296_spec
    thm := some ``c_Python_gc_c_gc_list_size_L296_thm },
  { id := "c-wp-Python-gc-c-gc-list-clear-collecting-L308"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_clear_collecting"]
    statement := "gc_list_clear_collecting satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:308-314"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_clear_collecting_L308_spec
    thm := some ``c_Python_gc_c_gc_list_clear_collecting_L308_thm },
  { id := "c-wp-Python-gc-c-append-objects-L320"
    pyFile := "Python/gc.c"
    pyFns := ["append_objects"]
    statement := "append_objects satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/gc.c:320-332"
    status := .proven
    prop := ``c_Python_gc_c_append_objects_L320_spec
    thm := some ``c_Python_gc_c_append_objects_L320_thm },
  { id := "c-wp-Python-gc-c-update-refs-L397"
    pyFile := "Python/gc.c"
    pyFns := ["update_refs"]
    statement := "update_refs satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:397-436"
    status := .proven
    prop := ``c_Python_gc_c_update_refs_L397_spec
    thm := some ``c_Python_gc_c_update_refs_L397_thm },
  { id := "c-wp-Python-gc-c-PyGC-VisitStackRef-L459"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_VisitStackRef"]
    statement := "_PyGC_VisitStackRef satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:459-470"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_VisitStackRef_L459_spec
    thm := some ``c_Python_gc_c__PyGC_VisitStackRef_L459_thm },
  { id := "c-wp-Python-gc-c-PyGC-VisitFrameStack-L473"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_VisitFrameStack"]
    statement := "_PyGC_VisitFrameStack satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/gc.c:473-483"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_VisitFrameStack_L473_spec
    thm := some ``c_Python_gc_c__PyGC_VisitFrameStack_L473_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-StoreInstanceAttribute-L7508"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_StoreInstanceAttribute"]
    statement := "_PyObject_StoreInstanceAttribute satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:7508-7555"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_spec
    thm := some ``c_Objects_dictobject_c__PyObject_StoreInstanceAttribute_L7508_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-TryGetInstanceAttribute-L7591"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_TryGetInstanceAttribute"]
    statement := "_PyObject_TryGetInstanceAttribute satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:7591-7667"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_spec
    thm := some ``c_Objects_dictobject_c__PyObject_TryGetInstanceAttribute_L7591_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-SetManagedDict-L7828"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_SetManagedDict"]
    statement := "_PyObject_SetManagedDict satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:7828-7907"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_spec
    thm := some ``c_Objects_dictobject_c__PyObject_SetManagedDict_L7828_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-GenericGetDict-L8058"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyObject_GenericGetDict"]
    statement := "PyObject_GenericGetDict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:8058-8074"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_spec
    thm := some ``c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-ClearWatcher-L8225"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_ClearWatcher"]
    statement := "PyDict_ClearWatcher satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8225-8239"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_spec
    thm := some ``c_Objects_dictobject_c_PyDict_ClearWatcher_L8225_thm },
  { id := "c-wp-Objects-dictobject-c-frozendict-hash-L8403"
    pyFile := "Objects/dictobject.c"
    pyFns := ["frozendict_hash"]
    statement := "frozendict_hash satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/dictobject.c:8403-8449"
    status := .proven
    prop := ``c_Objects_dictobject_c_frozendict_hash_L8403_spec
    thm := some ``c_Objects_dictobject_c_frozendict_hash_L8403_thm },
  { id := "c-wp-Python-gc-c-PyGC-Init-L133"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_Init"]
    statement := "_PyGC_Init satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/gc.c:133-153"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_Init_L133_spec
    thm := some ``c_Python_gc_c__PyGC_Init_L133_thm },
  { id := "c-wp-Python-gc-c-subtract-refs-L490"
    pyFile := "Python/gc.c"
    pyFns := ["subtract_refs"]
    statement := "subtract_refs satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:490-501"
    status := .proven
    prop := ``c_Python_gc_c_subtract_refs_L490_spec
    thm := some ``c_Python_gc_c_subtract_refs_L490_thm },
  { id := "c-wp-Python-gc-c-visit-reachable-L505"
    pyFile := "Python/gc.c"
    pyFns := ["visit_reachable"]
    statement := "visit_reachable satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/gc.c:505-564"
    status := .proven
    prop := ``c_Python_gc_c_visit_reachable_L505_spec
    thm := some ``c_Python_gc_c_visit_reachable_L505_thm },
  { id := "c-wp-Python-gc-c-untrack-tuples-L665"
    pyFile := "Python/gc.c"
    pyFns := ["untrack_tuples"]
    statement := "untrack_tuples satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:665-676"
    status := .proven
    prop := ``c_Python_gc_c_untrack_tuples_L665_spec
    thm := some ``c_Python_gc_c_untrack_tuples_L665_thm },
  { id := "c-wp-Python-gc-c-move-legacy-finalizers-L691"
    pyFile := "Python/gc.c"
    pyFns := ["move_legacy_finalizers"]
    statement := "move_legacy_finalizers satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:691-713"
    status := .proven
    prop := ``c_Python_gc_c_move_legacy_finalizers_L691_spec
    thm := some ``c_Python_gc_c_move_legacy_finalizers_L691_thm },
  { id := "c-wp-Python-gc-c-clear-unreachable-mask-L716"
    pyFile := "Python/gc.c"
    pyFns := ["clear_unreachable_mask"]
    statement := "clear_unreachable_mask satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:716-733"
    status := .proven
    prop := ``c_Python_gc_c_clear_unreachable_mask_L716_spec
    thm := some ``c_Python_gc_c_clear_unreachable_mask_L716_thm },
  { id := "c-wp-Python-gc-c-move-legacy-finalizer-reachable-L755"
    pyFile := "Python/gc.c"
    pyFns := ["move_legacy_finalizer_reachable"]
    statement := "move_legacy_finalizer_reachable satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:755-766"
    status := .proven
    prop := ``c_Python_gc_c_move_legacy_finalizer_reachable_L755_spec
    thm := some ``c_Python_gc_c_move_legacy_finalizer_reachable_L755_thm },
  { id := "c-wp-Python-gc-c-handle-legacy-finalizers-L1019"
    pyFile := "Python/gc.c"
    pyFns := ["handle_legacy_finalizers"]
    statement := "handle_legacy_finalizers satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/gc.c:1019-1039"
    status := .proven
    prop := ``c_Python_gc_c_handle_legacy_finalizers_L1019_spec
    thm := some ``c_Python_gc_c_handle_legacy_finalizers_L1019_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-New-L2032"
    pyFile := "Python/gc.c"
    pyFns := ["_PyObject_GC_New"]
    statement := "_PyObject_GC_New satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/gc.c:2032-2048"
    status := .proven
    prop := ``c_Python_gc_c__PyObject_GC_New_L2032_spec
    thm := some ``c_Python_gc_c__PyObject_GC_New_L2032_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-Resize-L2084"
    pyFile := "Python/gc.c"
    pyFns := ["_PyObject_GC_Resize"]
    statement := "_PyObject_GC_Resize satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:2084-2100"
    status := .proven
    prop := ``c_Python_gc_c__PyObject_GC_Resize_L2084_spec
    thm := some ``c_Python_gc_c__PyObject_GC_Resize_L2084_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-Del-L2103"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_GC_Del"]
    statement := "PyObject_GC_Del satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/gc.c:2103-2129"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_GC_Del_L2103_spec
    thm := some ``c_Python_gc_c_PyObject_GC_Del_L2103_thm },
  { id := "c-wp-Python-gc-c-visit-generation-L2150"
    pyFile := "Python/gc.c"
    pyFns := ["visit_generation"]
    statement := "visit_generation satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:2150-2164"
    status := .proven
    prop := ``c_Python_gc_c_visit_generation_L2150_spec
    thm := some ``c_Python_gc_c_visit_generation_L2150_thm }
]

end PyLean.CWP.CWave24h
