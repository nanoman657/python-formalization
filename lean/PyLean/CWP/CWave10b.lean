import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave10b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/abstract.c:2255-2258` (`PySequence_In`). -/
def c_Objects_abstract_c_PySequence_In_L2255_fn : CFunc :=
  { name := "PySequence_In"
    pyFile := "Objects/abstract.c"
    lineStart := 2255
    lineEnd := 2258
    params := ["w", "v"]
    body := (.ret (.call "PySequence_Contains" [(.var "w"), (.var "v")])) }

def c_Objects_abstract_c_PySequence_In_L2255_spec : Prop :=
  ∀ (h : CHeap) (a_w : CVal) (a_v : CVal),
    callCFuncRet c_Objects_abstract_c_PySequence_In_L2255_fn [a_w, a_v] h = (defaultCEnv "PySequence_Contains" [a_w, a_v] h).1

theorem c_Objects_abstract_c_PySequence_In_L2255_thm : c_Objects_abstract_c_PySequence_In_L2255_spec := by unfold c_Objects_abstract_c_PySequence_In_L2255_spec c_Objects_abstract_c_PySequence_In_L2255_fn; c_wp

/-- Mirror of `Objects/abstract.c:2261-2264` (`PySequence_Index`). -/
def c_Objects_abstract_c_PySequence_Index_L2261_fn : CFunc :=
  { name := "PySequence_Index"
    pyFile := "Objects/abstract.c"
    lineStart := 2261
    lineEnd := 2264
    params := ["s", "o"]
    body := (.ret (.call "_PySequence_IterSearch" [(.var "s"), (.var "o"), (.int 2)])) }

def c_Objects_abstract_c_PySequence_Index_L2261_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_o : CVal),
    callCFuncRet c_Objects_abstract_c_PySequence_Index_L2261_fn [a_s, a_o] h = (defaultCEnv "_PySequence_IterSearch" [a_s, a_o, (.int 2)] h).1

theorem c_Objects_abstract_c_PySequence_Index_L2261_thm : c_Objects_abstract_c_PySequence_Index_L2261_spec := by unfold c_Objects_abstract_c_PySequence_Index_L2261_spec c_Objects_abstract_c_PySequence_Index_L2261_fn; c_wp

/-- Mirror of `Objects/abstract.c:2269-2273` (`PyMapping_Check`). -/
def c_Objects_abstract_c_PyMapping_Check_L2269_fn : CFunc :=
  { name := "PyMapping_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 2269
    lineEnd := 2273
    params := ["o"]
    body := (.ret (.binop .and (.binop .and (.var "o") (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping")) (.field (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping") "mp_subscript"))) }

def c_Objects_abstract_c_PyMapping_Check_L2269_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (callCFuncHeap c_Objects_abstract_c_PyMapping_Check_L2269_fn [a_o] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).2).fields ∧
    (callCFuncHeap c_Objects_abstract_c_PyMapping_Check_L2269_fn [a_o] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).2).exc

theorem c_Objects_abstract_c_PyMapping_Check_L2269_thm : c_Objects_abstract_c_PyMapping_Check_L2269_spec := by unfold c_Objects_abstract_c_PyMapping_Check_L2269_spec c_Objects_abstract_c_PyMapping_Check_L2269_fn; c_wp

/-- Mirror of `Objects/abstract.c:2308-2322` (`PyMapping_GetItemString`). -/
def c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn : CFunc :=
  { name := "PyMapping_GetItemString"
    pyFile := "Objects/abstract.c"
    lineStart := 2308
    lineEnd := 2322
    params := ["o", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.callAssign "okey" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "okey") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "r" "PyObject_GetItem" [(.var "o"), (.var "okey")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "okey")])) (.ret (.var "r"))))))) }

def c_Objects_abstract_c_PyMapping_GetItemString_L2308_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal),
    (((evalBinOp .eq a_key (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn [a_o, a_key] h = (defaultCEnv "null_error" [] h).1)) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn [a_o, a_key] h = (.int 0))) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn [a_o, a_key] h = (defaultCEnv "PyObject_GetItem" [a_o, (defaultCEnv "PyUnicode_FromString" [a_key] h).1] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_abstract_c_PyMapping_GetItemString_L2308_thm : c_Objects_abstract_c_PyMapping_GetItemString_L2308_spec := by unfold c_Objects_abstract_c_PyMapping_GetItemString_L2308_spec c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn; c_wp

/-- Mirror of `Objects/abstract.c:2325-2340` (`PyMapping_GetOptionalItemString`). -/
def c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn : CFunc :=
  { name := "PyMapping_GetOptionalItemString"
    pyFile := "Objects/abstract.c"
    lineStart := 2325
    lineEnd := 2340
    params := ["obj", "key", "result"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "okey" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "okey") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "obj"), (.var "okey"), (.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "okey")])) (.ret (.var "rc"))))))) }

def c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal) (a_result : CVal),
    (((evalBinOp .eq a_key (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn [a_obj, a_key, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn [a_obj, a_key, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn [a_obj, a_key, a_result] h = (defaultCEnv "PyMapping_GetOptionalItem" [a_obj, (defaultCEnv "PyUnicode_FromString" [a_key] h).1, a_result] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_thm : c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_spec := by unfold c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_spec c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn; c_wp

/-- Mirror of `Objects/abstract.c:2343-2359` (`PyMapping_SetItemString`). -/
def c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn : CFunc :=
  { name := "PyMapping_SetItemString"
    pyFile := "Objects/abstract.c"
    lineStart := 2343
    lineEnd := 2359
    params := ["o", "key", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "okey" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "okey") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "r" "PyObject_SetItem" [(.var "o"), (.var "okey"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "okey")])) (.ret (.var "r"))))))) }

def c_Objects_abstract_c_PyMapping_SetItemString_L2343_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .eq a_key (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn [a_o, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn [a_o, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_key (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn [a_o, a_key, a_value] h = (defaultCEnv "PyObject_SetItem" [a_o, (defaultCEnv "PyUnicode_FromString" [a_key] h).1, a_value] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_abstract_c_PyMapping_SetItemString_L2343_thm : c_Objects_abstract_c_PyMapping_SetItemString_L2343_spec := by unfold c_Objects_abstract_c_PyMapping_SetItemString_L2343_spec c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn; c_wp

/-- Mirror of `Objects/abstract.c:2362-2368` (`PyMapping_HasKeyStringWithError`). -/
def c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_fn : CFunc :=
  { name := "PyMapping_HasKeyStringWithError"
    pyFile := "Objects/abstract.c"
    lineStart := 2362
    lineEnd := 2368
    params := ["obj", "key"]
    body := (.seq (.callAssign "rc" "PyMapping_GetOptionalItemString" [(.var "obj"), (.var "key"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "rc")))) }

def c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal),
    callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_fn [a_obj, a_key] h = (defaultCEnv "PyMapping_GetOptionalItemString" [a_obj, a_key, (evalUnOp .addr .null)] h).1

theorem c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_thm : c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_spec := by unfold c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_spec c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_fn; c_wp

/-- Mirror of `Objects/abstract.c:2371-2377` (`PyMapping_HasKeyWithError`). -/
def c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_fn : CFunc :=
  { name := "PyMapping_HasKeyWithError"
    pyFile := "Objects/abstract.c"
    lineStart := 2371
    lineEnd := 2377
    params := ["obj", "key"]
    body := (.seq (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "obj"), (.var "key"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "rc")))) }

def c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal),
    callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_fn [a_obj, a_key] h = (defaultCEnv "PyMapping_GetOptionalItem" [a_obj, a_key, (evalUnOp .addr .null)] h).1

theorem c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_thm : c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_spec := by unfold c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_spec c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_fn; c_wp

/-- Mirror of `Objects/abstract.c:2380-2402` (`PyMapping_HasKeyString`). -/
def c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn : CFunc :=
  { name := "PyMapping_HasKeyString"
    pyFile := "Objects/abstract.c"
    lineStart := 2380
    lineEnd := 2402
    params := ["obj", "key"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.assignLocal "rc" (.unop .neg (.int 1)))) (.callAssign "rc" "PyMapping_GetOptionalItemString" [(.var "obj"), (.var "key"), (.unop .addr (.var "value"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyMapping_HasKeyString(); consider using PyMapping_HasKeySt")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.ret (.var "rc"))))) }

def c_Objects_abstract_c_PyMapping_HasKeyString_L2380_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal),
    (((evalBinOp .eq a_obj (.int 0))).truthy = true → ((evalBinOp .lt (evalUnOp .neg (.int 1)) (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn [a_obj, a_key] h = (.int 0))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = true → ((evalBinOp .lt (evalUnOp .neg (.int 1)) (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn [a_obj, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyMapping_GetOptionalItemString" [a_obj, a_key, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn [a_obj, a_key] h = (.int 0))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyMapping_GetOptionalItemString" [a_obj, a_key, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn [a_obj, a_key] h = (defaultCEnv "PyMapping_GetOptionalItemString" [a_obj, a_key, (evalUnOp .addr .null)] h).1))

theorem c_Objects_abstract_c_PyMapping_HasKeyString_L2380_thm : c_Objects_abstract_c_PyMapping_HasKeyString_L2380_spec := by unfold c_Objects_abstract_c_PyMapping_HasKeyString_L2380_spec c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn; c_wp

/-- Mirror of `Objects/abstract.c:2405-2427` (`PyMapping_HasKey`). -/
def c_Objects_abstract_c_PyMapping_HasKey_L2405_fn : CFunc :=
  { name := "PyMapping_HasKey"
    pyFile := "Objects/abstract.c"
    lineStart := 2405
    lineEnd := 2427
    params := ["obj", "key"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "key") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.assignLocal "rc" (.unop .neg (.int 1)))) (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "obj"), (.var "key"), (.unop .addr (.var "value"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyMapping_HasKey(); consider using PyMapping_HasKeyWithErro")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.ret (.var "rc"))))) }

def c_Objects_abstract_c_PyMapping_HasKey_L2405_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = true → ((evalBinOp .lt (evalUnOp .neg (.int 1)) (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKey_L2405_fn [a_obj, a_key] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = true → ((evalBinOp .lt (evalUnOp .neg (.int 1)) (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKey_L2405_fn [a_obj, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyMapping_GetOptionalItem" [a_obj, a_key, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKey_L2405_fn [a_obj, a_key] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyMapping_GetOptionalItem" [a_obj, a_key, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_HasKey_L2405_fn [a_obj, a_key] h = (defaultCEnv "PyMapping_GetOptionalItem" [a_obj, a_key, (evalUnOp .addr .null)] h).1))

theorem c_Objects_abstract_c_PyMapping_HasKey_L2405_thm : c_Objects_abstract_c_PyMapping_HasKey_L2405_spec := by unfold c_Objects_abstract_c_PyMapping_HasKey_L2405_spec c_Objects_abstract_c_PyMapping_HasKey_L2405_fn; c_wp

/-- Mirror of `Objects/abstract.c:2704-2708` (`PyObject_IsInstance`). -/
def c_Objects_abstract_c_PyObject_IsInstance_L2704_fn : CFunc :=
  { name := "PyObject_IsInstance"
    pyFile := "Objects/abstract.c"
    lineStart := 2704
    lineEnd := 2708
    params := ["inst", "cls"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "object_recursive_isinstance" [(.var "tstate"), (.var "inst"), (.var "cls")]))) }

def c_Objects_abstract_c_PyObject_IsInstance_L2704_spec : Prop :=
  ∀ (h : CHeap) (a_inst : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_abstract_c_PyObject_IsInstance_L2704_fn [a_inst, a_cls] h = (defaultCEnv "object_recursive_isinstance" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_inst, a_cls] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_abstract_c_PyObject_IsInstance_L2704_thm : c_Objects_abstract_c_PyObject_IsInstance_L2704_spec := by unfold c_Objects_abstract_c_PyObject_IsInstance_L2704_spec c_Objects_abstract_c_PyObject_IsInstance_L2704_fn; c_wp

/-- Mirror of `Objects/abstract.c:2792-2796` (`PyObject_IsSubclass`). -/
def c_Objects_abstract_c_PyObject_IsSubclass_L2792_fn : CFunc :=
  { name := "PyObject_IsSubclass"
    pyFile := "Objects/abstract.c"
    lineStart := 2792
    lineEnd := 2796
    params := ["derived", "cls"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "object_issubclass" [(.var "tstate"), (.var "derived"), (.var "cls")]))) }

def c_Objects_abstract_c_PyObject_IsSubclass_L2792_spec : Prop :=
  ∀ (h : CHeap) (a_derived : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_abstract_c_PyObject_IsSubclass_L2792_fn [a_derived, a_cls] h = (defaultCEnv "object_issubclass" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_derived, a_cls] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_abstract_c_PyObject_IsSubclass_L2792_thm : c_Objects_abstract_c_PyObject_IsSubclass_L2792_spec := by unfold c_Objects_abstract_c_PyObject_IsSubclass_L2792_spec c_Objects_abstract_c_PyObject_IsSubclass_L2792_fn; c_wp

/-- Mirror of `Objects/abstract.c:2800-2803` (`_PyObject_RealIsInstance`). -/
def c_Objects_abstract_c__PyObject_RealIsInstance_L2800_fn : CFunc :=
  { name := "_PyObject_RealIsInstance"
    pyFile := "Objects/abstract.c"
    lineStart := 2800
    lineEnd := 2803
    params := ["inst", "cls"]
    body := (.ret (.call "object_isinstance" [(.var "inst"), (.var "cls")])) }

def c_Objects_abstract_c__PyObject_RealIsInstance_L2800_spec : Prop :=
  ∀ (h : CHeap) (a_inst : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_abstract_c__PyObject_RealIsInstance_L2800_fn [a_inst, a_cls] h = (defaultCEnv "object_isinstance" [a_inst, a_cls] h).1

theorem c_Objects_abstract_c__PyObject_RealIsInstance_L2800_thm : c_Objects_abstract_c__PyObject_RealIsInstance_L2800_spec := by unfold c_Objects_abstract_c__PyObject_RealIsInstance_L2800_spec c_Objects_abstract_c__PyObject_RealIsInstance_L2800_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:87-93` (`_io__TextIOBase_read_impl`). -/
def c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_fn : CFunc :=
  { name := "_io__TextIOBase_read_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 87
    lineEnd := 93
    params := ["self", "cls", "_unused_size"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "_unsupported" [(.var "state"), (.str "read")]))) }

