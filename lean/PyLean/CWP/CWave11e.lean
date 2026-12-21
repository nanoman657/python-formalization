import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/funcobject.c:1799-1803` (`sm_descr_get`). -/
def c_Objects_funcobject_c_sm_descr_get_L1799_fn : CFunc :=
  { name := "sm_descr_get"
    pyFile := "Objects/funcobject.c"
    lineStart := 1799
    lineEnd := 1803
    params := ["self", "obj", "type"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.ret (.call "_Py_NewRef" [(.field (.var "sm") "sm_callable")]))) }

def c_Objects_funcobject_c_sm_descr_get_L1799_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_type : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_descr_get_L1799_fn [(.ptr o_self), a_obj, a_type] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "sm_callable")] h).1

theorem c_Objects_funcobject_c_sm_descr_get_L1799_thm : c_Objects_funcobject_c_sm_descr_get_L1799_spec := by unfold c_Objects_funcobject_c_sm_descr_get_L1799_spec c_Objects_funcobject_c_sm_descr_get_L1799_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1842-1854` (`sm_init`). -/
def c_Objects_funcobject_c_sm_init_L1842_fn : CFunc :=
  { name := "sm_init"
    pyFile := "Objects/funcobject.c"
    lineStart := 1842
    lineEnd := 1854
    params := ["self", "args", "kwds"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "staticmethod"), (.var "kwds")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "staticmethod"), (.int 1), (.int 1), (.unop .addr (.var "callable"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "sm" (.var "self")) (.ret (.call "sm_set_callable" [(.var "sm"), (.var "callable")]))))) }

def c_Objects_funcobject_c_sm_init_L1842_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).1))).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_init_L1842_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "staticmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).2).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_init_L1842_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "staticmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).2).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_sm_init_L1842_fn [a_self, a_args, a_kwds] h = (defaultCEnv "sm_set_callable" [a_self, .null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "staticmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "staticmethod"), a_kwds] h).2).2).1))

theorem c_Objects_funcobject_c_sm_init_L1842_thm : c_Objects_funcobject_c_sm_init_L1842_spec := by unfold c_Objects_funcobject_c_sm_init_L1842_spec c_Objects_funcobject_c_sm_init_L1842_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1857-1861` (`sm_call`). -/
def c_Objects_funcobject_c_sm_call_L1857_fn : CFunc :=
  { name := "sm_call"
    pyFile := "Objects/funcobject.c"
    lineStart := 1857
    lineEnd := 1861
    params := ["callable", "args", "kwargs"]
    body := (.seq (.assignLocal "sm" (.var "callable")) (.ret (.call "PyObject_Call" [(.field (.var "sm") "sm_callable"), (.var "args"), (.var "kwargs")]))) }

def c_Objects_funcobject_c_sm_call_L1857_spec : Prop :=
  ∀ (h : CHeap) (o_callable : Nat) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_call_L1857_fn [(.ptr o_callable), a_args, a_kwargs] h = (defaultCEnv "PyObject_Call" [(h.fields o_callable "sm_callable"), a_args, a_kwargs] h).1

theorem c_Objects_funcobject_c_sm_call_L1857_thm : c_Objects_funcobject_c_sm_call_L1857_spec := by unfold c_Objects_funcobject_c_sm_call_L1857_spec c_Objects_funcobject_c_sm_call_L1857_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1870-1881` (`sm_get___isabstractmethod__`). -/
def c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_fn : CFunc :=
  { name := "sm_get___isabstractmethod__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1870
    lineEnd := 1881
    params := ["self", "closure"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.seq (.callAssign "res" "_PyObject_IsAbstract" [(.field (.var "sm") "sm_callable")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.int 0)) (.ifElse (.var "res") (.ret (.unop .addr (.bool true))) .nop)) (.ret (.unop .addr (.bool false)))))) }

