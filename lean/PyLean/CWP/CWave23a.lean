import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:1643-1667` (`type_module`). -/
def c_Objects_typeobject_c_type_module_L1643_fn : CFunc :=
  { name := "type_module"
    pyFile := "Objects/typeobject.c"
    lineStart := 1643
    lineEnd := 1667
    params := ["type"]
    body := (.seq (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9))) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" [])), (.unop .addr (.var "mod"))]) (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "__module__")])) .nop)) (.seq (.callAssign "s" "strrchr" [(.field (.var "type") "tp_name"), (.int 46)]) (.ifElse (.binop .ne (.var "s") (.int 0)) (.seq (.callAssign "mod" "PyUnicode_FromStringAndSize" [(.field (.var "type") "tp_name"), (.binop .sub (.var "s") (.field (.var "type") "tp_name"))]) (.ifElse (.binop .ne (.var "mod") (.int 0)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.exprStmt (.call "_PyUnicode_InternMortal" [(.var "interp"), (.unop .addr (.var "mod"))]))) .nop)) (.assignLocal "mod" (.unop .addr (.opaque "_Py_ID:builtins" [])))))) (.ret (.var "mod"))) }

def c_Objects_typeobject_c_type_module_L1643_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h; let s_2 := defaultCEnv "PyUnicode_FromStringAndSize" [(s_1.2.fields o_type "tp_name"), (evalBinOp .sub s_1.1 (s_1.2.fields o_type "tp_name"))] s_1.2; (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h; let s_2 := defaultCEnv "PyUnicode_FromStringAndSize" [(s_1.2.fields o_type "tp_name"), (evalBinOp .sub s_1.1 (s_1.2.fields o_type "tp_name"))] s_1.2; (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h; (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_module_L1643_fn [(CVal.ptr o_type)] h = (evalUnOp .addr (CVal.opaque "_Py_ID:builtins" [])))))

theorem c_Objects_typeobject_c_type_module_L1643_thm : c_Objects_typeobject_c_type_module_L1643_spec := by unfold c_Objects_typeobject_c_type_module_L1643_spec c_Objects_typeobject_c_type_module_L1643_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1677-1690` (`type_set_module`). -/
def c_Objects_typeobject_c_type_set_module_L1677_fn : CFunc :=
  { name := "type_set_module"
    pyFile := "Objects/typeobject.c"
    lineStart := 1677
    lineEnd := 1690
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.unop .not (.call "check_set_special_type_attr" [(.var "type"), (.var "value"), (.str "__module__")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyType_Modified" [(.var "type")])) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.ifElse (.binop .lt (.call "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__firstlineno__" [])), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" [])), (.var "value")]))))))) }

def c_Objects_typeobject_c_type_set_module_L1677_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_value : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__module__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_module_L1677_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__module__")] h; let s_2 := defaultCEnv "PyType_Modified" [a_tp] s_1.2; let s_3 := defaultCEnv "lookup_tp_dict" [a_tp] s_2.2; let s_4 := defaultCEnv "PyDict_Pop" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__firstlineno__" [])), (CVal.int 0)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_module_L1677_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__module__")] h; let s_2 := defaultCEnv "PyType_Modified" [a_tp] s_1.2; let s_3 := defaultCEnv "lookup_tp_dict" [a_tp] s_2.2; let s_4 := defaultCEnv "PyDict_Pop" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__firstlineno__" [])), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyDict_SetItem" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" [])), a_value] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_module_L1677_fn [a_tp, a_value, a__unused_closure] h = s_5.1)))

theorem c_Objects_typeobject_c_type_set_module_L1677_thm : c_Objects_typeobject_c_type_set_module_L1677_spec := by unfold c_Objects_typeobject_c_type_set_module_L1677_spec c_Objects_typeobject_c_type_set_module_L1677_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1694-1724` (`_PyType_GetFullyQualifiedName`). -/
def c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn : CFunc :=
  { name := "_PyType_GetFullyQualifiedName"
    pyFile := "Objects/typeobject.c"
    lineStart := 1694
    lineEnd := 1724
    params := ["type", "sep"]
    body := (.seq (.ifElse (.unop .not (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9)))) (.ret (.call "PyUnicode_FromString" [(.field (.var "type") "tp_name")])) .nop) (.seq (.callAssign "qualname" "type_qualname" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "qualname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "module" "type_module" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "qualname")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "module")]), (.binop .shl (.int 1) (.int 28))]) (.unop .not (.call "_PyUnicode_Equal" [(.var "module"), (.unop .addr (.opaque "_Py_ID:builtins" []))]))) (.unop .not (.call "_PyUnicode_Equal" [(.var "module"), (.unop .addr (.opaque "_Py_ID:__main__" []))]))) (.callAssign "result" "PyUnicode_FromFormat" [(.str "%U%c%U"), (.var "module"), (.var "sep"), (.var "qualname")]) (.callAssign "result" "_Py_NewRef" [(.var "qualname")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "qualname")])) (.ret (.var "result")))))))))) }

def c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_sep : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(h.fields o_type "tp_name")] h; (((evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn [(CVal.ptr o_type), a_sep] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "type_qualname" [(CVal.ptr o_type), (CVal.int 0)] h; (((evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn [(CVal.ptr o_type), a_sep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "type_qualname" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "type_module" [(CVal.ptr o_type)] s_1.2; (((evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn [(CVal.ptr o_type), a_sep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "type_qualname" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "type_module" [(CVal.ptr o_type)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "_PyUnicode_Equal" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:builtins" []))] s_4.2; let s_6 := defaultCEnv "_PyUnicode_Equal" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__main__" []))] s_5.2; let s_7 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U%c%U"), s_2.1, a_sep, s_1.1] s_6.2; (((evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and s_4.1 (evalUnOp .not s_5.1)) (evalUnOp .not s_6.1))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn [(CVal.ptr o_type), a_sep] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "type_qualname" [(CVal.ptr o_type), (CVal.int 0)] h; let s_2 := defaultCEnv "type_module" [(CVal.ptr o_type)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "_PyUnicode_Equal" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:builtins" []))] s_4.2; let s_6 := defaultCEnv "_PyUnicode_Equal" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__main__" []))] s_5.2; let s_7 := defaultCEnv "_Py_NewRef" [s_1.1] s_6.2; (((evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and s_4.1 (evalUnOp .not s_5.1)) (evalUnOp .not s_6.1))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn [(CVal.ptr o_type), a_sep] h = s_7.1)))

theorem c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_thm : c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_spec := by unfold c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_spec c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1733-1749` (`type_abstractmethods`). -/
def c_Objects_typeobject_c_type_abstractmethods_L1733_fn : CFunc :=
  { name := "type_abstractmethods"
    pyFile := "Objects/typeobject.c"
    lineStart := 1733
    lineEnd := 1749
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyType_Type"))) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" []))])) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" [])), (.unop .addr (.var "res"))]) (.int 0)) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" []))])) .nop))) (.ret (.var "res"))))) }

def c_Objects_typeobject_c_type_abstractmethods_L1733_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_abstractmethods_L1733_fn [a_tp, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_abstractmethods_L1733_fn [a_tp, a__unused_closure] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_abstractmethods_L1733_fn [a_tp, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_abstractmethods_L1733_fn [a_tp, a__unused_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_abstractmethods_L1733_fn [a_tp, a__unused_closure] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_abstractmethods_L1733_thm : c_Objects_typeobject_c_type_abstractmethods_L1733_spec := by unfold c_Objects_typeobject_c_type_abstractmethods_L1733_spec c_Objects_typeobject_c_type_abstractmethods_L1733_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1752-1794` (`type_set_abstractmethods`). -/
def c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn : CFunc :=
  { name := "type_set_abstractmethods"
    pyFile := "Objects/typeobject.c"
    lineStart := 1752
    lineEnd := 1794
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.callAssign "abstract" "PyObject_IsTrue" [(.var "value")]) (.seq (.ifElse (.binop .lt (.var "abstract") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.callAssign "res" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" [])), (.var "value")]))) (.seq (.assignLocal "abstract" (.int 0)) (.seq (.callAssign "res" "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" [])), (.int 0)]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.unop .addr (.opaque "_Py_ID:__abstractmethods__" []))])) (.ret (.unop .neg (.int 1)))) .nop)))) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "type_modified_unlocked" [(.var "type")])) (.seq (.ifElse (.var "abstract") (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .shl (.int 1) (.int 20))])) (.exprStmt (.call "type_clear_flags" [(.var "type"), (.binop .shl (.int 1) (.int 20))]))) (.ret (.int 0)))))))) }

def c_Objects_typeobject_c_type_set_abstractmethods_L1752_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_value : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), a_value] s_2.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), a_value] s_2.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), a_value] s_2.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_Pop" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), (CVal.int 0)] s_1.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_Pop" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), (CVal.int 0)] s_1.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_Pop" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__abstractmethods__" [])), (CVal.int 0)] s_1.2; (((evalBinOp .ne a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn [a_tp, a_value, a__unused_closure] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_set_abstractmethods_L1752_thm : c_Objects_typeobject_c_type_set_abstractmethods_L1752_spec := by unfold c_Objects_typeobject_c_type_set_abstractmethods_L1752_spec c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2090-2108` (`type_get_doc`). -/
def c_Objects_typeobject_c_type_get_doc_L2090_fn : CFunc :=
  { name := "type_get_doc"
    pyFile := "Objects/typeobject.c"
    lineStart := 2090
    lineEnd := 2108
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.binop .and (.unop .not (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9)))) (.binop .ne (.field (.var "type") "tp_doc") (.int 0))) (.ret (.call "_PyType_GetDocFromInternalDoc" [(.field (.var "type") "tp_name"), (.field (.var "type") "tp_doc")])) .nop) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__doc__" [])), (.unop .addr (.var "result"))]) (.int 0)) (.callAssign "result" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.ifElse (.var "result") (.seq (.assignLocal "descr_get" (.field (.call "_Py_TYPE_impl" [(.var "result")]) "tp_descr_get")) (.ifElse (.var "descr_get") (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "descr_get" [(.var "result"), (.int 0), (.var "type")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop)) .nop)) (.ret (.var "result")))))) }