def c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_size : CVal),
    callCFuncRet c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_fn [a_self, a_cls, a__unused_size] h = (defaultCEnv "_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "read")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_thm : c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_spec := by unfold c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_spec c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:108-114` (`_io__TextIOBase_readline_impl`). -/
def c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_fn : CFunc :=
  { name := "_io__TextIOBase_readline_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 108
    lineEnd := 114
    params := ["self", "cls", "_unused_size"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "_unsupported" [(.var "state"), (.str "readline")]))) }

def c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_size : CVal),
    callCFuncRet c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_fn [a_self, a_cls, a__unused_size] h = (defaultCEnv "_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "readline")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_thm : c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_spec := by unfold c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_spec c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:129-135` (`_io__TextIOBase_write_impl`). -/
def c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_fn : CFunc :=
  { name := "_io__TextIOBase_write_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 129
    lineEnd := 135
    params := ["self", "cls", "_unused_s"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "_unsupported" [(.var "state"), (.str "write")]))) }

def c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_s : CVal),
    callCFuncRet c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_fn [a_self, a_cls, a__unused_s] h = (defaultCEnv "_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "write")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_thm : c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_spec := by unfold c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_spec c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:165-169` (`_io__TextIOBase_newlines_get_impl`). -/
def c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_fn : CFunc :=
  { name := "_io__TextIOBase_newlines_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 165
    lineEnd := 169
    params := ["self"]
    body := (.ret (.call "__cwp_Py_None" [])) }

def c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_fn [a_self] h = (.opaque "Py_None" [])

theorem c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_thm : c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_spec := by unfold c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_spec c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:529-534` (`_io_IncrementalNewlineDecoder_decode_impl`). -/
def c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_fn : CFunc :=
  { name := "_io_IncrementalNewlineDecoder_decode_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 529
    lineEnd := 534
    params := ["self", "input", "final"]
    body := (.ret (.call "_PyIncrementalNewlineDecoder_decode" [(.var "self"), (.var "input"), (.var "final")])) }

def c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_input : CVal) (a_final : CVal),
    callCFuncRet c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_fn [a_self, a_input, a_final] h = (defaultCEnv "_PyIncrementalNewlineDecoder_decode" [a_self, a_input, a_final] h).1

theorem c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_thm : c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_spec := by unfold c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_spec c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:740-758` (`buffer_access_safe`). -/
def c_Modules__io_textio_c_buffer_access_safe_L740_fn : CFunc :=
  { name := "buffer_access_safe"
    pyFile := "Modules/_io/textio.c"
    lineStart := 740
    lineEnd := 758
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "buffer") (.int 0)) (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")]))) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "buffer")]))) }

def c_Modules__io_textio_c_buffer_access_safe_L740_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "buffer") (.int 0))).truthy = true → ((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c_buffer_access_safe_L740_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c_buffer_access_safe_L740_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "buffer") (.int 0))).truthy = true → ((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((callCFuncHeap c_Modules__io_textio_c_buffer_access_safe_L740_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c_buffer_access_safe_L740_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "buffer") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_buffer_access_safe_L740_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "buffer")] h).1))