def c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "sm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_fn [(.ptr o_self), a_closure] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "sm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "sm_callable")] h).1).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_fn [(.ptr o_self), a_closure] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "sm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "sm_callable")] h).1).truthy = false → (callCFuncRet c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_fn [(.ptr o_self), a_closure] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_thm : c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_spec := by unfold c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_spec c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1923-1927` (`sm_repr`). -/
def c_Objects_funcobject_c_sm_repr_L1923_fn : CFunc :=
  { name := "sm_repr"
    pyFile := "Objects/funcobject.c"
    lineStart := 1923
    lineEnd := 1927
    params := ["self"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<staticmethod(%R)>"), (.field (.var "sm") "sm_callable")]))) }

def c_Objects_funcobject_c_sm_repr_L1923_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_funcobject_c_sm_repr_L1923_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<staticmethod(%R)>"), (h.fields o_self "sm_callable")] h).1

theorem c_Objects_funcobject_c_sm_repr_L1923_thm : c_Objects_funcobject_c_sm_repr_L1923_spec := by unfold c_Objects_funcobject_c_sm_repr_L1923_spec c_Objects_funcobject_c_sm_repr_L1923_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1993-2006` (`PyStaticMethod_New`). -/
def c_Objects_funcobject_c_PyStaticMethod_New_L1993_fn : CFunc :=
  { name := "PyStaticMethod_New"
    pyFile := "Objects/funcobject.c"
    lineStart := 1993
    lineEnd := 2006
    params := ["callable"]
    body := (.seq (.callAssign "sm" "PyType_GenericAlloc" [(.unop .addr (.var "PyStaticMethod_Type")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "sm") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "sm")])) (.seq (.ifElse (.binop .lt (.call "sm_set_callable" [(.var "sm"), (.var "callable")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sm")])) (.ret (.int 0))) .nop) (.ret (.var "sm")))))) }

def c_Objects_funcobject_c_PyStaticMethod_New_L1993_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyStaticMethod_New_L1993_fn [a_callable] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "sm_set_callable" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_callable] (defaultCEnv "_PyObject_SetDeferredRefcount" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyStaticMethod_New_L1993_fn [a_callable] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "sm_set_callable" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_callable] (defaultCEnv "_PyObject_SetDeferredRefcount" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyStaticMethod_New_L1993_fn [a_callable] h = (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1))

theorem c_Objects_funcobject_c_PyStaticMethod_New_L1993_thm : c_Objects_funcobject_c_PyStaticMethod_New_L1993_spec := by unfold c_Objects_funcobject_c_PyStaticMethod_New_L1993_spec c_Objects_funcobject_c_PyStaticMethod_New_L1993_fn; c_wp

/-- Mirror of `Objects/funcobject.c:2009-2013` (`_PyClassMethod_GetFunc`). -/
def c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_fn : CFunc :=
  { name := "_PyClassMethod_GetFunc"
    pyFile := "Objects/funcobject.c"
    lineStart := 2009
    lineEnd := 2013
    params := ["self"]
    body := (.seq (.assignLocal "cm" (.var "self")) (.ret (.field (.var "cm") "cm_callable"))) }

def c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_fn [(.ptr o_self)] h = (h.fields o_self "cm_callable")

theorem c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_thm : c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_spec := by unfold c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_spec c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_fn; c_wp

/-- Mirror of `Objects/funcobject.c:2016-2020` (`_PyStaticMethod_GetFunc`). -/
def c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_fn : CFunc :=
  { name := "_PyStaticMethod_GetFunc"
    pyFile := "Objects/funcobject.c"
    lineStart := 2016
    lineEnd := 2020
    params := ["self"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.ret (.field (.var "sm") "sm_callable"))) }

def c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_fn [(.ptr o_self)] h = (h.fields o_self "sm_callable")

theorem c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_thm : c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_spec := by unfold c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_spec c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_fn; c_wp

/-- Mirror of `Python/gc.c:59-62` (`gc_is_collecting`). -/
def c_Python_gc_c_gc_is_collecting_L59_fn : CFunc :=
  { name := "gc_is_collecting"
    pyFile := "Python/gc.c"
    lineStart := 59
    lineEnd := 62
    params := ["g"]
    body := (.ret (.binop .ne (.binop .band (.field (.var "g") "_gc_prev") (.int 2)) (.int 0))) }

def c_Python_gc_c_gc_is_collecting_L59_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    callCFuncRet c_Python_gc_c_gc_is_collecting_L59_fn [(.ptr o_g)] h = (evalBinOp .ne (evalBinOp .band (h.fields o_g "_gc_prev") (.int 2)) (.int 0))

theorem c_Python_gc_c_gc_is_collecting_L59_thm : c_Python_gc_c_gc_is_collecting_L59_spec := by unfold c_Python_gc_c_gc_is_collecting_L59_spec c_Python_gc_c_gc_is_collecting_L59_fn; c_wp

/-- Mirror of `Python/gc.c:65-68` (`gc_clear_collecting`). -/
def c_Python_gc_c_gc_clear_collecting_L65_fn : CFunc :=
  { name := "gc_clear_collecting"
    pyFile := "Python/gc.c"
    lineStart := 65
    lineEnd := 68
    params := ["g"]
    body := (.assignField (.var "g") "_gc_prev" (.binop .band (.field (.var "g") "_gc_prev") (.unop .bnot (.int 2)))) }

def c_Python_gc_c_gc_clear_collecting_L65_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (callCFuncHeap c_Python_gc_c_gc_clear_collecting_L65_fn [(.ptr o_g)] h).fields o_g "_gc_prev" = (evalBinOp .band (h.fields o_g "_gc_prev") (evalUnOp .bnot (.int 2))) ∧
    (∀ f' : String, f' ≠ "_gc_prev" → (callCFuncHeap c_Python_gc_c_gc_clear_collecting_L65_fn [(.ptr o_g)] h).fields o_g f' = h.fields o_g f')

theorem c_Python_gc_c_gc_clear_collecting_L65_thm : c_Python_gc_c_gc_clear_collecting_L65_spec := by unfold c_Python_gc_c_gc_clear_collecting_L65_spec c_Python_gc_c_gc_clear_collecting_L65_fn; c_wp

/-- Mirror of `Python/gc.c:71-74` (`gc_get_refs`). -/
def c_Python_gc_c_gc_get_refs_L71_fn : CFunc :=
  { name := "gc_get_refs"
    pyFile := "Python/gc.c"
    lineStart := 71
    lineEnd := 74
    params := ["g"]
    body := (.ret (.binop .shr (.field (.var "g") "_gc_prev") (.int 2))) }

def c_Python_gc_c_gc_get_refs_L71_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    callCFuncRet c_Python_gc_c_gc_get_refs_L71_fn [(.ptr o_g)] h = (evalBinOp .shr (h.fields o_g "_gc_prev") (.int 2))

theorem c_Python_gc_c_gc_get_refs_L71_thm : c_Python_gc_c_gc_get_refs_L71_spec := by unfold c_Python_gc_c_gc_get_refs_L71_spec c_Python_gc_c_gc_get_refs_L71_fn; c_wp

/-- Mirror of `Python/gc.c:77-81` (`gc_set_refs`). -/
def c_Python_gc_c_gc_set_refs_L77_fn : CFunc :=
  { name := "gc_set_refs"
    pyFile := "Python/gc.c"
    lineStart := 77
    lineEnd := 81
    params := ["g", "refs"]
    body := (.assignField (.var "g") "_gc_prev" (.binop .bor (.binop .band (.field (.var "g") "_gc_prev") (.unop .bnot (.binop .shl (.unop .neg (.int 1)) (.int 2)))) (.binop .shl (.var "refs") (.int 2)))) }

def c_Python_gc_c_gc_set_refs_L77_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat) (a_refs : CVal),
    (callCFuncHeap c_Python_gc_c_gc_set_refs_L77_fn [(.ptr o_g), a_refs] h).fields o_g "_gc_prev" = (evalBinOp .bor (evalBinOp .band (h.fields o_g "_gc_prev") (evalUnOp .bnot (evalBinOp .shl (evalUnOp .neg (.int 1)) (.int 2)))) (evalBinOp .shl a_refs (.int 2))) ∧
    (∀ f' : String, f' ≠ "_gc_prev" → (callCFuncHeap c_Python_gc_c_gc_set_refs_L77_fn [(.ptr o_g), a_refs] h).fields o_g f' = h.fields o_g f')

theorem c_Python_gc_c_gc_set_refs_L77_thm : c_Python_gc_c_gc_set_refs_L77_spec := by unfold c_Python_gc_c_gc_set_refs_L77_spec c_Python_gc_c_gc_set_refs_L77_fn; c_wp

/-- Mirror of `Python/gc.c:84-89` (`gc_reset_refs`). -/
def c_Python_gc_c_gc_reset_refs_L84_fn : CFunc :=
  { name := "gc_reset_refs"
    pyFile := "Python/gc.c"
    lineStart := 84
    lineEnd := 89
    params := ["g", "refs"]
    body := (.assignField (.var "g") "_gc_prev" (.binop .bor (.binop .bor (.binop .band (.field (.var "g") "_gc_prev") (.int 1)) (.int 2)) (.binop .shl (.var "refs") (.int 2)))) }

def c_Python_gc_c_gc_reset_refs_L84_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat) (a_refs : CVal),
    (callCFuncHeap c_Python_gc_c_gc_reset_refs_L84_fn [(.ptr o_g), a_refs] h).fields o_g "_gc_prev" = (evalBinOp .bor (evalBinOp .bor (evalBinOp .band (h.fields o_g "_gc_prev") (.int 1)) (.int 2)) (evalBinOp .shl a_refs (.int 2))) ∧
    (∀ f' : String, f' ≠ "_gc_prev" → (callCFuncHeap c_Python_gc_c_gc_reset_refs_L84_fn [(.ptr o_g), a_refs] h).fields o_g f' = h.fields o_g f')

theorem c_Python_gc_c_gc_reset_refs_L84_thm : c_Python_gc_c_gc_reset_refs_L84_spec := by unfold c_Python_gc_c_gc_reset_refs_L84_spec c_Python_gc_c_gc_reset_refs_L84_fn; c_wp

/-- Mirror of `Python/gc.c:92-98` (`gc_decref`). -/
def c_Python_gc_c_gc_decref_L92_fn : CFunc :=
  { name := "gc_decref"
    pyFile := "Python/gc.c"
    lineStart := 92
    lineEnd := 98
    params := ["g"]
    body := (.assignField (.var "g") "_gc_prev" (.binop .sub (.field (.var "g") "_gc_prev") (.binop .shl (.int 1) (.int 2)))) }

def c_Python_gc_c_gc_decref_L92_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (callCFuncHeap c_Python_gc_c_gc_decref_L92_fn [(.ptr o_g)] h).fields o_g "_gc_prev" = (evalBinOp .sub (h.fields o_g "_gc_prev") (evalBinOp .shl (.int 1) (.int 2))) ∧
    (∀ f' : String, f' ≠ "_gc_prev" → (callCFuncHeap c_Python_gc_c_gc_decref_L92_fn [(.ptr o_g)] h).fields o_g f' = h.fields o_g f')

theorem c_Python_gc_c_gc_decref_L92_thm : c_Python_gc_c_gc_decref_L92_spec := by unfold c_Python_gc_c_gc_decref_L92_spec c_Python_gc_c_gc_decref_L92_fn; c_wp

/-- Mirror of `Python/gc.c:105-109` (`get_gc_state`). -/
def c_Python_gc_c_get_gc_state_L105_fn : CFunc :=
  { name := "get_gc_state"
    pyFile := "Python/gc.c"
    lineStart := 105
    lineEnd := 109
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.unop .addr (.field (.var "interp") "gc")))) }

def c_Python_gc_c_get_gc_state_L105_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_gc_c_get_gc_state_L105_fn [] h = (evalUnOp .addr (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "gc" | v => CVal.opaque "field:gc" [v]))

theorem c_Python_gc_c_get_gc_state_L105_thm : c_Python_gc_c_get_gc_state_L105_spec := by unfold c_Python_gc_c_get_gc_state_L105_spec c_Python_gc_c_get_gc_state_L105_fn; c_wp

/-- Mirror of `Python/gc.c:210-216` (`gc_list_init`). -/
def c_Python_gc_c_gc_list_init_L210_fn : CFunc :=
  { name := "gc_list_init"
    pyFile := "Python/gc.c"
    lineStart := 210
    lineEnd := 216
    params := ["list"]
    body := (.seq (.assignField (.var "list") "_gc_prev" (.var "list")) (.assignField (.var "list") "_gc_next" (.var "list"))) }

def c_Python_gc_c_gc_list_init_L210_spec : Prop :=
  ∀ (h : CHeap) (o_list : Nat),
    (callCFuncHeap c_Python_gc_c_gc_list_init_L210_fn [(.ptr o_list)] h).fields o_list "_gc_prev" = (.ptr o_list) ∧
    (callCFuncHeap c_Python_gc_c_gc_list_init_L210_fn [(.ptr o_list)] h).fields o_list "_gc_next" = (.ptr o_list) ∧
    (∀ f' : String, f' ≠ "_gc_next" → f' ≠ "_gc_prev" → (callCFuncHeap c_Python_gc_c_gc_list_init_L210_fn [(.ptr o_list)] h).fields o_list f' = h.fields o_list f')

theorem c_Python_gc_c_gc_list_init_L210_thm : c_Python_gc_c_gc_list_init_L210_spec := by unfold c_Python_gc_c_gc_list_init_L210_spec c_Python_gc_c_gc_list_init_L210_fn; c_wp

/-- Mirror of `Python/gc.c:219-222` (`gc_list_is_empty`). -/
def c_Python_gc_c_gc_list_is_empty_L219_fn : CFunc :=
  { name := "gc_list_is_empty"
    pyFile := "Python/gc.c"
    lineStart := 219
    lineEnd := 222
    params := ["list"]
    body := (.ret (.binop .eq (.field (.var "list") "_gc_next") (.var "list"))) }

def c_Python_gc_c_gc_list_is_empty_L219_spec : Prop :=
  ∀ (h : CHeap) (o_list : Nat),
    callCFuncRet c_Python_gc_c_gc_list_is_empty_L219_fn [(.ptr o_list)] h = (evalBinOp .eq (h.fields o_list "_gc_next") (.ptr o_list))

theorem c_Python_gc_c_gc_list_is_empty_L219_thm : c_Python_gc_c_gc_list_is_empty_L219_spec := by unfold c_Python_gc_c_gc_list_is_empty_L219_spec c_Python_gc_c_gc_list_is_empty_L219_fn; c_wp

/-- Mirror of `Python/gc.c:226-237` (`gc_list_append`). -/
def c_Python_gc_c_gc_list_append_L226_fn : CFunc :=
  { name := "gc_list_append"
    pyFile := "Python/gc.c"
    lineStart := 226
    lineEnd := 237
    params := ["node", "list"]
    body := (.seq (.assignLocal "last" (.field (.var "list") "_gc_prev")) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "node"), (.var "last")])) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "last"), (.var "node")])) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "node"), (.var "list")])) (.assignField (.var "list") "_gc_prev" (.var "node")))))) }

def c_Python_gc_c_gc_list_append_L226_spec : Prop :=
  ∀ (h : CHeap) (a_node : CVal) (o_list : Nat),
    (callCFuncHeap c_Python_gc_c_gc_list_append_L226_fn [a_node, (.ptr o_list)] h).fields = (((defaultCEnv "_PyGCHead_SET_NEXT" [a_node, (.ptr o_list)] (defaultCEnv "_PyGCHead_SET_NEXT" [(h.fields o_list "_gc_prev"), a_node] (defaultCEnv "_PyGCHead_SET_PREV" [a_node, (h.fields o_list "_gc_prev")] h).2).2).2.setField o_list "_gc_prev" a_node)).fields ∧
    (callCFuncHeap c_Python_gc_c_gc_list_append_L226_fn [a_node, (.ptr o_list)] h).exc = (((defaultCEnv "_PyGCHead_SET_NEXT" [a_node, (.ptr o_list)] (defaultCEnv "_PyGCHead_SET_NEXT" [(h.fields o_list "_gc_prev"), a_node] (defaultCEnv "_PyGCHead_SET_PREV" [a_node, (h.fields o_list "_gc_prev")] h).2).2).2.setField o_list "_gc_prev" a_node)).exc

theorem c_Python_gc_c_gc_list_append_L226_thm : c_Python_gc_c_gc_list_append_L226_spec := by unfold c_Python_gc_c_gc_list_append_L226_spec c_Python_gc_c_gc_list_append_L226_fn; c_wp

/-- Mirror of `Python/gc.c:241-250` (`gc_list_remove`). -/
def c_Python_gc_c_gc_list_remove_L241_fn : CFunc :=
  { name := "gc_list_remove"
    pyFile := "Python/gc.c"
    lineStart := 241
    lineEnd := 250
    params := ["node"]
    body := (.seq (.callAssign "prev" "_PyGCHead_PREV" [(.var "node")]) (.seq (.callAssign "next" "_PyGCHead_NEXT" [(.var "node")]) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "prev"), (.var "next")])) (.seq (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "next"), (.var "prev")])) (.assignField (.var "node") "_gc_next" (.int 0)))))) }

def c_Python_gc_c_gc_list_remove_L241_spec : Prop :=
  ∀ (h : CHeap) (o_node : Nat),
    (callCFuncHeap c_Python_gc_c_gc_list_remove_L241_fn [(.ptr o_node)] h).fields = (((defaultCEnv "_PyGCHead_SET_PREV" [(defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).1, (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).1] (defaultCEnv "_PyGCHead_SET_NEXT" [(defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).1, (defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).1] (defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).2).2).2.setField o_node "_gc_next" (.int 0))).fields ∧
    (callCFuncHeap c_Python_gc_c_gc_list_remove_L241_fn [(.ptr o_node)] h).exc = (((defaultCEnv "_PyGCHead_SET_PREV" [(defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).1, (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).1] (defaultCEnv "_PyGCHead_SET_NEXT" [(defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).1, (defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).1] (defaultCEnv "_PyGCHead_NEXT" [(.ptr o_node)] (defaultCEnv "_PyGCHead_PREV" [(.ptr o_node)] h).2).2).2).2.setField o_node "_gc_next" (.int 0))).exc

theorem c_Python_gc_c_gc_list_remove_L241_thm : c_Python_gc_c_gc_list_remove_L241_spec := by unfold c_Python_gc_c_gc_list_remove_L241_spec c_Python_gc_c_gc_list_remove_L241_fn; c_wp

/-- Mirror of `Python/gc.c:440-456` (`visit_decref`). -/
def c_Python_gc_c_visit_decref_L440_fn : CFunc :=
  { name := "visit_decref"
    pyFile := "Python/gc.c"
    lineStart := 440
    lineEnd := 456
    params := ["op", "parent"]
    body := (.seq (.ifElse (.call "_PyObject_IS_GC" [(.var "op")]) (.seq (.callAssign "gc" "_Py_AS_GC" [(.var "op")]) (.ifElse (.call "gc_is_collecting" [(.var "gc")]) (.exprStmt (.call "gc_decref" [(.var "gc")])) .nop)) .nop) (.ret (.int 0))) }

def c_Python_gc_c_visit_decref_L440_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_parent : CVal),
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = true → ((defaultCEnv "gc_is_collecting" [(defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).1] (defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).2).1).truthy = true → (callCFuncRet c_Python_gc_c_visit_decref_L440_fn [a_op, a_parent] h = (.int 0))) ∧
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = true → ((defaultCEnv "gc_is_collecting" [(defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).1] (defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).2).1).truthy = false → (callCFuncRet c_Python_gc_c_visit_decref_L440_fn [a_op, a_parent] h = (.int 0))) ∧
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = false → (callCFuncRet c_Python_gc_c_visit_decref_L440_fn [a_op, a_parent] h = (.int 0)))

theorem c_Python_gc_c_visit_decref_L440_thm : c_Python_gc_c_visit_decref_L440_spec := by unfold c_Python_gc_c_visit_decref_L440_spec c_Python_gc_c_visit_decref_L440_fn; c_wp

/-- Mirror of `Python/gc.c:737-749` (`visit_move`). -/
def c_Python_gc_c_visit_move_L737_fn : CFunc :=
  { name := "visit_move"
    pyFile := "Python/gc.c"
    lineStart := 737
    lineEnd := 749
    params := ["op", "arg"]
    body := (.seq (.assignLocal "tolist" (.var "arg")) (.seq (.ifElse (.call "_PyObject_IS_GC" [(.var "op")]) (.seq (.callAssign "gc" "_Py_AS_GC" [(.var "op")]) (.ifElse (.call "gc_is_collecting" [(.var "gc")]) (.seq (.exprStmt (.call "gc_list_move" [(.var "gc"), (.var "tolist")])) (.exprStmt (.call "gc_clear_collecting" [(.var "gc")]))) .nop)) .nop) (.ret (.int 0)))) }

def c_Python_gc_c_visit_move_L737_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_arg : CVal),
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = true → ((defaultCEnv "gc_is_collecting" [(defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).1] (defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).2).1).truthy = true → (callCFuncRet c_Python_gc_c_visit_move_L737_fn [a_op, a_arg] h = (.int 0))) ∧
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = true → ((defaultCEnv "gc_is_collecting" [(defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).1] (defaultCEnv "_Py_AS_GC" [a_op] (defaultCEnv "_PyObject_IS_GC" [a_op] h).2).2).1).truthy = false → (callCFuncRet c_Python_gc_c_visit_move_L737_fn [a_op, a_arg] h = (.int 0))) ∧
    (((defaultCEnv "_PyObject_IS_GC" [a_op] h).1).truthy = false → (callCFuncRet c_Python_gc_c_visit_move_L737_fn [a_op, a_arg] h = (.int 0)))

theorem c_Python_gc_c_visit_move_L737_thm : c_Python_gc_c_visit_move_L737_spec := by unfold c_Python_gc_c_visit_move_L737_spec c_Python_gc_c_visit_move_L737_fn; c_wp

/-- Mirror of `Python/gc.c:1005-1009` (`debug_cycle`). -/
def c_Python_gc_c_debug_cycle_L1005_fn : CFunc :=
  { name := "debug_cycle"
    pyFile := "Python/gc.c"
    lineStart := 1005
    lineEnd := 1009
    params := ["msg", "op"]
    body := (.exprStmt (.call "PySys_FormatStderr" [(.str "gc: %s <%s %p>\\n"), (.var "msg"), (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_name"), (.var "op")])) }

def c_Python_gc_c_debug_cycle_L1005_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (o_op : Nat),
    (callCFuncHeap c_Python_gc_c_debug_cycle_L1005_fn [a_msg, (.ptr o_op)] h).fields = ((defaultCEnv "PySys_FormatStderr" [(.str "gc: %s <%s %p>\\n"), a_msg, (match (h.fields o_op "__type__") with | CVal.ptr o => h.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v]), (.ptr o_op)] h).2).fields ∧
    (callCFuncHeap c_Python_gc_c_debug_cycle_L1005_fn [a_msg, (.ptr o_op)] h).exc = ((defaultCEnv "PySys_FormatStderr" [(.str "gc: %s <%s %p>\\n"), a_msg, (match (h.fields o_op "__type__") with | CVal.ptr o => h.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v]), (.ptr o_op)] h).2).exc

theorem c_Python_gc_c_debug_cycle_L1005_thm : c_Python_gc_c_debug_cycle_L1005_spec := by unfold c_Python_gc_c_debug_cycle_L1005_spec c_Python_gc_c_debug_cycle_L1005_fn; c_wp

/-- Mirror of `Python/gc.c:1235-1251` (`handle_resurrected_objects`). -/
def c_Python_gc_c_handle_resurrected_objects_L1235_fn : CFunc :=
  { name := "handle_resurrected_objects"
    pyFile := "Python/gc.c"
    lineStart := 1235
    lineEnd := 1251
    params := ["unreachable", "still_unreachable", "old_generation"]
    body := (.seq (.exprStmt (.call "gc_list_clear_collecting" [(.var "unreachable")])) (.seq (.assignLocal "resurrected" (.var "unreachable")) (.seq (.exprStmt (.call "deduce_unreachable" [(.var "resurrected"), (.var "still_unreachable")])) (.seq (.exprStmt (.call "clear_unreachable_mask" [(.var "still_unreachable")])) (.exprStmt (.call "gc_list_merge" [(.var "resurrected"), (.var "old_generation")])))))) }

def c_Python_gc_c_handle_resurrected_objects_L1235_spec : Prop :=
  ∀ (h : CHeap) (a_unreachable : CVal) (a_still_unreachable : CVal) (a_old_generation : CVal),
    (callCFuncHeap c_Python_gc_c_handle_resurrected_objects_L1235_fn [a_unreachable, a_still_unreachable, a_old_generation] h).fields = ((defaultCEnv "gc_list_merge" [a_unreachable, a_old_generation] (defaultCEnv "clear_unreachable_mask" [a_still_unreachable] (defaultCEnv "deduce_unreachable" [a_unreachable, a_still_unreachable] (defaultCEnv "gc_list_clear_collecting" [a_unreachable] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_gc_c_handle_resurrected_objects_L1235_fn [a_unreachable, a_still_unreachable, a_old_generation] h).exc = ((defaultCEnv "gc_list_merge" [a_unreachable, a_old_generation] (defaultCEnv "clear_unreachable_mask" [a_still_unreachable] (defaultCEnv "deduce_unreachable" [a_unreachable, a_still_unreachable] (defaultCEnv "gc_list_clear_collecting" [a_unreachable] h).2).2).2).2).exc

theorem c_Python_gc_c_handle_resurrected_objects_L1235_thm : c_Python_gc_c_handle_resurrected_objects_L1235_spec := by unfold c_Python_gc_c_handle_resurrected_objects_L1235_spec c_Python_gc_c_handle_resurrected_objects_L1235_fn; c_wp

/-- Mirror of `Python/gc.c:1760-1764` (`_PyGC_GetFreezeCount`). -/
def c_Python_gc_c__PyGC_GetFreezeCount_L1760_fn : CFunc :=
  { name := "_PyGC_GetFreezeCount"
    pyFile := "Python/gc.c"
    lineStart := 1760
    lineEnd := 1764
    params := ["interp"]
    body := (.seq (.assignLocal "gcstate" (.unop .addr (.field (.var "interp") "gc"))) (.ret (.call "gc_list_size" [(.unop .addr (.field (.field (.var "gcstate") "permanent_generation") "head"))]))) }

def c_Python_gc_c__PyGC_GetFreezeCount_L1760_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_gc_c__PyGC_GetFreezeCount_L1760_fn [(.ptr o_interp)] h = (defaultCEnv "gc_list_size" [(evalUnOp .addr (match (match (evalUnOp .addr (h.fields o_interp "gc")) with | CVal.ptr o => h.fields o "permanent_generation" | v => CVal.opaque "field:permanent_generation" [v]) with | CVal.ptr o => h.fields o "head" | v => CVal.opaque "field:head" [v]))] h).1

theorem c_Python_gc_c__PyGC_GetFreezeCount_L1760_thm : c_Python_gc_c__PyGC_GetFreezeCount_L1760_spec := by unfold c_Python_gc_c__PyGC_GetFreezeCount_L1760_spec c_Python_gc_c__PyGC_GetFreezeCount_L1760_fn; c_wp

/-- Mirror of `Python/gc.c:1768-1774` (`PyGC_Enable`). -/
def c_Python_gc_c_PyGC_Enable_L1768_fn : CFunc :=
  { name := "PyGC_Enable"
    pyFile := "Python/gc.c"
    lineStart := 1768
    lineEnd := 1774
    params := []
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.assignLocal "old_state" (.field (.var "gcstate") "enabled")) (.seq (.assignField (.var "gcstate") "enabled" (.int 1)) (.ret (.var "old_state"))))) }

def c_Python_gc_c_PyGC_Enable_L1768_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_gc_c_PyGC_Enable_L1768_fn [] h = (match (defaultCEnv "get_gc_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_gc_state" [] h).2.fields o "enabled" | v => CVal.opaque "field:enabled" [v])

theorem c_Python_gc_c_PyGC_Enable_L1768_thm : c_Python_gc_c_PyGC_Enable_L1768_spec := by unfold c_Python_gc_c_PyGC_Enable_L1768_spec c_Python_gc_c_PyGC_Enable_L1768_fn; c_wp

/-- Mirror of `Python/gc.c:1777-1783` (`PyGC_Disable`). -/
def c_Python_gc_c_PyGC_Disable_L1777_fn : CFunc :=
  { name := "PyGC_Disable"
    pyFile := "Python/gc.c"
    lineStart := 1777
    lineEnd := 1783
    params := []
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.assignLocal "old_state" (.field (.var "gcstate") "enabled")) (.seq (.assignField (.var "gcstate") "enabled" (.int 0)) (.ret (.var "old_state"))))) }

def c_Python_gc_c_PyGC_Disable_L1777_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_gc_c_PyGC_Disable_L1777_fn [] h = (match (defaultCEnv "get_gc_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_gc_state" [] h).2.fields o "enabled" | v => CVal.opaque "field:enabled" [v])

theorem c_Python_gc_c_PyGC_Disable_L1777_thm : c_Python_gc_c_PyGC_Disable_L1777_spec := by unfold c_Python_gc_c_PyGC_Disable_L1777_spec c_Python_gc_c_PyGC_Disable_L1777_fn; c_wp

/-- Mirror of `Python/gc.c:2070-2081` (`PyUnstable_Object_GC_NewWithExtraData`). -/
def c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_fn : CFunc :=
  { name := "PyUnstable_Object_GC_NewWithExtraData"
    pyFile := "Python/gc.c"
    lineStart := 2070
    lineEnd := 2081
    params := ["tp", "extra_size"]
    body := (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.var "tp")]) (.seq (.assignLocal "size" (.binop .add (.call "_PyObject_SIZE" [(.var "tp")]) (.var "extra_size"))) (.seq (.callAssign "op" "gc_alloc" [(.var "tp"), (.var "size"), (.var "presize")]) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memset" [(.binop .add (.var "op") (.opaque "sizeof_PyObject" [])), (.int 0), (.binop .sub (.var "size") (.opaque "sizeof_PyObject" []))])) (.seq (.exprStmt (.call "_PyObject_Init" [(.var "op"), (.var "tp")])) (.ret (.var "op")))))))) }

def c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_extra_size : CVal),
    (((evalBinOp .eq (defaultCEnv "gc_alloc" [a_tp, (evalBinOp .add (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1 a_extra_size), (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_fn [a_tp, a_extra_size] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "gc_alloc" [a_tp, (evalBinOp .add (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1 a_extra_size), (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_fn [a_tp, a_extra_size] h = (defaultCEnv "gc_alloc" [a_tp, (evalBinOp .add (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1 a_extra_size), (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_SIZE" [a_tp] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1))

theorem c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_thm : c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_spec := by unfold c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_spec c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_fn; c_wp

/-- Mirror of `Python/gc.c:2132-2138` (`PyObject_GC_IsTracked`). -/
def c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn : CFunc :=
  { name := "PyObject_GC_IsTracked"
    pyFile := "Python/gc.c"
    lineStart := 2132
    lineEnd := 2138
    params := ["obj"]
    body := (.seq (.ifElse (.binop .and (.call "_PyObject_IS_GC" [(.var "obj")]) (.call "_PyObject_GC_IS_TRACKED" [(.var "obj")])) (.ret (.int 1)) .nop) (.ret (.int 0))) }

def c_Python_gc_c_PyObject_GC_IsTracked_L2132_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .and (defaultCEnv "_PyObject_IS_GC" [a_obj] h).1 (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_obj] (defaultCEnv "_PyObject_IS_GC" [a_obj] h).2).1)).truthy = true → (callCFuncRet c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn [a_obj] h = (.int 1))) ∧
    (((evalBinOp .and (defaultCEnv "_PyObject_IS_GC" [a_obj] h).1 (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_obj] (defaultCEnv "_PyObject_IS_GC" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn [a_obj] h = (.int 0)))

theorem c_Python_gc_c_PyObject_GC_IsTracked_L2132_thm : c_Python_gc_c_PyObject_GC_IsTracked_L2132_spec := by unfold c_Python_gc_c_PyObject_GC_IsTracked_L2132_spec c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn; c_wp

/-- Mirror of `Python/gc.c:2141-2147` (`PyObject_GC_IsFinalized`). -/
def c_Python_gc_c_PyObject_GC_IsFinalized_L2141_fn : CFunc :=
  { name := "PyObject_GC_IsFinalized"
    pyFile := "Python/gc.c"
    lineStart := 2141
    lineEnd := 2147
    params := ["obj"]
    body := (.seq (.ifElse (.binop .and (.call "_PyObject_IS_GC" [(.var "obj")]) (.call "_PyGC_FINALIZED" [(.var "obj")])) (.ret (.int 1)) .nop) (.ret (.int 0))) }

def c_Python_gc_c_PyObject_GC_IsFinalized_L2141_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .and (defaultCEnv "_PyObject_IS_GC" [a_obj] h).1 (defaultCEnv "_PyGC_FINALIZED" [a_obj] (defaultCEnv "_PyObject_IS_GC" [a_obj] h).2).1)).truthy = true → (callCFuncRet c_Python_gc_c_PyObject_GC_IsFinalized_L2141_fn [a_obj] h = (.int 1))) ∧
    (((evalBinOp .and (defaultCEnv "_PyObject_IS_GC" [a_obj] h).1 (defaultCEnv "_PyGC_FINALIZED" [a_obj] (defaultCEnv "_PyObject_IS_GC" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Python_gc_c_PyObject_GC_IsFinalized_L2141_fn [a_obj] h = (.int 0)))

theorem c_Python_gc_c_PyObject_GC_IsFinalized_L2141_thm : c_Python_gc_c_PyObject_GC_IsFinalized_L2141_spec := by unfold c_Python_gc_c_PyObject_GC_IsFinalized_L2141_spec c_Python_gc_c_PyObject_GC_IsFinalized_L2141_fn; c_wp

/-- Mirror of `Python/gc.c:1786-1790` (`PyGC_IsEnabled`). -/
def c_Python_gc_c_PyGC_IsEnabled_L1786_fn : CFunc :=
  { name := "PyGC_IsEnabled"
    pyFile := "Python/gc.c"
    lineStart := 1786
    lineEnd := 1790
    params := []
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.ret (.field (.var "gcstate") "enabled"))) }

def c_Python_gc_c_PyGC_IsEnabled_L1786_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_gc_c_PyGC_IsEnabled_L1786_fn [] h = (match (defaultCEnv "get_gc_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_gc_state" [] h).2.fields o "enabled" | v => CVal.opaque "field:enabled" [v])

theorem c_Python_gc_c_PyGC_IsEnabled_L1786_thm : c_Python_gc_c_PyGC_IsEnabled_L1786_spec := by unfold c_Python_gc_c_PyGC_IsEnabled_L1786_spec c_Python_gc_c_PyGC_IsEnabled_L1786_fn; c_wp

/-- Mirror of `Python/gc.c:1812-1815` (`_PyGC_Collect`). -/
def c_Python_gc_c__PyGC_Collect_L1812_fn : CFunc :=
  { name := "_PyGC_Collect"
    pyFile := "Python/gc.c"
    lineStart := 1812
    lineEnd := 1815
    params := ["tstate", "generation", "reason"]
    body := (.ret (.call "gc_collect_main" [(.var "tstate"), (.var "generation"), (.var "reason")])) }

def c_Python_gc_c__PyGC_Collect_L1812_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_generation : CVal) (a_reason : CVal),
    callCFuncRet c_Python_gc_c__PyGC_Collect_L1812_fn [a_tstate, a_generation, a_reason] h = (defaultCEnv "gc_collect_main" [a_tstate, a_generation, a_reason] h).1

theorem c_Python_gc_c__PyGC_Collect_L1812_thm : c_Python_gc_c__PyGC_Collect_L1812_spec := by unfold c_Python_gc_c__PyGC_Collect_L1812_spec c_Python_gc_c__PyGC_Collect_L1812_fn; c_wp

/-- Mirror of `Python/gc.c:1818-1827` (`_PyGC_CollectNoFail`). -/
def c_Python_gc_c__PyGC_CollectNoFail_L1818_fn : CFunc :=
  { name := "_PyGC_CollectNoFail"
    pyFile := "Python/gc.c"
    lineStart := 1818
    lineEnd := 1827
    params := ["tstate"]
    body := (.exprStmt (.call "gc_collect_main" [(.var "tstate"), (.binop .sub (.int 3) (.int 1)), (.var "_Py_GC_REASON_SHUTDOWN")])) }

def c_Python_gc_c__PyGC_CollectNoFail_L1818_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_gc_c__PyGC_CollectNoFail_L1818_fn [a_tstate] h).fields = ((defaultCEnv "gc_collect_main" [a_tstate, (evalBinOp .sub (.int 3) (.int 1)), .null] h).2).fields ∧
    (callCFuncHeap c_Python_gc_c__PyGC_CollectNoFail_L1818_fn [a_tstate] h).exc = ((defaultCEnv "gc_collect_main" [a_tstate, (evalBinOp .sub (.int 3) (.int 1)), .null] h).2).exc

theorem c_Python_gc_c__PyGC_CollectNoFail_L1818_thm : c_Python_gc_c__PyGC_CollectNoFail_L1818_spec := by unfold c_Python_gc_c__PyGC_CollectNoFail_L1818_spec c_Python_gc_c__PyGC_CollectNoFail_L1818_fn; c_wp

/-- Mirror of `Python/gc.c:1872-1877` (`finalize_unlink_gc_head`). -/
def c_Python_gc_c_finalize_unlink_gc_head_L1872_fn : CFunc :=
  { name := "finalize_unlink_gc_head"
    pyFile := "Python/gc.c"
    lineStart := 1872
    lineEnd := 1877
    params := ["gc"]
    body := (.seq (.callAssign "prev" "_PyGCHead_PREV" [(.var "gc")]) (.seq (.callAssign "next" "_PyGCHead_NEXT" [(.var "gc")]) (.seq (.exprStmt (.call "_PyGCHead_SET_NEXT" [(.var "prev"), (.var "next")])) (.exprStmt (.call "_PyGCHead_SET_PREV" [(.var "next"), (.var "prev")]))))) }

def c_Python_gc_c_finalize_unlink_gc_head_L1872_spec : Prop :=
  ∀ (h : CHeap) (a_gc : CVal),
    (callCFuncHeap c_Python_gc_c_finalize_unlink_gc_head_L1872_fn [a_gc] h).fields = ((defaultCEnv "_PyGCHead_SET_PREV" [(defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).1, (defaultCEnv "_PyGCHead_PREV" [a_gc] h).1] (defaultCEnv "_PyGCHead_SET_NEXT" [(defaultCEnv "_PyGCHead_PREV" [a_gc] h).1, (defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).1] (defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_gc_c_finalize_unlink_gc_head_L1872_fn [a_gc] h).exc = ((defaultCEnv "_PyGCHead_SET_PREV" [(defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).1, (defaultCEnv "_PyGCHead_PREV" [a_gc] h).1] (defaultCEnv "_PyGCHead_SET_NEXT" [(defaultCEnv "_PyGCHead_PREV" [a_gc] h).1, (defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).1] (defaultCEnv "_PyGCHead_NEXT" [a_gc] (defaultCEnv "_PyGCHead_PREV" [a_gc] h).2).2).2).2).exc

theorem c_Python_gc_c_finalize_unlink_gc_head_L1872_thm : c_Python_gc_c_finalize_unlink_gc_head_L1872_spec := by unfold c_Python_gc_c_finalize_unlink_gc_head_L1872_spec c_Python_gc_c_finalize_unlink_gc_head_L1872_fn; c_wp

/-- Mirror of `Python/gc.c:1911-1914` (`_PyGC_Dump`). -/
def c_Python_gc_c__PyGC_Dump_L1911_fn : CFunc :=
  { name := "_PyGC_Dump"
    pyFile := "Python/gc.c"
    lineStart := 1911
    lineEnd := 1914
    params := ["g"]
    body := (.exprStmt (.call "PyObject_Dump" [(.call "_Py_FROM_GC" [(.var "g")])])) }

def c_Python_gc_c__PyGC_Dump_L1911_spec : Prop :=
  ∀ (h : CHeap) (a_g : CVal),
    (callCFuncHeap c_Python_gc_c__PyGC_Dump_L1911_fn [a_g] h).fields = ((defaultCEnv "PyObject_Dump" [(defaultCEnv "_Py_FROM_GC" [a_g] h).1] (defaultCEnv "_Py_FROM_GC" [a_g] h).2).2).fields ∧
    (callCFuncHeap c_Python_gc_c__PyGC_Dump_L1911_fn [a_g] h).exc = ((defaultCEnv "PyObject_Dump" [(defaultCEnv "_Py_FROM_GC" [a_g] h).1] (defaultCEnv "_Py_FROM_GC" [a_g] h).2).2).exc

theorem c_Python_gc_c__PyGC_Dump_L1911_thm : c_Python_gc_c__PyGC_Dump_L1911_spec := by unfold c_Python_gc_c__PyGC_Dump_L1911_spec c_Python_gc_c__PyGC_Dump_L1911_fn; c_wp

/-- Mirror of `Python/gc.c:1935-1951` (`PyObject_GC_Track`). -/
def c_Python_gc_c_PyObject_GC_Track_L1935_fn : CFunc :=
  { name := "PyObject_GC_Track"
    pyFile := "Python/gc.c"
    lineStart := 1935
    lineEnd := 1951
    params := ["op_raw"]
    body := (.seq (.assignLocal "op" (.var "op_raw")) (.seq (.ifElse (.call "_PyObject_GC_IS_TRACKED" [(.var "op")]) (.exprStmt (.call "_PyObject_AssertFailed" [(.var "op"), (.int 0), (.str "object already tracked by the garbage collector"), (.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1941), (.str "__func__")])) .nop) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1943), (.var "op")])))) }

def c_Python_gc_c_PyObject_GC_Track_L1935_spec : Prop :=
  ∀ (h : CHeap) (a_op_raw : CVal),
    (((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).1).truthy = true → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Track_L1935_fn [a_op_raw] h).fields = ((defaultCEnv "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1943), a_op_raw] (defaultCEnv "_PyObject_AssertFailed" [a_op_raw, (.int 0), (.str "object already tracked by the garbage collector"), (.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1941), (.str "__func__")] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Track_L1935_fn [a_op_raw] h).exc = ((defaultCEnv "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1943), a_op_raw] (defaultCEnv "_PyObject_AssertFailed" [a_op_raw, (.int 0), (.str "object already tracked by the garbage collector"), (.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1941), (.str "__func__")] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).2).exc)) ∧
    (((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).1).truthy = false → ((callCFuncHeap c_Python_gc_c_PyObject_GC_Track_L1935_fn [a_op_raw] h).fields = ((defaultCEnv "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1943), a_op_raw] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_Track_L1935_fn [a_op_raw] h).exc = ((defaultCEnv "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1943), a_op_raw] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).exc))

theorem c_Python_gc_c_PyObject_GC_Track_L1935_thm : c_Python_gc_c_PyObject_GC_Track_L1935_spec := by unfold c_Python_gc_c_PyObject_GC_Track_L1935_spec c_Python_gc_c_PyObject_GC_Track_L1935_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-funcobject-c-sm-descr-get-L1799"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_descr_get"]
    statement := "sm_descr_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1799-1803"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_descr_get_L1799_spec
    thm := some ``c_Objects_funcobject_c_sm_descr_get_L1799_thm },
  { id := "c-wp-Objects-funcobject-c-sm-init-L1842"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_init"]
    statement := "sm_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1842-1854"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_init_L1842_spec
    thm := some ``c_Objects_funcobject_c_sm_init_L1842_thm },
  { id := "c-wp-Objects-funcobject-c-sm-call-L1857"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_call"]
    statement := "sm_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1857-1861"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_call_L1857_spec
    thm := some ``c_Objects_funcobject_c_sm_call_L1857_thm },
  { id := "c-wp-Objects-funcobject-c-sm-get-isabstractmethod-L1870"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_get___isabstractmethod__"]
    statement := "sm_get___isabstractmethod__ satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1870-1881"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_spec
    thm := some ``c_Objects_funcobject_c_sm_get___isabstractmethod___L1870_thm },
  { id := "c-wp-Objects-funcobject-c-sm-repr-L1923"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_repr"]
    statement := "sm_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1923-1927"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_repr_L1923_spec
    thm := some ``c_Objects_funcobject_c_sm_repr_L1923_thm },
  { id := "c-wp-Objects-funcobject-c-PyStaticMethod-New-L1993"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyStaticMethod_New"]
    statement := "PyStaticMethod_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1993-2006"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyStaticMethod_New_L1993_spec
    thm := some ``c_Objects_funcobject_c_PyStaticMethod_New_L1993_thm },
  { id := "c-wp-Objects-funcobject-c-PyClassMethod-GetFunc-L2009"
    pyFile := "Objects/funcobject.c"
    pyFns := ["_PyClassMethod_GetFunc"]
    statement := "_PyClassMethod_GetFunc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:2009-2013"
    status := .proven
    prop := ``c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_spec
    thm := some ``c_Objects_funcobject_c__PyClassMethod_GetFunc_L2009_thm },
  { id := "c-wp-Objects-funcobject-c-PyStaticMethod-GetFunc-L2016"
    pyFile := "Objects/funcobject.c"
    pyFns := ["_PyStaticMethod_GetFunc"]
    statement := "_PyStaticMethod_GetFunc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:2016-2020"
    status := .proven
    prop := ``c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_spec
    thm := some ``c_Objects_funcobject_c__PyStaticMethod_GetFunc_L2016_thm },
  { id := "c-wp-Python-gc-c-gc-is-collecting-L59"
    pyFile := "Python/gc.c"
    pyFns := ["gc_is_collecting"]
    statement := "gc_is_collecting satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:59-62"
    status := .proven
    prop := ``c_Python_gc_c_gc_is_collecting_L59_spec
    thm := some ``c_Python_gc_c_gc_is_collecting_L59_thm },
  { id := "c-wp-Python-gc-c-gc-clear-collecting-L65"
    pyFile := "Python/gc.c"
    pyFns := ["gc_clear_collecting"]
    statement := "gc_clear_collecting satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:65-68"
    status := .proven
    prop := ``c_Python_gc_c_gc_clear_collecting_L65_spec
    thm := some ``c_Python_gc_c_gc_clear_collecting_L65_thm },
  { id := "c-wp-Python-gc-c-gc-get-refs-L71"
    pyFile := "Python/gc.c"
    pyFns := ["gc_get_refs"]
    statement := "gc_get_refs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:71-74"
    status := .proven
    prop := ``c_Python_gc_c_gc_get_refs_L71_spec
    thm := some ``c_Python_gc_c_gc_get_refs_L71_thm },
  { id := "c-wp-Python-gc-c-gc-set-refs-L77"
    pyFile := "Python/gc.c"
    pyFns := ["gc_set_refs"]
    statement := "gc_set_refs satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:77-81"
    status := .proven
    prop := ``c_Python_gc_c_gc_set_refs_L77_spec
    thm := some ``c_Python_gc_c_gc_set_refs_L77_thm },
  { id := "c-wp-Python-gc-c-gc-reset-refs-L84"
    pyFile := "Python/gc.c"
    pyFns := ["gc_reset_refs"]
    statement := "gc_reset_refs satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:84-89"
    status := .proven
    prop := ``c_Python_gc_c_gc_reset_refs_L84_spec
    thm := some ``c_Python_gc_c_gc_reset_refs_L84_thm },
  { id := "c-wp-Python-gc-c-gc-decref-L92"
    pyFile := "Python/gc.c"
    pyFns := ["gc_decref"]
    statement := "gc_decref satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:92-98"
    status := .proven
    prop := ``c_Python_gc_c_gc_decref_L92_spec
    thm := some ``c_Python_gc_c_gc_decref_L92_thm },
  { id := "c-wp-Python-gc-c-get-gc-state-L105"
    pyFile := "Python/gc.c"
    pyFns := ["get_gc_state"]
    statement := "get_gc_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:105-109"
    status := .proven
    prop := ``c_Python_gc_c_get_gc_state_L105_spec
    thm := some ``c_Python_gc_c_get_gc_state_L105_thm },
  { id := "c-wp-Python-gc-c-gc-list-init-L210"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_init"]
    statement := "gc_list_init satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Python/gc.c:210-216"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_init_L210_spec
    thm := some ``c_Python_gc_c_gc_list_init_L210_thm },
  { id := "c-wp-Python-gc-c-gc-list-is-empty-L219"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_is_empty"]
    statement := "gc_list_is_empty satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:219-222"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_is_empty_L219_spec
    thm := some ``c_Python_gc_c_gc_list_is_empty_L219_thm },
  { id := "c-wp-Python-gc-c-gc-list-append-L226"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_append"]
    statement := "gc_list_append satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:226-237"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_append_L226_spec
    thm := some ``c_Python_gc_c_gc_list_append_L226_thm },
  { id := "c-wp-Python-gc-c-gc-list-remove-L241"
    pyFile := "Python/gc.c"
    pyFns := ["gc_list_remove"]
    statement := "gc_list_remove satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:241-250"
    status := .proven
    prop := ``c_Python_gc_c_gc_list_remove_L241_spec
    thm := some ``c_Python_gc_c_gc_list_remove_L241_thm },
  { id := "c-wp-Python-gc-c-visit-decref-L440"
    pyFile := "Python/gc.c"
    pyFns := ["visit_decref"]
    statement := "visit_decref satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:440-456"
    status := .proven
    prop := ``c_Python_gc_c_visit_decref_L440_spec
    thm := some ``c_Python_gc_c_visit_decref_L440_thm },
  { id := "c-wp-Python-gc-c-visit-move-L737"
    pyFile := "Python/gc.c"
    pyFns := ["visit_move"]
    statement := "visit_move satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:737-749"
    status := .proven
    prop := ``c_Python_gc_c_visit_move_L737_spec
    thm := some ``c_Python_gc_c_visit_move_L737_thm },
  { id := "c-wp-Python-gc-c-debug-cycle-L1005"
    pyFile := "Python/gc.c"
    pyFns := ["debug_cycle"]
    statement := "debug_cycle satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1005-1009"
    status := .proven
    prop := ``c_Python_gc_c_debug_cycle_L1005_spec
    thm := some ``c_Python_gc_c_debug_cycle_L1005_thm },
  { id := "c-wp-Python-gc-c-handle-resurrected-objects-L1235"
    pyFile := "Python/gc.c"
    pyFns := ["handle_resurrected_objects"]
    statement := "handle_resurrected_objects satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1235-1251"
    status := .proven
    prop := ``c_Python_gc_c_handle_resurrected_objects_L1235_spec
    thm := some ``c_Python_gc_c_handle_resurrected_objects_L1235_thm },
  { id := "c-wp-Python-gc-c-PyGC-GetFreezeCount-L1760"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_GetFreezeCount"]
    statement := "_PyGC_GetFreezeCount satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1760-1764"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_GetFreezeCount_L1760_spec
    thm := some ``c_Python_gc_c__PyGC_GetFreezeCount_L1760_thm },
  { id := "c-wp-Python-gc-c-PyGC-Enable-L1768"
    pyFile := "Python/gc.c"
    pyFns := ["PyGC_Enable"]
    statement := "PyGC_Enable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1768-1774"
    status := .proven
    prop := ``c_Python_gc_c_PyGC_Enable_L1768_spec
    thm := some ``c_Python_gc_c_PyGC_Enable_L1768_thm },
  { id := "c-wp-Python-gc-c-PyGC-Disable-L1777"
    pyFile := "Python/gc.c"
    pyFns := ["PyGC_Disable"]
    statement := "PyGC_Disable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1777-1783"
    status := .proven
    prop := ``c_Python_gc_c_PyGC_Disable_L1777_spec
    thm := some ``c_Python_gc_c_PyGC_Disable_L1777_thm },
  { id := "c-wp-Python-gc-c-PyUnstable-Object-GC-NewWithExtraData-L2070"
    pyFile := "Python/gc.c"
    pyFns := ["PyUnstable_Object_GC_NewWithExtraData"]
    statement := "PyUnstable_Object_GC_NewWithExtraData satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:2070-2081"
    status := .proven
    prop := ``c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_spec
    thm := some ``c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-IsTracked-L2132"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_GC_IsTracked"]
    statement := "PyObject_GC_IsTracked satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:2132-2138"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_GC_IsTracked_L2132_spec
    thm := some ``c_Python_gc_c_PyObject_GC_IsTracked_L2132_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-IsFinalized-L2141"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_GC_IsFinalized"]
    statement := "PyObject_GC_IsFinalized satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:2141-2147"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_GC_IsFinalized_L2141_spec
    thm := some ``c_Python_gc_c_PyObject_GC_IsFinalized_L2141_thm },
  { id := "c-wp-Python-gc-c-PyGC-IsEnabled-L1786"
    pyFile := "Python/gc.c"
    pyFns := ["PyGC_IsEnabled"]
    statement := "PyGC_IsEnabled satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1786-1790"
    status := .proven
    prop := ``c_Python_gc_c_PyGC_IsEnabled_L1786_spec
    thm := some ``c_Python_gc_c_PyGC_IsEnabled_L1786_thm },
  { id := "c-wp-Python-gc-c-PyGC-Collect-L1812"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_Collect"]
    statement := "_PyGC_Collect satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1812-1815"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_Collect_L1812_spec
    thm := some ``c_Python_gc_c__PyGC_Collect_L1812_thm },
  { id := "c-wp-Python-gc-c-PyGC-CollectNoFail-L1818"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_CollectNoFail"]
    statement := "_PyGC_CollectNoFail satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1818-1827"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_CollectNoFail_L1818_spec
    thm := some ``c_Python_gc_c__PyGC_CollectNoFail_L1818_thm },
  { id := "c-wp-Python-gc-c-finalize-unlink-gc-head-L1872"
    pyFile := "Python/gc.c"
    pyFns := ["finalize_unlink_gc_head"]
    statement := "finalize_unlink_gc_head satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1872-1877"
    status := .proven
    prop := ``c_Python_gc_c_finalize_unlink_gc_head_L1872_spec
    thm := some ``c_Python_gc_c_finalize_unlink_gc_head_L1872_thm },
  { id := "c-wp-Python-gc-c-PyGC-Dump-L1911"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_Dump"]
    statement := "_PyGC_Dump satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1911-1914"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_Dump_L1911_spec
    thm := some ``c_Python_gc_c__PyGC_Dump_L1911_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-Track-L1935"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_GC_Track"]
    statement := "PyObject_GC_Track satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1935-1951"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_GC_Track_L1935_spec
    thm := some ``c_Python_gc_c_PyObject_GC_Track_L1935_thm }
]

end PyLean.CWP.CWave11e