def c_Objects_typeobject_c_type_get_doc_L2090_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "_PyType_GetDocFromInternalDoc" [(h.fields o_tp "tp_name"), (h.fields o_tp "tp_doc")] h; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))) (evalBinOp .ne (h.fields o_tp "tp_doc") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_doc_L2090_fn [(CVal.ptr o_tp), a__unused_closure] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))) (evalBinOp .ne (h.fields o_tp "tp_doc") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_doc_L2090_fn [(CVal.ptr o_tp), a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))) (evalBinOp .ne (h.fields o_tp "tp_doc") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_get_doc_L2090_fn [(CVal.ptr o_tp), a__unused_closure] h = CVal.null)))

theorem c_Objects_typeobject_c_type_get_doc_L2090_thm : c_Objects_typeobject_c_type_get_doc_L2090_spec := by unfold c_Objects_typeobject_c_type_get_doc_L2090_spec c_Objects_typeobject_c_type_get_doc_L2090_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2118-2126` (`type_set_doc`). -/
def c_Objects_typeobject_c_type_set_doc_L2118_fn : CFunc :=
  { name := "type_set_doc"
    pyFile := "Objects/typeobject.c"
    lineStart := 2118
    lineEnd := 2126
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.unop .not (.call "check_set_special_type_attr" [(.var "type"), (.var "value"), (.str "__doc__")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyType_Modified" [(.var "type")])) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.ret (.call "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__doc__" [])), (.var "value")])))))) }

def c_Objects_typeobject_c_type_set_doc_L2118_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_value : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__doc__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_doc_L2118_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__doc__")] h; let s_2 := defaultCEnv "PyType_Modified" [a_tp] s_1.2; let s_3 := defaultCEnv "lookup_tp_dict" [a_tp] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), a_value] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_doc_L2118_fn [a_tp, a_value, a__unused_closure] h = s_4.1)))

theorem c_Objects_typeobject_c_type_set_doc_L2118_thm : c_Objects_typeobject_c_type_set_doc_L2118_spec := by unfold c_Objects_typeobject_c_type_set_doc_L2118_spec c_Objects_typeobject_c_type_set_doc_L2118_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2351-2363` (`type_get_type_params`). -/
def c_Objects_typeobject_c_type_get_type_params_L2351_fn : CFunc :=
  { name := "type_get_type_params"
    pyFile := "Objects/typeobject.c"
    lineStart := 2351
    lineEnd := 2363
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyType_Type"))) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.call "lookup_tp_dict" [(.var "type")]), (.unop .addr (.opaque "_Py_ID:__type_params__" [])), (.unop .addr (.var "params"))]) (.int 0)) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.ret (.var "params"))))) }

def c_Objects_typeobject_c_type_get_type_params_L2351_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 0)] h; (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_type_params_L2351_fn [a_tp, a__unused_closure] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(CVal.int 0)] s_2.2; (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_type_params_L2351_fn [a_tp, a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "lookup_tp_dict" [a_tp] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq a_tp (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_get_type_params_L2351_fn [a_tp, a__unused_closure] h = CVal.null)))

theorem c_Objects_typeobject_c_type_get_type_params_L2351_thm : c_Objects_typeobject_c_type_get_type_params_L2351_spec := by unfold c_Objects_typeobject_c_type_get_type_params_L2351_spec c_Objects_typeobject_c_type_get_type_params_L2351_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:794-821` (`get_subclasses_unlocked`). -/
def c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel : Nat) : CFunc :=
  { name := "get_subclasses_unlocked"
    pyFile := "Objects/typeobject.c"
    lineStart := 794
    lineEnd := 821
    params := ["self", "list"]
    body := (.seq (.callAssign "subclasses" "lookup_tp_subclasses" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "subclasses") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "subclasses"), (.unop .addr (.var "i")), (.int 0), (.unop .addr (.var "ref"))]) (.seq (.callAssign "subclass" "type_from_ref" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.var "subclass") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Append" [(.var "list"), (.var "subclass")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subclass")])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))))) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_get_subclasses_unlocked_L794_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_list : CVal),
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "type_from_ref" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyList_Append" [a_list, s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "type_from_ref" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyList_Append" [a_list, s_3.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "type_from_ref" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyList_Append" [a_list, s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "lookup_tp_subclasses" [a_self] h; let s_2 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "type_from_ref" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyList_Append" [a_list, s_3.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyDict_Next" [s_1.1, (evalUnOp .addr (CVal.int 0)), (CVal.int 0), (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn (fuel + 2)) [a_self, a_list] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_get_subclasses_unlocked_L794_thm : c_Objects_typeobject_c_get_subclasses_unlocked_L794_spec := by unfold c_Objects_typeobject_c_get_subclasses_unlocked_L794_spec c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:824-843` (`_PyType_GetSubclasses`). -/
def c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn : CFunc :=
  { name := "_PyType_GetSubclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 824
    lineEnd := 843
    params := ["self"]
    body := (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "get_subclasses_unlocked" [(.var "self"), (.var "list")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "list"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.ret (.var "list")))))) }

def c_Objects_typeobject_c__PyType_GetSubclasses_L824_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "get_subclasses_unlocked" [a_self, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn [a_self] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "get_subclasses_unlocked" [a_self, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn [a_self] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "get_subclasses_unlocked" [a_self, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn [a_self] h = s_1.1)))

theorem c_Objects_typeobject_c__PyType_GetSubclasses_L824_thm : c_Objects_typeobject_c__PyType_GetSubclasses_L824_spec := by unfold c_Objects_typeobject_c__PyType_GetSubclasses_L824_spec c_Objects_typeobject_c__PyType_GetSubclasses_L824_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:857-879` (`find_signature`). -/
def c_Objects_typeobject_c_find_signature_L857_fn : CFunc :=
  { name := "find_signature"
    pyFile := "Objects/typeobject.c"
    lineStart := 857
    lineEnd := 879
    params := ["name", "doc"]
    body := (.seq (.ifElse (.unop .not (.var "doc")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "dot" "strrchr" [(.var "name"), (.int 46)]) (.seq (.ifElse (.var "dot") (.assignLocal "name" (.binop .add (.var "dot") (.int 1))) .nop) (.seq (.callAssign "length" "strlen" [(.var "name")]) (.seq (.ifElse (.call "strncmp" [(.var "doc"), (.var "name"), (.var "length")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "doc" (.binop .add (.var "doc") (.var "length"))) (.seq (.ifElse (.binop .ne (.unop .deref (.var "doc")) (.int 40)) (.ret (.int 0)) .nop) (.ret (.var "doc")))))))))) }

def c_Objects_typeobject_c_find_signature_L857_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_doc : CVal),
    (((evalUnOp .not a_doc)).truthy = true → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, (evalBinOp .add s_1.1 (CVal.int 1)), s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, (evalBinOp .add s_1.1 (CVal.int 1)), s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_doc s_2.1)) (CVal.int 40))).truthy = true → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, (evalBinOp .add s_1.1 (CVal.int 1)), s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_doc s_2.1)) (CVal.int 40))).truthy = false → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (evalBinOp .add a_doc s_2.1)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [a_name] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, a_name, s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [a_name] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, a_name, s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_doc s_2.1)) (CVal.int 40))).truthy = true → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] h; let s_2 := defaultCEnv "strlen" [a_name] s_1.2; let s_3 := defaultCEnv "strncmp" [a_doc, a_name, s_2.1] s_2.2; (((evalUnOp .not a_doc)).truthy = false → (s_1.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_doc s_2.1)) (CVal.int 40))).truthy = false → (callCFuncRet c_Objects_typeobject_c_find_signature_L857_fn [a_name, a_doc] h = (evalBinOp .add a_doc s_2.1))))

theorem c_Objects_typeobject_c_find_signature_L857_thm : c_Objects_typeobject_c_find_signature_L857_spec := by unfold c_Objects_typeobject_c_find_signature_L857_spec c_Objects_typeobject_c_find_signature_L857_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:888-899` (`skip_signature`). -/
def c_Objects_typeobject_c_skip_signature_L888_fn (fuel : Nat) : CFunc :=
  { name := "skip_signature"
    pyFile := "Objects/typeobject.c"
    lineStart := 888
    lineEnd := 899
    params := ["doc"]
    body := (.seq (.whileLoop fuel (.unop .deref (.var "doc")) (.seq (.ifElse (.binop .and (.binop .eq (.unop .deref (.var "doc")) (.unop .deref (.str ")\\n--\\n\\n"))) (.unop .not (.call "strncmp" [(.var "doc"), (.str ")\\n--\\n\\n"), (.int 6)]))) (.ret (.binop .add (.var "doc") (.int 6))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.unop .deref (.var "doc")) (.int 10)) (.binop .eq (.index (.var "doc") (.int 1)) (.int 10))) (.ret (.int 0)) .nop) (.assignLocal "doc" (.binop .add (.var "doc") (.int 1)))))) (.ret (.int 0))) }