theorem c_Modules__io_textio_c_buffer_access_safe_L740_thm : c_Modules__io_textio_c_buffer_access_safe_L740_spec := by unfold c_Modules__io_textio_c_buffer_access_safe_L740_spec c_Modules__io_textio_c_buffer_access_safe_L740_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:761-771` (`buffer_getattr`). -/
def c_Modules__io_textio_c_buffer_getattr_L761_fn : CFunc :=
  { name := "buffer_getattr"
    pyFile := "Modules/_io/textio.c"
    lineStart := 761
    lineEnd := 771
    params := ["self", "attr_name"]
    body := (.seq (.callAssign "buffer" "buffer_access_safe" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_GetAttr" [(.var "buffer"), (.var "attr_name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) (.ret (.var "res")))))) }

def c_Modules__io_textio_c_buffer_getattr_L761_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr_name : CVal),
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_buffer_getattr_L761_fn [a_self, a_attr_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_buffer_getattr_L761_fn [a_self, a_attr_name] h = (defaultCEnv "PyObject_GetAttr" [(defaultCEnv "buffer_access_safe" [a_self] h).1, a_attr_name] (defaultCEnv "buffer_access_safe" [a_self] h).2).1))

theorem c_Modules__io_textio_c_buffer_getattr_L761_thm : c_Modules__io_textio_c_buffer_getattr_L761_spec := by unfold c_Modules__io_textio_c_buffer_getattr_L761_spec c_Modules__io_textio_c_buffer_getattr_L761_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:774-784` (`buffer_callmethod_noargs`). -/
def c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn : CFunc :=
  { name := "buffer_callmethod_noargs"
    pyFile := "Modules/_io/textio.c"
    lineStart := 774
    lineEnd := 784
    params := ["self", "name"]
    body := (.seq (.callAssign "buffer" "buffer_access_safe" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.var "buffer"), (.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) (.ret (.var "res")))))) }

