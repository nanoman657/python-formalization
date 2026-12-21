import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave14a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_decimal/_decimal.c:675-680` (`signaldict_init`). -/
def c_Modules__decimal__decimal_c_signaldict_init_L675_fn : CFunc :=
  { name := "signaldict_init"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 675
    lineEnd := 680
    params := ["self", "_unused_args", "_unused_kwds"]
    body := (.seq (.assignField (.var "self") "flags" (.int 0)) (.ret (.int 0))) }

def c_Modules__decimal__decimal_c_signaldict_init_L675_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_args : CVal) (a__unused_kwds : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_signaldict_init_L675_fn [(.ptr o_self), a__unused_args, a__unused_kwds] h).fields o_self "flags" = (.int 0) ∧
    (∀ f' : String, f' ≠ "flags" → (callCFuncHeap c_Modules__decimal__decimal_c_signaldict_init_L675_fn [(.ptr o_self), a__unused_args, a__unused_kwds] h).fields o_self f' = h.fields o_self f') ∧
    callCFuncRet c_Modules__decimal__decimal_c_signaldict_init_L675_fn [(.ptr o_self), a__unused_args, a__unused_kwds] h = (.int 0)

theorem c_Modules__decimal__decimal_c_signaldict_init_L675_thm : c_Modules__decimal__decimal_c_signaldict_init_L675_spec := by unfold c_Modules__decimal__decimal_c_signaldict_init_L675_spec c_Modules__decimal__decimal_c_signaldict_init_L675_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:683-689` (`signaldict_len`). -/
def c_Modules__decimal__decimal_c_signaldict_len_L683_fn : CFunc :=
  { name := "signaldict_len"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 683
    lineEnd := 689
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "flags") (.int 0)) (.ret (.call "value_error_int" [(.var "INVALID_SIGNALDICT_ERROR_MSG")])) .nop) (.ret (.int 9))) }

def c_Modules__decimal__decimal_c_signaldict_len_L683_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_len_L683_fn [(.ptr o_self)] h = (defaultCEnv "value_error_int" [.null] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_len_L683_fn [(.ptr o_self)] h = (.int 9)))

theorem c_Modules__decimal__decimal_c_signaldict_len_L683_thm : c_Modules__decimal__decimal_c_signaldict_len_L683_spec := by unfold c_Modules__decimal__decimal_c_signaldict_len_L683_spec c_Modules__decimal__decimal_c_signaldict_len_L683_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:692-699` (`signaldict_iter`). -/
def c_Modules__decimal__decimal_c_signaldict_iter_L692_fn : CFunc :=
  { name := "signaldict_iter"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 692
    lineEnd := 699
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "flags") (.int 0)) (.ret (.call "value_error_ptr" [(.var "INVALID_SIGNALDICT_ERROR_MSG")])) .nop) (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ret (.call "tp_iter" [(.field (.var "state") "SignalTuple")])))) }

def c_Modules__decimal__decimal_c_signaldict_iter_L692_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_iter_L692_fn [(.ptr o_self)] h = (defaultCEnv "value_error_ptr" [.null] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_iter_L692_fn [(.ptr o_self)] h = (defaultCEnv "tp_iter" [(match (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).1 with | CVal.ptr o => (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2.fields o "SignalTuple" | v => CVal.opaque "field:SignalTuple" [v])] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2).1))

theorem c_Modules__decimal__decimal_c_signaldict_iter_L692_thm : c_Modules__decimal__decimal_c_signaldict_iter_L692_spec := by unfold c_Modules__decimal__decimal_c_signaldict_iter_L692_spec c_Modules__decimal__decimal_c_signaldict_iter_L692_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:827-834` (`signaldict_copy`). -/
def c_Modules__decimal__decimal_c_signaldict_copy_L827_fn : CFunc :=
  { name := "signaldict_copy"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 827
    lineEnd := 834
    params := ["self", "_unused_dummy"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "flags") (.int 0)) (.ret (.call "value_error_ptr" [(.var "INVALID_SIGNALDICT_ERROR_MSG")])) .nop) (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ret (.call "flags_as_dict" [(.var "state"), (.unop .deref (.field (.var "self") "flags"))])))) }

def c_Modules__decimal__decimal_c_signaldict_copy_L827_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_dummy : CVal),
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_copy_L827_fn [(.ptr o_self), a__unused_dummy] h = (defaultCEnv "value_error_ptr" [.null] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "flags") (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_signaldict_copy_L827_fn [(.ptr o_self), a__unused_dummy] h = (defaultCEnv "flags_as_dict" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).1, (evalUnOp .deref ((defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2.fields o_self "flags"))] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2).1))