def c_Objects_typeobject_c_skip_signature_L888_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_doc : Nat),
    (((evalUnOp .deref (CVal.ptr o_doc))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_skip_signature_L888_fn (fuel + 2)) [(CVal.ptr o_doc)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "strncmp" [(CVal.ptr o_doc), (CVal.str ")\\n--\\n\\n"), (CVal.int 6)] h; (((evalUnOp .deref (CVal.ptr o_doc))).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref (CVal.ptr o_doc)) (evalUnOp .deref (CVal.str ")\\n--\\n\\n"))) (evalUnOp .not s_1.1))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_skip_signature_L888_fn (fuel + 2)) [(CVal.ptr o_doc)] h = (evalBinOp .add (CVal.ptr o_doc) (CVal.int 6))))) ∧
    (let s_1 := defaultCEnv "strncmp" [(CVal.ptr o_doc), (CVal.str ")\\n--\\n\\n"), (CVal.int 6)] h; (((evalUnOp .deref (CVal.ptr o_doc))).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref (CVal.ptr o_doc)) (evalUnOp .deref (CVal.str ")\\n--\\n\\n"))) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref (CVal.ptr o_doc)) (CVal.int 10)) (evalBinOp .eq (s_1.2.arr o_doc 1) (CVal.int 10)))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_skip_signature_L888_fn (fuel + 2)) [(CVal.ptr o_doc)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strncmp" [(CVal.ptr o_doc), (CVal.str ")\\n--\\n\\n"), (CVal.int 6)] h; (((evalUnOp .deref (CVal.ptr o_doc))).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref (CVal.ptr o_doc)) (evalUnOp .deref (CVal.str ")\\n--\\n\\n"))) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref (CVal.ptr o_doc)) (CVal.int 10)) (evalBinOp .eq (s_1.2.arr o_doc 1) (CVal.int 10)))).truthy = false → ((evalUnOp .deref (evalBinOp .add (CVal.ptr o_doc) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_skip_signature_L888_fn (fuel + 2)) [(CVal.ptr o_doc)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_skip_signature_L888_thm : c_Objects_typeobject_c_skip_signature_L888_spec := by unfold c_Objects_typeobject_c_skip_signature_L888_spec c_Objects_typeobject_c_skip_signature_L888_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:982-1005` (`_PyType_GetTextSignatureFromInternalDoc`). -/
def c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn : CFunc :=
  { name := "_PyType_GetTextSignatureFromInternalDoc"
    pyFile := "Objects/typeobject.c"
    lineStart := 982
    lineEnd := 1005
    params := ["name", "internal_doc", "flags"]
    body := (.seq (.callAssign "start" "find_signature" [(.var "name"), (.var "internal_doc")]) (.seq (.ifElse (.var "start") (.callAssign "end" "skip_signature" [(.var "start")]) (.assignLocal "end" (.int 0))) (.seq (.ifElse (.unop .not (.var "end")) (.seq (.callAssign "start" "signature_from_flags" [(.var "flags")]) (.seq (.ifElse (.var "start") (.ret (.call "PyUnicode_FromString" [(.var "start")])) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) .nop) (.seq (.assignLocal "end" (.binop .sub (.var "end") (.binop .sub (.int 6) (.int 1)))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyUnicode_FromStringAndSize" [(.var "start"), (.binop .sub (.var "end") (.var "start"))]))))))))) }

def c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_internal_doc : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "find_signature" [a_name, a_internal_doc] h; let s_2 := defaultCEnv "skip_signature" [s_1.1] s_1.2; let s_3 := defaultCEnv "signature_from_flags" [a_flags] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [s_3.1] s_3.2; ((s_1.1).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn [a_name, a_internal_doc, a_flags] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "find_signature" [a_name, a_internal_doc] h; let s_2 := defaultCEnv "skip_signature" [s_1.1] s_1.2; let s_3 := defaultCEnv "signature_from_flags" [a_flags] s_2.2; ((s_1.1).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn [a_name, a_internal_doc, a_flags] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "find_signature" [a_name, a_internal_doc] h; let s_2 := defaultCEnv "skip_signature" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromStringAndSize" [s_1.1, (evalBinOp .sub (evalBinOp .sub s_2.1 (evalBinOp .sub (CVal.int 6) (CVal.int 1))) s_1.1)] s_2.2; ((s_1.1).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn [a_name, a_internal_doc, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "find_signature" [a_name, a_internal_doc] h; let s_2 := defaultCEnv "signature_from_flags" [a_flags] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn [a_name, a_internal_doc, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "find_signature" [a_name, a_internal_doc] h; let s_2 := defaultCEnv "signature_from_flags" [a_flags] s_1.2; ((s_1.1).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn [a_name, a_internal_doc, a_flags] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_thm : c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_spec := by unfold c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_spec c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1090-1104` (`PyType_AddWatcher`). -/
def c_Objects_typeobject_c_PyType_AddWatcher_L1090_fn (fuel : Nat) : CFunc :=
  { name := "PyType_AddWatcher"
    pyFile := "Objects/typeobject.c"
    lineStart := 1090
    lineEnd := 1104
    params := ["callback"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.int 8)) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "type_watchers") (.var "i"))) (.seq (.assignIndex (.field (.var "interp") "type_watchers") (.var "i") (.var "callback")) (.ret (.var "i"))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no more type watcher IDs available")])) (.ret (.unop .neg (.int 1)))))) }

def c_Objects_typeobject_c_PyType_AddWatcher_L1090_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_callback : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .lt (CVal.int 1) (CVal.int 8))).truthy = true → ((evalUnOp .not (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "type_watchers") (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_PyType_AddWatcher_L1090_fn (fuel + 2)) [a_callback] h = (CVal.int 1))))

theorem c_Objects_typeobject_c_PyType_AddWatcher_L1090_thm : c_Objects_typeobject_c_PyType_AddWatcher_L1090_spec := by unfold c_Objects_typeobject_c_PyType_AddWatcher_L1090_spec c_Objects_typeobject_c_PyType_AddWatcher_L1090_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1583-1615` (`type_set_name`). -/
def c_Objects_typeobject_c_type_set_name_L1583_fn : CFunc :=
  { name := "type_set_name"
    pyFile := "Objects/typeobject.c"
    lineStart := 1583
    lineEnd := 1615
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.unop .not (.call "check_set_special_type_attr" [(.var "type"), (.var "value"), (.str "__name__")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can only assign string to %s.__name__, not '%s'"), (.field (.var "type") "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "tp_name" "PyUnicode_AsUTF8AndSize" [(.var "value"), (.unop .addr (.var "name_size"))]) (.seq (.ifElse (.binop .eq (.var "tp_name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "strlen" [(.var "tp_name")]) (.var "name_size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "type name must not contain null characters")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignField (.var "type") "tp_name" (.var "tp_name")) (.seq (.assignLocal "old_name" (.field (.var "type") "ht_name")) (.seq (.assignField (.var "type") "ht_name" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "old_name")])) (.ret (.int 0))))))))))))))) }

def c_Objects_typeobject_c_type_set_name_L1583_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a_value : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__name__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__name__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__name__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_value, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__name__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_value, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "strlen" [s_4.1] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 CVal.null)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__name__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_value, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "strlen" [s_4.1] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 CVal.null)).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_name_L1583_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_set_name_L1583_thm : c_Objects_typeobject_c_type_set_name_L1583_spec := by unfold c_Objects_typeobject_c_type_set_name_L1583_spec c_Objects_typeobject_c_type_set_name_L1583_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:1618-1640` (`type_set_qualname`). -/
def c_Objects_typeobject_c_type_set_qualname_L1618_fn : CFunc :=
  { name := "type_set_qualname"
    pyFile := "Objects/typeobject.c"
    lineStart := 1618
    lineEnd := 1640
    params := ["tp", "value", "context"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.unop .not (.call "check_set_special_type_attr" [(.var "type"), (.var "value"), (.str "__qualname__")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can only assign string to %s.__qualname__, not '%s'"), (.field (.var "type") "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "et" (.var "type")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_qualname" (.field (.var "et") "ht_qualname")) (.seq (.assignField (.var "et") "ht_qualname" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "old_qualname")])) (.ret (.int 0)))))))))))) }

def c_Objects_typeobject_c_type_set_qualname_L1618_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a_value : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__qualname__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_qualname_L1618_fn [(CVal.ptr o_tp), a_value, a_context] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__qualname__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_qualname_L1618_fn [(CVal.ptr o_tp), a_value, a_context] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_qualname_L1618_fn [(CVal.ptr o_tp), a_value, a_context] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [(CVal.ptr o_tp), a_value, (CVal.str "__qualname__")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_value] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_qualname_L1618_fn [(CVal.ptr o_tp), a_value, a_context] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_set_qualname_L1618_thm : c_Objects_typeobject_c_type_set_qualname_L1618_spec := by unfold c_Objects_typeobject_c_type_set_qualname_L1618_spec c_Objects_typeobject_c_type_set_qualname_L1618_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2366-2380` (`type_set_type_params`). -/
def c_Objects_typeobject_c_type_set_type_params_L2366_fn : CFunc :=
  { name := "type_set_type_params"
    pyFile := "Objects/typeobject.c"
    lineStart := 2366
    lineEnd := 2380
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.unop .not (.call "check_set_special_type_attr" [(.var "type"), (.var "value"), (.str "__type_params__")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__type_params__" [])), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.exprStmt (.call "PyType_Modified" [(.var "type")])) .nop) (.ret (.var "result"))))))) }

def c_Objects_typeobject_c_type_set_type_params_L2366_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_value : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__type_params__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_type_params_L2366_fn [a_tp, a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__type_params__")] h; let s_2 := defaultCEnv "lookup_tp_dict" [a_tp] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), a_value] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_type_params_L2366_fn [a_tp, a_value, a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "check_set_special_type_attr" [a_tp, a_value, (CVal.str "__type_params__")] h; let s_2 := defaultCEnv "lookup_tp_dict" [a_tp] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__type_params__" [])), a_value] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_type_params_L2366_fn [a_tp, a_value, a__unused_closure] h = s_3.1)))

theorem c_Objects_typeobject_c_type_set_type_params_L2366_thm : c_Objects_typeobject_c_type_set_type_params_L2366_spec := by unfold c_Objects_typeobject_c_type_set_type_params_L2366_spec c_Objects_typeobject_c_type_set_type_params_L2366_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2932-2941` (`type_is_subtype_base_chain`). -/
def c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn (fuel : Nat) : CFunc :=
  { name := "type_is_subtype_base_chain"
    pyFile := "Objects/typeobject.c"
    lineStart := 2932
    lineEnd := 2941
    params := ["a", "b"]
    body := (.seq (.seq (.seq (.ifElse (.binop .eq (.var "a") (.var "b")) (.ret (.int 1)) .nop) (.assignLocal "a" (.field (.var "a") "tp_base"))) (.whileLoop fuel (.binop .ne (.var "a") (.int 0)) (.seq (.ifElse (.binop .eq (.var "a") (.var "b")) (.ret (.int 1)) .nop) (.assignLocal "a" (.field (.var "a") "tp_base"))))) (.ret (.binop .eq (.var "b") (.unop .addr (.var "PyBaseObject_Type"))))) }

def c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (a_b : CVal),
    (((evalBinOp .eq (CVal.ptr o_a) a_b)).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn (fuel + 2)) [(CVal.ptr o_a), a_b] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_a) a_b)).truthy = false → ((evalBinOp .ne (h.fields o_a "tp_base") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn (fuel + 2)) [(CVal.ptr o_a), a_b] h = (evalBinOp .eq a_b (evalUnOp .addr CVal.null)))) ∧
    (((evalBinOp .eq (CVal.ptr o_a) a_b)).truthy = false → ((evalBinOp .ne (h.fields o_a "tp_base") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_a "tp_base") a_b)).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn (fuel + 2)) [(CVal.ptr o_a), a_b] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_a) a_b)).truthy = false → ((evalBinOp .ne (h.fields o_a "tp_base") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_a "tp_base") a_b)).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_a "tp_base") "tp_base") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn (fuel + 2)) [(CVal.ptr o_a), a_b] h = (evalBinOp .eq a_b (evalUnOp .addr CVal.null))))