def c_Modules__io_textio_c_buffer_callmethod_noargs_L774_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn [a_self, a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn [a_self, a_name] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(defaultCEnv "buffer_access_safe" [a_self] h).1, a_name] (defaultCEnv "buffer_access_safe" [a_self] h).2).1))

theorem c_Modules__io_textio_c_buffer_callmethod_noargs_L774_thm : c_Modules__io_textio_c_buffer_callmethod_noargs_L774_spec := by unfold c_Modules__io_textio_c_buffer_callmethod_noargs_L774_spec c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:787-797` (`buffer_callmethod_onearg`). -/
def c_Modules__io_textio_c_buffer_callmethod_onearg_L787_fn : CFunc :=
  { name := "buffer_callmethod_onearg"
    pyFile := "Modules/_io/textio.c"
    lineStart := 787
    lineEnd := 797
    params := ["self", "name", "arg"]
    body := (.seq (.callAssign "buffer" "buffer_access_safe" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.var "buffer"), (.var "name"), (.var "arg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) (.ret (.var "res")))))) }

def c_Modules__io_textio_c_buffer_callmethod_onearg_L787_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal) (a_arg : CVal),
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_buffer_callmethod_onearg_L787_fn [a_self, a_name, a_arg] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "buffer_access_safe" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_buffer_callmethod_onearg_L787_fn [a_self, a_name, a_arg] h = (defaultCEnv "PyObject_CallMethodOneArg" [(defaultCEnv "buffer_access_safe" [a_self] h).1, a_name, a_arg] (defaultCEnv "buffer_access_safe" [a_self] h).2).1))

theorem c_Modules__io_textio_c_buffer_callmethod_onearg_L787_thm : c_Modules__io_textio_c_buffer_callmethod_onearg_L787_spec := by unfold c_Modules__io_textio_c_buffer_callmethod_onearg_L787_spec c_Modules__io_textio_c_buffer_callmethod_onearg_L787_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:806-810` (`ascii_encode`). -/
def c_Modules__io_textio_c_ascii_encode_L806_fn : CFunc :=
  { name := "ascii_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 806
    lineEnd := 810
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_AsASCIIString" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")])]))) }

def c_Modules__io_textio_c_ascii_encode_L806_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_ascii_encode_L806_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_AsASCIIString" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_ascii_encode_L806_thm : c_Modules__io_textio_c_ascii_encode_L806_spec := by unfold c_Modules__io_textio_c_ascii_encode_L806_spec c_Modules__io_textio_c_ascii_encode_L806_fn; c_wp

/-- Mirror of `Objects/abstract.c:2806-2809` (`_PyObject_RealIsSubclass`). -/
def c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_fn : CFunc :=
  { name := "_PyObject_RealIsSubclass"
    pyFile := "Objects/abstract.c"
    lineStart := 2806
    lineEnd := 2809
    params := ["derived", "cls"]
    body := (.ret (.call "recursive_issubclass" [(.var "derived"), (.var "cls")])) }

def c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_spec : Prop :=
  ∀ (h : CHeap) (a_derived : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_fn [a_derived, a_cls] h = (defaultCEnv "recursive_issubclass" [a_derived, a_cls] h).1

theorem c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_thm : c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_spec := by unfold c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_spec c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_fn; c_wp

/-- Mirror of `Objects/abstract.c:2856-2861` (`PyIter_Check`). -/
def c_Objects_abstract_c_PyIter_Check_L2856_fn : CFunc :=
  { name := "PyIter_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 2856
    lineEnd := 2861
    params := ["obj"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.ret (.binop .and (.binop .ne (.field (.var "tp") "tp_iternext") (.int 0)) (.binop .ne (.field (.var "tp") "tp_iternext") (.unop .addr (.var "_PyObject_NextNotImplemented")))))) }