theorem c_Modules__decimal__decimal_c_signaldict_copy_L827_thm : c_Modules__decimal__decimal_c_signaldict_copy_L827_spec := by unfold c_Modules__decimal__decimal_c_signaldict_copy_L827_spec c_Modules__decimal__decimal_c_signaldict_copy_L827_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:908-911` (`context_getcapitals`). -/
def c_Modules__decimal__decimal_c_context_getcapitals_L908_fn : CFunc :=
  { name := "context_getcapitals"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 908
    lineEnd := 911
    params := ["self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.field (.var "self") "capitals")])) }

def c_Modules__decimal__decimal_c_context_getcapitals_L908_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_context_getcapitals_L908_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_self "capitals")] h).1

theorem c_Modules__decimal__decimal_c_context_getcapitals_L908_thm : c_Modules__decimal__decimal_c_context_getcapitals_L908_spec := by unfold c_Modules__decimal__decimal_c_context_getcapitals_L908_spec c_Modules__decimal__decimal_c_context_getcapitals_L908_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:931-935` (`_decimal_Context_Etiny_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_fn : CFunc :=
  { name := "_decimal_Context_Etiny_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 931
    lineEnd := 935
    params := ["self"]
    body := (.ret (.call "PyLong_FromSsize_t" [(.call "indirect_call" [(.unop .addr (.field (.var "self") "ctx"))])])) }

def c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "indirect_call" [(evalUnOp .addr (h.fields o_self "ctx"))] h).1] (defaultCEnv "indirect_call" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_thm : c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_spec c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:947-951` (`_decimal_Context_Etop_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_fn : CFunc :=
  { name := "_decimal_Context_Etop_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 947
    lineEnd := 951
    params := ["self"]
    body := (.ret (.call "PyLong_FromSsize_t" [(.call "indirect_call" [(.unop .addr (.field (.var "self") "ctx"))])])) }

def c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "indirect_call" [(evalUnOp .addr (h.fields o_self "ctx"))] h).1] (defaultCEnv "indirect_call" [(evalUnOp .addr (h.fields o_self "ctx"))] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_thm : c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_spec c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:2718-2736` (`PyDecType_FromFloat`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_fn : CFunc :=
  { name := "PyDecType_FromFloat"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2718
    lineEnd := 2736
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "dec" "PyDecType_FromFloatExact" [(.var "type"), (.var "v"), (.var "context")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qfinalize" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec"))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (o_context : Nat),
    (((evalBinOp .eq (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_fn [a_type, a_v, (.ptr o_context)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).1 (.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [(.ptr o_context), (.int 0)] (defaultCEnv "mpd_qfinalize" [(evalUnOp .addr (.opaque "RecoveryExpr" [])), (evalUnOp .addr ((defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).2.fields o_context "ctx")), (evalUnOp .addr (.int 0))] (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).2).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_fn [a_type, a_v, (.ptr o_context)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).1 (.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [(.ptr o_context), (.int 0)] (defaultCEnv "mpd_qfinalize" [(evalUnOp .addr (.opaque "RecoveryExpr" [])), (evalUnOp .addr ((defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).2.fields o_context "ctx")), (evalUnOp .addr (.int 0))] (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).2).2).1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_fn [a_type, a_v, (.ptr o_context)] h = (defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, (.ptr o_context)] h).1))

theorem c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_thm : c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_spec c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3141-3148` (`_decimal_Context_create_decimal_from_float_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_fn : CFunc :=
  { name := "_decimal_Context_create_decimal_from_float_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3141
    lineEnd := 3148
    params := ["context", "cls", "f"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "PyDecType_FromFloat" [(.field (.var "state") "PyDec_Type"), (.var "f"), (.var "context")]))) }

def c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_f : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_fn [a_context, a_cls, a_f] h = (defaultCEnv "PyDecType_FromFloat" [(match (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 with | CVal.ptr o => (defaultCEnv "PyType_GetModuleState" [a_cls] h).2.fields o "PyDec_Type" | v => CVal.opaque "field:PyDec_Type" [v]), a_f, a_context] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_thm : c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_spec c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3303-3307` (`_decimal_Context_create_decimal_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_fn : CFunc :=
  { name := "_decimal_Context_create_decimal_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3303
    lineEnd := 3307
    params := ["context", "num"]
    body := (.ret (.call "PyDec_FromObject" [(.var "num"), (.var "context")])) }

def c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_num : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_fn [a_context, a_num] h = (defaultCEnv "PyDec_FromObject" [a_num, a_context] h).1

theorem c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_thm : c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_spec c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3471-3484` (`numerator_as_decimal`). -/
def c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_fn : CFunc :=
  { name := "numerator_as_decimal"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3471
    lineEnd := 3484
    params := ["r", "context"]
    body := (.seq (.callAssign "tmp" "PyObject_GetAttrString" [(.var "r"), (.str "numerator")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "num" "PyDecType_FromLongExact" [(.field (.var "state") "PyDec_Type"), (.var "tmp"), (.var "context")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.var "num"))))))) }

def c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_spec : Prop :=
  ∀ (h : CHeap) (a_r : CVal) (a_context : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_fn [a_r, a_context] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_fn [a_r, a_context] h = (defaultCEnv "PyDecType_FromLongExact" [(match (defaultCEnv "get_module_state_from_ctx" [a_context] (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).2).1 with | CVal.ptr o => (defaultCEnv "get_module_state_from_ctx" [a_context] (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).2).2.fields o "PyDec_Type" | v => CVal.opaque "field:PyDec_Type" [v]), (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).1, a_context] (defaultCEnv "get_module_state_from_ctx" [a_context] (defaultCEnv "PyObject_GetAttrString" [a_r, (.str "numerator")] h).2).2).1))

theorem c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_thm : c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_spec := by unfold c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_spec c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3575-3586` (`unicode_fromascii`). -/
def c_Modules__decimal__decimal_c_unicode_fromascii_L3575_fn : CFunc :=
  { name := "unicode_fromascii"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3575
    lineEnd := 3586
    params := ["s", "size"]
    body := (.seq (.callAssign "res" "PyUnicode_New" [(.var "size"), (.int 127)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.call "_PyUnicode_DATA" [(.var "res")]), (.var "s"), (.var "size")])) (.ret (.var "res"))))) }

def c_Modules__decimal__decimal_c_unicode_fromascii_L3575_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_size : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_New" [a_size, (.int 127)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_unicode_fromascii_L3575_fn [a_s, a_size] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_New" [a_size, (.int 127)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_unicode_fromascii_L3575_fn [a_s, a_size] h = (defaultCEnv "PyUnicode_New" [a_size, (.int 127)] h).1))