theorem c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_thm : c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_spec := by unfold c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_spec c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2944-2966` (`is_subtype_with_mro`). -/
def c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn (fuel : Nat) : CFunc :=
  { name := "is_subtype_with_mro"
    pyFile := "Objects/typeobject.c"
    lineStart := 2944
    lineEnd := 2966
    params := ["a_mro", "a", "b"]
    body := (.seq (.ifElse (.binop .ne (.var "a_mro") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "a_mro")]) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.ifElse (.binop .eq (.index (.field (.var "a_mro") "ob_item") (.var "i")) (.var "b")) (.assignLocal "res" (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.callAssign "res" "type_is_subtype_base_chain" [(.var "a"), (.var "b")])) (.ret (.var "res"))) }

def c_Objects_typeobject_c_is_subtype_with_mro_L2944_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a_mro : Nat) (a_a : CVal) (a_b : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_a_mro)] h; (((evalBinOp .ne (CVal.ptr o_a_mro) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn (fuel + 2)) [(CVal.ptr o_a_mro), a_a, a_b] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_a_mro)] h; (((evalBinOp .ne (CVal.ptr o_a_mro) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_a_mro "ob_item") (CVal.int 0)) a_b)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn (fuel + 2)) [(CVal.ptr o_a_mro), a_a, a_b] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_a_mro)] h; (((evalBinOp .ne (CVal.ptr o_a_mro) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_a_mro "ob_item") (CVal.int 0)) a_b)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn (fuel + 2)) [(CVal.ptr o_a_mro), a_a, a_b] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "type_is_subtype_base_chain" [a_a, a_b] h; (((evalBinOp .ne (CVal.ptr o_a_mro) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn (fuel + 2)) [(CVal.ptr o_a_mro), a_a, a_b] h = s_1.1)))

theorem c_Objects_typeobject_c_is_subtype_with_mro_L2944_thm : c_Objects_typeobject_c_is_subtype_with_mro_L2944_spec := by unfold c_Objects_typeobject_c_is_subtype_with_mro_L2944_spec c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:2990-3002` (`_PyObject_LookupSpecial`). -/
def c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_fn : CFunc :=
  { name := "_PyObject_LookupSpecial"
    pyFile := "Objects/typeobject.c"
    lineStart := 2990
    lineEnd := 3002
    params := ["self", "attr"]
    body := (.seq (.callAssign "res" "_PyType_LookupRef" [(.call "_Py_TYPE_impl" [(.var "self")]), (.var "attr")]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.ifElse (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "res")]) "tp_descr_get") (.int 0)) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "res"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "f" [(.var "res"), (.var "self"), (.call "_Py_TYPE_impl" [(.var "self")])])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) .nop) (.ret (.var "res")))) }

def c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_LookupRef" [s_1.1, a_attr] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_descr_get") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_fn [a_self, a_attr] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_LookupRef" [s_1.1, a_attr] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_descr_get") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_fn [a_self, a_attr] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_LookupRef" [s_1.1, a_attr] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_fn [a_self, a_attr] h = s_2.1)))

theorem c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_thm : c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_spec := by unfold c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_spec c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:3114-3127` (`call_method_noarg`). -/
def c_Objects_typeobject_c_call_method_noarg_L3114_fn : CFunc :=
  { name := "call_method_noarg"
    pyFile := "Objects/typeobject.c"
    lineStart := 3114
    lineEnd := 3127
    params := ["self", "attr"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "unbound" "lookup_method" [(.var "self"), (.var "attr"), (.unop .addr (.field (.var "cref") "ref"))]) (.seq (.ifElse (.binop .ge (.var "unbound") (.int 0)) (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.field (.var "cref") "ref")]) (.callAssign "res" "call_unbound_noarg" [(.var "unbound"), (.var "func"), (.var "self")])) .nop) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.ret (.var "res")))))))) }

def c_Objects_typeobject_c_call_method_noarg_L3114_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "lookup_method" [a_self, a_attr, (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref"))] s_2.2; let s_4 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_3.2 CVal.null "ref")] s_3.2; let s_5 := defaultCEnv "call_unbound_noarg" [s_3.1, s_4.1, a_self] s_4.2; (((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_call_method_noarg_L3114_fn [a_self, a_attr] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "lookup_method" [a_self, a_attr, (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref"))] s_2.2; (((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_call_method_noarg_L3114_fn [a_self, a_attr] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_call_method_noarg_L3114_thm : c_Objects_typeobject_c_call_method_noarg_L3114_spec := by unfold c_Objects_typeobject_c_call_method_noarg_L3114_spec c_Objects_typeobject_c_call_method_noarg_L3114_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:3130-3148` (`call_method`). -/
def c_Objects_typeobject_c_call_method_L3130_fn : CFunc :=
  { name := "call_method"
    pyFile := "Objects/typeobject.c"
    lineStart := 3130
    lineEnd := 3148
    params := ["self", "attr", "args", "kwds"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "unbound" "lookup_method" [(.var "self"), (.var "attr"), (.unop .addr (.field (.var "cref") "ref"))]) (.seq (.ifElse (.binop .ge (.var "unbound") (.int 0)) (.seq (.callAssign "meth" "PyStackRef_AsPyObjectBorrow" [(.field (.var "cref") "ref")]) (.ifElse (.var "unbound") (.callAssign "res" "_PyObject_Call_Prepend" [(.var "tstate"), (.var "meth"), (.var "self"), (.var "args"), (.var "kwds")]) (.callAssign "res" "_PyObject_Call" [(.var "tstate"), (.var "meth"), (.var "args"), (.var "kwds")]))) .nop) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.ret (.var "res")))))))) }