def c_Objects_abstract_c_PyIter_Check_L2856_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_abstract_c_PyIter_Check_L2856_fn [a_obj] h = (evalBinOp .and (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2.fields o "tp_iternext" | v => CVal.opaque "field:tp_iternext" [v]) (.int 0)) (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2.fields o "tp_iternext" | v => CVal.opaque "field:tp_iternext" [v]) (evalUnOp .addr .null)))

theorem c_Objects_abstract_c_PyIter_Check_L2856_thm : c_Objects_abstract_c_PyIter_Check_L2856_spec := by unfold c_Objects_abstract_c_PyIter_Check_L2856_spec c_Objects_abstract_c_PyIter_Check_L2856_fn; c_wp

/-- Mirror of `Objects/abstract.c:2864-2870` (`PyAIter_Check`). -/
def c_Objects_abstract_c_PyAIter_Check_L2864_fn : CFunc :=
  { name := "PyAIter_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 2864
    lineEnd := 2870
    params := ["obj"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.ret (.binop .and (.binop .and (.binop .ne (.field (.var "tp") "tp_as_async") (.int 0)) (.binop .ne (.field (.field (.var "tp") "tp_as_async") "am_anext") (.int 0))) (.binop .ne (.field (.field (.var "tp") "tp_as_async") "am_anext") (.unop .addr (.var "_PyObject_NextNotImplemented")))))) }

def c_Objects_abstract_c_PyAIter_Check_L2864_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (callCFuncHeap c_Objects_abstract_c_PyAIter_Check_L2864_fn [a_obj] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).fields ∧
    (callCFuncHeap c_Objects_abstract_c_PyAIter_Check_L2864_fn [a_obj] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).exc

theorem c_Objects_abstract_c_PyAIter_Check_L2864_thm : c_Objects_abstract_c_PyAIter_Check_L2864_spec := by unfold c_Objects_abstract_c_PyAIter_Check_L2864_spec c_Objects_abstract_c_PyAIter_Check_L2864_fn; c_wp

/-- Mirror of `Objects/abstract.c:2956-2961` (`_PyIter_Send`). -/
def c_Objects_abstract_c__PyIter_Send_L2956_fn : CFunc :=
  { name := "_PyIter_Send"
    pyFile := "Objects/abstract.c"
    lineStart := 2956
    lineEnd := 2961
    params := ["iter", "arg"]
    body := (.seq (.assignField (.var "pair") "kind" (.call "PyIter_Send" [(.var "iter"), (.var "arg"), (.unop .addr (.field (.var "pair") "object"))])) (.ret (.var "pair"))) }

def c_Objects_abstract_c__PyIter_Send_L2956_spec : Prop :=
  ∀ (h : CHeap) (a_iter : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_abstract_c__PyIter_Send_L2956_fn [a_iter, a_arg] h = .null

theorem c_Objects_abstract_c__PyIter_Send_L2956_thm : c_Objects_abstract_c__PyIter_Send_L2956_spec := by unfold c_Objects_abstract_c__PyIter_Send_L2956_spec c_Objects_abstract_c__PyIter_Send_L2956_fn; c_wp

/-- Mirror of `Python/hamt.c:395-427` (`hamt_hash`). -/
def c_Python_hamt_c_hamt_hash_L395_fn : CFunc :=
  { name := "hamt_hash"
    pyFile := "Python/hamt.c"
    lineStart := 395
    lineEnd := 427
    params := ["o"]
    body := (.seq (.callAssign "hash" "PyObject_Hash" [(.var "o")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "xored" (.binop .bxor (.binop .band (.var "hash") (.int 4294967295)) (.binop .shr (.var "hash") (.int 32)))) (.ret (.ite (.binop .eq (.var "xored") (.unop .neg (.int 1))) (.unop .neg (.int 2)) (.var "xored")))))) }

def c_Python_hamt_c_hamt_hash_L395_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_o] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_hash_L395_fn [a_o] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_o] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_hash_L395_fn [a_o] h = (if ((evalBinOp .eq (evalBinOp .bxor (evalBinOp .band (defaultCEnv "PyObject_Hash" [a_o] h).1 (.int 4294967295)) (evalBinOp .shr (defaultCEnv "PyObject_Hash" [a_o] h).1 (.int 32))) (evalUnOp .neg (.int 1)))).truthy then (evalUnOp .neg (.int 2)) else (evalBinOp .bxor (evalBinOp .band (defaultCEnv "PyObject_Hash" [a_o] h).1 (.int 4294967295)) (evalBinOp .shr (defaultCEnv "PyObject_Hash" [a_o] h).1 (.int 32))))))

theorem c_Python_hamt_c_hamt_hash_L395_thm : c_Python_hamt_c_hamt_hash_L395_spec := by unfold c_Python_hamt_c_hamt_hash_L395_spec c_Python_hamt_c_hamt_hash_L395_fn; c_wp

/-- Mirror of `Python/hamt.c:430-433` (`hamt_mask`). -/
def c_Python_hamt_c_hamt_mask_L430_fn : CFunc :=
  { name := "hamt_mask"
    pyFile := "Python/hamt.c"
    lineStart := 430
    lineEnd := 433
    params := ["hash", "shift"]
    body := (.ret (.binop .band (.binop .shr (.var "hash") (.var "shift")) (.int 31))) }

def c_Python_hamt_c_hamt_mask_L430_spec : Prop :=
  ∀ (h : CHeap) (a_hash : CVal) (a_shift : CVal),
    callCFuncRet c_Python_hamt_c_hamt_mask_L430_fn [a_hash, a_shift] h = (evalBinOp .band (evalBinOp .shr a_hash a_shift) (.int 31))

theorem c_Python_hamt_c_hamt_mask_L430_thm : c_Python_hamt_c_hamt_mask_L430_spec := by unfold c_Python_hamt_c_hamt_mask_L430_spec c_Python_hamt_c_hamt_mask_L430_fn; c_wp

