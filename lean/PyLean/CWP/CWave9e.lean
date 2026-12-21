import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/setobject.c:3029-3036` (`PyFrozenSet_New`). -/
def c_Objects_setobject_c_PyFrozenSet_New_L3029_fn : CFunc :=
  { name := "PyFrozenSet_New"
    pyFile := "Objects/setobject.c"
    lineStart := 3029
    lineEnd := 3036
    params := ["iterable"]
    body := (.seq (.callAssign "result" "make_new_set" [(.unop .addr (.var "PyFrozenSet_Type")), (.var "iterable")]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.exprStmt (.call "_PyFrozenSet_MaybeUntrack" [(.var "result")])) .nop) (.ret (.var "result")))) }

def c_Objects_setobject_c_PyFrozenSet_New_L3029_spec : Prop :=
  ∀ (h : CHeap) (a_iterable : CVal),
    (((evalBinOp .ne (defaultCEnv "make_new_set" [(evalUnOp .addr .null), a_iterable] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_PyFrozenSet_New_L3029_fn [a_iterable] h = (defaultCEnv "make_new_set" [(evalUnOp .addr .null), a_iterable] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "make_new_set" [(evalUnOp .addr .null), a_iterable] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_PyFrozenSet_New_L3029_fn [a_iterable] h = (defaultCEnv "make_new_set" [(evalUnOp .addr .null), a_iterable] h).1))

theorem c_Objects_setobject_c_PyFrozenSet_New_L3029_thm : c_Objects_setobject_c_PyFrozenSet_New_L3029_spec := by unfold c_Objects_setobject_c_PyFrozenSet_New_L3029_spec c_Objects_setobject_c_PyFrozenSet_New_L3029_fn; c_wp

/-- Mirror of `Objects/setobject.c:3049-3057` (`PySet_Clear`). -/
def c_Objects_setobject_c_PySet_Clear_L3049_fn : CFunc :=
  { name := "PySet_Clear"
    pyFile := "Objects/setobject.c"
    lineStart := 3049
    lineEnd := 3057
    params := ["set"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3052)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "set_clear" [(.var "set"), (.int 0)])) (.ret (.int 0)))) }

def c_Objects_setobject_c_PySet_Clear_L3049_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Clear_L3049_fn [a_set] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Clear_L3049_fn [a_set] h = (.int 0)))

theorem c_Objects_setobject_c_PySet_Clear_L3049_thm : c_Objects_setobject_c_PySet_Clear_L3049_spec := by unfold c_Objects_setobject_c_PySet_Clear_L3049_spec c_Objects_setobject_c_PySet_Clear_L3049_fn; c_wp

/-- Mirror of `Objects/setobject.c:3060-3063` (`_PySet_ClearInternal`). -/
def c_Objects_setobject_c__PySet_ClearInternal_L3060_fn : CFunc :=
  { name := "_PySet_ClearInternal"
    pyFile := "Objects/setobject.c"
    lineStart := 3060
    lineEnd := 3063
    params := ["so"]
    body := (.exprStmt (.call "set_clear_internal" [(.var "so")])) }

def c_Objects_setobject_c__PySet_ClearInternal_L3060_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal),
    (callCFuncHeap c_Objects_setobject_c__PySet_ClearInternal_L3060_fn [a_so] h).fields = ((defaultCEnv "set_clear_internal" [a_so] h).2).fields ∧
    (callCFuncHeap c_Objects_setobject_c__PySet_ClearInternal_L3060_fn [a_so] h).exc = ((defaultCEnv "set_clear_internal" [a_so] h).2).exc

theorem c_Objects_setobject_c__PySet_ClearInternal_L3060_thm : c_Objects_setobject_c__PySet_ClearInternal_L3060_spec := by unfold c_Objects_setobject_c__PySet_ClearInternal_L3060_spec c_Objects_setobject_c__PySet_ClearInternal_L3060_fn; c_wp

/-- Mirror of `Objects/setobject.c:3083-3095` (`PySet_Discard`). -/
def c_Objects_setobject_c_PySet_Discard_L3083_fn : CFunc :=
  { name := "PySet_Discard"
    pyFile := "Objects/setobject.c"
    lineStart := 3083
    lineEnd := 3095
    params := ["set", "key"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3086)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "rv" "set_discard_key" [(.var "set"), (.var "key")]) (.ret (.var "rv")))) }

def c_Objects_setobject_c_PySet_Discard_L3083_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal) (a_key : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Discard_L3083_fn [a_set, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Discard_L3083_fn [a_set, a_key] h = (defaultCEnv "set_discard_key" [a_set, a_key] (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Objects_setobject_c_PySet_Discard_L3083_thm : c_Objects_setobject_c_PySet_Discard_L3083_spec := by unfold c_Objects_setobject_c_PySet_Discard_L3083_spec c_Objects_setobject_c_PySet_Discard_L3083_fn; c_wp

/-- Mirror of `Objects/setobject.c:3159-3166` (`PySet_Pop`). -/
def c_Objects_setobject_c_PySet_Pop_L3159_fn : CFunc :=
  { name := "PySet_Pop"
    pyFile := "Objects/setobject.c"
    lineStart := 3159
    lineEnd := 3166
    params := ["set"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3162)])) (.ret (.int 0))) .nop) (.ret (.call "set_pop" [(.var "set"), (.int 0)]))) }

def c_Objects_setobject_c_PySet_Pop_L3159_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Pop_L3159_fn [a_set] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Pop_L3159_fn [a_set] h = (defaultCEnv "set_pop" [a_set, (.int 0)] (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Objects_setobject_c_PySet_Pop_L3159_thm : c_Objects_setobject_c_PySet_Pop_L3159_spec := by unfold c_Objects_setobject_c_PySet_Pop_L3159_spec c_Objects_setobject_c_PySet_Pop_L3159_fn; c_wp

/-- Mirror of `Objects/setobject.c:3169-3176` (`_PySet_Update`). -/
def c_Objects_setobject_c__PySet_Update_L3169_fn : CFunc :=
  { name := "_PySet_Update"
    pyFile := "Objects/setobject.c"
    lineStart := 3169
    lineEnd := 3176
    params := ["set", "iterable"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3172)])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "set_update_internal" [(.var "set"), (.var "iterable")]))) }

def c_Objects_setobject_c__PySet_Update_L3169_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal) (a_iterable : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_Update_L3169_fn [a_set, a_iterable] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).1 (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_setobject_c__PySet_Update_L3169_fn [a_set, a_iterable] h = (defaultCEnv "set_update_internal" [a_set, a_iterable] (defaultCEnv "PyType_IsSubtype" [(defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).1, (evalUnOp .addr .null)] (defaultCEnv "_Py_TYPE_impl" [a_set] (defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Objects_setobject_c__PySet_Update_L3169_thm : c_Objects_setobject_c__PySet_Update_L3169_spec := by unfold c_Objects_setobject_c__PySet_Update_L3169_spec c_Objects_setobject_c__PySet_Update_L3169_fn; c_wp

/-- Mirror of `Python/pytime.c:78-88` (`_PyTimeFraction_Set`). -/
def c_Python_pytime_c__PyTimeFraction_Set_L78_fn : CFunc :=
  { name := "_PyTimeFraction_Set"
    pyFile := "Python/pytime.c"
    lineStart := 78
    lineEnd := 88
    params := ["frac", "numer", "denom"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "numer") (.int 1)) (.binop .lt (.var "denom") (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "gcd" "_PyTime_GCD" [(.var "numer"), (.var "denom")]) (.seq (.assignField (.var "frac") "numer" (.binop .div (.var "numer") (.var "gcd"))) (.seq (.assignField (.var "frac") "denom" (.binop .div (.var "denom") (.var "gcd"))) (.ret (.int 0)))))) }

def c_Python_pytime_c__PyTimeFraction_Set_L78_spec : Prop :=
  ∀ (h : CHeap) (o_frac : Nat) (a_numer : CVal) (a_denom : CVal),
    (((evalBinOp .or (evalBinOp .lt a_numer (.int 1)) (evalBinOp .lt a_denom (.int 1)))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTimeFraction_Set_L78_fn [(.ptr o_frac), a_numer, a_denom] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_numer (.int 1)) (evalBinOp .lt a_denom (.int 1)))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTimeFraction_Set_L78_fn [(.ptr o_frac), a_numer, a_denom] h = (.int 0)))

theorem c_Python_pytime_c__PyTimeFraction_Set_L78_thm : c_Python_pytime_c__PyTimeFraction_Set_L78_spec := by unfold c_Python_pytime_c__PyTimeFraction_Set_L78_spec c_Python_pytime_c__PyTimeFraction_Set_L78_fn; c_wp

/-- Mirror of `Python/pytime.c:92-95` (`_PyTimeFraction_Resolution`). -/
def c_Python_pytime_c__PyTimeFraction_Resolution_L92_fn : CFunc :=
  { name := "_PyTimeFraction_Resolution"
    pyFile := "Python/pytime.c"
    lineStart := 92
    lineEnd := 95
    params := ["frac"]
    body := (.ret (.binop .div (.binop .div (.field (.var "frac") "numer") (.field (.var "frac") "denom")) (.opaque "float_1.0E+9" []))) }

def c_Python_pytime_c__PyTimeFraction_Resolution_L92_spec : Prop :=
  ∀ (h : CHeap) (o_frac : Nat),
    callCFuncRet c_Python_pytime_c__PyTimeFraction_Resolution_L92_fn [(.ptr o_frac)] h = (evalBinOp .div (evalBinOp .div (h.fields o_frac "numer") (h.fields o_frac "denom")) (.opaque "float_1.0E+9" []))

theorem c_Python_pytime_c__PyTimeFraction_Resolution_L92_thm : c_Python_pytime_c__PyTimeFraction_Resolution_L92_spec := by unfold c_Python_pytime_c__PyTimeFraction_Resolution_L92_spec c_Python_pytime_c__PyTimeFraction_Resolution_L92_fn; c_wp

/-- Mirror of `Python/pytime.c:99-103` (`pytime_time_t_overflow`). -/
def c_Python_pytime_c_pytime_time_t_overflow_L99_fn : CFunc :=
  { name := "pytime_time_t_overflow"
    pyFile := "Python/pytime.c"
    lineStart := 99
    lineEnd := 103
    params := []
    body := (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "timestamp out of range for platform time_t")])) }

def c_Python_pytime_c_pytime_time_t_overflow_L99_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pytime_c_pytime_time_t_overflow_L99_fn [] h).exc.isSome = true

theorem c_Python_pytime_c_pytime_time_t_overflow_L99_thm : c_Python_pytime_c_pytime_time_t_overflow_L99_spec := by unfold c_Python_pytime_c_pytime_time_t_overflow_L99_spec c_Python_pytime_c_pytime_time_t_overflow_L99_fn; c_wp

/-- Mirror of `Python/pytime.c:107-111` (`pytime_overflow`). -/
def c_Python_pytime_c_pytime_overflow_L107_fn : CFunc :=
  { name := "pytime_overflow"
    pyFile := "Python/pytime.c"
    lineStart := 107
    lineEnd := 111
    params := []
    body := (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "timestamp out of range for C PyTime_t")])) }

def c_Python_pytime_c_pytime_overflow_L107_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pytime_c_pytime_overflow_L107_fn [] h).exc.isSome = true

theorem c_Python_pytime_c_pytime_overflow_L107_thm : c_Python_pytime_c_pytime_overflow_L107_spec := by unfold c_Python_pytime_c_pytime_overflow_L107_spec c_Python_pytime_c_pytime_overflow_L107_fn; c_wp

/-- Mirror of `Python/pytime.c:116-130` (`pytime_add`). -/
def c_Python_pytime_c_pytime_add_L116_fn : CFunc :=
  { name := "pytime_add"
    pyFile := "Python/pytime.c"
    lineStart := 116
    lineEnd := 130
    params := ["t1", "t2"]
    body := (.ifElse (.binop .and (.binop .gt (.var "t2") (.int 0)) (.binop .gt (.unop .deref (.var "t1")) (.binop .sub (.int 9223372036854775807) (.var "t2")))) (.seq (.exprStmt (.int 9223372036854775807)) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .and (.binop .lt (.var "t2") (.int 0)) (.binop .lt (.unop .deref (.var "t1")) (.binop .sub (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "t2")))) (.seq (.exprStmt (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1))) (.ret (.unop .neg (.int 1)))) (.ret (.int 0)))) }

def c_Python_pytime_c_pytime_add_L116_spec : Prop :=
  ∀ (h : CHeap) (a_t1 : CVal) (a_t2 : CVal),
    (((evalBinOp .and (evalBinOp .gt a_t2 (.int 0)) (evalBinOp .gt (evalUnOp .deref a_t1) (evalBinOp .sub (.int 9223372036854775807) a_t2)))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_add_L116_fn [a_t1, a_t2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .gt a_t2 (.int 0)) (evalBinOp .gt (evalUnOp .deref a_t1) (evalBinOp .sub (.int 9223372036854775807) a_t2)))).truthy = false → ((evalBinOp .and (evalBinOp .lt a_t2 (.int 0)) (evalBinOp .lt (evalUnOp .deref a_t1) (evalBinOp .sub (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)) a_t2)))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_add_L116_fn [a_t1, a_t2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .gt a_t2 (.int 0)) (evalBinOp .gt (evalUnOp .deref a_t1) (evalBinOp .sub (.int 9223372036854775807) a_t2)))).truthy = false → ((evalBinOp .and (evalBinOp .lt a_t2 (.int 0)) (evalBinOp .lt (evalUnOp .deref a_t1) (evalBinOp .sub (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)) a_t2)))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_add_L116_fn [a_t1, a_t2] h = (.int 0)))

theorem c_Python_pytime_c_pytime_add_L116_thm : c_Python_pytime_c_pytime_add_L116_spec := by unfold c_Python_pytime_c_pytime_add_L116_spec c_Python_pytime_c_pytime_add_L116_fn; c_wp

/-- Mirror of `Python/pytime.c:134-138` (`_PyTime_Add`). -/
def c_Python_pytime_c__PyTime_Add_L134_fn : CFunc :=
  { name := "_PyTime_Add"
    pyFile := "Python/pytime.c"
    lineStart := 134
    lineEnd := 138
    params := ["t1", "t2"]
    body := (.seq (.exprStmt (.call "pytime_add" [(.unop .addr (.var "t1")), (.var "t2")])) (.ret (.var "t1"))) }

def c_Python_pytime_c__PyTime_Add_L134_spec : Prop :=
  ∀ (h : CHeap) (a_t1 : CVal) (a_t2 : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_Add_L134_fn [a_t1, a_t2] h = a_t1

theorem c_Python_pytime_c__PyTime_Add_L134_thm : c_Python_pytime_c__PyTime_Add_L134_spec := by unfold c_Python_pytime_c__PyTime_Add_L134_spec c_Python_pytime_c__PyTime_Add_L134_fn; c_wp

/-- Mirror of `Python/pytime.c:142-151` (`pytime_mul_check_overflow`). -/
def c_Python_pytime_c_pytime_mul_check_overflow_L142_fn : CFunc :=
  { name := "pytime_mul_check_overflow"
    pyFile := "Python/pytime.c"
    lineStart := 142
    lineEnd := 151
    params := ["a", "b"]
    body := (.ifElse (.binop .ne (.var "b") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .or (.binop .lt (.var "a") (.binop .div (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "b"))) (.binop .lt (.binop .div (.int 9223372036854775807) (.var "b")) (.var "a"))))) (.ret (.int 0))) }

def c_Python_pytime_c_pytime_mul_check_overflow_L142_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    (((evalBinOp .ne a_b (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_mul_check_overflow_L142_fn [a_a, a_b] h = (evalBinOp .or (evalBinOp .lt a_a (evalBinOp .div (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)) a_b)) (evalBinOp .lt (evalBinOp .div (.int 9223372036854775807) a_b) a_a)))) ∧
    (((evalBinOp .ne a_b (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_mul_check_overflow_L142_fn [a_a, a_b] h = (.int 0)))

theorem c_Python_pytime_c_pytime_mul_check_overflow_L142_thm : c_Python_pytime_c_pytime_mul_check_overflow_L142_spec := by unfold c_Python_pytime_c_pytime_mul_check_overflow_L142_spec c_Python_pytime_c_pytime_mul_check_overflow_L142_fn; c_wp

/-- Mirror of `Python/pytime.c:156-167` (`pytime_mul`). -/
def c_Python_pytime_c_pytime_mul_L156_fn : CFunc :=
  { name := "pytime_mul"
    pyFile := "Python/pytime.c"
    lineStart := 156
    lineEnd := 167
    params := ["t", "k"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.call "pytime_mul_check_overflow" [(.unop .deref (.var "t")), (.var "k")]) (.seq (.exprStmt (.ite (.binop .ge (.unop .deref (.var "t")) (.int 0)) (.int 9223372036854775807) (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)))) (.ret (.unop .neg (.int 1)))) (.ret (.int 0)))) }

def c_Python_pytime_c_pytime_mul_L156_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_k : CVal),
    (((defaultCEnv "pytime_mul_check_overflow" [(evalUnOp .deref a_t), a_k] h).1).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_mul_L156_fn [a_t, a_k] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "pytime_mul_check_overflow" [(evalUnOp .deref a_t), a_k] h).1).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_mul_L156_fn [a_t, a_k] h = (.int 0)))

theorem c_Python_pytime_c_pytime_mul_L156_thm : c_Python_pytime_c_pytime_mul_L156_spec := by unfold c_Python_pytime_c_pytime_mul_L156_spec c_Python_pytime_c_pytime_mul_L156_fn; c_wp

/-- Mirror of `Python/pytime.c:172-176` (`_PyTime_Mul`). -/
def c_Python_pytime_c__PyTime_Mul_L172_fn : CFunc :=
  { name := "_PyTime_Mul"
    pyFile := "Python/pytime.c"
    lineStart := 172
    lineEnd := 176
    params := ["t", "k"]
    body := (.seq (.exprStmt (.call "pytime_mul" [(.unop .addr (.var "t")), (.var "k")])) (.ret (.var "t"))) }

def c_Python_pytime_c__PyTime_Mul_L172_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_k : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_Mul_L172_fn [a_t, a_k] h = a_t

theorem c_Python_pytime_c__PyTime_Mul_L172_thm : c_Python_pytime_c__PyTime_Mul_L172_spec := by unfold c_Python_pytime_c__PyTime_Mul_L172_spec c_Python_pytime_c__PyTime_Mul_L172_fn; c_wp

/-- Mirror of `Python/pytime.c:205-221` (`_PyLong_AsTime_t`). -/
def c_Python_pytime_c__PyLong_AsTime_t_L205_fn : CFunc :=
  { name := "_PyLong_AsTime_t"
    pyFile := "Python/pytime.c"
    lineStart := 205
    lineEnd := 221
    params := ["obj"]
    body := (.seq (.callAssign "val" "PyLong_AsLongLong" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")]) (.exprStmt (.call "pytime_time_t_overflow" [])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "val")))) }

def c_Python_pytime_c__PyLong_AsTime_t_L205_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLong" [a_obj] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_obj] h).2).1)).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_obj] h).2).2).1).truthy = true → (callCFuncRet c_Python_pytime_c__PyLong_AsTime_t_L205_fn [a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLong" [a_obj] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_obj] h).2).1)).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_obj] h).2).2).1).truthy = false → (callCFuncRet c_Python_pytime_c__PyLong_AsTime_t_L205_fn [a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLong" [a_obj] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Python_pytime_c__PyLong_AsTime_t_L205_fn [a_obj] h = (defaultCEnv "PyLong_AsLongLong" [a_obj] h).1))

theorem c_Python_pytime_c__PyLong_AsTime_t_L205_thm : c_Python_pytime_c__PyLong_AsTime_t_L205_spec := by unfold c_Python_pytime_c__PyLong_AsTime_t_L205_spec c_Python_pytime_c__PyLong_AsTime_t_L205_fn; c_wp

/-- Mirror of `Python/pytime.c:225-234` (`_PyLong_FromTime_t`). -/
def c_Python_pytime_c__PyLong_FromTime_t_L225_fn : CFunc :=
  { name := "_PyLong_FromTime_t"
    pyFile := "Python/pytime.c"
    lineStart := 225
    lineEnd := 234
    params := ["t"]
    body := (.ret (.call "PyLong_FromLongLong" [(.var "t")])) }

def c_Python_pytime_c__PyLong_FromTime_t_L225_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal),
    callCFuncRet c_Python_pytime_c__PyLong_FromTime_t_L225_fn [a_t] h = (defaultCEnv "PyLong_FromLongLong" [a_t] h).1

theorem c_Python_pytime_c__PyLong_FromTime_t_L225_thm : c_Python_pytime_c__PyLong_FromTime_t_L225_spec := by unfold c_Python_pytime_c__PyLong_FromTime_t_L225_spec c_Python_pytime_c__PyLong_FromTime_t_L225_fn; c_wp

/-- Mirror of `Python/pytime.c:240-254` (`_PyTime_AsTime_t`). -/
def c_Python_pytime_c__PyTime_AsTime_t_L240_fn : CFunc :=
  { name := "_PyTime_AsTime_t"
    pyFile := "Python/pytime.c"
    lineStart := 240
    lineEnd := 254
    params := ["t", "t2"]
    body := (.seq (.exprStmt (.var "t")) (.ret (.int 0))) }

def c_Python_pytime_c__PyTime_AsTime_t_L240_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_t2 : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_AsTime_t_L240_fn [a_t, a_t2] h = (.int 0)

theorem c_Python_pytime_c__PyTime_AsTime_t_L240_thm : c_Python_pytime_c__PyTime_AsTime_t_L240_spec := by unfold c_Python_pytime_c__PyTime_AsTime_t_L240_spec c_Python_pytime_c__PyTime_AsTime_t_L240_fn; c_wp

/-- Mirror of `Objects/setobject.c:338-343` (`set_add_entry`). -/
def c_Objects_setobject_c_set_add_entry_L338_fn : CFunc :=
  { name := "set_add_entry"
    pyFile := "Objects/setobject.c"
    lineStart := 338
    lineEnd := 343
    params := ["so", "key", "hash"]
    body := (.ret (.call "set_add_entry_takeref" [(.var "so"), (.call "_Py_NewRef" [(.var "key")]), (.var "hash")])) }

def c_Objects_setobject_c_set_add_entry_L338_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_key : CVal) (a_hash : CVal),
    callCFuncRet c_Objects_setobject_c_set_add_entry_L338_fn [a_so, a_key, a_hash] h = (defaultCEnv "set_add_entry_takeref" [a_so, (defaultCEnv "_Py_NewRef" [a_key] h).1, a_hash] (defaultCEnv "_Py_NewRef" [a_key] h).2).1

theorem c_Objects_setobject_c_set_add_entry_L338_thm : c_Objects_setobject_c_set_add_entry_L338_spec := by unfold c_Objects_setobject_c_set_add_entry_L338_spec c_Objects_setobject_c_set_add_entry_L338_fn; c_wp

/-- Mirror of `Objects/setobject.c:362-373` (`_PySet_AddTakeRef`). -/
def c_Objects_setobject_c__PySet_AddTakeRef_L362_fn : CFunc :=
  { name := "_PySet_AddTakeRef"
    pyFile := "Objects/setobject.c"
    lineStart := 362
    lineEnd := 373
    params := ["so", "key"]
    body := (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "set_unhashable_type" [(.var "key")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.call "set_add_entry_takeref" [(.var "so"), (.var "key"), (.var "hash")])))) }

def c_Objects_setobject_c__PySet_AddTakeRef_L362_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_AddTakeRef_L362_fn [a_so, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_setobject_c__PySet_AddTakeRef_L362_fn [a_so, a_key] h = (defaultCEnv "set_add_entry_takeref" [a_so, a_key, (defaultCEnv "_PyObject_HashFast" [a_key] h).1] (defaultCEnv "_PyObject_HashFast" [a_key] h).2).1))

theorem c_Objects_setobject_c__PySet_AddTakeRef_L362_thm : c_Objects_setobject_c__PySet_AddTakeRef_L362_spec := by unfold c_Objects_setobject_c__PySet_AddTakeRef_L362_spec c_Objects_setobject_c__PySet_AddTakeRef_L362_fn; c_wp

/-- Mirror of `Objects/setobject.c:811-819` (`set_repr`). -/
def c_Objects_setobject_c_set_repr_L811_fn : CFunc :=
  { name := "set_repr"
    pyFile := "Objects/setobject.c"
    lineStart := 811
    lineEnd := 819
    params := ["self"]
    body := (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "result" "set_repr_lock_held" [(.var "so")]) (.ret (.var "result")))) }

def c_Objects_setobject_c_set_repr_L811_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_setobject_c_set_repr_L811_fn [a_self] h = (defaultCEnv "set_repr_lock_held" [a_self] h).1

theorem c_Objects_setobject_c_set_repr_L811_thm : c_Objects_setobject_c_set_repr_L811_spec := by unfold c_Objects_setobject_c_set_repr_L811_spec c_Objects_setobject_c_set_repr_L811_fn; c_wp

/-- Mirror of `Objects/setobject.c:822-826` (`set_len`). -/
def c_Objects_setobject_c_set_len_L822_fn : CFunc :=
  { name := "set_len"
    pyFile := "Objects/setobject.c"
    lineStart := 822
    lineEnd := 826
    params := ["self"]
    body := (.seq (.assignLocal "so" (.var "self")) (.ret (.field (.var "so") "used"))) }

def c_Objects_setobject_c_set_len_L822_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_setobject_c_set_len_L822_fn [(.ptr o_self)] h = (h.fields o_self "used")

theorem c_Objects_setobject_c_set_len_L822_thm : c_Objects_setobject_c_set_len_L822_spec := by unfold c_Objects_setobject_c_set_len_L822_spec c_Objects_setobject_c_set_len_L822_fn; c_wp

/-- Mirror of `Objects/setobject.c:1379-1386` (`make_new_set`). -/
def c_Objects_setobject_c_make_new_set_L1379_fn : CFunc :=
  { name := "make_new_set"
    pyFile := "Objects/setobject.c"
    lineStart := 1379
    lineEnd := 1386
    params := ["type", "iterable"]
    body := (.seq (.callAssign "so" "make_new_set_untracked" [(.var "type"), (.var "iterable")]) (.seq (.ifElse (.binop .ne (.var "so") (.int 0)) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 1383), (.var "so")])) .nop) (.ret (.var "so")))) }

def c_Objects_setobject_c_make_new_set_L1379_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_iterable : CVal),
    (((evalBinOp .ne (defaultCEnv "make_new_set_untracked" [a_type, a_iterable] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_set_L1379_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_untracked" [a_type, a_iterable] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "make_new_set_untracked" [a_type, a_iterable] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_L1379_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_untracked" [a_type, a_iterable] h).1))

theorem c_Objects_setobject_c_make_new_set_L1379_thm : c_Objects_setobject_c_make_new_set_L1379_spec := by unfold c_Objects_setobject_c_make_new_set_L1379_spec c_Objects_setobject_c_make_new_set_L1379_fn; c_wp

/-- Mirror of `Objects/setobject.c:1389-1398` (`make_new_set_basetype_untracked`). -/
def c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_fn : CFunc :=
  { name := "make_new_set_basetype_untracked"
    pyFile := "Objects/setobject.c"
    lineStart := 1389
    lineEnd := 1398
    params := ["type", "iterable"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "type") (.unop .addr (.var "PySet_Type"))) (.binop .ne (.var "type") (.unop .addr (.var "PyFrozenSet_Type")))) (.ifElse (.call "PyType_IsSubtype" [(.var "type"), (.unop .addr (.var "PySet_Type"))]) (.assignLocal "type" (.unop .addr (.var "PySet_Type"))) (.assignLocal "type" (.unop .addr (.var "PyFrozenSet_Type")))) .nop) (.ret (.call "make_new_set_untracked" [(.var "type"), (.var "iterable")]))) }

def c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_iterable : CVal),
    (((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr .null)) (evalBinOp .ne a_type (evalUnOp .addr .null)))).truthy = true → ((defaultCEnv "PyType_IsSubtype" [a_type, (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_untracked" [(evalUnOp .addr .null), a_iterable] (defaultCEnv "PyType_IsSubtype" [a_type, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr .null)) (evalBinOp .ne a_type (evalUnOp .addr .null)))).truthy = true → ((defaultCEnv "PyType_IsSubtype" [a_type, (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_untracked" [(evalUnOp .addr .null), a_iterable] (defaultCEnv "PyType_IsSubtype" [a_type, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr .null)) (evalBinOp .ne a_type (evalUnOp .addr .null)))).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_untracked" [a_type, a_iterable] h).1))

theorem c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_thm : c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_spec := by unfold c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_spec c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_fn; c_wp

/-- Mirror of `Objects/setobject.c:1401-1408` (`make_new_set_basetype`). -/
def c_Objects_setobject_c_make_new_set_basetype_L1401_fn : CFunc :=
  { name := "make_new_set_basetype"
    pyFile := "Objects/setobject.c"
    lineStart := 1401
    lineEnd := 1408
    params := ["type", "iterable"]
    body := (.seq (.callAssign "so" "make_new_set_basetype_untracked" [(.var "type"), (.var "iterable")]) (.seq (.ifElse (.binop .ne (.var "so") (.int 0)) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 1405), (.var "so")])) .nop) (.ret (.var "so")))) }

def c_Objects_setobject_c_make_new_set_basetype_L1401_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_iterable : CVal),
    (((evalBinOp .ne (defaultCEnv "make_new_set_basetype_untracked" [a_type, a_iterable] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_set_basetype_L1401_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_basetype_untracked" [a_type, a_iterable] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "make_new_set_basetype_untracked" [a_type, a_iterable] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_basetype_L1401_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set_basetype_untracked" [a_type, a_iterable] h).1))

theorem c_Objects_setobject_c_make_new_set_basetype_L1401_thm : c_Objects_setobject_c_make_new_set_basetype_L1401_spec := by unfold c_Objects_setobject_c_make_new_set_basetype_L1401_spec c_Objects_setobject_c_make_new_set_basetype_L1401_fn; c_wp

/-- Mirror of `Objects/setobject.c:1431-1446` (`make_new_frozenset`). -/
def c_Objects_setobject_c_make_new_frozenset_L1431_fn : CFunc :=
  { name := "make_new_frozenset"
    pyFile := "Objects/setobject.c"
    lineStart := 1431
    lineEnd := 1446
    params := ["type", "iterable"]
    body := (.seq (.ifElse (.binop .ne (.var "type") (.unop .addr (.var "PyFrozenSet_Type"))) (.ret (.call "make_new_set" [(.var "type"), (.var "iterable")])) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "iterable") (.int 0)) (.call "_Py_IS_TYPE_impl" [(.var "iterable"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.ret (.call "_Py_NewRef" [(.var "iterable")])) .nop) (.seq (.callAssign "obj" "make_new_set" [(.var "type"), (.var "iterable")]) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.exprStmt (.call "_PyFrozenSet_MaybeUntrack" [(.var "obj")])) .nop) (.ret (.var "obj")))))) }

def c_Objects_setobject_c_make_new_frozenset_L1431_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_iterable : CVal),
    (((evalBinOp .ne a_type (evalUnOp .addr .null))).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_frozenset_L1431_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set" [a_type, a_iterable] h).1)) ∧
    (((evalBinOp .ne a_type (evalUnOp .addr .null))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_iterable (.int 0)) (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_frozenset_L1431_fn [a_type, a_iterable] h = (defaultCEnv "_Py_NewRef" [a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .ne a_type (evalUnOp .addr .null))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_iterable (.int 0)) (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "make_new_set" [a_type, a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_frozenset_L1431_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set" [a_type, a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .ne a_type (evalUnOp .addr .null))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_iterable (.int 0)) (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "make_new_set" [a_type, a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_frozenset_L1431_fn [a_type, a_iterable] h = (defaultCEnv "make_new_set" [a_type, a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_setobject_c_make_new_frozenset_L1431_thm : c_Objects_setobject_c_make_new_frozenset_L1431_spec := by unfold c_Objects_setobject_c_make_new_frozenset_L1431_spec c_Objects_setobject_c_make_new_frozenset_L1431_fn; c_wp

/-- Mirror of `Objects/setobject.c:1484-1487` (`set_new`). -/
def c_Objects_setobject_c_set_new_L1484_fn : CFunc :=
  { name := "set_new"
    pyFile := "Objects/setobject.c"
    lineStart := 1484
    lineEnd := 1487
    params := ["type", "args", "kwds"]
    body := (.ret (.call "make_new_set" [(.var "type"), (.int 0)])) }

def c_Objects_setobject_c_set_new_L1484_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_setobject_c_set_new_L1484_fn [a_type, a_args, a_kwds] h = (defaultCEnv "make_new_set" [a_type, (.int 0)] h).1

theorem c_Objects_setobject_c_set_new_L1484_thm : c_Objects_setobject_c_set_new_L1484_spec := by unfold c_Objects_setobject_c_set_new_L1484_spec c_Objects_setobject_c_set_new_L1484_fn; c_wp

/-- Mirror of `Objects/setobject.c:1613-1620` (`frozenset_copy_impl`). -/
def c_Objects_setobject_c_frozenset_copy_impl_L1613_fn : CFunc :=
  { name := "frozenset_copy_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1613
    lineEnd := 1620
    params := ["so"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "so"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.ret (.call "_Py_NewRef" [(.var "so")])) .nop) (.ret (.call "set_copy_impl" [(.var "so")]))) }

def c_Objects_setobject_c_frozenset_copy_impl_L1613_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_so, (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_setobject_c_frozenset_copy_impl_L1613_fn [a_so] h = (defaultCEnv "_Py_NewRef" [a_so] (defaultCEnv "_Py_IS_TYPE_impl" [a_so, (evalUnOp .addr .null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_so, (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Objects_setobject_c_frozenset_copy_impl_L1613_fn [a_so] h = (defaultCEnv "set_copy_impl" [a_so] (defaultCEnv "_Py_IS_TYPE_impl" [a_so, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_setobject_c_frozenset_copy_impl_L1613_thm : c_Objects_setobject_c_frozenset_copy_impl_L1613_spec := by unfold c_Objects_setobject_c_frozenset_copy_impl_L1613_spec c_Objects_setobject_c_frozenset_copy_impl_L1613_fn; c_wp

/-- Mirror of `Objects/setobject.c:1631-1636` (`set_clear_impl`). -/
def c_Objects_setobject_c_set_clear_impl_L1631_fn : CFunc :=
  { name := "set_clear_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1631
    lineEnd := 1636
    params := ["so"]
    body := (.seq (.exprStmt (.call "set_clear_internal" [(.var "so")])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_setobject_c_set_clear_impl_L1631_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal),
    callCFuncRet c_Objects_setobject_c_set_clear_impl_L1631_fn [a_so] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_setobject_c_set_clear_impl_L1631_thm : c_Objects_setobject_c_set_clear_impl_L1631_spec := by unfold c_Objects_setobject_c_set_clear_impl_L1631_spec c_Objects_setobject_c_set_clear_impl_L1631_fn; c_wp

/-- Mirror of `Python/pytime.c:724-727` (`_PyTime_FromSecondsDouble`). -/
def c_Python_pytime_c__PyTime_FromSecondsDouble_L724_fn : CFunc :=
  { name := "_PyTime_FromSecondsDouble"
    pyFile := "Python/pytime.c"
    lineStart := 724
    lineEnd := 727
    params := ["seconds", "round", "result"]
    body := (.ret (.call "pytime_from_double" [(.var "result"), (.var "seconds"), (.var "round"), (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000)))])) }

def c_Python_pytime_c__PyTime_FromSecondsDouble_L724_spec : Prop :=
  ∀ (h : CHeap) (a_seconds : CVal) (a_round : CVal) (a_result : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromSecondsDouble_L724_fn [a_seconds, a_round, a_result] h = (defaultCEnv "pytime_from_double" [a_result, a_seconds, a_round, (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000)))] h).1

theorem c_Python_pytime_c__PyTime_FromSecondsDouble_L724_thm : c_Python_pytime_c__PyTime_FromSecondsDouble_L724_spec := by unfold c_Python_pytime_c__PyTime_FromSecondsDouble_L724_spec c_Python_pytime_c__PyTime_FromSecondsDouble_L724_fn; c_wp

/-- Mirror of `Python/pytime.c:731-752` (`pytime_divide_round_up`). -/
def c_Python_pytime_c_pytime_divide_round_up_L731_fn : CFunc :=
  { name := "pytime_divide_round_up"
    pyFile := "Python/pytime.c"
    lineStart := 731
    lineEnd := 752
    params := ["t", "k"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .ge (.var "t") (.int 0)) (.seq (.assignLocal "q" (.binop .div (.var "t") (.var "k"))) (.seq (.ifElse (.binop .mod (.var "t") (.var "k")) (.assignLocal "q" (.binop .add (.var "q") (.int 1))) .nop) (.ret (.var "q")))) (.seq (.assignLocal "q" (.binop .div (.var "t") (.var "k"))) (.seq (.ifElse (.binop .mod (.var "t") (.var "k")) (.assignLocal "q" (.binop .sub (.var "q") (.int 1))) .nop) (.ret (.var "q")))))) }

def c_Python_pytime_c_pytime_divide_round_up_L731_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_k : CVal),
    (((evalBinOp .ge a_t (.int 0))).truthy = true → ((evalBinOp .mod a_t a_k)).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_divide_round_up_L731_fn [a_t, a_k] h = (evalBinOp .add (evalBinOp .div a_t a_k) (.int 1)))) ∧
    (((evalBinOp .ge a_t (.int 0))).truthy = true → ((evalBinOp .mod a_t a_k)).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_divide_round_up_L731_fn [a_t, a_k] h = (evalBinOp .div a_t a_k))) ∧
    (((evalBinOp .ge a_t (.int 0))).truthy = false → ((evalBinOp .mod a_t a_k)).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_divide_round_up_L731_fn [a_t, a_k] h = (evalBinOp .sub (evalBinOp .div a_t a_k) (.int 1)))) ∧
    (((evalBinOp .ge a_t (.int 0))).truthy = false → ((evalBinOp .mod a_t a_k)).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_divide_round_up_L731_fn [a_t, a_k] h = (evalBinOp .div a_t a_k)))

theorem c_Python_pytime_c_pytime_divide_round_up_L731_thm : c_Python_pytime_c_pytime_divide_round_up_L731_spec := by unfold c_Python_pytime_c_pytime_divide_round_up_L731_spec c_Python_pytime_c_pytime_divide_round_up_L731_fn; c_wp

/-- Mirror of `Python/pytime.c:802-822` (`pytime_divmod`). -/
def c_Python_pytime_c_pytime_divmod_L802_fn : CFunc :=
  { name := "pytime_divmod"
    pyFile := "Python/pytime.c"
    lineStart := 802
    lineEnd := 822
    params := ["t", "k", "pq", "pr"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "q" (.binop .div (.var "t") (.var "k"))) (.seq (.assignLocal "r" (.binop .mod (.var "t") (.var "k"))) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.seq (.ifElse (.binop .eq (.var "q") (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1))) (.seq (.exprStmt (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1))) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "r" (.binop .add (.var "r") (.var "k"))) (.assignLocal "q" (.binop .sub (.var "q") (.int 1))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.var "q")) (.seq (.exprStmt (.var "r")) (.ret (.int 0))))))))) }

def c_Python_pytime_c_pytime_divmod_L802_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_k : CVal) (a_pq : CVal) (a_pr : CVal),
    (((evalBinOp .lt (evalBinOp .mod a_t a_k) (.int 0))).truthy = true → ((evalBinOp .eq (evalBinOp .div a_t a_k) (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_divmod_L802_fn [a_t, a_k, a_pq, a_pr] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (evalBinOp .mod a_t a_k) (.int 0))).truthy = true → ((evalBinOp .eq (evalBinOp .div a_t a_k) (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_divmod_L802_fn [a_t, a_k, a_pq, a_pr] h = (.int 0))) ∧
    (((evalBinOp .lt (evalBinOp .mod a_t a_k) (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_divmod_L802_fn [a_t, a_k, a_pq, a_pr] h = (.int 0)))

theorem c_Python_pytime_c_pytime_divmod_L802_thm : c_Python_pytime_c_pytime_divmod_L802_spec := by unfold c_Python_pytime_c_pytime_divmod_L802_spec c_Python_pytime_c_pytime_divmod_L802_fn; c_wp

/-- Mirror of `Python/pytime.c:835-838` (`_PyTime_AsMicroseconds`). -/
def c_Python_pytime_c__PyTime_AsMicroseconds_L835_fn : CFunc :=
  { name := "_PyTime_AsMicroseconds"
    pyFile := "Python/pytime.c"
    lineStart := 835
    lineEnd := 838
    params := ["ns", "round"]
    body := (.ret (.call "pytime_divide" [(.var "ns"), (.int 1000), (.var "round")])) }

def c_Python_pytime_c__PyTime_AsMicroseconds_L835_spec : Prop :=
  ∀ (h : CHeap) (a_ns : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_AsMicroseconds_L835_fn [a_ns, a_round] h = (defaultCEnv "pytime_divide" [a_ns, (.int 1000), a_round] h).1

theorem c_Python_pytime_c__PyTime_AsMicroseconds_L835_thm : c_Python_pytime_c__PyTime_AsMicroseconds_L835_spec := by unfold c_Python_pytime_c__PyTime_AsMicroseconds_L835_spec c_Python_pytime_c__PyTime_AsMicroseconds_L835_fn; c_wp

/-- Mirror of `Python/pytime.c:842-845` (`_PyTime_AsMilliseconds`). -/
def c_Python_pytime_c__PyTime_AsMilliseconds_L842_fn : CFunc :=
  { name := "_PyTime_AsMilliseconds"
    pyFile := "Python/pytime.c"
    lineStart := 842
    lineEnd := 845
    params := ["ns", "round"]
    body := (.ret (.call "pytime_divide" [(.var "ns"), (.binop .mul (.int 1000) (.int 1000)), (.var "round")])) }

def c_Python_pytime_c__PyTime_AsMilliseconds_L842_spec : Prop :=
  ∀ (h : CHeap) (a_ns : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_AsMilliseconds_L842_fn [a_ns, a_round] h = (defaultCEnv "pytime_divide" [a_ns, (evalBinOp .mul (.int 1000) (.int 1000)), a_round] h).1

theorem c_Python_pytime_c__PyTime_AsMilliseconds_L842_thm : c_Python_pytime_c__PyTime_AsMilliseconds_L842_spec := by unfold c_Python_pytime_c__PyTime_AsMilliseconds_L842_spec c_Python_pytime_c__PyTime_AsMilliseconds_L842_fn; c_wp

/-- Mirror of `Python/pytime.c:849-859` (`pytime_as_timeval`). -/
def c_Python_pytime_c_pytime_as_timeval_L849_fn : CFunc :=
  { name := "pytime_as_timeval"
    pyFile := "Python/pytime.c"
    lineStart := 849
    lineEnd := 859
    params := ["ns", "ptv_sec", "ptv_usec", "round"]
    body := (.seq (.callAssign "us" "pytime_divide" [(.var "ns"), (.int 1000), (.var "round")]) (.seq (.callAssign "res" "pytime_divmod" [(.var "us"), (.binop .mul (.int 1000) (.int 1000)), (.unop .addr (.var "tv_sec")), (.unop .addr (.var "tv_usec"))]) (.seq (.exprStmt (.var "tv_sec")) (.seq (.exprStmt (.var "tv_usec")) (.ret (.var "res")))))) }

def c_Python_pytime_c_pytime_as_timeval_L849_spec : Prop :=
  ∀ (h : CHeap) (a_ns : CVal) (a_ptv_sec : CVal) (a_ptv_usec : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c_pytime_as_timeval_L849_fn [a_ns, a_ptv_sec, a_ptv_usec, a_round] h = (defaultCEnv "pytime_divmod" [(defaultCEnv "pytime_divide" [a_ns, (.int 1000), a_round] h).1, (evalBinOp .mul (.int 1000) (.int 1000)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "pytime_divide" [a_ns, (.int 1000), a_round] h).2).1

theorem c_Python_pytime_c_pytime_as_timeval_L849_thm : c_Python_pytime_c_pytime_as_timeval_L849_spec := by unfold c_Python_pytime_c_pytime_as_timeval_L849_spec c_Python_pytime_c_pytime_as_timeval_L849_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-setobject-c-PyFrozenSet-New-L3029"
    pyFile := "Objects/setobject.c"
    pyFns := ["PyFrozenSet_New"]
    statement := "PyFrozenSet_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3029-3036"
    status := .proven
    prop := ``c_Objects_setobject_c_PyFrozenSet_New_L3029_spec
    thm := some ``c_Objects_setobject_c_PyFrozenSet_New_L3029_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Clear-L3049"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Clear"]
    statement := "PySet_Clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3049-3057"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Clear_L3049_spec
    thm := some ``c_Objects_setobject_c_PySet_Clear_L3049_thm },
  { id := "c-wp-Objects-setobject-c-PySet-ClearInternal-L3060"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PySet_ClearInternal"]
    statement := "_PySet_ClearInternal satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/setobject.c:3060-3063"
    status := .proven
    prop := ``c_Objects_setobject_c__PySet_ClearInternal_L3060_spec
    thm := some ``c_Objects_setobject_c__PySet_ClearInternal_L3060_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Discard-L3083"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Discard"]
    statement := "PySet_Discard satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3083-3095"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Discard_L3083_spec
    thm := some ``c_Objects_setobject_c_PySet_Discard_L3083_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Pop-L3159"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Pop"]
    statement := "PySet_Pop satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3159-3166"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Pop_L3159_spec
    thm := some ``c_Objects_setobject_c_PySet_Pop_L3159_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Update-L3169"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PySet_Update"]
    statement := "_PySet_Update satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3169-3176"
    status := .proven
    prop := ``c_Objects_setobject_c__PySet_Update_L3169_spec
    thm := some ``c_Objects_setobject_c__PySet_Update_L3169_thm },
  { id := "c-wp-Python-pytime-c-PyTimeFraction-Set-L78"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTimeFraction_Set"]
    statement := "_PyTimeFraction_Set satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:78-88"
    status := .proven
    prop := ``c_Python_pytime_c__PyTimeFraction_Set_L78_spec
    thm := some ``c_Python_pytime_c__PyTimeFraction_Set_L78_thm },
  { id := "c-wp-Python-pytime-c-PyTimeFraction-Resolution-L92"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTimeFraction_Resolution"]
    statement := "_PyTimeFraction_Resolution satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:92-95"
    status := .proven
    prop := ``c_Python_pytime_c__PyTimeFraction_Resolution_L92_spec
    thm := some ``c_Python_pytime_c__PyTimeFraction_Resolution_L92_thm },
  { id := "c-wp-Python-pytime-c-pytime-time-t-overflow-L99"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_time_t_overflow"]
    statement := "pytime_time_t_overflow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:99-103"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_time_t_overflow_L99_spec
    thm := some ``c_Python_pytime_c_pytime_time_t_overflow_L99_thm },
  { id := "c-wp-Python-pytime-c-pytime-overflow-L107"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_overflow"]
    statement := "pytime_overflow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:107-111"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_overflow_L107_spec
    thm := some ``c_Python_pytime_c_pytime_overflow_L107_thm },
  { id := "c-wp-Python-pytime-c-pytime-add-L116"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_add"]
    statement := "pytime_add satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:116-130"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_add_L116_spec
    thm := some ``c_Python_pytime_c_pytime_add_L116_thm },
  { id := "c-wp-Python-pytime-c-PyTime-Add-L134"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_Add"]
    statement := "_PyTime_Add satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:134-138"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_Add_L134_spec
    thm := some ``c_Python_pytime_c__PyTime_Add_L134_thm },
  { id := "c-wp-Python-pytime-c-pytime-mul-check-overflow-L142"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_mul_check_overflow"]
    statement := "pytime_mul_check_overflow satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:142-151"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_mul_check_overflow_L142_spec
    thm := some ``c_Python_pytime_c_pytime_mul_check_overflow_L142_thm },
  { id := "c-wp-Python-pytime-c-pytime-mul-L156"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_mul"]
    statement := "pytime_mul satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:156-167"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_mul_L156_spec
    thm := some ``c_Python_pytime_c_pytime_mul_L156_thm },
  { id := "c-wp-Python-pytime-c-PyTime-Mul-L172"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_Mul"]
    statement := "_PyTime_Mul satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:172-176"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_Mul_L172_spec
    thm := some ``c_Python_pytime_c__PyTime_Mul_L172_thm },
  { id := "c-wp-Python-pytime-c-PyLong-AsTime-t-L205"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyLong_AsTime_t"]
    statement := "_PyLong_AsTime_t satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:205-221"
    status := .proven
    prop := ``c_Python_pytime_c__PyLong_AsTime_t_L205_spec
    thm := some ``c_Python_pytime_c__PyLong_AsTime_t_L205_thm },
  { id := "c-wp-Python-pytime-c-PyLong-FromTime-t-L225"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyLong_FromTime_t"]
    statement := "_PyLong_FromTime_t satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:225-234"
    status := .proven
    prop := ``c_Python_pytime_c__PyLong_FromTime_t_L225_spec
    thm := some ``c_Python_pytime_c__PyLong_FromTime_t_L225_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsTime-t-L240"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTime_t"]
    statement := "_PyTime_AsTime_t satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:240-254"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTime_t_L240_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTime_t_L240_thm },
  { id := "c-wp-Objects-setobject-c-set-add-entry-L338"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_add_entry"]
    statement := "set_add_entry satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:338-343"
    status := .proven
    prop := ``c_Objects_setobject_c_set_add_entry_L338_spec
    thm := some ``c_Objects_setobject_c_set_add_entry_L338_thm },
  { id := "c-wp-Objects-setobject-c-PySet-AddTakeRef-L362"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PySet_AddTakeRef"]
    statement := "_PySet_AddTakeRef satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:362-373"
    status := .proven
    prop := ``c_Objects_setobject_c__PySet_AddTakeRef_L362_spec
    thm := some ``c_Objects_setobject_c__PySet_AddTakeRef_L362_thm },
  { id := "c-wp-Objects-setobject-c-set-repr-L811"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_repr"]
    statement := "set_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:811-819"
    status := .proven
    prop := ``c_Objects_setobject_c_set_repr_L811_spec
    thm := some ``c_Objects_setobject_c_set_repr_L811_thm },
  { id := "c-wp-Objects-setobject-c-set-len-L822"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_len"]
    statement := "set_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:822-826"
    status := .proven
    prop := ``c_Objects_setobject_c_set_len_L822_spec
    thm := some ``c_Objects_setobject_c_set_len_L822_thm },
  { id := "c-wp-Objects-setobject-c-make-new-set-L1379"
    pyFile := "Objects/setobject.c"
    pyFns := ["make_new_set"]
    statement := "make_new_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1379-1386"
    status := .proven
    prop := ``c_Objects_setobject_c_make_new_set_L1379_spec
    thm := some ``c_Objects_setobject_c_make_new_set_L1379_thm },
  { id := "c-wp-Objects-setobject-c-make-new-set-basetype-untracked-L1389"
    pyFile := "Objects/setobject.c"
    pyFns := ["make_new_set_basetype_untracked"]
    statement := "make_new_set_basetype_untracked satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1389-1398"
    status := .proven
    prop := ``c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_spec
    thm := some ``c_Objects_setobject_c_make_new_set_basetype_untracked_L1389_thm },
  { id := "c-wp-Objects-setobject-c-make-new-set-basetype-L1401"
    pyFile := "Objects/setobject.c"
    pyFns := ["make_new_set_basetype"]
    statement := "make_new_set_basetype satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1401-1408"
    status := .proven
    prop := ``c_Objects_setobject_c_make_new_set_basetype_L1401_spec
    thm := some ``c_Objects_setobject_c_make_new_set_basetype_L1401_thm },
  { id := "c-wp-Objects-setobject-c-make-new-frozenset-L1431"
    pyFile := "Objects/setobject.c"
    pyFns := ["make_new_frozenset"]
    statement := "make_new_frozenset satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:1431-1446"
    status := .proven
    prop := ``c_Objects_setobject_c_make_new_frozenset_L1431_spec
    thm := some ``c_Objects_setobject_c_make_new_frozenset_L1431_thm },
  { id := "c-wp-Objects-setobject-c-set-new-L1484"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_new"]
    statement := "set_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:1484-1487"
    status := .proven
    prop := ``c_Objects_setobject_c_set_new_L1484_spec
    thm := some ``c_Objects_setobject_c_set_new_L1484_thm },
  { id := "c-wp-Objects-setobject-c-frozenset-copy-impl-L1613"
    pyFile := "Objects/setobject.c"
    pyFns := ["frozenset_copy_impl"]
    statement := "frozenset_copy_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1613-1620"
    status := .proven
    prop := ``c_Objects_setobject_c_frozenset_copy_impl_L1613_spec
    thm := some ``c_Objects_setobject_c_frozenset_copy_impl_L1613_thm },
  { id := "c-wp-Objects-setobject-c-set-clear-impl-L1631"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_clear_impl"]
    statement := "set_clear_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:1631-1636"
    status := .proven
    prop := ``c_Objects_setobject_c_set_clear_impl_L1631_spec
    thm := some ``c_Objects_setobject_c_set_clear_impl_L1631_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromSecondsDouble-L724"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromSecondsDouble"]
    statement := "_PyTime_FromSecondsDouble satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:724-727"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromSecondsDouble_L724_spec
    thm := some ``c_Python_pytime_c__PyTime_FromSecondsDouble_L724_thm },
  { id := "c-wp-Python-pytime-c-pytime-divide-round-up-L731"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_divide_round_up"]
    statement := "pytime_divide_round_up satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pytime.c:731-752"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_divide_round_up_L731_spec
    thm := some ``c_Python_pytime_c_pytime_divide_round_up_L731_thm },
  { id := "c-wp-Python-pytime-c-pytime-divmod-L802"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_divmod"]
    statement := "pytime_divmod satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:802-822"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_divmod_L802_spec
    thm := some ``c_Python_pytime_c_pytime_divmod_L802_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsMicroseconds-L835"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsMicroseconds"]
    statement := "_PyTime_AsMicroseconds satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:835-838"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsMicroseconds_L835_spec
    thm := some ``c_Python_pytime_c__PyTime_AsMicroseconds_L835_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsMilliseconds-L842"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsMilliseconds"]
    statement := "_PyTime_AsMilliseconds satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:842-845"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsMilliseconds_L842_spec
    thm := some ``c_Python_pytime_c__PyTime_AsMilliseconds_L842_thm },
  { id := "c-wp-Python-pytime-c-pytime-as-timeval-L849"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_as_timeval"]
    statement := "pytime_as_timeval satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:849-859"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_as_timeval_L849_spec
    thm := some ``c_Python_pytime_c_pytime_as_timeval_L849_thm }
]

end PyLean.CWP.CWave9e