def c_Objects_typeobject_c_call_method_L3130_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "lookup_method" [a_self, a_attr, (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref"))] s_2.2; let s_4 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_3.2 CVal.null "ref")] s_3.2; let s_5 := defaultCEnv "_PyObject_Call_Prepend" [s_1.1, s_4.1, a_self, a_args, a_kwds] s_4.2; (((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_call_method_L3130_fn [a_self, a_attr, a_args, a_kwds] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "lookup_method" [a_self, a_attr, (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref"))] s_2.2; let s_4 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_3.2 CVal.null "ref")] s_3.2; let s_5 := defaultCEnv "_PyObject_Call" [s_1.1, s_4.1, a_args, a_kwds] s_4.2; (((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_call_method_L3130_fn [a_self, a_attr, a_args, a_kwds] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "lookup_method" [a_self, a_attr, (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref"))] s_2.2; (((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_call_method_L3130_fn [a_self, a_attr, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_call_method_L3130_thm : c_Objects_typeobject_c_call_method_L3130_spec := by unfold c_Objects_typeobject_c_call_method_L3130_spec c_Objects_typeobject_c_call_method_L3130_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:3177-3197` (`vectorcall_maybe`). -/
def c_Objects_typeobject_c_vectorcall_maybe_L3177_fn : CFunc :=
  { name := "vectorcall_maybe"
    pyFile := "Objects/typeobject.c"
    lineStart := 3177
    lineEnd := 3197
    params := ["tstate", "name", "args", "nargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "self" (.index (.var "args") (.int 0))) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.callAssign "unbound" "lookup_maybe_method" [(.var "self"), (.var "name"), (.unop .addr (.field (.var "cref") "ref"))]) (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.field (.var "cref") "ref")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "retval" "vectorcall_unbound" [(.var "tstate"), (.var "unbound"), (.var "func"), (.var "args"), (.var "nargs")]) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "cref"))])) (.ret (.var "retval")))))))))) }

def c_Objects_typeobject_c_vectorcall_maybe_L3177_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_name : CVal) (o_args : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_PushCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_maybe_method" [(h.arr o_args 0), a_name, (evalUnOp .addr (fieldVal s_1.2 CVal.null "ref"))] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_2.2 CVal.null "ref")] s_2.2; let s_4 := defaultCEnv "_PyThreadState_PopCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_vectorcall_maybe_L3177_fn [a_tstate, a_name, (CVal.ptr o_args), a_nargs] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_PushCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_maybe_method" [(h.arr o_args 0), a_name, (evalUnOp .addr (fieldVal s_1.2 CVal.null "ref"))] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_2.2 CVal.null "ref")] s_2.2; let s_4 := defaultCEnv "_PyThreadState_PopCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_vectorcall_maybe_L3177_fn [a_tstate, a_name, (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_PushCStackRef" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_maybe_method" [(h.arr o_args 0), a_name, (evalUnOp .addr (fieldVal s_1.2 CVal.null "ref"))] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_2.2 CVal.null "ref")] s_2.2; let s_4 := defaultCEnv "vectorcall_unbound" [a_tstate, s_2.1, s_3.1, (CVal.ptr o_args), a_nargs] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_vectorcall_maybe_L3177_fn [a_tstate, a_name, (CVal.ptr o_args), a_nargs] h = s_4.1)))

theorem c_Objects_typeobject_c_vectorcall_maybe_L3177_thm : c_Objects_typeobject_c_vectorcall_maybe_L3177_spec := by unfold c_Objects_typeobject_c_vectorcall_maybe_L3177_spec c_Objects_typeobject_c_vectorcall_maybe_L3177_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:3575-3584` (`type_mro_impl`). -/
def c_Objects_typeobject_c_type_mro_impl_L3575_fn : CFunc :=
  { name := "type_mro_impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 3575
    lineEnd := 3584
    params := ["self"]
    body := (.seq (.callAssign "seq" "mro_implementation" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "seq") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "seq")]), (.binop .shl (.int 1) (.int 25))]))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "seq"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PySequence_List" [(.var "seq")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "seq")))) }

def c_Objects_typeobject_c_type_mro_impl_L3575_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "mro_implementation" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_mro_impl_L3575_fn [a_self] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "mro_implementation" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_mro_impl_L3575_fn [a_self] h = s_1.1)))

theorem c_Objects_typeobject_c_type_mro_impl_L3575_thm : c_Objects_typeobject_c_type_mro_impl_L3575_spec := by unfold c_Objects_typeobject_c_type_mro_impl_L3575_spec c_Objects_typeobject_c_type_mro_impl_L3575_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:3587-3614` (`mro_check`). -/
def c_Objects_typeobject_c_mro_check_L3587_fn (fuel : Nat) : CFunc :=
  { name := "mro_check"
    pyFile := "Objects/typeobject.c"
    lineStart := 3587
    lineEnd := 3614
    params := ["type", "mro"]
    body := (.seq (.callAssign "solid" "solid_base" [(.var "type")]) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "mro")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "obj" (.index (.field (.var "mro") "ob_item") (.var "i"))) (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "obj")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%N.mro() returned a non-class ('%T')"), (.var "type"), (.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "base" (.var "obj")) (.ifElse (.unop .not (.call "is_subtype_with_mro" [(.call "lookup_tp_mro" [(.var "solid")]), (.var "solid"), (.call "solid_base" [(.var "base")])])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%N.mro() returned base with unsuitable layout ('%N')"), (.var "type"), (.var "base")])) (.ret (.unop .neg (.int 1)))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_mro_check_L3587_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_mro : Nat),
    (let s_1 := defaultCEnv "solid_base" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_mro)] s_1.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "solid_base" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_mro)] s_1.2; let s_3 := defaultCEnv "PyType_Check" [(indexVal s_2.2 (s_2.2.fields o_mro "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "solid_base" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_mro)] s_1.2; let s_3 := defaultCEnv "PyType_Check" [(indexVal s_2.2 (s_2.2.fields o_mro "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "lookup_tp_mro" [s_1.1] s_3.2; let s_5 := defaultCEnv "solid_base" [(indexVal s_2.2 (s_2.2.fields o_mro "ob_item") (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "is_subtype_with_mro" [s_4.1, s_1.1, s_5.1] s_5.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_6.1)).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "solid_base" [a_type] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_mro)] s_1.2; let s_3 := defaultCEnv "PyType_Check" [(indexVal s_2.2 (s_2.2.fields o_mro "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "lookup_tp_mro" [s_1.1] s_3.2; let s_5 := defaultCEnv "solid_base" [(indexVal s_2.2 (s_2.2.fields o_mro "ob_item") (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "is_subtype_with_mro" [s_4.1, s_1.1, s_5.1] s_5.2; (((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_6.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_typeobject_c_mro_check_L3587_fn (fuel + 2)) [a_type, (CVal.ptr o_mro)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_mro_check_L3587_thm : c_Objects_typeobject_c_mro_check_L3587_spec := by unfold c_Objects_typeobject_c_mro_check_L3587_spec c_Objects_typeobject_c_mro_check_L3587_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4005-4014` (`get_builtin_base_with_dict`). -/
def c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn (fuel : Nat) : CFunc :=
  { name := "get_builtin_base_with_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 4005
    lineEnd := 4014
    params := ["type"]
    body := (.seq (.whileLoop fuel (.binop .ne (.field (.var "type") "tp_base") (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "type") "tp_dictoffset") (.int 0)) (.unop .not (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9))))) (.ret (.var "type")) .nop) (.assignLocal "type" (.field (.var "type") "tp_base")))) (.ret (.int 0))) }