/-- Mirror of `Python/hamt.c:436-439` (`hamt_bitpos`). -/
def c_Python_hamt_c_hamt_bitpos_L436_fn : CFunc :=
  { name := "hamt_bitpos"
    pyFile := "Python/hamt.c"
    lineStart := 436
    lineEnd := 439
    params := ["hash", "shift"]
    body := (.ret (.binop .shl (.int 1) (.call "hamt_mask" [(.var "hash"), (.var "shift")]))) }

def c_Python_hamt_c_hamt_bitpos_L436_spec : Prop :=
  ∀ (h : CHeap) (a_hash : CVal) (a_shift : CVal),
    callCFuncRet c_Python_hamt_c_hamt_bitpos_L436_fn [a_hash, a_shift] h = (evalBinOp .shl (.int 1) (defaultCEnv "hamt_mask" [a_hash, a_shift] h).1)

theorem c_Python_hamt_c_hamt_bitpos_L436_thm : c_Python_hamt_c_hamt_bitpos_L436_spec := by unfold c_Python_hamt_c_hamt_bitpos_L436_spec c_Python_hamt_c_hamt_bitpos_L436_fn; c_wp

/-- Mirror of `Python/hamt.c:442-445` (`hamt_bitindex`). -/
def c_Python_hamt_c_hamt_bitindex_L442_fn : CFunc :=
  { name := "hamt_bitindex"
    pyFile := "Python/hamt.c"
    lineStart := 442
    lineEnd := 445
    params := ["bitmap", "bit"]
    body := (.ret (.call "_Py_popcount32" [(.binop .band (.var "bitmap") (.binop .sub (.var "bit") (.int 1)))])) }

def c_Python_hamt_c_hamt_bitindex_L442_spec : Prop :=
  ∀ (h : CHeap) (a_bitmap : CVal) (a_bit : CVal),
    callCFuncRet c_Python_hamt_c_hamt_bitindex_L442_fn [a_bitmap, a_bit] h = (defaultCEnv "_Py_popcount32" [(evalBinOp .band a_bitmap (evalBinOp .sub a_bit (.int 1)))] h).1

theorem c_Python_hamt_c_hamt_bitindex_L442_thm : c_Python_hamt_c_hamt_bitindex_L442_spec := by unfold c_Python_hamt_c_hamt_bitindex_L442_spec c_Python_hamt_c_hamt_bitindex_L442_fn; c_wp

/-- Mirror of `Python/hamt.c:529-532` (`hamt_node_bitmap_count`). -/
def c_Python_hamt_c_hamt_node_bitmap_count_L529_fn : CFunc :=
  { name := "hamt_node_bitmap_count"
    pyFile := "Python/hamt.c"
    lineStart := 529
    lineEnd := 532
    params := ["node"]
    body := (.ret (.binop .div (.call "__cwp_Py_SIZE" [(.var "node")]) (.int 2))) }

def c_Python_hamt_c_hamt_node_bitmap_count_L529_spec : Prop :=
  ∀ (h : CHeap) (o_node : Nat),
    callCFuncRet c_Python_hamt_c_hamt_node_bitmap_count_L529_fn [(.ptr o_node)] h = (evalBinOp .div (h.fields o_node "__size__") (.int 2))

theorem c_Python_hamt_c_hamt_node_bitmap_count_L529_thm : c_Python_hamt_c_hamt_node_bitmap_count_L529_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_count_L529_spec c_Python_hamt_c_hamt_node_bitmap_count_L529_fn; c_wp

/-- Mirror of `Python/hamt.c:1376-1379` (`hamt_node_collision_count`). -/
def c_Python_hamt_c_hamt_node_collision_count_L1376_fn : CFunc :=
  { name := "hamt_node_collision_count"
    pyFile := "Python/hamt.c"
    lineStart := 1376
    lineEnd := 1379
    params := ["node"]
    body := (.ret (.binop .div (.call "__cwp_Py_SIZE" [(.var "node")]) (.int 2))) }

def c_Python_hamt_c_hamt_node_collision_count_L1376_spec : Prop :=
  ∀ (h : CHeap) (o_node : Nat),
    callCFuncRet c_Python_hamt_c_hamt_node_collision_count_L1376_fn [(.ptr o_node)] h = (evalBinOp .div (h.fields o_node "__size__") (.int 2))

theorem c_Python_hamt_c_hamt_node_collision_count_L1376_thm : c_Python_hamt_c_hamt_node_collision_count_L1376_spec := by unfold c_Python_hamt_c_hamt_node_collision_count_L1376_spec c_Python_hamt_c_hamt_node_collision_count_L1376_fn; c_wp

/-- Mirror of `Python/hamt.c:1470-1492` (`hamt_node_collision_find`). -/
def c_Python_hamt_c_hamt_node_collision_find_L1470_fn : CFunc :=
  { name := "hamt_node_collision_find"
    pyFile := "Python/hamt.c"
    lineStart := 1470
    lineEnd := 1492
    params := ["self", "shift", "hash", "key", "val"]
    body := (.seq (.assignLocal "idx" (.unop .neg (.int 1))) (.seq (.callAssign "res" "hamt_node_collision_find_index" [(.var "self"), (.var "key"), (.unop .addr (.var "idx"))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "res") (.var "F_ERROR")) (.binop .eq (.var "res") (.var "F_NOT_FOUND"))) (.ret (.var "res")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "idx") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .add (.var "idx") (.int 1)) (.call "__cwp_Py_SIZE" [(.var "self")]))])) (.seq (.exprStmt (.index (.field (.var "self") "c_array") (.binop .add (.var "idx") (.int 1)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.unop .deref (.var "val")) (.int 0))])) (.ret (.var "F_FOUND"))))))))) }