theorem c_Modules__decimal__decimal_c_unicode_fromascii_L3575_thm : c_Modules__decimal__decimal_c_unicode_fromascii_L3575_spec := by unfold c_Modules__decimal__decimal_c_unicode_fromascii_L3575_spec c_Modules__decimal__decimal_c_unicode_fromascii_L3575_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3631-3642` (`dec_strdup`). -/
def c_Modules__decimal__decimal_c_dec_strdup_L3631_fn : CFunc :=
  { name := "dec_strdup"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3631
    lineEnd := 3642
    params := ["src", "size"]
    body := (.seq (.callAssign "dest" "PyMem_Malloc" [(.binop .add (.var "size") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "dest") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "dest"), (.var "src"), (.var "size")])) (.seq (.assignIndex (.var "dest") (.var "size") (.int 0)) (.ret (.var "dest")))))) }

def c_Modules__decimal__decimal_c_dec_strdup_L3631_spec : Prop :=
  ∀ (h : CHeap) (a_src : CVal) (i_size : Int),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(evalBinOp .add (.int i_size) (.int 1))] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dec_strdup_L3631_fn [a_src, (.int i_size)] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_dec_strdup_L3631_fn [a_src, (.int i_size)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(evalBinOp .add (.int i_size) (.int 1))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_strdup_L3631_fn [a_src, (.int i_size)] h = (defaultCEnv "PyMem_Malloc" [(evalBinOp .add (.int i_size) (.int 1))] h).1))

theorem c_Modules__decimal__decimal_c_dec_strdup_L3631_thm : c_Modules__decimal__decimal_c_dec_strdup_L3631_spec := by unfold c_Modules__decimal__decimal_c_dec_strdup_L3631_spec c_Modules__decimal__decimal_c_dec_strdup_L3631_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:3656-3677` (`dotsep_as_utf8`). -/
def c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn : CFunc :=
  { name := "dotsep_as_utf8"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3656
    lineEnd := 3677
    params := ["s"]
    body := (.seq (.callAssign "n" "mbstowcs" [(.var "buf"), (.var "s"), (.int 2)]) (.seq (.ifElse (.binop .ne (.var "n") (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid decimal point or unsupported combination of LC_CTYPE and LC_NUMERIC")])) (.ret (.int 0))) .nop) (.seq (.callAssign "tmp" "PyUnicode_FromWideChar" [(.var "buf"), (.var "n")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "utf8" "PyUnicode_AsUTF8String" [(.var "tmp")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.var "utf8")))))))) }

def c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalBinOp .ne (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1 (.int 1))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn [a_s] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn [a_s] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1 (.int 1))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [.null, (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1] (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn [a_s] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1 (.int 1))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [.null, (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1] (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn [a_s] h = (defaultCEnv "PyUnicode_AsUTF8String" [(defaultCEnv "PyUnicode_FromWideChar" [.null, (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1] (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).2).1] (defaultCEnv "PyUnicode_FromWideChar" [.null, (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).1] (defaultCEnv "mbstowcs" [.null, a_s, (.int 2)] h).2).2).1))

theorem c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_thm : c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_spec := by unfold c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_spec c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:4154-4160` (`_decimal_Decimal_to_integral_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_fn : CFunc :=
  { name := "_decimal_Decimal_to_integral_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4154
    lineEnd := 4160
    params := ["self", "cls", "rounding", "context"]
    body := (.ret (.call "_decimal_Decimal_to_integral_value_impl" [(.var "self"), (.var "cls"), (.var "rounding"), (.var "context")])) }

def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_rounding : CVal) (a_context : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_fn [a_self, a_cls, a_rounding, a_context] h = (defaultCEnv "_decimal_Decimal_to_integral_value_impl" [a_self, a_cls, a_rounding, a_context] h).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_thm : c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_spec c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:4621-4624` (`nm_nonzero`). -/
def c_Modules__decimal__decimal_c_nm_nonzero_L4621_fn : CFunc :=
  { name := "nm_nonzero"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4621
    lineEnd := 4624
    params := ["v"]
    body := (.ret (.unop .not (.call "mpd_iszero" [(.unop .addr (.opaque "RecoveryExpr" []))]))) }

def c_Modules__decimal__decimal_c_nm_nonzero_L4621_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_nm_nonzero_L4621_fn [a_v] h = (evalUnOp .not (defaultCEnv "mpd_iszero" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).1)

theorem c_Modules__decimal__decimal_c_nm_nonzero_L4621_thm : c_Modules__decimal__decimal_c_nm_nonzero_L4621_spec := by unfold c_Modules__decimal__decimal_c_nm_nonzero_L4621_spec c_Modules__decimal__decimal_c_nm_nonzero_L4621_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5113-5126` (`_decimal_Decimal_adjusted_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn : CFunc :=
  { name := "_decimal_Decimal_adjusted_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5113
    lineEnd := 5126
    params := ["self"]
    body := (.ifElse (.call "mpd_isspecial" [(.unop .addr (.opaque "RecoveryExpr" []))]) .nop .nop) }

def c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).1).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn [a_self] h).fields = ((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).2).fields ∧ (callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn [a_self] h).exc = ((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).2).exc)) ∧
    (((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).1).truthy = false → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn [a_self] h).fields = ((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).2).fields ∧ (callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn [a_self] h).exc = ((defaultCEnv "mpd_isspecial" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] h).2).exc))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_thm : c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_spec c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5138-5142` (`_decimal_Decimal_canonical_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_fn : CFunc :=
  { name := "_decimal_Decimal_canonical_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5138
    lineEnd := 5142
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_thm : c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_spec c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5151-5155` (`_decimal_Decimal_conjugate_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_fn : CFunc :=
  { name := "_decimal_Decimal_conjugate_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5151
    lineEnd := 5155
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_thm : c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_spec c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1404-1409` (`_decimal_Context_clear_traps_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_fn : CFunc :=
  { name := "_decimal_Context_clear_traps_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1404
    lineEnd := 1409
    params := ["self"]
    body := (.seq (.assignField (.unop .addr (.field (.var "self") "ctx")) "traps" (.int 0)) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_thm : c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_spec c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1418-1423` (`_decimal_Context_clear_flags_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_fn : CFunc :=
  { name := "_decimal_Context_clear_flags_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1418
    lineEnd := 1423
    params := ["self"]
    body := (.seq (.assignField (.unop .addr (.field (.var "self") "ctx")) "status" (.int 0)) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_thm : c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_spec c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1697-1703` (`_decimal_Context_copy_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_fn : CFunc :=
  { name := "_decimal_Context_copy_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1697
    lineEnd := 1703
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "context_copy" [(.var "state"), (.var "self")]))) }

def c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_fn [a_self, a_cls] h = (defaultCEnv "context_copy" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, a_self] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_thm : c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_spec c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1711-1717` (`_decimal_Context___copy___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_fn : CFunc :=
  { name := "_decimal_Context___copy___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1711
    lineEnd := 1717
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "context_copy" [(.var "state"), (.var "self")]))) }

def c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_fn [a_self, a_cls] h = (defaultCEnv "context_copy" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, a_self] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_thm : c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_spec c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1881-1888` (`PyDec_GetCurrentContext`). -/
def c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_fn : CFunc :=
  { name := "PyDec_GetCurrentContext"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1881
    lineEnd := 1888
    params := ["self"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.ret (.call "current_context" [(.var "state")]))) }

def c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_fn [a_self] h = (defaultCEnv "current_context" [(defaultCEnv "get_module_state" [a_self] h).1] (defaultCEnv "get_module_state" [a_self] h).2).1

theorem c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_thm : c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_spec := by unfold c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_spec c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1951-1963` (`current_context`). -/
def c_Modules__decimal__decimal_c_current_context_L1951_fn : CFunc :=
  { name := "current_context"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1951
    lineEnd := 1963
    params := ["state"]
    body := (.seq (.ifElse (.binop .lt (.call "PyContextVar_Get" [(.field (.var "state") "current_context_var"), (.int 0), (.unop .addr (.var "tl_context"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "tl_context") (.int 0)) (.ret (.var "tl_context")) .nop) (.ret (.call "init_current_context" [(.var "state")])))) }

def c_Modules__decimal__decimal_c_current_context_L1951_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [(h.fields o_state "current_context_var"), (.int 0), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_current_context_L1951_fn [(.ptr o_state)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [(h.fields o_state "current_context_var"), (.int 0), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .ne .null (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_current_context_L1951_fn [(.ptr o_state)] h = .null)) ∧
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [(h.fields o_state "current_context_var"), (.int 0), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .ne .null (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_current_context_L1951_fn [(.ptr o_state)] h = (defaultCEnv "init_current_context" [(.ptr o_state)] (defaultCEnv "PyContextVar_Get" [(h.fields o_state "current_context_var"), (.int 0), (evalUnOp .addr .null)] h).2).1))

theorem c_Modules__decimal__decimal_c_current_context_L1951_thm : c_Modules__decimal__decimal_c_current_context_L1951_spec := by unfold c_Modules__decimal__decimal_c_current_context_L1951_spec c_Modules__decimal__decimal_c_current_context_L1951_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1977-1981` (`PyDec_GetCurrentContext`). -/
def c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_fn : CFunc :=
  { name := "PyDec_GetCurrentContext"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1977
    lineEnd := 1981
    params := ["self"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.ret (.call "current_context" [(.var "state")]))) }

def c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_fn [a_self] h = (defaultCEnv "current_context" [(defaultCEnv "get_module_state" [a_self] h).1] (defaultCEnv "get_module_state" [a_self] h).2).1

theorem c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_thm : c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_spec := by unfold c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_spec c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:2023-2027` (`_decimal_getcontext_impl`). -/
def c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_fn : CFunc :=
  { name := "_decimal_getcontext_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2023
    lineEnd := 2027
    params := ["module"]
    body := (.ret (.call "PyDec_GetCurrentContext" [(.var "module")])) }

def c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_fn [a_module] h = (defaultCEnv "PyDec_GetCurrentContext" [a_module] h).1

theorem c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_thm : c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_spec := by unfold c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_spec c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:2039-2043` (`_decimal_setcontext`). -/
def c_Modules__decimal__decimal_c__decimal_setcontext_L2039_fn : CFunc :=
  { name := "_decimal_setcontext"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2039
    lineEnd := 2043
    params := ["module", "context"]
    body := (.ret (.call "PyDec_SetCurrentContext" [(.var "module"), (.var "context")])) }

def c_Modules__decimal__decimal_c__decimal_setcontext_L2039_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_context : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_setcontext_L2039_fn [a_module, a_context] h = (defaultCEnv "PyDec_SetCurrentContext" [a_module, a_context] h).1

theorem c_Modules__decimal__decimal_c__decimal_setcontext_L2039_thm : c_Modules__decimal__decimal_c__decimal_setcontext_L2039_spec := by unfold c_Modules__decimal__decimal_c__decimal_setcontext_L2039_spec c_Modules__decimal__decimal_c__decimal_setcontext_L2039_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:2383-2397` (`PyDecType_FromUnicode`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_fn : CFunc :=
  { name := "PyDecType_FromUnicode"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2383
    lineEnd := 2397
    params := ["type", "u", "context"]
    body := (.seq (.callAssign "s" "numeric_as_ascii" [(.var "u"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dec" "PyDecType_FromCString" [(.var "type"), (.var "s"), (.var "context")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "s")])) (.ret (.var "dec")))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_u : CVal) (a_context : CVal),
    (((evalBinOp .eq (defaultCEnv "numeric_as_ascii" [a_u, (.int 0), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_fn [a_type, a_u, a_context] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "numeric_as_ascii" [a_u, (.int 0), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_fn [a_type, a_u, a_context] h = (defaultCEnv "PyDecType_FromCString" [a_type, (defaultCEnv "numeric_as_ascii" [a_u, (.int 0), (.int 0)] h).1, a_context] (defaultCEnv "numeric_as_ascii" [a_u, (.int 0), (.int 0)] h).2).1))

theorem c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_thm : c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_spec c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:6985-6996` (`_decimal_Context__apply_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_fn : CFunc :=
  { name := "_decimal_Context__apply_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6985
    lineEnd := 6996
    params := ["context", "cls", "x"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "dec_apply" [(.var "a"), (.var "context")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.ret (.var "result"))))) }

def c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "convert_op" [(.int 1), (evalUnOp .addr .null), a_x, a_context] h).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_fn [a_context, a_cls, a_x] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(.int 1), (evalUnOp .addr .null), a_x, a_context] h).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_fn [a_context, a_cls, a_x] h = (defaultCEnv "dec_apply" [.null, a_context] (defaultCEnv "convert_op" [(.int 1), (evalUnOp .addr .null), a_x, a_context] h).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_thm : c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_spec c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:7074-7082` (`_decimal_Context_copy_decimal_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_fn : CFunc :=
  { name := "_decimal_Context_copy_decimal_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7074
    lineEnd := 7082
    params := ["context", "cls", "x"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "result")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.ret (.var "result"))) }

def c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "convert_op" [(.int 1), (evalUnOp .addr .null), a_x, a_context] h).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_fn [a_context, a_cls, a_x] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(.int 1), (evalUnOp .addr .null), a_x, a_context] h).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_fn [a_context, a_cls, a_x] h = .null))

theorem c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_thm : c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_spec c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_fn; c_wp

/-- Mirror of `Python/crossinterp.c:21-34` (`_Py_GetMainfile`). -/
def c_Python_crossinterp_c__Py_GetMainfile_L21_fn : CFunc :=
  { name := "_Py_GetMainfile"
    pyFile := "Python/crossinterp.c"
    lineStart := 21
    lineEnd := 34
    params := ["buffer", "maxlen"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "module" "_Py_GetMainModule" [(.var "tstate")]) (.seq (.ifElse (.binop .lt (.call "_Py_CheckMainModule" [(.var "module")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "module")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "size" "_PyModule_GetFilenameUTF8" [(.var "module"), (.var "buffer"), (.var "maxlen")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "module")])) (.ret (.var "size"))))))) }

def c_Python_crossinterp_c__Py_GetMainfile_L21_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_maxlen : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_CheckMainModule" [(defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__Py_GetMainfile_L21_fn [a_buffer, a_maxlen] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_CheckMainModule" [(defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__Py_GetMainfile_L21_fn [a_buffer, a_maxlen] h = (defaultCEnv "_PyModule_GetFilenameUTF8" [(defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_buffer, a_maxlen] (defaultCEnv "_Py_CheckMainModule" [(defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_Py_GetMainModule" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Python_crossinterp_c__Py_GetMainfile_L21_thm : c_Python_crossinterp_c__Py_GetMainfile_L21_spec := by unfold c_Python_crossinterp_c__Py_GetMainfile_L21_spec c_Python_crossinterp_c__Py_GetMainfile_L21_fn; c_wp

/-- Mirror of `Python/crossinterp.c:38-53` (`runpy_run_path`). -/
def c_Python_crossinterp_c_runpy_run_path_L38_fn : CFunc :=
  { name := "runpy_run_path"
    pyFile := "Python/crossinterp.c"
    lineStart := 38
    lineEnd := 53
    params := ["filename", "modname"]
    body := (.seq (.callAssign "run_path" "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")]) (.seq (.ifElse (.binop .eq (.var "run_path") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "args" "Py_BuildValue" [(.str "(sOs)"), (.var "filename"), (.unop .addr (.opaque "Py_None" [])), (.var "modname")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "run_path")])) (.ret (.int 0))) .nop) (.seq (.callAssign "ns" "PyObject_Call" [(.var "run_path"), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "run_path")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ret (.var "ns"))))))))) }

def c_Python_crossinterp_c_runpy_run_path_L38_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_modname : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_runpy_run_path_L38_fn [a_filename, a_modname] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(.str "(sOs)"), a_filename, (evalUnOp .addr (.opaque "Py_None" [])), a_modname] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_runpy_run_path_L38_fn [a_filename, a_modname] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(.str "(sOs)"), a_filename, (evalUnOp .addr (.opaque "Py_None" [])), a_modname] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_runpy_run_path_L38_fn [a_filename, a_modname] h = (defaultCEnv "PyObject_Call" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).1, (defaultCEnv "Py_BuildValue" [(.str "(sOs)"), a_filename, (evalUnOp .addr (.opaque "Py_None" [])), a_modname] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).2).1, (.int 0)] (defaultCEnv "Py_BuildValue" [(.str "(sOs)"), a_filename, (evalUnOp .addr (.opaque "Py_None" [])), a_modname] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "run_path")] h).2).2).1))

theorem c_Python_crossinterp_c_runpy_run_path_L38_thm : c_Python_crossinterp_c_runpy_run_path_L38_spec := by unfold c_Python_crossinterp_c_runpy_run_path_L38_spec c_Python_crossinterp_c_runpy_run_path_L38_fn; c_wp

/-- Mirror of `Python/crossinterp.c:261-270` (`_Py_CallInInterpreter`). -/
def c_Python_crossinterp_c__Py_CallInInterpreter_L261_fn : CFunc :=
  { name := "_Py_CallInInterpreter"
    pyFile := "Python/crossinterp.c"
    lineStart := 261
    lineEnd := 270
    params := ["interp", "func", "arg"]
    body := (.seq (.ifElse (.binop .eq (.var "interp") (.call "PyInterpreterState_Get" [])) (.ret (.call "func" [(.var "arg")])) .nop) (.seq (.exprStmt (.call "_PyEval_AddPendingCall" [(.var "interp"), (.var "func"), (.var "arg"), (.int 0)])) (.ret (.int 0)))) }

def c_Python_crossinterp_c__Py_CallInInterpreter_L261_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .eq a_interp (defaultCEnv "PyInterpreterState_Get" [] h).1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__Py_CallInInterpreter_L261_fn [a_interp, a_func, a_arg] h = (defaultCEnv "func" [a_arg] (defaultCEnv "PyInterpreterState_Get" [] h).2).1)) ∧
    (((evalBinOp .eq a_interp (defaultCEnv "PyInterpreterState_Get" [] h).1)).truthy = false → (callCFuncRet c_Python_crossinterp_c__Py_CallInInterpreter_L261_fn [a_interp, a_func, a_arg] h = (.int 0)))

theorem c_Python_crossinterp_c__Py_CallInInterpreter_L261_thm : c_Python_crossinterp_c__Py_CallInInterpreter_L261_spec := by unfold c_Python_crossinterp_c__Py_CallInInterpreter_L261_spec c_Python_crossinterp_c__Py_CallInInterpreter_L261_fn; c_wp

/-- Mirror of `Python/crossinterp.c:273-284` (`_Py_CallInInterpreterAndRawFree`). -/
def c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_fn : CFunc :=
  { name := "_Py_CallInInterpreterAndRawFree"
    pyFile := "Python/crossinterp.c"
    lineStart := 273
    lineEnd := 284
    params := ["interp", "func", "arg"]
    body := (.seq (.ifElse (.binop .eq (.var "interp") (.call "PyInterpreterState_Get" [])) (.seq (.callAssign "res" "func" [(.var "arg")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "arg")])) (.ret (.var "res")))) .nop) (.seq (.exprStmt (.call "_PyEval_AddPendingCall" [(.var "interp"), (.var "func"), (.var "arg"), (.int 2)])) (.ret (.int 0)))) }

def c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .eq a_interp (defaultCEnv "PyInterpreterState_Get" [] h).1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_fn [a_interp, a_func, a_arg] h = (defaultCEnv "func" [a_arg] (defaultCEnv "PyInterpreterState_Get" [] h).2).1)) ∧
    (((evalBinOp .eq a_interp (defaultCEnv "PyInterpreterState_Get" [] h).1)).truthy = false → (callCFuncRet c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_fn [a_interp, a_func, a_arg] h = (.int 0)))

theorem c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_thm : c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_spec := by unfold c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_spec c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-decimal-decimal-c-signaldict-init-L675"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signaldict_init"]
    statement := "signaldict_init satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_decimal/_decimal.c:675-680"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signaldict_init_L675_spec
    thm := some ``c_Modules__decimal__decimal_c_signaldict_init_L675_thm },
  { id := "c-wp-Modules-decimal-decimal-c-signaldict-len-L683"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signaldict_len"]
    statement := "signaldict_len satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:683-689"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signaldict_len_L683_spec
    thm := some ``c_Modules__decimal__decimal_c_signaldict_len_L683_thm },
  { id := "c-wp-Modules-decimal-decimal-c-signaldict-iter-L692"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signaldict_iter"]
    statement := "signaldict_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:692-699"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signaldict_iter_L692_spec
    thm := some ``c_Modules__decimal__decimal_c_signaldict_iter_L692_thm },
  { id := "c-wp-Modules-decimal-decimal-c-signaldict-copy-L827"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signaldict_copy"]
    statement := "signaldict_copy satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:827-834"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signaldict_copy_L827_spec
    thm := some ``c_Modules__decimal__decimal_c_signaldict_copy_L827_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-getcapitals-L908"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_getcapitals"]
    statement := "context_getcapitals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:908-911"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_getcapitals_L908_spec
    thm := some ``c_Modules__decimal__decimal_c_context_getcapitals_L908_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-Etiny-impl-L931"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_Etiny_impl"]
    statement := "_decimal_Context_Etiny_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:931-935"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_Etiny_impl_L931_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-Etop-impl-L947"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_Etop_impl"]
    statement := "_decimal_Context_Etop_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:947-951"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_Etop_impl_L947_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromFloat-L2718"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromFloat"]
    statement := "PyDecType_FromFloat satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2718-2736"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromFloat_L2718_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-create-decimal-from-float-impl-L3141"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_create_decimal_from_float_impl"]
    statement := "_decimal_Context_create_decimal_from_float_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:3141-3148"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_create_decimal_from_float_impl_L3141_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-create-decimal-impl-L3303"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_create_decimal_impl"]
    statement := "_decimal_Context_create_decimal_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:3303-3307"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_create_decimal_impl_L3303_thm },
  { id := "c-wp-Modules-decimal-decimal-c-numerator-as-decimal-L3471"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["numerator_as_decimal"]
    statement := "numerator_as_decimal satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3471-3484"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_spec
    thm := some ``c_Modules__decimal__decimal_c_numerator_as_decimal_L3471_thm },
  { id := "c-wp-Modules-decimal-decimal-c-unicode-fromascii-L3575"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["unicode_fromascii"]
    statement := "unicode_fromascii satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3575-3586"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_unicode_fromascii_L3575_spec
    thm := some ``c_Modules__decimal__decimal_c_unicode_fromascii_L3575_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-strdup-L3631"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_strdup"]
    statement := "dec_strdup satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3631-3642"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_strdup_L3631_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_strdup_L3631_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dotsep-as-utf8-L3656"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dotsep_as_utf8"]
    statement := "dotsep_as_utf8 satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3656-3677"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_spec
    thm := some ``c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-to-integral-impl-L4154"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_to_integral_impl"]
    statement := "_decimal_Decimal_to_integral_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:4154-4160"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_impl_L4154_thm },
  { id := "c-wp-Modules-decimal-decimal-c-nm-nonzero-L4621"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["nm_nonzero"]
    statement := "nm_nonzero satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:4621-4624"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_nm_nonzero_L4621_spec
    thm := some ``c_Modules__decimal__decimal_c_nm_nonzero_L4621_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-adjusted-impl-L5113"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_adjusted_impl"]
    statement := "_decimal_Decimal_adjusted_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5113-5126"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_adjusted_impl_L5113_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-canonical-impl-L5138"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_canonical_impl"]
    statement := "_decimal_Decimal_canonical_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:5138-5142"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_canonical_impl_L5138_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-conjugate-impl-L5151"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_conjugate_impl"]
    statement := "_decimal_Decimal_conjugate_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:5151-5155"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_conjugate_impl_L5151_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-clear-traps-impl-L1404"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_clear_traps_impl"]
    statement := "_decimal_Context_clear_traps_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1404-1409"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_clear_traps_impl_L1404_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-clear-flags-impl-L1418"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_clear_flags_impl"]
    statement := "_decimal_Context_clear_flags_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1418-1423"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_clear_flags_impl_L1418_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-impl-L1697"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_copy_impl"]
    statement := "_decimal_Context_copy_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1697-1703"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_copy_impl_L1697_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-impl-L1711"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context___copy___impl"]
    statement := "_decimal_Context___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1711-1717"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context___copy___impl_L1711_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-GetCurrentContext-L1881"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_GetCurrentContext"]
    statement := "PyDec_GetCurrentContext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1881-1888"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_thm },
  { id := "c-wp-Modules-decimal-decimal-c-current-context-L1951"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["current_context"]
    statement := "current_context satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1951-1963"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_current_context_L1951_spec
    thm := some ``c_Modules__decimal__decimal_c_current_context_L1951_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-GetCurrentContext-L1977"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_GetCurrentContext"]
    statement := "PyDec_GetCurrentContext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:1977-1981"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1977_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-getcontext-impl-L2023"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_getcontext_impl"]
    statement := "_decimal_getcontext_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:2023-2027"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_getcontext_impl_L2023_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-setcontext-L2039"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_setcontext"]
    statement := "_decimal_setcontext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:2039-2043"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_setcontext_L2039_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_setcontext_L2039_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromUnicode-L2383"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromUnicode"]
    statement := "PyDecType_FromUnicode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2383-2397"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromUnicode_L2383_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-apply-impl-L6985"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context__apply_impl"]
    statement := "_decimal_Context__apply_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:6985-6996"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context__apply_impl_L6985_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-decimal-impl-L7074"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_copy_decimal_impl"]
    statement := "_decimal_Context_copy_decimal_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7074-7082"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_copy_decimal_impl_L7074_thm },
  { id := "c-wp-Python-crossinterp-c-Py-GetMainfile-L21"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_GetMainfile"]
    statement := "_Py_GetMainfile satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:21-34"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_GetMainfile_L21_spec
    thm := some ``c_Python_crossinterp_c__Py_GetMainfile_L21_thm },
  { id := "c-wp-Python-crossinterp-c-runpy-run-path-L38"
    pyFile := "Python/crossinterp.c"
    pyFns := ["runpy_run_path"]
    statement := "runpy_run_path satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:38-53"
    status := .proven
    prop := ``c_Python_crossinterp_c_runpy_run_path_L38_spec
    thm := some ``c_Python_crossinterp_c_runpy_run_path_L38_thm },
  { id := "c-wp-Python-crossinterp-c-Py-CallInInterpreter-L261"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_CallInInterpreter"]
    statement := "_Py_CallInInterpreter satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:261-270"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_CallInInterpreter_L261_spec
    thm := some ``c_Python_crossinterp_c__Py_CallInInterpreter_L261_thm },
  { id := "c-wp-Python-crossinterp-c-Py-CallInInterpreterAndRawFree-L273"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_CallInInterpreterAndRawFree"]
    statement := "_Py_CallInInterpreterAndRawFree satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:273-284"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_spec
    thm := some ``c_Python_crossinterp_c__Py_CallInInterpreterAndRawFree_L273_thm }
]

end PyLean.CWP.CWave14a