def c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat),
    (((evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (h.fields o_type "tp_dictoffset") (CVal.int 0)) (evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.ptr o_type))) ∧
    (((evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (h.fields o_type "tp_dictoffset") (CVal.int 0)) (evalUnOp .not (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_type "tp_base") "tp_base") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn (fuel + 2)) [(CVal.ptr o_type)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_thm : c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_spec := by unfold c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_spec c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4017-4026` (`get_dict_descriptor`). -/
def c_Objects_typeobject_c_get_dict_descriptor_L4017_fn : CFunc :=
  { name := "get_dict_descriptor"
    pyFile := "Objects/typeobject.c"
    lineStart := 4017
    lineEnd := 4026
    params := ["type"]
    body := (.seq (.callAssign "descr" "_PyType_Lookup" [(.var "type"), (.unop .addr (.opaque "_Py_ID:__dict__" []))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "descr") (.int 0)) (.unop .not (.call "PyDescr_IsData" [(.var "descr")]))) (.ret (.int 0)) .nop) (.ret (.var "descr")))) }

def c_Objects_typeobject_c_get_dict_descriptor_L4017_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "_PyType_Lookup" [a_type, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] h; let s_2 := defaultCEnv "PyDescr_IsData" [s_1.1] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_typeobject_c_get_dict_descriptor_L4017_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_Lookup" [a_type, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] h; let s_2 := defaultCEnv "PyDescr_IsData" [s_1.1] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_get_dict_descriptor_L4017_fn [a_type] h = s_1.1)))

theorem c_Objects_typeobject_c_get_dict_descriptor_L4017_thm : c_Objects_typeobject_c_get_dict_descriptor_L4017_spec := by unfold c_Objects_typeobject_c_get_dict_descriptor_L4017_spec c_Objects_typeobject_c_get_dict_descriptor_L4017_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4037-4057` (`subtype_dict`). -/
def c_Objects_typeobject_c_subtype_dict_L4037_fn : CFunc :=
  { name := "subtype_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 4037
    lineEnd := 4057
    params := ["obj", "context"]
    body := (.seq (.callAssign "base" "get_builtin_base_with_dict" [(.call "_Py_TYPE_impl" [(.var "obj")])]) (.seq (.ifElse (.binop .ne (.var "base") (.int 0)) (.seq (.callAssign "descr" "get_dict_descriptor" [(.var "base")]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.seq (.exprStmt (.call "raise_dict_descr_error" [(.var "obj")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "func" (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_get")) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "raise_dict_descr_error" [(.var "obj")])) (.ret (.int 0))) .nop) (.ret (.call "func" [(.var "descr"), (.var "obj"), (.call "_Py_TYPE_impl" [(.var "obj")])])))))) .nop) (.ret (.call "PyObject_GenericGetDict" [(.var "obj"), (.var "context")])))) }

def c_Objects_typeobject_c_subtype_dict_L4037_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_dict_L4037_fn [a_obj, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 s_4.1 "tp_descr_get") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_dict_L4037_fn [a_obj, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_4.2; let s_6 := defaultCEnv "func" [s_3.1, a_obj, s_5.1] s_5.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 s_4.1 "tp_descr_get") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_subtype_dict_L4037_fn [a_obj, a_context] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetDict" [a_obj, a_context] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_subtype_dict_L4037_fn [a_obj, a_context] h = s_3.1)))

theorem c_Objects_typeobject_c_subtype_dict_L4037_thm : c_Objects_typeobject_c_subtype_dict_L4037_spec := by unfold c_Objects_typeobject_c_subtype_dict_L4037_spec c_Objects_typeobject_c_subtype_dict_L4037_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4060-4083` (`_PyObject_SetDict`). -/
def c_Objects_typeobject_c__PyObject_SetDict_L4060_fn : CFunc :=
  { name := "_PyObject_SetDict"
    pyFile := "Objects/typeobject.c"
    lineStart := 4060
    lineEnd := 4083
    params := ["obj", "value"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "__dict__ must be set to a dictionary, not a '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .band (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_flags") (.binop .shl (.int 1) (.int 4))) (.ret (.call "_PyObject_SetManagedDict" [(.var "obj"), (.var "value")])) .nop) (.seq (.callAssign "dictptr" "_PyObject_ComputedDictPointer" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "dictptr") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "This object has no __dict__")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_PyObject_XSetRefDelayed" [(.var "dictptr"), (.call "_Py_NewRef" [(.var "value")])])) (.ret (.int 0))))))) }

def c_Objects_typeobject_c__PyObject_SetDict_L4060_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_2.2; let s_4 := defaultCEnv "_PyObject_SetManagedDict" [a_obj, a_value] s_3.2; (((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .band (fieldVal s_3.2 s_3.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_2.2; let s_4 := defaultCEnv "_PyObject_ComputedDictPointer" [a_obj] s_3.2; (((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .band (fieldVal s_3.2 s_3.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_2.2; let s_4 := defaultCEnv "_PyObject_ComputedDictPointer" [a_obj] s_3.2; (((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .band (fieldVal s_3.2 s_3.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyObject_SetDict_L4060_fn [a_obj, a_value] h = (CVal.int 0))))

theorem c_Objects_typeobject_c__PyObject_SetDict_L4060_thm : c_Objects_typeobject_c__PyObject_SetDict_L4060_spec := by unfold c_Objects_typeobject_c__PyObject_SetDict_L4060_spec c_Objects_typeobject_c__PyObject_SetDict_L4060_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4086-4106` (`subtype_setdict`). -/
def c_Objects_typeobject_c_subtype_setdict_L4086_fn : CFunc :=
  { name := "subtype_setdict"
    pyFile := "Objects/typeobject.c"
    lineStart := 4086
    lineEnd := 4106
    params := ["obj", "value", "context"]
    body := (.seq (.callAssign "base" "get_builtin_base_with_dict" [(.call "_Py_TYPE_impl" [(.var "obj")])]) (.seq (.ifElse (.binop .ne (.var "base") (.int 0)) (.seq (.callAssign "descr" "get_dict_descriptor" [(.var "base")]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.seq (.exprStmt (.call "raise_dict_descr_error" [(.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "func" (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_set")) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "raise_dict_descr_error" [(.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "func" [(.var "descr"), (.var "obj"), (.var "value")])))))) .nop) (.ret (.call "_PyObject_SetDict" [(.var "obj"), (.var "value")])))) }

def c_Objects_typeobject_c_subtype_setdict_L4086_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_value : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_setdict_L4086_fn [a_obj, a_value, a_context] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 s_4.1 "tp_descr_set") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_setdict_L4086_fn [a_obj, a_value, a_context] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_dict_descriptor" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "func" [s_3.1, a_obj, a_value] s_4.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 s_4.1 "tp_descr_set") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_subtype_setdict_L4086_fn [a_obj, a_value, a_context] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "get_builtin_base_with_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_SetDict" [a_obj, a_value] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_subtype_setdict_L4086_fn [a_obj, a_value, a_context] h = s_3.1)))

theorem c_Objects_typeobject_c_subtype_setdict_L4086_thm : c_Objects_typeobject_c_subtype_setdict_L4086_spec := by unfold c_Objects_typeobject_c_subtype_setdict_L4086_spec c_Objects_typeobject_c_subtype_setdict_L4086_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4272-4302` (`type_new_visit_slots`). -/
def c_Objects_typeobject_c_type_new_visit_slots_L4272_fn (fuel : Nat) : CFunc :=
  { name := "type_new_visit_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 4272
    lineEnd := 4302
    params := ["ctx"]
    body := (.seq (.assignLocal "slots" (.field (.var "ctx") "slots")) (.seq (.assignLocal "nslot" (.field (.var "ctx") "nslot")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nslot")) (.seq (.seq (.assignLocal "name" (.index (.field (.var "slots") "ob_item") (.var "i"))) (.seq (.ifElse (.unop .not (.call "valid_identifier" [(.var "name")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.call "_PyUnicode_Equal" [(.var "name"), (.unop .addr (.opaque "_Py_ID:__dict__" []))]) (.seq (.ifElse (.binop .or (.unop .not (.field (.var "ctx") "may_add_dict")) (.binop .ne (.field (.var "ctx") "add_dict") (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__dict__ slot disallowed: we already got one")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "ctx") "add_dict" (.binop .add (.field (.var "ctx") "add_dict") (.int 1)))) .nop) (.ifElse (.call "_PyUnicode_Equal" [(.var "name"), (.unop .addr (.opaque "_Py_ID:__weakref__" []))]) (.seq (.ifElse (.binop .or (.unop .not (.field (.var "ctx") "may_add_weak")) (.binop .ne (.field (.var "ctx") "add_weak") (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__weakref__ slot disallowed: we already got one")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "ctx") "add_weak" (.binop .add (.field (.var "ctx") "add_weak") (.int 1)))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_new_visit_slots_L4272_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_ctx "nslot"))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_new_visit_slots_L4272_fn (fuel + 2)) [(CVal.ptr o_ctx)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_new_visit_slots_L4272_thm : c_Objects_typeobject_c_type_new_visit_slots_L4272_spec := by unfold c_Objects_typeobject_c_type_new_visit_slots_L4272_spec c_Objects_typeobject_c_type_new_visit_slots_L4272_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:4379-4414` (`type_new_slots_bases`). -/
def c_Objects_typeobject_c_type_new_slots_bases_L4379_fn (fuel : Nat) : CFunc :=
  { name := "type_new_slots_bases"
    pyFile := "Objects/typeobject.c"
    lineStart := 4379
    lineEnd := 4414
    params := ["ctx"]
    body := (.seq (.callAssign "nbases" "PyTuple_GET_SIZE" [(.field (.var "ctx") "bases")]) (.ifElse (.binop .and (.binop .gt (.var "nbases") (.int 1)) (.binop .or (.binop .and (.field (.var "ctx") "may_add_dict") (.binop .eq (.field (.var "ctx") "add_dict") (.int 0))) (.binop .and (.field (.var "ctx") "may_add_weak") (.binop .eq (.field (.var "ctx") "add_weak") (.int 0))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nbases")) (.seq (.seq (.assignLocal "obj" (.index (.field (.field (.var "ctx") "bases") "ob_item") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "obj") (.field (.var "ctx") "base")) .nop .nop) (.seq (.assignLocal "base" (.var "obj")) (.seq (.ifElse (.binop .and (.binop .and (.field (.var "ctx") "may_add_dict") (.binop .eq (.field (.var "ctx") "add_dict") (.int 0))) (.binop .ne (.field (.var "base") "tp_dictoffset") (.int 0))) (.assignField (.var "ctx") "add_dict" (.binop .add (.field (.var "ctx") "add_dict") (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.field (.var "ctx") "may_add_weak") (.binop .eq (.field (.var "ctx") "add_weak") (.int 0))) (.binop .ne (.field (.var "base") "tp_weaklistoffset") (.int 0))) (.assignField (.var "ctx") "add_weak" (.binop .add (.field (.var "ctx") "add_weak") (.int 1))) .nop) (.seq (.ifElse (.binop .and (.field (.var "ctx") "may_add_dict") (.binop .eq (.field (.var "ctx") "add_dict") (.int 0))) .nop .nop) (.ifElse (.binop .and (.field (.var "ctx") "may_add_weak") (.binop .eq (.field (.var "ctx") "add_weak") (.int 0))) .nop .nop))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop)) }

def c_Objects_typeobject_c_type_new_slots_bases_L4379_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_ctx "bases")] h; (((evalBinOp .and (evalBinOp .gt s_1.1 (CVal.int 1)) (evalBinOp .or (evalBinOp .and (s_1.2.fields o_ctx "may_add_dict") (evalBinOp .eq (s_1.2.fields o_ctx "add_dict") (CVal.int 0))) (evalBinOp .and (s_1.2.fields o_ctx "may_add_weak") (evalBinOp .eq (s_1.2.fields o_ctx "add_weak") (CVal.int 0)))))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_type_new_slots_bases_L4379_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_type_new_slots_bases_L4379_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_ctx "bases")] h; (((evalBinOp .and (evalBinOp .gt s_1.1 (CVal.int 1)) (evalBinOp .or (evalBinOp .and (s_1.2.fields o_ctx "may_add_dict") (evalBinOp .eq (s_1.2.fields o_ctx "add_dict") (CVal.int 0))) (evalBinOp .and (s_1.2.fields o_ctx "may_add_weak") (evalBinOp .eq (s_1.2.fields o_ctx "add_weak") (CVal.int 0)))))).truthy = false → ((callCFuncHeap (c_Objects_typeobject_c_type_new_slots_bases_L4379_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_typeobject_c_type_new_slots_bases_L4379_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).exc = (s_1.2).exc)))

theorem c_Objects_typeobject_c_type_new_slots_bases_L4379_thm : c_Objects_typeobject_c_type_new_slots_bases_L4379_spec := by unfold c_Objects_typeobject_c_type_new_slots_bases_L4379_spec c_Objects_typeobject_c_type_new_slots_bases_L4379_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:7026-7030` (`_PyTypes_FiniCachedDescriptors`). -/
def c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn : CFunc :=
  { name := "_PyTypes_FiniCachedDescriptors"
    pyFile := "Objects/typeobject.c"
    lineStart := 7026
    lineEnd := 7030
    params := ["interp"]
    body := (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.field (.var "interp") "cached_objects") "dict_descriptor"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.field (.var "interp") "cached_objects") "weakref_descriptor"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) }

def c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor")))] h; let s_2 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal s_1.2 (s_1.2.fields o_interp "cached_objects") "weakref_descriptor")))] s_1.2; (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal s_1.2 (s_1.2.fields o_interp "cached_objects") "weakref_descriptor"))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor")))] h; (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal s_1.2 (s_1.2.fields o_interp "cached_objects") "weakref_descriptor"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "weakref_descriptor")))] h; (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "weakref_descriptor"))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h).exc = (s_1.2).exc))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "dict_descriptor"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_interp "cached_objects") "weakref_descriptor"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn [(CVal.ptr o_interp)] h) = h))

theorem c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_thm : c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_spec := by unfold c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_spec c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:7912-7927` (`import_copyreg`). -/
def c_Objects_typeobject_c_import_copyreg_L7912_fn : CFunc :=
  { name := "import_copyreg"
    pyFile := "Objects/typeobject.c"
    lineStart := 7912
    lineEnd := 7927
    params := []
    body := (.seq (.callAssign "copyreg_module" "PyImport_GetModule" [(.unop .addr (.opaque "_Py_ID:copyreg" []))]) (.seq (.ifElse (.binop .ne (.var "copyreg_module") (.int 0)) (.ret (.var "copyreg_module")) .nop) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.call "PyImport_Import" [(.unop .addr (.opaque "_Py_ID:copyreg" []))]))))) }

def c_Objects_typeobject_c_import_copyreg_L7912_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:copyreg" []))] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_import_copyreg_L7912_fn [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:copyreg" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_typeobject_c_import_copyreg_L7912_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:copyreg" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyImport_Import" [(evalUnOp .addr (CVal.opaque "_Py_ID:copyreg" []))] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Objects_typeobject_c_import_copyreg_L7912_fn [] h = s_3.1)))

theorem c_Objects_typeobject_c_import_copyreg_L7912_thm : c_Objects_typeobject_c_import_copyreg_L7912_spec := by unfold c_Objects_typeobject_c_import_copyreg_L7912_spec c_Objects_typeobject_c_import_copyreg_L7912_fn; c_wp_loop

/-- Mirror of `Objects/typeobject.c:8104-8124` (`object_getstate`). -/
def c_Objects_typeobject_c_object_getstate_L8104_fn : CFunc :=
  { name := "object_getstate"
    pyFile := "Objects/typeobject.c"
    lineStart := 8104
    lineEnd := 8124
    params := ["obj", "required"]
    body := (.seq (.callAssign "getstate" "PyObject_GetAttr" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__getstate__" []))]) (.seq (.ifElse (.binop .eq (.var "getstate") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .and (.call "PyObject_TypeCheck" [(.var "getstate"), (.unop .addr (.var "PyCFunction_Type"))]) (.binop .eq (.call "PyCFunction_GET_SELF" [(.var "getstate")]) (.var "obj"))) (.binop .eq (.call "PyCFunction_GET_FUNCTION" [(.var "getstate")]) (.var "object___getstate__"))) (.callAssign "state" "object_getstate_default" [(.var "obj"), (.var "required")]) (.callAssign "state" "_PyObject_CallNoArgs" [(.var "getstate")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "getstate")])) (.ret (.var "state")))))) }

def c_Objects_typeobject_c_object_getstate_L8104_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_required : CVal),
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__getstate__" []))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object_getstate_L8104_fn [a_obj, a_required] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__getstate__" []))] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyCFunction_GET_SELF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyCFunction_GET_FUNCTION" [s_1.1] s_3.2; let s_5 := defaultCEnv "object_getstate_default" [a_obj, a_required] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and s_2.1 (evalBinOp .eq s_3.1 a_obj)) (evalBinOp .eq s_4.1 CVal.null))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object_getstate_L8104_fn [a_obj, a_required] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__getstate__" []))] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyCFunction_GET_SELF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyCFunction_GET_FUNCTION" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and s_2.1 (evalBinOp .eq s_3.1 a_obj)) (evalBinOp .eq s_4.1 CVal.null))).truthy = false → (callCFuncRet c_Objects_typeobject_c_object_getstate_L8104_fn [a_obj, a_required] h = s_5.1)))

theorem c_Objects_typeobject_c_object_getstate_L8104_thm : c_Objects_typeobject_c_object_getstate_L8104_spec := by unfold c_Objects_typeobject_c_object_getstate_L8104_spec c_Objects_typeobject_c_object_getstate_L8104_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-type-module-L1643"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_module"]
    statement := "type_module satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:1643-1667"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_module_L1643_spec
    thm := some ``c_Objects_typeobject_c_type_module_L1643_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-module-L1677"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_module"]
    statement := "type_set_module satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1677-1690"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_module_L1677_spec
    thm := some ``c_Objects_typeobject_c_type_set_module_L1677_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetFullyQualifiedName-L1694"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_GetFullyQualifiedName"]
    statement := "_PyType_GetFullyQualifiedName satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:1694-1724"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_spec
    thm := some ``c_Objects_typeobject_c__PyType_GetFullyQualifiedName_L1694_thm },
  { id := "c-wp-Objects-typeobject-c-type-abstractmethods-L1733"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_abstractmethods"]
    statement := "type_abstractmethods satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1733-1749"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_abstractmethods_L1733_spec
    thm := some ``c_Objects_typeobject_c_type_abstractmethods_L1733_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-abstractmethods-L1752"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_abstractmethods"]
    statement := "type_set_abstractmethods satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/typeobject.c:1752-1794"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_abstractmethods_L1752_spec
    thm := some ``c_Objects_typeobject_c_type_set_abstractmethods_L1752_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-doc-L2090"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_doc"]
    statement := "type_get_doc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:2090-2108"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_doc_L2090_spec
    thm := some ``c_Objects_typeobject_c_type_get_doc_L2090_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-doc-L2118"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_doc"]
    statement := "type_set_doc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:2118-2126"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_doc_L2118_spec
    thm := some ``c_Objects_typeobject_c_type_set_doc_L2118_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-type-params-L2351"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_type_params"]
    statement := "type_get_type_params satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:2351-2363"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_type_params_L2351_spec
    thm := some ``c_Objects_typeobject_c_type_get_type_params_L2351_thm },
  { id := "c-wp-Objects-typeobject-c-get-subclasses-unlocked-L794"
    pyFile := "Objects/typeobject.c"
    pyFns := ["get_subclasses_unlocked"]
    statement := "get_subclasses_unlocked satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/typeobject.c:794-821"
    status := .proven
    prop := ``c_Objects_typeobject_c_get_subclasses_unlocked_L794_spec
    thm := some ``c_Objects_typeobject_c_get_subclasses_unlocked_L794_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetSubclasses-L824"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_GetSubclasses"]
    statement := "_PyType_GetSubclasses satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:824-843"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_GetSubclasses_L824_spec
    thm := some ``c_Objects_typeobject_c__PyType_GetSubclasses_L824_thm },
  { id := "c-wp-Objects-typeobject-c-find-signature-L857"
    pyFile := "Objects/typeobject.c"
    pyFns := ["find_signature"]
    statement := "find_signature satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/typeobject.c:857-879"
    status := .proven
    prop := ``c_Objects_typeobject_c_find_signature_L857_spec
    thm := some ``c_Objects_typeobject_c_find_signature_L857_thm },
  { id := "c-wp-Objects-typeobject-c-skip-signature-L888"
    pyFile := "Objects/typeobject.c"
    pyFns := ["skip_signature"]
    statement := "skip_signature satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:888-899"
    status := .proven
    prop := ``c_Objects_typeobject_c_skip_signature_L888_spec
    thm := some ``c_Objects_typeobject_c_skip_signature_L888_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetTextSignatureFromInternalDoc-L982"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_GetTextSignatureFromInternalDoc"]
    statement := "_PyType_GetTextSignatureFromInternalDoc satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:982-1005"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_spec
    thm := some ``c_Objects_typeobject_c__PyType_GetTextSignatureFromInternalDoc_L982_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-AddWatcher-L1090"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_AddWatcher"]
    statement := "PyType_AddWatcher satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/typeobject.c:1090-1104"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_AddWatcher_L1090_spec
    thm := some ``c_Objects_typeobject_c_PyType_AddWatcher_L1090_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-name-L1583"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_name"]
    statement := "type_set_name satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:1583-1615"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_name_L1583_spec
    thm := some ``c_Objects_typeobject_c_type_set_name_L1583_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-qualname-L1618"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_qualname"]
    statement := "type_set_qualname satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1618-1640"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_qualname_L1618_spec
    thm := some ``c_Objects_typeobject_c_type_set_qualname_L1618_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-type-params-L2366"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_type_params"]
    statement := "type_set_type_params satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:2366-2380"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_type_params_L2366_spec
    thm := some ``c_Objects_typeobject_c_type_set_type_params_L2366_thm },
  { id := "c-wp-Objects-typeobject-c-type-is-subtype-base-chain-L2932"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_is_subtype_base_chain"]
    statement := "type_is_subtype_base_chain satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:2932-2941"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_spec
    thm := some ``c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_thm },
  { id := "c-wp-Objects-typeobject-c-is-subtype-with-mro-L2944"
    pyFile := "Objects/typeobject.c"
    pyFns := ["is_subtype_with_mro"]
    statement := "is_subtype_with_mro satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:2944-2966"
    status := .proven
    prop := ``c_Objects_typeobject_c_is_subtype_with_mro_L2944_spec
    thm := some ``c_Objects_typeobject_c_is_subtype_with_mro_L2944_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-LookupSpecial-L2990"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyObject_LookupSpecial"]
    statement := "_PyObject_LookupSpecial satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:2990-3002"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_spec
    thm := some ``c_Objects_typeobject_c__PyObject_LookupSpecial_L2990_thm },
  { id := "c-wp-Objects-typeobject-c-call-method-noarg-L3114"
    pyFile := "Objects/typeobject.c"
    pyFns := ["call_method_noarg"]
    statement := "call_method_noarg satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:3114-3127"
    status := .proven
    prop := ``c_Objects_typeobject_c_call_method_noarg_L3114_spec
    thm := some ``c_Objects_typeobject_c_call_method_noarg_L3114_thm },
  { id := "c-wp-Objects-typeobject-c-call-method-L3130"
    pyFile := "Objects/typeobject.c"
    pyFns := ["call_method"]
    statement := "call_method satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:3130-3148"
    status := .proven
    prop := ``c_Objects_typeobject_c_call_method_L3130_spec
    thm := some ``c_Objects_typeobject_c_call_method_L3130_thm },
  { id := "c-wp-Objects-typeobject-c-vectorcall-maybe-L3177"
    pyFile := "Objects/typeobject.c"
    pyFns := ["vectorcall_maybe"]
    statement := "vectorcall_maybe satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:3177-3197"
    status := .proven
    prop := ``c_Objects_typeobject_c_vectorcall_maybe_L3177_spec
    thm := some ``c_Objects_typeobject_c_vectorcall_maybe_L3177_thm },
  { id := "c-wp-Objects-typeobject-c-type-mro-impl-L3575"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_mro_impl"]
    statement := "type_mro_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:3575-3584"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_mro_impl_L3575_spec
    thm := some ``c_Objects_typeobject_c_type_mro_impl_L3575_thm },
  { id := "c-wp-Objects-typeobject-c-mro-check-L3587"
    pyFile := "Objects/typeobject.c"
    pyFns := ["mro_check"]
    statement := "mro_check satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/typeobject.c:3587-3614"
    status := .proven
    prop := ``c_Objects_typeobject_c_mro_check_L3587_spec
    thm := some ``c_Objects_typeobject_c_mro_check_L3587_thm },
  { id := "c-wp-Objects-typeobject-c-get-builtin-base-with-dict-L4005"
    pyFile := "Objects/typeobject.c"
    pyFns := ["get_builtin_base_with_dict"]
    statement := "get_builtin_base_with_dict satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/typeobject.c:4005-4014"
    status := .proven
    prop := ``c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_spec
    thm := some ``c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_thm },
  { id := "c-wp-Objects-typeobject-c-get-dict-descriptor-L4017"
    pyFile := "Objects/typeobject.c"
    pyFns := ["get_dict_descriptor"]
    statement := "get_dict_descriptor satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:4017-4026"
    status := .proven
    prop := ``c_Objects_typeobject_c_get_dict_descriptor_L4017_spec
    thm := some ``c_Objects_typeobject_c_get_dict_descriptor_L4017_thm },
  { id := "c-wp-Objects-typeobject-c-subtype-dict-L4037"
    pyFile := "Objects/typeobject.c"
    pyFns := ["subtype_dict"]
    statement := "subtype_dict satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:4037-4057"
    status := .proven
    prop := ``c_Objects_typeobject_c_subtype_dict_L4037_spec
    thm := some ``c_Objects_typeobject_c_subtype_dict_L4037_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-SetDict-L4060"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyObject_SetDict"]
    statement := "_PyObject_SetDict satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:4060-4083"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyObject_SetDict_L4060_spec
    thm := some ``c_Objects_typeobject_c__PyObject_SetDict_L4060_thm },
  { id := "c-wp-Objects-typeobject-c-subtype-setdict-L4086"
    pyFile := "Objects/typeobject.c"
    pyFns := ["subtype_setdict"]
    statement := "subtype_setdict satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:4086-4106"
    status := .proven
    prop := ``c_Objects_typeobject_c_subtype_setdict_L4086_spec
    thm := some ``c_Objects_typeobject_c_subtype_setdict_L4086_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-visit-slots-L4272"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_visit_slots"]
    statement := "type_new_visit_slots satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/typeobject.c:4272-4302"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_visit_slots_L4272_spec
    thm := some ``c_Objects_typeobject_c_type_new_visit_slots_L4272_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-slots-bases-L4379"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_slots_bases"]
    statement := "type_new_slots_bases satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/typeobject.c:4379-4414"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_slots_bases_L4379_spec
    thm := some ``c_Objects_typeobject_c_type_new_slots_bases_L4379_thm },
  { id := "c-wp-Objects-typeobject-c-PyTypes-FiniCachedDescriptors-L7026"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyTypes_FiniCachedDescriptors"]
    statement := "_PyTypes_FiniCachedDescriptors satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:7026-7030"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_spec
    thm := some ``c_Objects_typeobject_c__PyTypes_FiniCachedDescriptors_L7026_thm },
  { id := "c-wp-Objects-typeobject-c-import-copyreg-L7912"
    pyFile := "Objects/typeobject.c"
    pyFns := ["import_copyreg"]
    statement := "import_copyreg satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:7912-7927"
    status := .proven
    prop := ``c_Objects_typeobject_c_import_copyreg_L7912_spec
    thm := some ``c_Objects_typeobject_c_import_copyreg_L7912_thm },
  { id := "c-wp-Objects-typeobject-c-object-getstate-L8104"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_getstate"]
    statement := "object_getstate satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:8104-8124"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_getstate_L8104_spec
    thm := some ``c_Objects_typeobject_c_object_getstate_L8104_thm }
]

end PyLean.CWP.CWave23a