def c_Python_hamt_c_hamt_node_collision_find_L1470_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (a_key : CVal) (a_val : CVal),
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "hamt_node_collision_find_index" [(.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (.int 1)))] h).1 .null) (evalBinOp .eq (defaultCEnv "hamt_node_collision_find_index" [(.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (.int 1)))] h).1 .null))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_collision_find_L1470_fn [(.ptr o_self), a_shift, a_hash, a_key, a_val] h = (defaultCEnv "hamt_node_collision_find_index" [(.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (.int 1)))] h).1)) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "hamt_node_collision_find_index" [(.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (.int 1)))] h).1 .null) (evalBinOp .eq (defaultCEnv "hamt_node_collision_find_index" [(.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (.int 1)))] h).1 .null))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_node_collision_find_L1470_fn [(.ptr o_self), a_shift, a_hash, a_key, a_val] h = .null))

theorem c_Python_hamt_c_hamt_node_collision_find_L1470_thm : c_Python_hamt_c_hamt_node_collision_find_L1470_spec := by unfold c_Python_hamt_c_hamt_node_collision_find_L1470_spec c_Python_hamt_c_hamt_node_collision_find_L1470_fn; c_wp

/-- Mirror of `Python/hamt.c:2601-2604` (`hamt_iter_yield_values`). -/
def c_Python_hamt_c_hamt_iter_yield_values_L2601_fn : CFunc :=
  { name := "hamt_iter_yield_values"
    pyFile := "Python/hamt.c"
    lineStart := 2601
    lineEnd := 2604
    params := ["key", "val"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "val")])) }

def c_Python_hamt_c_hamt_iter_yield_values_L2601_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (o_val : Nat),
    callCFuncRet c_Python_hamt_c_hamt_iter_yield_values_L2601_fn [a_key, (.ptr o_val)] h = (.ptr o_val)

