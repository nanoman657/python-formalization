import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/object.c:1205-1216` (`PyObject_HasAttrString`). -/
def c_Objects_object_c_PyObject_HasAttrString_L1205_fn : CFunc :=
  { name := "PyObject_HasAttrString"
    pyFile := "Objects/object.c"
    lineStart := 1205
    lineEnd := 1216
    params := ["obj", "name"]
    body := (.seq (.callAssign "rc" "PyObject_HasAttrStringWithError" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyObject_HasAttrString(); consider using PyObject_HasAttrSt")])) (.ret (.int 0))) .nop) (.ret (.var "rc")))) }

def c_Objects_object_c_PyObject_HasAttrString_L1205_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_HasAttrStringWithError" [a_obj, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_HasAttrString_L1205_fn [a_obj, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_HasAttrStringWithError" [a_obj, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_HasAttrString_L1205_fn [a_obj, a_name] h = (defaultCEnv "PyObject_HasAttrStringWithError" [a_obj, a_name] h).1))

theorem c_Objects_object_c_PyObject_HasAttrString_L1205_thm : c_Objects_object_c_PyObject_HasAttrString_L1205_spec := by unfold c_Objects_object_c_PyObject_HasAttrString_L1205_spec c_Objects_object_c_PyObject_HasAttrString_L1205_fn; c_wp

/-- Mirror of `Objects/object.c:1246-1249` (`PyObject_DelAttrString`). -/
def c_Objects_object_c_PyObject_DelAttrString_L1246_fn : CFunc :=
  { name := "PyObject_DelAttrString"
    pyFile := "Objects/object.c"
    lineStart := 1246
    lineEnd := 1249
    params := ["v", "name"]
    body := (.ret (.call "PyObject_SetAttrString" [(.var "v"), (.var "name"), (.int 0)])) }

def c_Objects_object_c_PyObject_DelAttrString_L1246_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    callCFuncRet c_Objects_object_c_PyObject_DelAttrString_L1246_fn [a_v, a_name] h = (defaultCEnv "PyObject_SetAttrString" [a_v, a_name, (.int 0)] h).1

theorem c_Objects_object_c_PyObject_DelAttrString_L1246_thm : c_Objects_object_c_PyObject_DelAttrString_L1246_spec := by unfold c_Objects_object_c_PyObject_DelAttrString_L1246_spec c_Objects_object_c_PyObject_DelAttrString_L1246_fn; c_wp

/-- Mirror of `Objects/object.c:1269-1280` (`_PyObject_GetAttrId`). -/
def c_Objects_object_c__PyObject_GetAttrId_L1269_fn : CFunc :=
  { name := "_PyObject_GetAttrId"
    pyFile := "Objects/object.c"
    lineStart := 1269
    lineEnd := 1280
    params := ["v", "name"]
    body := (.seq (.callAssign "oname" "_PyUnicode_FromId" [(.var "name")]) (.seq (.ifElse (.unop .not (.var "oname")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_GetAttr" [(.var "v"), (.var "oname")]) (.ret (.var "result"))))) }

def c_Objects_object_c__PyObject_GetAttrId_L1269_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "_PyUnicode_FromId" [a_name] h).1)).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_GetAttrId_L1269_fn [a_v, a_name] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyUnicode_FromId" [a_name] h).1)).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_GetAttrId_L1269_fn [a_v, a_name] h = (defaultCEnv "PyObject_GetAttr" [a_v, (defaultCEnv "_PyUnicode_FromId" [a_name] h).1] (defaultCEnv "_PyUnicode_FromId" [a_name] h).2).1))

theorem c_Objects_object_c__PyObject_GetAttrId_L1269_thm : c_Objects_object_c__PyObject_GetAttrId_L1269_spec := by unfold c_Objects_object_c__PyObject_GetAttrId_L1269_spec c_Objects_object_c__PyObject_GetAttrId_L1269_fn; c_wp

/-- Mirror of `Objects/object.c:1486-1492` (`PyObject_HasAttrWithError`). -/
def c_Objects_object_c_PyObject_HasAttrWithError_L1486_fn : CFunc :=
  { name := "PyObject_HasAttrWithError"
    pyFile := "Objects/object.c"
    lineStart := 1486
    lineEnd := 1492
    params := ["obj", "name"]
    body := (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "obj"), (.var "name"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "rc")))) }

def c_Objects_object_c_PyObject_HasAttrWithError_L1486_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    callCFuncRet c_Objects_object_c_PyObject_HasAttrWithError_L1486_fn [a_obj, a_name] h = (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, a_name, (evalUnOp .addr .null)] h).1

theorem c_Objects_object_c_PyObject_HasAttrWithError_L1486_thm : c_Objects_object_c_PyObject_HasAttrWithError_L1486_spec := by unfold c_Objects_object_c_PyObject_HasAttrWithError_L1486_spec c_Objects_object_c_PyObject_HasAttrWithError_L1486_fn; c_wp

/-- Mirror of `Objects/object.c:1495-1506` (`PyObject_HasAttr`). -/
def c_Objects_object_c_PyObject_HasAttr_L1495_fn : CFunc :=
  { name := "PyObject_HasAttr"
    pyFile := "Objects/object.c"
    lineStart := 1495
    lineEnd := 1506
    params := ["obj", "name"]
    body := (.seq (.callAssign "rc" "PyObject_HasAttrWithError" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyObject_HasAttr(); consider using PyObject_HasAttrWithErro")])) (.ret (.int 0))) .nop) (.ret (.var "rc")))) }

def c_Objects_object_c_PyObject_HasAttr_L1495_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_HasAttrWithError" [a_obj, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_HasAttr_L1495_fn [a_obj, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_HasAttrWithError" [a_obj, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_HasAttr_L1495_fn [a_obj, a_name] h = (defaultCEnv "PyObject_HasAttrWithError" [a_obj, a_name] h).1))

theorem c_Objects_object_c_PyObject_HasAttr_L1495_thm : c_Objects_object_c_PyObject_HasAttr_L1495_spec := by unfold c_Objects_object_c_PyObject_HasAttr_L1495_spec c_Objects_object_c_PyObject_HasAttr_L1495_fn; c_wp

/-- Mirror of `Objects/object.c:1568-1571` (`PyObject_DelAttr`). -/
def c_Objects_object_c_PyObject_DelAttr_L1568_fn : CFunc :=
  { name := "PyObject_DelAttr"
    pyFile := "Objects/object.c"
    lineStart := 1568
    lineEnd := 1571
    params := ["v", "name"]
    body := (.ret (.call "PyObject_SetAttr" [(.var "v"), (.var "name"), (.int 0)])) }

def c_Objects_object_c_PyObject_DelAttr_L1568_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    callCFuncRet c_Objects_object_c_PyObject_DelAttr_L1568_fn [a_v, a_name] h = (defaultCEnv "PyObject_SetAttr" [a_v, a_name, (.int 0)] h).1

theorem c_Objects_object_c_PyObject_DelAttr_L1568_thm : c_Objects_object_c_PyObject_DelAttr_L1568_spec := by unfold c_Objects_object_c_PyObject_DelAttr_L1568_spec c_Objects_object_c_PyObject_DelAttr_L1568_fn; c_wp

/-- Mirror of `Objects/object.c:1626-1629` (`PyObject_SelfIter`). -/
def c_Objects_object_c_PyObject_SelfIter_L1626_fn : CFunc :=
  { name := "PyObject_SelfIter"
    pyFile := "Objects/object.c"
    lineStart := 1626
    lineEnd := 1629
    params := ["obj"]
    body := (.ret (.call "_Py_NewRef" [(.var "obj")])) }

def c_Objects_object_c_PyObject_SelfIter_L1626_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_object_c_PyObject_SelfIter_L1626_fn [a_obj] h = (defaultCEnv "_Py_NewRef" [a_obj] h).1

theorem c_Objects_object_c_PyObject_SelfIter_L1626_thm : c_Objects_object_c_PyObject_SelfIter_L1626_spec := by unfold c_Objects_object_c_PyObject_SelfIter_L1626_spec c_Objects_object_c_PyObject_SelfIter_L1626_fn; c_wp

/-- Mirror of `Objects/object.c:1637-1643` (`_PyObject_NextNotImplemented`). -/
def c_Objects_object_c__PyObject_NextNotImplemented_L1637_fn : CFunc :=
  { name := "_PyObject_NextNotImplemented"
    pyFile := "Objects/object.c"
    lineStart := 1637
    lineEnd := 1643
    params := ["self"]
    body := (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.200s' object is not iterable"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) (.ret (.int 0))) }

def c_Objects_object_c__PyObject_NextNotImplemented_L1637_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (callCFuncHeap c_Objects_object_c__PyObject_NextNotImplemented_L1637_fn [a_self] h).exc.isSome = true ∧
    callCFuncRet c_Objects_object_c__PyObject_NextNotImplemented_L1637_fn [a_self] h = (.int 0)

theorem c_Objects_object_c__PyObject_NextNotImplemented_L1637_thm : c_Objects_object_c__PyObject_NextNotImplemented_L1637_spec := by unfold c_Objects_object_c__PyObject_NextNotImplemented_L1637_spec c_Objects_object_c__PyObject_NextNotImplemented_L1637_fn; c_wp

/-- Mirror of `Objects/object.c:2011-2014` (`PyObject_GenericGetAttr`). -/
def c_Objects_object_c_PyObject_GenericGetAttr_L2011_fn : CFunc :=
  { name := "PyObject_GenericGetAttr"
    pyFile := "Objects/object.c"
    lineStart := 2011
    lineEnd := 2014
    params := ["obj", "name"]
    body := (.ret (.call "_PyObject_GenericGetAttrWithDict" [(.var "obj"), (.var "name"), (.int 0), (.int 0)])) }

def c_Objects_object_c_PyObject_GenericGetAttr_L2011_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    callCFuncRet c_Objects_object_c_PyObject_GenericGetAttr_L2011_fn [a_obj, a_name] h = (defaultCEnv "_PyObject_GenericGetAttrWithDict" [a_obj, a_name, (.int 0), (.int 0)] h).1

theorem c_Objects_object_c_PyObject_GenericGetAttr_L2011_thm : c_Objects_object_c_PyObject_GenericGetAttr_L2011_spec := by unfold c_Objects_object_c_PyObject_GenericGetAttr_L2011_spec c_Objects_object_c_PyObject_GenericGetAttr_L2011_fn; c_wp

/-- Mirror of `Objects/object.c:2119-2122` (`PyObject_GenericSetAttr`). -/
def c_Objects_object_c_PyObject_GenericSetAttr_L2119_fn : CFunc :=
  { name := "PyObject_GenericSetAttr"
    pyFile := "Objects/object.c"
    lineStart := 2119
    lineEnd := 2122
    params := ["obj", "name", "value"]
    body := (.ret (.call "_PyObject_GenericSetAttrWithDict" [(.var "obj"), (.var "name"), (.var "value"), (.int 0)])) }

def c_Objects_object_c_PyObject_GenericSetAttr_L2119_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_value : CVal),
    callCFuncRet c_Objects_object_c_PyObject_GenericSetAttr_L2119_fn [a_obj, a_name, a_value] h = (defaultCEnv "_PyObject_GenericSetAttrWithDict" [a_obj, a_name, a_value, (.int 0)] h).1

theorem c_Objects_object_c_PyObject_GenericSetAttr_L2119_thm : c_Objects_object_c_PyObject_GenericSetAttr_L2119_spec := by unfold c_Objects_object_c_PyObject_GenericSetAttr_L2119_spec c_Objects_object_c_PyObject_GenericSetAttr_L2119_fn; c_wp

/-- Mirror of `Objects/object.c:2125-2132` (`PyObject_GenericSetDict`). -/
def c_Objects_object_c_PyObject_GenericSetDict_L2125_fn : CFunc :=
  { name := "PyObject_GenericSetDict"
    pyFile := "Objects/object.c"
    lineStart := 2125
    lineEnd := 2132
    params := ["obj", "value", "context"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot delete __dict__")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyObject_SetDict" [(.var "obj"), (.var "value")]))) }

def c_Objects_object_c_PyObject_GenericSetDict_L2125_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_value : CVal) (a_context : CVal),
    (((evalBinOp .eq a_value (.int 0))).truthy = true → ((callCFuncHeap c_Objects_object_c_PyObject_GenericSetDict_L2125_fn [a_obj, a_value, a_context] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c_PyObject_GenericSetDict_L2125_fn [a_obj, a_value, a_context] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_value (.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_GenericSetDict_L2125_fn [a_obj, a_value, a_context] h = (defaultCEnv "_PyObject_SetDict" [a_obj, a_value] h).1))

theorem c_Objects_object_c_PyObject_GenericSetDict_L2125_thm : c_Objects_object_c_PyObject_GenericSetDict_L2125_spec := by unfold c_Objects_object_c_PyObject_GenericSetDict_L2125_spec c_Objects_object_c_PyObject_GenericSetDict_L2125_fn; c_wp

/-- Mirror of `Objects/object.c:2167-2174` (`PyObject_Not`). -/
def c_Objects_object_c_PyObject_Not_L2167_fn : CFunc :=
  { name := "PyObject_Not"
    pyFile := "Objects/object.c"
    lineStart := 2167
    lineEnd := 2174
    params := ["v"]
    body := (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "v")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.var "res")) .nop) (.ret (.binop .eq (.var "res") (.int 0))))) }

def c_Objects_object_c_PyObject_Not_L2167_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Not_L2167_fn [a_v] h = (defaultCEnv "PyObject_IsTrue" [a_v] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_Not_L2167_fn [a_v] h = (evalBinOp .eq (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))))

theorem c_Objects_object_c_PyObject_Not_L2167_thm : c_Objects_object_c_PyObject_Not_L2167_spec := by unfold c_Objects_object_c_PyObject_Not_L2167_spec c_Objects_object_c_PyObject_Not_L2167_fn; c_wp

/-- Mirror of `Objects/object.c:2179-2184` (`PyCallable_Check`). -/
def c_Objects_object_c_PyCallable_Check_L2179_fn : CFunc :=
  { name := "PyCallable_Check"
    pyFile := "Objects/object.c"
    lineStart := 2179
    lineEnd := 2184
    params := ["x"]
    body := (.seq (.ifElse (.binop .eq (.var "x") (.int 0)) (.ret (.int 0)) .nop) (.ret (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "x")]) "tp_call") (.int 0)))) }

def c_Objects_object_c_PyCallable_Check_L2179_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (((evalBinOp .eq a_x (.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyCallable_Check_L2179_fn [a_x] h = (.int 0))) ∧
    (((evalBinOp .eq a_x (.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyCallable_Check_L2179_fn [a_x] h = (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [a_x] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_x] h).2.fields o "tp_call" | v => CVal.opaque "field:tp_call" [v]) (.int 0))))

theorem c_Objects_object_c_PyCallable_Check_L2179_thm : c_Objects_object_c_PyCallable_Check_L2179_spec := by unfold c_Objects_object_c_PyCallable_Check_L2179_spec c_Objects_object_c_PyCallable_Check_L2179_fn; c_wp

/-- Mirror of `Objects/object.c:2281-2284` (`none_repr`). -/
def c_Objects_object_c_none_repr_L2281_fn : CFunc :=
  { name := "none_repr"
    pyFile := "Objects/object.c"
    lineStart := 2281
    lineEnd := 2284
    params := ["op"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "None")])) }

def c_Objects_object_c_none_repr_L2281_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_object_c_none_repr_L2281_fn [a_op] h = (defaultCEnv "PyUnicode_FromString" [(.str "None")] h).1

theorem c_Objects_object_c_none_repr_L2281_thm : c_Objects_object_c_none_repr_L2281_spec := by unfold c_Objects_object_c_none_repr_L2281_spec c_Objects_object_c_none_repr_L2281_fn; c_wp

/-- Mirror of `Objects/object.c:2297-2304` (`none_new`). -/
def c_Objects_object_c_none_new_L2297_fn : CFunc :=
  { name := "none_new"
    pyFile := "Objects/object.c"
    lineStart := 2297
    lineEnd := 2304
    params := ["type", "args", "kwargs"]
    body := (.seq (.ifElse (.binop .or (.call "PyTuple_GET_SIZE" [(.var "args")]) (.binop .and (.var "kwargs") (.call "PyDict_GET_SIZE" [(.var "kwargs")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "NoneType takes no arguments")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_object_c_none_new_L2297_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = true → ((callCFuncHeap c_Objects_object_c_none_new_L2297_fn [a_type, a_args, a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c_none_new_L2297_fn [a_type, a_args, a_kwargs] h = (.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = false → (callCFuncRet c_Objects_object_c_none_new_L2297_fn [a_type, a_args, a_kwargs] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_object_c_none_new_L2297_thm : c_Objects_object_c_none_new_L2297_spec := by unfold c_Objects_object_c_none_new_L2297_spec c_Objects_object_c_none_new_L2297_fn; c_wp

/-- Mirror of `Objects/object.c:2307-2310` (`none_bool`). -/
def c_Objects_object_c_none_bool_L2307_fn : CFunc :=
  { name := "none_bool"
    pyFile := "Objects/object.c"
    lineStart := 2307
    lineEnd := 2310
    params := ["v"]
    body := (.ret (.int 0)) }

def c_Objects_object_c_none_bool_L2307_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Objects_object_c_none_bool_L2307_fn [a_v] h = (.int 0)

theorem c_Objects_object_c_none_bool_L2307_thm : c_Objects_object_c_none_bool_L2307_spec := by unfold c_Objects_object_c_none_bool_L2307_spec c_Objects_object_c_none_bool_L2307_fn; c_wp

/-- Mirror of `Objects/object.c:2312-2315` (`none_hash`). -/
def c_Objects_object_c_none_hash_L2312_fn : CFunc :=
  { name := "none_hash"
    pyFile := "Objects/object.c"
    lineStart := 2312
    lineEnd := 2315
    params := ["v"]
    body := (.ret (.int 4238894112)) }

def c_Objects_object_c_none_hash_L2312_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Objects_object_c_none_hash_L2312_fn [a_v] h = (.int 4238894112)

theorem c_Objects_object_c_none_hash_L2312_thm : c_Objects_object_c_none_hash_L2312_spec := by unfold c_Objects_object_c_none_hash_L2312_spec c_Objects_object_c_none_hash_L2312_fn; c_wp

/-- Mirror of `Objects/object.c:2406-2409` (`NotImplemented_repr`). -/
def c_Objects_object_c_NotImplemented_repr_L2406_fn : CFunc :=
  { name := "NotImplemented_repr"
    pyFile := "Objects/object.c"
    lineStart := 2406
    lineEnd := 2409
    params := ["op"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "NotImplemented")])) }

def c_Objects_object_c_NotImplemented_repr_L2406_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_object_c_NotImplemented_repr_L2406_fn [a_op] h = (defaultCEnv "PyUnicode_FromString" [(.str "NotImplemented")] h).1

theorem c_Objects_object_c_NotImplemented_repr_L2406_thm : c_Objects_object_c_NotImplemented_repr_L2406_spec := by unfold c_Objects_object_c_NotImplemented_repr_L2406_spec c_Objects_object_c_NotImplemented_repr_L2406_fn; c_wp

/-- Mirror of `Objects/object.c:2412-2415` (`NotImplemented_reduce`). -/
def c_Objects_object_c_NotImplemented_reduce_L2412_fn : CFunc :=
  { name := "NotImplemented_reduce"
    pyFile := "Objects/object.c"
    lineStart := 2412
    lineEnd := 2415
    params := ["op", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "NotImplemented")])) }

def c_Objects_object_c_NotImplemented_reduce_L2412_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_object_c_NotImplemented_reduce_L2412_fn [a_op, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "NotImplemented")] h).1

theorem c_Objects_object_c_NotImplemented_reduce_L2412_thm : c_Objects_object_c_NotImplemented_reduce_L2412_spec := by unfold c_Objects_object_c_NotImplemented_reduce_L2412_spec c_Objects_object_c_NotImplemented_reduce_L2412_fn; c_wp

/-- Mirror of `Objects/object.c:2423-2430` (`notimplemented_new`). -/
def c_Objects_object_c_notimplemented_new_L2423_fn : CFunc :=
  { name := "notimplemented_new"
    pyFile := "Objects/object.c"
    lineStart := 2423
    lineEnd := 2430
    params := ["type", "args", "kwargs"]
    body := (.seq (.ifElse (.binop .or (.call "PyTuple_GET_SIZE" [(.var "args")]) (.binop .and (.var "kwargs") (.call "PyDict_GET_SIZE" [(.var "kwargs")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "NotImplementedType takes no arguments")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))) }

def c_Objects_object_c_notimplemented_new_L2423_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = true → ((callCFuncHeap c_Objects_object_c_notimplemented_new_L2423_fn [a_type, a_args, a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c_notimplemented_new_L2423_fn [a_type, a_args, a_kwargs] h = (.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = false → (callCFuncRet c_Objects_object_c_notimplemented_new_L2423_fn [a_type, a_args, a_kwargs] h = (evalUnOp .addr .null)))

theorem c_Objects_object_c_notimplemented_new_L2423_thm : c_Objects_object_c_notimplemented_new_L2423_spec := by unfold c_Objects_object_c_notimplemented_new_L2423_spec c_Objects_object_c_notimplemented_new_L2423_fn; c_wp

/-- Mirror of `Objects/object.c:2443-2448` (`notimplemented_bool`). -/
def c_Objects_object_c_notimplemented_bool_L2443_fn : CFunc :=
  { name := "notimplemented_bool"
    pyFile := "Objects/object.c"
    lineStart := 2443
    lineEnd := 2448
    params := ["v"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "NotImplemented should not be used in a boolean context")])) (.ret (.unop .neg (.int 1)))) }

def c_Objects_object_c_notimplemented_bool_L2443_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (callCFuncHeap c_Objects_object_c_notimplemented_bool_L2443_fn [a_v] h).exc.isSome = true ∧
    callCFuncRet c_Objects_object_c_notimplemented_bool_L2443_fn [a_v] h = (evalUnOp .neg (.int 1))

theorem c_Objects_object_c_notimplemented_bool_L2443_thm : c_Objects_object_c_notimplemented_bool_L2443_spec := by unfold c_Objects_object_c_notimplemented_bool_L2443_spec c_Objects_object_c_notimplemented_bool_L2443_fn; c_wp

/-- Mirror of `Objects/object.c:2893-2901` (`PyUnstable_SetImmortal`). -/
def c_Objects_object_c_PyUnstable_SetImmortal_L2893_fn : CFunc :=
  { name := "PyUnstable_SetImmortal"
    pyFile := "Objects/object.c"
    lineStart := 2893
    lineEnd := 2901
    params := ["op"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.unop .not (.call "_PyObject_IsUniquelyReferenced" [(.var "op")])) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_SetImmortal" [(.var "op")])) (.ret (.int 1))))) }

def c_Objects_object_c_PyUnstable_SetImmortal_L2893_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).1) (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).2).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_op] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_object_c_PyUnstable_SetImmortal_L2893_fn [a_op] h = (.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).1) (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).2).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_op] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_op] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_object_c_PyUnstable_SetImmortal_L2893_fn [a_op] h = (.int 1)))

theorem c_Objects_object_c_PyUnstable_SetImmortal_L2893_thm : c_Objects_object_c_PyUnstable_SetImmortal_L2893_spec := by unfold c_Objects_object_c_PyUnstable_SetImmortal_L2893_spec c_Objects_object_c_PyUnstable_SetImmortal_L2893_fn; c_wp

/-- Mirror of `Objects/object.c:3355-3358` (`PyObject_GET_WEAKREFS_LISTPTR`). -/
def c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_fn : CFunc :=
  { name := "PyObject_GET_WEAKREFS_LISTPTR"
    pyFile := "Objects/object.c"
    lineStart := 3355
    lineEnd := 3358
    params := ["op"]
    body := (.ret (.call "_PyObject_GET_WEAKREFS_LISTPTR" [(.var "op")])) }

def c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_fn [a_op] h = (defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [a_op] h).1

theorem c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_thm : c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_spec := by unfold c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_spec c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_fn; c_wp

/-- Mirror of `Objects/object.c:3384-3387` (`Py_Is`). -/
def c_Objects_object_c_Py_Is_L3384_fn : CFunc :=
  { name := "Py_Is"
    pyFile := "Objects/object.c"
    lineStart := 3384
    lineEnd := 3387
    params := ["x", "y"]
    body := (.ret (.binop .eq (.var "x") (.var "y"))) }

def c_Objects_object_c_Py_Is_L3384_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Objects_object_c_Py_Is_L3384_fn [a_x, a_y] h = (evalBinOp .eq a_x a_y)

theorem c_Objects_object_c_Py_Is_L3384_thm : c_Objects_object_c_Py_Is_L3384_spec := by unfold c_Objects_object_c_Py_Is_L3384_spec c_Objects_object_c_Py_Is_L3384_fn; c_wp

/-- Mirror of `Objects/object.c:3389-3392` (`Py_IsNone`). -/
def c_Objects_object_c_Py_IsNone_L3389_fn : CFunc :=
  { name := "Py_IsNone"
    pyFile := "Objects/object.c"
    lineStart := 3389
    lineEnd := 3392
    params := ["x"]
    body := (.ret (.call "Py_Is" [(.var "x"), (.unop .addr (.opaque "Py_None" []))])) }

def c_Objects_object_c_Py_IsNone_L3389_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Objects_object_c_Py_IsNone_L3389_fn [a_x] h = (defaultCEnv "Py_Is" [a_x, (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Objects_object_c_Py_IsNone_L3389_thm : c_Objects_object_c_Py_IsNone_L3389_spec := by unfold c_Objects_object_c_Py_IsNone_L3389_spec c_Objects_object_c_Py_IsNone_L3389_fn; c_wp

/-- Mirror of `Objects/object.c:3394-3397` (`Py_IsTrue`). -/
def c_Objects_object_c_Py_IsTrue_L3394_fn : CFunc :=
  { name := "Py_IsTrue"
    pyFile := "Objects/object.c"
    lineStart := 3394
    lineEnd := 3397
    params := ["x"]
    body := (.ret (.call "Py_Is" [(.var "x"), (.unop .addr (.bool true))])) }

def c_Objects_object_c_Py_IsTrue_L3394_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Objects_object_c_Py_IsTrue_L3394_fn [a_x] h = (defaultCEnv "Py_Is" [a_x, (evalUnOp .addr (.bool true))] h).1

theorem c_Objects_object_c_Py_IsTrue_L3394_thm : c_Objects_object_c_Py_IsTrue_L3394_spec := by unfold c_Objects_object_c_Py_IsTrue_L3394_spec c_Objects_object_c_Py_IsTrue_L3394_fn; c_wp

/-- Mirror of `Objects/object.c:3399-3402` (`Py_IsFalse`). -/
def c_Objects_object_c_Py_IsFalse_L3399_fn : CFunc :=
  { name := "Py_IsFalse"
    pyFile := "Objects/object.c"
    lineStart := 3399
    lineEnd := 3402
    params := ["x"]
    body := (.ret (.call "Py_Is" [(.var "x"), (.unop .addr (.bool false))])) }

def c_Objects_object_c_Py_IsFalse_L3399_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Objects_object_c_Py_IsFalse_L3399_fn [a_x] h = (defaultCEnv "Py_Is" [a_x, (evalUnOp .addr (.bool false))] h).1

theorem c_Objects_object_c_Py_IsFalse_L3399_thm : c_Objects_object_c_Py_IsFalse_L3399_spec := by unfold c_Objects_object_c_Py_IsFalse_L3399_spec c_Objects_object_c_Py_IsFalse_L3399_fn; c_wp

/-- Mirror of `Objects/object.c:3469-3478` (`Py_GetConstant`). -/
def c_Objects_object_c_Py_GetConstant_L3469_fn : CFunc :=
  { name := "Py_GetConstant"
    pyFile := "Objects/object.c"
    lineStart := 3469
    lineEnd := 3478
    params := ["constant_id"]
    body := (.ifElse (.binop .lt (.var "constant_id") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.ret (.index (.var "constants") (.var "constant_id"))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/object.c"), (.int 3475)])) (.ret (.int 0)))) }

def c_Objects_object_c_Py_GetConstant_L3469_spec : Prop :=
  ∀ (h : CHeap) (i_constant_id : Int),
    (((evalBinOp .lt (.int i_constant_id) (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)))).truthy = true → (callCFuncRet c_Objects_object_c_Py_GetConstant_L3469_fn [(.int i_constant_id)] h = (match .null, (.int i_constant_id) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]))) ∧
    (((evalBinOp .lt (.int i_constant_id) (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)))).truthy = false → (callCFuncRet c_Objects_object_c_Py_GetConstant_L3469_fn [(.int i_constant_id)] h = (.int 0)))

theorem c_Objects_object_c_Py_GetConstant_L3469_thm : c_Objects_object_c_Py_GetConstant_L3469_spec := by unfold c_Objects_object_c_Py_GetConstant_L3469_spec c_Objects_object_c_Py_GetConstant_L3469_fn; c_wp

/-- Mirror of `Objects/object.c:3482-3486` (`Py_GetConstantBorrowed`). -/
def c_Objects_object_c_Py_GetConstantBorrowed_L3482_fn : CFunc :=
  { name := "Py_GetConstantBorrowed"
    pyFile := "Objects/object.c"
    lineStart := 3482
    lineEnd := 3486
    params := ["constant_id"]
    body := (.ret (.call "Py_GetConstant" [(.var "constant_id")])) }

def c_Objects_object_c_Py_GetConstantBorrowed_L3482_spec : Prop :=
  ∀ (h : CHeap) (a_constant_id : CVal),
    callCFuncRet c_Objects_object_c_Py_GetConstantBorrowed_L3482_fn [a_constant_id] h = (defaultCEnv "Py_GetConstant" [a_constant_id] h).1

theorem c_Objects_object_c_Py_GetConstantBorrowed_L3482_thm : c_Objects_object_c_Py_GetConstantBorrowed_L3482_spec := by unfold c_Objects_object_c_Py_GetConstantBorrowed_L3482_spec c_Objects_object_c_Py_GetConstantBorrowed_L3482_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-object-c-PyObject-HasAttrString-L1205"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_HasAttrString"]
    statement := "PyObject_HasAttrString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:1205-1216"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_HasAttrString_L1205_spec
    thm := some ``c_Objects_object_c_PyObject_HasAttrString_L1205_thm },
  { id := "c-wp-Objects-object-c-PyObject-DelAttrString-L1246"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_DelAttrString"]
    statement := "PyObject_DelAttrString satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:1246-1249"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_DelAttrString_L1246_spec
    thm := some ``c_Objects_object_c_PyObject_DelAttrString_L1246_thm },
  { id := "c-wp-Objects-object-c-PyObject-GetAttrId-L1269"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_GetAttrId"]
    statement := "_PyObject_GetAttrId satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:1269-1280"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_GetAttrId_L1269_spec
    thm := some ``c_Objects_object_c__PyObject_GetAttrId_L1269_thm },
  { id := "c-wp-Objects-object-c-PyObject-HasAttrWithError-L1486"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_HasAttrWithError"]
    statement := "PyObject_HasAttrWithError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:1486-1492"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_HasAttrWithError_L1486_spec
    thm := some ``c_Objects_object_c_PyObject_HasAttrWithError_L1486_thm },
  { id := "c-wp-Objects-object-c-PyObject-HasAttr-L1495"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_HasAttr"]
    statement := "PyObject_HasAttr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:1495-1506"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_HasAttr_L1495_spec
    thm := some ``c_Objects_object_c_PyObject_HasAttr_L1495_thm },
  { id := "c-wp-Objects-object-c-PyObject-DelAttr-L1568"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_DelAttr"]
    statement := "PyObject_DelAttr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:1568-1571"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_DelAttr_L1568_spec
    thm := some ``c_Objects_object_c_PyObject_DelAttr_L1568_thm },
  { id := "c-wp-Objects-object-c-PyObject-SelfIter-L1626"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_SelfIter"]
    statement := "PyObject_SelfIter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:1626-1629"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_SelfIter_L1626_spec
    thm := some ``c_Objects_object_c_PyObject_SelfIter_L1626_thm },
  { id := "c-wp-Objects-object-c-PyObject-NextNotImplemented-L1637"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_NextNotImplemented"]
    statement := "_PyObject_NextNotImplemented satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/object.c:1637-1643"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_NextNotImplemented_L1637_spec
    thm := some ``c_Objects_object_c__PyObject_NextNotImplemented_L1637_thm },
  { id := "c-wp-Objects-object-c-PyObject-GenericGetAttr-L2011"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericGetAttr"]
    statement := "PyObject_GenericGetAttr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2011-2014"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GenericGetAttr_L2011_spec
    thm := some ``c_Objects_object_c_PyObject_GenericGetAttr_L2011_thm },
  { id := "c-wp-Objects-object-c-PyObject-GenericSetAttr-L2119"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericSetAttr"]
    statement := "PyObject_GenericSetAttr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2119-2122"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GenericSetAttr_L2119_spec
    thm := some ``c_Objects_object_c_PyObject_GenericSetAttr_L2119_thm },
  { id := "c-wp-Objects-object-c-PyObject-GenericSetDict-L2125"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericSetDict"]
    statement := "PyObject_GenericSetDict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2125-2132"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GenericSetDict_L2125_spec
    thm := some ``c_Objects_object_c_PyObject_GenericSetDict_L2125_thm },
  { id := "c-wp-Objects-object-c-PyObject-Not-L2167"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Not"]
    statement := "PyObject_Not satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2167-2174"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Not_L2167_spec
    thm := some ``c_Objects_object_c_PyObject_Not_L2167_thm },
  { id := "c-wp-Objects-object-c-PyCallable-Check-L2179"
    pyFile := "Objects/object.c"
    pyFns := ["PyCallable_Check"]
    statement := "PyCallable_Check satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2179-2184"
    status := .proven
    prop := ``c_Objects_object_c_PyCallable_Check_L2179_spec
    thm := some ``c_Objects_object_c_PyCallable_Check_L2179_thm },
  { id := "c-wp-Objects-object-c-none-repr-L2281"
    pyFile := "Objects/object.c"
    pyFns := ["none_repr"]
    statement := "none_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2281-2284"
    status := .proven
    prop := ``c_Objects_object_c_none_repr_L2281_spec
    thm := some ``c_Objects_object_c_none_repr_L2281_thm },
  { id := "c-wp-Objects-object-c-none-new-L2297"
    pyFile := "Objects/object.c"
    pyFns := ["none_new"]
    statement := "none_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2297-2304"
    status := .proven
    prop := ``c_Objects_object_c_none_new_L2297_spec
    thm := some ``c_Objects_object_c_none_new_L2297_thm },
  { id := "c-wp-Objects-object-c-none-bool-L2307"
    pyFile := "Objects/object.c"
    pyFns := ["none_bool"]
    statement := "none_bool satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2307-2310"
    status := .proven
    prop := ``c_Objects_object_c_none_bool_L2307_spec
    thm := some ``c_Objects_object_c_none_bool_L2307_thm },
  { id := "c-wp-Objects-object-c-none-hash-L2312"
    pyFile := "Objects/object.c"
    pyFns := ["none_hash"]
    statement := "none_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2312-2315"
    status := .proven
    prop := ``c_Objects_object_c_none_hash_L2312_spec
    thm := some ``c_Objects_object_c_none_hash_L2312_thm },
  { id := "c-wp-Objects-object-c-NotImplemented-repr-L2406"
    pyFile := "Objects/object.c"
    pyFns := ["NotImplemented_repr"]
    statement := "NotImplemented_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2406-2409"
    status := .proven
    prop := ``c_Objects_object_c_NotImplemented_repr_L2406_spec
    thm := some ``c_Objects_object_c_NotImplemented_repr_L2406_thm },
  { id := "c-wp-Objects-object-c-NotImplemented-reduce-L2412"
    pyFile := "Objects/object.c"
    pyFns := ["NotImplemented_reduce"]
    statement := "NotImplemented_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2412-2415"
    status := .proven
    prop := ``c_Objects_object_c_NotImplemented_reduce_L2412_spec
    thm := some ``c_Objects_object_c_NotImplemented_reduce_L2412_thm },
  { id := "c-wp-Objects-object-c-notimplemented-new-L2423"
    pyFile := "Objects/object.c"
    pyFns := ["notimplemented_new"]
    statement := "notimplemented_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2423-2430"
    status := .proven
    prop := ``c_Objects_object_c_notimplemented_new_L2423_spec
    thm := some ``c_Objects_object_c_notimplemented_new_L2423_thm },
  { id := "c-wp-Objects-object-c-notimplemented-bool-L2443"
    pyFile := "Objects/object.c"
    pyFns := ["notimplemented_bool"]
    statement := "notimplemented_bool satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/object.c:2443-2448"
    status := .proven
    prop := ``c_Objects_object_c_notimplemented_bool_L2443_spec
    thm := some ``c_Objects_object_c_notimplemented_bool_L2443_thm },
  { id := "c-wp-Objects-object-c-PyUnstable-SetImmortal-L2893"
    pyFile := "Objects/object.c"
    pyFns := ["PyUnstable_SetImmortal"]
    statement := "PyUnstable_SetImmortal satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:2893-2901"
    status := .proven
    prop := ``c_Objects_object_c_PyUnstable_SetImmortal_L2893_spec
    thm := some ``c_Objects_object_c_PyUnstable_SetImmortal_L2893_thm },
  { id := "c-wp-Objects-object-c-PyObject-GET-WEAKREFS-LISTPTR-L3355"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GET_WEAKREFS_LISTPTR"]
    statement := "PyObject_GET_WEAKREFS_LISTPTR satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3355-3358"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_spec
    thm := some ``c_Objects_object_c_PyObject_GET_WEAKREFS_LISTPTR_L3355_thm },
  { id := "c-wp-Objects-object-c-Py-Is-L3384"
    pyFile := "Objects/object.c"
    pyFns := ["Py_Is"]
    statement := "Py_Is satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3384-3387"
    status := .proven
    prop := ``c_Objects_object_c_Py_Is_L3384_spec
    thm := some ``c_Objects_object_c_Py_Is_L3384_thm },
  { id := "c-wp-Objects-object-c-Py-IsNone-L3389"
    pyFile := "Objects/object.c"
    pyFns := ["Py_IsNone"]
    statement := "Py_IsNone satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3389-3392"
    status := .proven
    prop := ``c_Objects_object_c_Py_IsNone_L3389_spec
    thm := some ``c_Objects_object_c_Py_IsNone_L3389_thm },
  { id := "c-wp-Objects-object-c-Py-IsTrue-L3394"
    pyFile := "Objects/object.c"
    pyFns := ["Py_IsTrue"]
    statement := "Py_IsTrue satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3394-3397"
    status := .proven
    prop := ``c_Objects_object_c_Py_IsTrue_L3394_spec
    thm := some ``c_Objects_object_c_Py_IsTrue_L3394_thm },
  { id := "c-wp-Objects-object-c-Py-IsFalse-L3399"
    pyFile := "Objects/object.c"
    pyFns := ["Py_IsFalse"]
    statement := "Py_IsFalse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3399-3402"
    status := .proven
    prop := ``c_Objects_object_c_Py_IsFalse_L3399_spec
    thm := some ``c_Objects_object_c_Py_IsFalse_L3399_thm },
  { id := "c-wp-Objects-object-c-Py-GetConstant-L3469"
    pyFile := "Objects/object.c"
    pyFns := ["Py_GetConstant"]
    statement := "Py_GetConstant satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:3469-3478"
    status := .proven
    prop := ``c_Objects_object_c_Py_GetConstant_L3469_spec
    thm := some ``c_Objects_object_c_Py_GetConstant_L3469_thm },
  { id := "c-wp-Objects-object-c-Py-GetConstantBorrowed-L3482"
    pyFile := "Objects/object.c"
    pyFns := ["Py_GetConstantBorrowed"]
    statement := "Py_GetConstantBorrowed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:3482-3486"
    status := .proven
    prop := ``c_Objects_object_c_Py_GetConstantBorrowed_L3482_spec
    thm := some ``c_Objects_object_c_Py_GetConstantBorrowed_L3482_thm }
]

end PyLean.CWP.CWave7g