theorem c_Python_hamt_c_hamt_iter_yield_values_L2601_thm : c_Python_hamt_c_hamt_iter_yield_values_L2601_spec := by unfold c_Python_hamt_c_hamt_iter_yield_values_L2601_spec c_Python_hamt_c_hamt_iter_yield_values_L2601_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-abstract-c-PySequence-In-L2255"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_In"]
    statement := "PySequence_In satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2255-2258"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_In_L2255_spec
    thm := some ``c_Objects_abstract_c_PySequence_In_L2255_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Index-L2261"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Index"]
    statement := "PySequence_Index satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2261-2264"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Index_L2261_spec
    thm := some ``c_Objects_abstract_c_PySequence_Index_L2261_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-Check-L2269"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_Check"]
    statement := "PyMapping_Check satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/abstract.c:2269-2273"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_Check_L2269_spec
    thm := some ``c_Objects_abstract_c_PyMapping_Check_L2269_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-GetItemString-L2308"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_GetItemString"]
    statement := "PyMapping_GetItemString satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2308-2322"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_GetItemString_L2308_spec
    thm := some ``c_Objects_abstract_c_PyMapping_GetItemString_L2308_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-GetOptionalItemString-L2325"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_GetOptionalItemString"]
    statement := "PyMapping_GetOptionalItemString satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2325-2340"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_spec
    thm := some ``c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-SetItemString-L2343"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_SetItemString"]
    statement := "PyMapping_SetItemString satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2343-2359"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_SetItemString_L2343_spec
    thm := some ``c_Objects_abstract_c_PyMapping_SetItemString_L2343_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-HasKeyStringWithError-L2362"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_HasKeyStringWithError"]
    statement := "PyMapping_HasKeyStringWithError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2362-2368"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_spec
    thm := some ``c_Objects_abstract_c_PyMapping_HasKeyStringWithError_L2362_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-HasKeyWithError-L2371"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_HasKeyWithError"]
    statement := "PyMapping_HasKeyWithError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2371-2377"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_spec
    thm := some ``c_Objects_abstract_c_PyMapping_HasKeyWithError_L2371_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-HasKeyString-L2380"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_HasKeyString"]
    statement := "PyMapping_HasKeyString satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:2380-2402"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_HasKeyString_L2380_spec
    thm := some ``c_Objects_abstract_c_PyMapping_HasKeyString_L2380_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-HasKey-L2405"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_HasKey"]
    statement := "PyMapping_HasKey satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:2405-2427"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_HasKey_L2405_spec
    thm := some ``c_Objects_abstract_c_PyMapping_HasKey_L2405_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-IsInstance-L2704"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_IsInstance"]
    statement := "PyObject_IsInstance satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2704-2708"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_IsInstance_L2704_spec
    thm := some ``c_Objects_abstract_c_PyObject_IsInstance_L2704_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-IsSubclass-L2792"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_IsSubclass"]
    statement := "PyObject_IsSubclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2792-2796"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_IsSubclass_L2792_spec
    thm := some ``c_Objects_abstract_c_PyObject_IsSubclass_L2792_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-RealIsInstance-L2800"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyObject_RealIsInstance"]
    statement := "_PyObject_RealIsInstance satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2800-2803"
    status := .proven
    prop := ``c_Objects_abstract_c__PyObject_RealIsInstance_L2800_spec
    thm := some ``c_Objects_abstract_c__PyObject_RealIsInstance_L2800_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOBase-read-impl-L87"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io__TextIOBase_read_impl"]
    statement := "_io__TextIOBase_read_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:87-93"
    status := .proven
    prop := ``c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_spec
    thm := some ``c_Modules__io_textio_c__io__TextIOBase_read_impl_L87_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOBase-readline-impl-L108"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io__TextIOBase_readline_impl"]
    statement := "_io__TextIOBase_readline_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:108-114"
    status := .proven
    prop := ``c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_spec
    thm := some ``c_Modules__io_textio_c__io__TextIOBase_readline_impl_L108_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOBase-write-impl-L129"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io__TextIOBase_write_impl"]
    statement := "_io__TextIOBase_write_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:129-135"
    status := .proven
    prop := ``c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_spec
    thm := some ``c_Modules__io_textio_c__io__TextIOBase_write_impl_L129_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOBase-newlines-get-impl-L165"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io__TextIOBase_newlines_get_impl"]
    statement := "_io__TextIOBase_newlines_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:165-169"
    status := .proven
    prop := ``c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_spec
    thm := some ``c_Modules__io_textio_c__io__TextIOBase_newlines_get_impl_L165_thm },
  { id := "c-wp-Modules-io-textio-c-io-IncrementalNewlineDecoder-decode-impl-L529"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_IncrementalNewlineDecoder_decode_impl"]
    statement := "_io_IncrementalNewlineDecoder_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:529-534"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_spec
    thm := some ``c_Modules__io_textio_c__io_IncrementalNewlineDecoder_decode_impl_L529_thm },
  { id := "c-wp-Modules-io-textio-c-buffer-access-safe-L740"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["buffer_access_safe"]
    statement := "buffer_access_safe satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:740-758"
    status := .proven
    prop := ``c_Modules__io_textio_c_buffer_access_safe_L740_spec
    thm := some ``c_Modules__io_textio_c_buffer_access_safe_L740_thm },
  { id := "c-wp-Modules-io-textio-c-buffer-getattr-L761"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["buffer_getattr"]
    statement := "buffer_getattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:761-771"
    status := .proven
    prop := ``c_Modules__io_textio_c_buffer_getattr_L761_spec
    thm := some ``c_Modules__io_textio_c_buffer_getattr_L761_thm },
  { id := "c-wp-Modules-io-textio-c-buffer-callmethod-noargs-L774"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["buffer_callmethod_noargs"]
    statement := "buffer_callmethod_noargs satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:774-784"
    status := .proven
    prop := ``c_Modules__io_textio_c_buffer_callmethod_noargs_L774_spec
    thm := some ``c_Modules__io_textio_c_buffer_callmethod_noargs_L774_thm },
  { id := "c-wp-Modules-io-textio-c-buffer-callmethod-onearg-L787"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["buffer_callmethod_onearg"]
    statement := "buffer_callmethod_onearg satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:787-797"
    status := .proven
    prop := ``c_Modules__io_textio_c_buffer_callmethod_onearg_L787_spec
    thm := some ``c_Modules__io_textio_c_buffer_callmethod_onearg_L787_thm },
  { id := "c-wp-Modules-io-textio-c-ascii-encode-L806"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["ascii_encode"]
    statement := "ascii_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:806-810"
    status := .proven
    prop := ``c_Modules__io_textio_c_ascii_encode_L806_spec
    thm := some ``c_Modules__io_textio_c_ascii_encode_L806_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-RealIsSubclass-L2806"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyObject_RealIsSubclass"]
    statement := "_PyObject_RealIsSubclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2806-2809"
    status := .proven
    prop := ``c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_spec
    thm := some ``c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_thm },
  { id := "c-wp-Objects-abstract-c-PyIter-Check-L2856"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyIter_Check"]
    statement := "PyIter_Check satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2856-2861"
    status := .proven
    prop := ``c_Objects_abstract_c_PyIter_Check_L2856_spec
    thm := some ``c_Objects_abstract_c_PyIter_Check_L2856_thm },
  { id := "c-wp-Objects-abstract-c-PyAIter-Check-L2864"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyAIter_Check"]
    statement := "PyAIter_Check satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/abstract.c:2864-2870"
    status := .proven
    prop := ``c_Objects_abstract_c_PyAIter_Check_L2864_spec
    thm := some ``c_Objects_abstract_c_PyAIter_Check_L2864_thm },
  { id := "c-wp-Objects-abstract-c-PyIter-Send-L2956"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyIter_Send"]
    statement := "_PyIter_Send satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2956-2961"
    status := .proven
    prop := ``c_Objects_abstract_c__PyIter_Send_L2956_spec
    thm := some ``c_Objects_abstract_c__PyIter_Send_L2956_thm },
  { id := "c-wp-Python-hamt-c-hamt-hash-L395"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_hash"]
    statement := "hamt_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:395-427"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_hash_L395_spec
    thm := some ``c_Python_hamt_c_hamt_hash_L395_thm },
  { id := "c-wp-Python-hamt-c-hamt-mask-L430"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_mask"]
    statement := "hamt_mask satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:430-433"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_mask_L430_spec
    thm := some ``c_Python_hamt_c_hamt_mask_L430_thm },
  { id := "c-wp-Python-hamt-c-hamt-bitpos-L436"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_bitpos"]
    statement := "hamt_bitpos satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:436-439"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_bitpos_L436_spec
    thm := some ``c_Python_hamt_c_hamt_bitpos_L436_thm },
  { id := "c-wp-Python-hamt-c-hamt-bitindex-L442"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_bitindex"]
    statement := "hamt_bitindex satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:442-445"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_bitindex_L442_spec
    thm := some ``c_Python_hamt_c_hamt_bitindex_L442_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-count-L529"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_count"]
    statement := "hamt_node_bitmap_count satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:529-532"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_count_L529_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_count_L529_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-count-L1376"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_count"]
    statement := "hamt_node_collision_count satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:1376-1379"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_count_L1376_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_count_L1376_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-find-L1470"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_find"]
    statement := "hamt_node_collision_find satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:1470-1492"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_find_L1470_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_find_L1470_thm },
  { id := "c-wp-Python-hamt-c-hamt-iter-yield-values-L2601"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_iter_yield_values"]
    statement := "hamt_iter_yield_values satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2601-2604"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_iter_yield_values_L2601_spec
    thm := some ``c_Python_hamt_c_hamt_iter_yield_values_L2601_thm }
]

end PyLean.CWP.CWave10b
