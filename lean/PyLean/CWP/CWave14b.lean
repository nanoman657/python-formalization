import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave14b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/crossinterp.c:307-314` (`_PyXIData_New`). -/
def c_Python_crossinterp_c__PyXIData_New_L307_fn : CFunc :=
  { name := "_PyXIData_New"
    pyFile := "Python/crossinterp.c"
    lineStart := 307
    lineEnd := 314
    params := []
    body := (.seq (.callAssign "xid" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXIData_t" [])]) (.seq (.ifElse (.binop .eq (.var "xid") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.ret (.var "xid")))) }

def c_Python_crossinterp_c__PyXIData_New_L307_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXIData_t" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXIData_New_L307_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXIData_New_L307_fn [] h = (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXIData_t" [])] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXIData_t" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXIData_New_L307_fn [] h = (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXIData_t" [])] h).1))

theorem c_Python_crossinterp_c__PyXIData_New_L307_thm : c_Python_crossinterp_c__PyXIData_New_L307_spec := by unfold c_Python_crossinterp_c__PyXIData_New_L307_spec c_Python_crossinterp_c__PyXIData_New_L307_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5158-5169` (`_dec_mpd_radix`). -/
def c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_fn : CFunc :=
  { name := "_dec_mpd_radix"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5158
    lineEnd := 5169
    params := ["state"]
    body := (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "indirect_call" [(.var "result"), (.int 0), (.int 10), (.int 0)])) (.ret (.var "result"))))) }

def c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(.ptr o_state), (h.fields o_state "PyDec_Type")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_fn [(.ptr o_state)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(.ptr o_state), (h.fields o_state "PyDec_Type")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_fn [(.ptr o_state)] h = (defaultCEnv "PyDecType_New" [(.ptr o_state), (h.fields o_state "PyDec_Type")] h).1))

theorem c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_thm : c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_spec := by unfold c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_spec c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5183-5188` (`_decimal_Decimal_radix_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_fn : CFunc :=
  { name := "_decimal_Decimal_radix_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5183
    lineEnd := 5188
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "_dec_mpd_radix" [(.var "state")]))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_fn [a_self, a_cls] h = (defaultCEnv "_dec_mpd_radix" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_thm : c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_spec c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5780-5784` (`_decimal_Decimal___copy___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_fn : CFunc :=
  { name := "_decimal_Decimal___copy___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5780
    lineEnd := 5784
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_thm : c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_spec c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5795-5799` (`_decimal_Decimal___deepcopy__`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_fn : CFunc :=
  { name := "_decimal_Decimal___deepcopy__"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5795
    lineEnd := 5799
    params := ["self", "memo"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_memo : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_fn [a_self, a_memo] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_thm : c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_spec c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5952-5966` (`_decimal_Decimal___reduce___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_fn : CFunc :=
  { name := "_decimal_Decimal___reduce___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5952
    lineEnd := 5966
    params := ["self"]
    body := (.seq (.callAssign "str" "dec_str" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "Py_BuildValue" [(.str "O(O)"), (.call "_Py_TYPE_impl" [(.var "self")]), (.var "str")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "str")])) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "dec_str" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "dec_str" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_fn [a_self] h = (defaultCEnv "Py_BuildValue" [(.str "O(O)"), (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "dec_str" [a_self] h).2).1, (defaultCEnv "dec_str" [a_self] h).1] (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "dec_str" [a_self] h).2).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_thm : c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_spec c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:5977-5985` (`_decimal_Decimal___sizeof___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_fn : CFunc :=
  { name := "_decimal_Decimal___sizeof___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5977
    lineEnd := 5985
    params := ["v"]
    body := (.seq (.callAssign "res" "_PyObject_SIZE" [(.call "_Py_TYPE_impl" [(.var "v")])]) (.seq (.ifElse (.call "mpd_isdynamic_data" [(.unop .addr (.opaque "RecoveryExpr" []))]) .nop .nop) (.ret (.call "PyLong_FromSize_t" [(.var "res")])))) }

def c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((defaultCEnv "mpd_isdynamic_data" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_fn [a_v] h = (defaultCEnv "PyLong_FromSize_t" [(defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1] (defaultCEnv "mpd_isdynamic_data" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).2).1)) ∧
    (((defaultCEnv "mpd_isdynamic_data" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_fn [a_v] h = (defaultCEnv "PyLong_FromSize_t" [(defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1] (defaultCEnv "mpd_isdynamic_data" [(evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_thm : c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_spec c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:6006-6009` (`dec_real`). -/
def c_Modules__decimal__decimal_c_dec_real_L6006_fn : CFunc :=
  { name := "dec_real"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6006
    lineEnd := 6009
    params := ["self", "_unused_closure"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__decimal__decimal_c_dec_real_L6006_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules__decimal__decimal_c_dec_real_L6006_fn [a_self, a__unused_closure] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__decimal__decimal_c_dec_real_L6006_thm : c_Modules__decimal__decimal_c_dec_real_L6006_spec := by unfold c_Modules__decimal__decimal_c_dec_real_L6006_spec c_Modules__decimal__decimal_c_dec_real_L6006_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:6834-6839` (`_decimal_Context_radix_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_fn : CFunc :=
  { name := "_decimal_Context_radix_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6834
    lineEnd := 6839
    params := ["context", "cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "_dec_mpd_radix" [(.var "state")]))) }

def c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_fn [a_context, a_cls] h = (defaultCEnv "_dec_mpd_radix" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1

theorem c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_thm : c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_spec c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1005-1009` (`_PyCode_GetScriptXIData`). -/
def c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_fn : CFunc :=
  { name := "_PyCode_GetScriptXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 1005
    lineEnd := 1009
    params := ["tstate", "obj", "xidata"]
    body := (.ret (.call "get_script_xidata" [(.var "tstate"), (.var "obj"), (.int 0), (.var "xidata")])) }

def c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_fn [a_tstate, a_obj, a_xidata] h = (defaultCEnv "get_script_xidata" [a_tstate, a_obj, (.int 0), a_xidata] h).1

theorem c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_thm : c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_spec := by unfold c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_spec c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1012-1016` (`_PyCode_GetPureScriptXIData`). -/
def c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_fn : CFunc :=
  { name := "_PyCode_GetPureScriptXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 1012
    lineEnd := 1016
    params := ["tstate", "obj", "xidata"]
    body := (.ret (.call "get_script_xidata" [(.var "tstate"), (.var "obj"), (.int 1), (.var "xidata")])) }

def c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_fn [a_tstate, a_obj, a_xidata] h = (defaultCEnv "get_script_xidata" [a_tstate, a_obj, (.int 1), a_xidata] h).1

theorem c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_thm : c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_spec := by unfold c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_spec c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1022-1025` (`_PyXIData_NewObject`). -/
def c_Python_crossinterp_c__PyXIData_NewObject_L1022_fn : CFunc :=
  { name := "_PyXIData_NewObject"
    pyFile := "Python/crossinterp.c"
    lineStart := 1022
    lineEnd := 1025
    params := ["xidata"]
    body := (.ret (.call "new_object" [(.var "xidata")])) }

def c_Python_crossinterp_c__PyXIData_NewObject_L1022_spec : Prop :=
  ∀ (h : CHeap) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyXIData_NewObject_L1022_fn [a_xidata] h = (defaultCEnv "new_object" [a_xidata] h).1

theorem c_Python_crossinterp_c__PyXIData_NewObject_L1022_thm : c_Python_crossinterp_c__PyXIData_NewObject_L1022_spec := by unfold c_Python_crossinterp_c__PyXIData_NewObject_L1022_spec c_Python_crossinterp_c__PyXIData_NewObject_L1022_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1028-1032` (`_call_clear_xidata`). -/
def c_Python_crossinterp_c__call_clear_xidata_L1028_fn : CFunc :=
  { name := "_call_clear_xidata"
    pyFile := "Python/crossinterp.c"
    lineStart := 1028
    lineEnd := 1032
    params := ["data"]
    body := (.seq (.exprStmt (.call "_xidata_clear" [(.var "data")])) (.ret (.int 0))) }

def c_Python_crossinterp_c__call_clear_xidata_L1028_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal),
    callCFuncRet c_Python_crossinterp_c__call_clear_xidata_L1028_fn [a_data] h = (.int 0)

theorem c_Python_crossinterp_c__call_clear_xidata_L1028_thm : c_Python_crossinterp_c__call_clear_xidata_L1028_spec := by unfold c_Python_crossinterp_c__call_clear_xidata_L1028_spec c_Python_crossinterp_c__call_clear_xidata_L1028_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1072-1075` (`_PyXIData_Release`). -/
def c_Python_crossinterp_c__PyXIData_Release_L1072_fn : CFunc :=
  { name := "_PyXIData_Release"
    pyFile := "Python/crossinterp.c"
    lineStart := 1072
    lineEnd := 1075
    params := ["xidata"]
    body := (.ret (.call "_xidata_release" [(.var "xidata"), (.int 0)])) }

def c_Python_crossinterp_c__PyXIData_Release_L1072_spec : Prop :=
  ∀ (h : CHeap) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyXIData_Release_L1072_fn [a_xidata] h = (defaultCEnv "_xidata_release" [a_xidata, (.int 0)] h).1

theorem c_Python_crossinterp_c__PyXIData_Release_L1072_thm : c_Python_crossinterp_c__PyXIData_Release_L1072_spec := by unfold c_Python_crossinterp_c__PyXIData_Release_L1072_spec c_Python_crossinterp_c__PyXIData_Release_L1072_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1078-1081` (`_PyXIData_ReleaseAndRawFree`). -/
def c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_fn : CFunc :=
  { name := "_PyXIData_ReleaseAndRawFree"
    pyFile := "Python/crossinterp.c"
    lineStart := 1078
    lineEnd := 1081
    params := ["xidata"]
    body := (.ret (.call "_xidata_release" [(.var "xidata"), (.int 1)])) }

def c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_spec : Prop :=
  ∀ (h : CHeap) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_fn [a_xidata] h = (defaultCEnv "_xidata_release" [a_xidata, (.int 1)] h).1

theorem c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_thm : c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_spec := by unfold c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_spec c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1716-1721` (`_PyXI_FreeExcInfo`). -/
def c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_fn : CFunc :=
  { name := "_PyXI_FreeExcInfo"
    pyFile := "Python/crossinterp.c"
    lineStart := 1716
    lineEnd := 1721
    params := ["info"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "info") (.int 0))])) (.seq (.exprStmt (.call "_PyXI_excinfo_clear" [(.var "info")])) (.exprStmt (.call "PyMem_RawFree" [(.var "info")])))) }

def c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_spec : Prop :=
  ∀ (h : CHeap) (a_info : CVal),
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_fn [a_info] h).fields = ((defaultCEnv "PyMem_RawFree" [a_info] (defaultCEnv "_PyXI_excinfo_clear" [a_info] h).2).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_fn [a_info] h).exc = ((defaultCEnv "PyMem_RawFree" [a_info] (defaultCEnv "_PyXI_excinfo_clear" [a_info] h).2).2).exc

theorem c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_thm : c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_spec := by unfold c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_spec c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1724-1727` (`_PyXI_FormatExcInfo`). -/
def c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_fn : CFunc :=
  { name := "_PyXI_FormatExcInfo"
    pyFile := "Python/crossinterp.c"
    lineStart := 1724
    lineEnd := 1727
    params := ["info"]
    body := (.ret (.call "_PyXI_excinfo_format" [(.var "info")])) }

def c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_spec : Prop :=
  ∀ (h : CHeap) (a_info : CVal),
    callCFuncRet c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_fn [a_info] h = (defaultCEnv "_PyXI_excinfo_format" [a_info] h).1

theorem c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_thm : c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_spec := by unfold c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_spec c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1730-1733` (`_PyXI_ExcInfoAsObject`). -/
def c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_fn : CFunc :=
  { name := "_PyXI_ExcInfoAsObject"
    pyFile := "Python/crossinterp.c"
    lineStart := 1730
    lineEnd := 1733
    params := ["info"]
    body := (.ret (.call "_PyXI_excinfo_AsObject" [(.var "info")])) }

def c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_spec : Prop :=
  ∀ (h : CHeap) (a_info : CVal),
    callCFuncRet c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_fn [a_info] h = (defaultCEnv "_PyXI_excinfo_AsObject" [a_info] h).1

theorem c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_thm : c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_spec := by unfold c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_spec c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1814-1818` (`copy_xi_failure`). -/
def c_Python_crossinterp_c_copy_xi_failure_L1814_fn : CFunc :=
  { name := "copy_xi_failure"
    pyFile := "Python/crossinterp.c"
    lineStart := 1814
    lineEnd := 1818
    params := ["dest", "src"]
    body := (.seq (.exprStmt (.unop .deref (.var "src"))) (.assignField (.var "dest") "msg_owned" (.int 0))) }

def c_Python_crossinterp_c_copy_xi_failure_L1814_spec : Prop :=
  ∀ (h : CHeap) (o_dest : Nat) (a_src : CVal),
    (callCFuncHeap c_Python_crossinterp_c_copy_xi_failure_L1814_fn [(.ptr o_dest), a_src] h).fields o_dest "msg_owned" = (.int 0) ∧
    (∀ f' : String, f' ≠ "msg_owned" → (callCFuncHeap c_Python_crossinterp_c_copy_xi_failure_L1814_fn [(.ptr o_dest), a_src] h).fields o_dest f' = h.fields o_dest f')

theorem c_Python_crossinterp_c_copy_xi_failure_L1814_thm : c_Python_crossinterp_c_copy_xi_failure_L1814_spec := by unfold c_Python_crossinterp_c_copy_xi_failure_L1814_spec c_Python_crossinterp_c_copy_xi_failure_L1814_fn; c_wp

/-- Mirror of `Python/crossinterp.c:317-322` (`_PyXIData_Free`). -/
def c_Python_crossinterp_c__PyXIData_Free_L317_fn : CFunc :=
  { name := "_PyXIData_Free"
    pyFile := "Python/crossinterp.c"
    lineStart := 317
    lineEnd := 322
    params := ["xid"]
    body := (.seq (.callAssign "interp" "PyInterpreterState_Get" []) (.seq (.exprStmt (.call "_PyXIData_Clear" [(.var "interp"), (.var "xid")])) (.exprStmt (.call "PyMem_RawFree" [(.var "xid")])))) }

def c_Python_crossinterp_c__PyXIData_Free_L317_spec : Prop :=
  ∀ (h : CHeap) (a_xid : CVal),
    (callCFuncHeap c_Python_crossinterp_c__PyXIData_Free_L317_fn [a_xid] h).fields = ((defaultCEnv "PyMem_RawFree" [a_xid] (defaultCEnv "_PyXIData_Clear" [(defaultCEnv "PyInterpreterState_Get" [] h).1, a_xid] (defaultCEnv "PyInterpreterState_Get" [] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXIData_Free_L317_fn [a_xid] h).exc = ((defaultCEnv "PyMem_RawFree" [a_xid] (defaultCEnv "_PyXIData_Clear" [(defaultCEnv "PyInterpreterState_Get" [] h).1, a_xid] (defaultCEnv "PyInterpreterState_Get" [] h).2).2).2).exc

theorem c_Python_crossinterp_c__PyXIData_Free_L317_thm : c_Python_crossinterp_c__PyXIData_Free_L317_spec := by unfold c_Python_crossinterp_c__PyXIData_Free_L317_spec c_Python_crossinterp_c__PyXIData_Free_L317_fn; c_wp

/-- Mirror of `Python/crossinterp.c:328-336` (`_xidata_init`). -/
def c_Python_crossinterp_c__xidata_init_L328_fn : CFunc :=
  { name := "_xidata_init"
    pyFile := "Python/crossinterp.c"
    lineStart := 328
    lineEnd := 336
    params := ["xidata"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "xidata") "data") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "xidata") "obj") (.int 0))])) (.seq (.exprStmt (.opaque "compound_lit" [])) (.assignField (.var "xidata") "interpid" (.unop .neg (.int 1)))))) }

def c_Python_crossinterp_c__xidata_init_L328_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat),
    (callCFuncHeap c_Python_crossinterp_c__xidata_init_L328_fn [(.ptr o_xidata)] h).fields o_xidata "interpid" = (evalUnOp .neg (.int 1)) ∧
    (∀ f' : String, f' ≠ "interpid" → (callCFuncHeap c_Python_crossinterp_c__xidata_init_L328_fn [(.ptr o_xidata)] h).fields o_xidata f' = h.fields o_xidata f')

theorem c_Python_crossinterp_c__xidata_init_L328_thm : c_Python_crossinterp_c__xidata_init_L328_spec := by unfold c_Python_crossinterp_c__xidata_init_L328_spec c_Python_crossinterp_c__xidata_init_L328_fn; c_wp

/-- Mirror of `Python/crossinterp.c:379-395` (`_PyXIData_InitWithSize`). -/
def c_Python_crossinterp_c__PyXIData_InitWithSize_L379_fn : CFunc :=
  { name := "_PyXIData_InitWithSize"
    pyFile := "Python/crossinterp.c"
    lineStart := 379
    lineEnd := 395
    params := ["xidata", "interp", "size", "obj", "new_object"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "size") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.exprStmt (.call "_PyXIData_Init" [(.var "xidata"), (.var "interp"), (.int 0), (.var "obj"), (.var "new_object")])) (.seq (.assignField (.var "xidata") "data" (.call "PyMem_RawCalloc" [(.int 1), (.var "size")])) (.seq (.ifElse (.binop .eq (.field (.var "xidata") "data") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "xidata") "free" (.var "PyMem_RawFree")) (.ret (.int 0)))))))) }

def c_Python_crossinterp_c__PyXIData_InitWithSize_L379_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat) (a_interp : CVal) (a_size : CVal) (a_obj : CVal) (a_new_object : CVal),
    (((evalBinOp .eq (((defaultCEnv "PyMem_RawCalloc" [(.int 1), a_size] (defaultCEnv "_PyXIData_Init" [(.ptr o_xidata), a_interp, (.int 0), a_obj, a_new_object] h).2).2.setField o_xidata "data" (defaultCEnv "PyMem_RawCalloc" [(.int 1), a_size] (defaultCEnv "_PyXIData_Init" [(.ptr o_xidata), a_interp, (.int 0), a_obj, a_new_object] h).2).1).fields o_xidata "data") (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXIData_InitWithSize_L379_fn [(.ptr o_xidata), a_interp, a_size, a_obj, a_new_object] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (((defaultCEnv "PyMem_RawCalloc" [(.int 1), a_size] (defaultCEnv "_PyXIData_Init" [(.ptr o_xidata), a_interp, (.int 0), a_obj, a_new_object] h).2).2.setField o_xidata "data" (defaultCEnv "PyMem_RawCalloc" [(.int 1), a_size] (defaultCEnv "_PyXIData_Init" [(.ptr o_xidata), a_interp, (.int 0), a_obj, a_new_object] h).2).1).fields o_xidata "data") (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXIData_InitWithSize_L379_fn [(.ptr o_xidata), a_interp, a_size, a_obj, a_new_object] h = (.int 0)))

theorem c_Python_crossinterp_c__PyXIData_InitWithSize_L379_thm : c_Python_crossinterp_c__PyXIData_InitWithSize_L379_spec := by unfold c_Python_crossinterp_c__PyXIData_InitWithSize_L379_spec c_Python_crossinterp_c__PyXIData_InitWithSize_L379_fn; c_wp

/-- Mirror of `Python/crossinterp.c:398-406` (`_PyXIData_Clear`). -/
def c_Python_crossinterp_c__PyXIData_Clear_L398_fn : CFunc :=
  { name := "_PyXIData_Clear"
    pyFile := "Python/crossinterp.c"
    lineStart := 398
    lineEnd := 406
    params := ["interp", "xidata"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "xidata") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "interp") (.int 0)) (.binop .eq (.field (.var "xidata") "interpid") (.unop .neg (.int 1)))) (.binop .eq (.field (.var "xidata") "interpid") (.call "PyInterpreterState_GetID" [(.var "interp")])))])) (.exprStmt (.call "_xidata_clear" [(.var "xidata")])))) }

def c_Python_crossinterp_c__PyXIData_Clear_L398_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (o_xidata : Nat),
    (callCFuncHeap c_Python_crossinterp_c__PyXIData_Clear_L398_fn [a_interp, (.ptr o_xidata)] h).fields = ((defaultCEnv "_xidata_clear" [(.ptr o_xidata)] h).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXIData_Clear_L398_fn [a_interp, (.ptr o_xidata)] h).exc = ((defaultCEnv "_xidata_clear" [(.ptr o_xidata)] h).2).exc

theorem c_Python_crossinterp_c__PyXIData_Clear_L398_thm : c_Python_crossinterp_c__PyXIData_Clear_L398_spec := by unfold c_Python_crossinterp_c__PyXIData_Clear_L398_spec c_Python_crossinterp_c__PyXIData_Clear_L398_fn; c_wp

/-- Mirror of `Python/crossinterp.c:412-427` (`_set_xid_lookup_failure`). -/
def c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn : CFunc :=
  { name := "_set_xid_lookup_failure"
    pyFile := "Python/crossinterp.c"
    lineStart := 412
    lineEnd := 427
    params := ["tstate", "obj", "msg", "cause"]
    body := (.ifElse (.binop .ne (.var "msg") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "obj") (.int 0))])) (.exprStmt (.call "set_notshareableerror" [(.var "tstate"), (.var "cause"), (.int 0), (.var "msg")]))) (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.assignLocal "msg" (.str "object does not support cross-interpreter data")) (.exprStmt (.call "set_notshareableerror" [(.var "tstate"), (.var "cause"), (.int 0), (.var "msg")]))) (.seq (.assignLocal "msg" (.str "%R does not support cross-interpreter data")) (.exprStmt (.call "format_notshareableerror" [(.var "tstate"), (.var "cause"), (.int 0), (.var "msg"), (.var "obj")]))))) }

def c_Python_crossinterp_c__set_xid_lookup_failure_L412_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_msg : CVal) (a_cause : CVal),
    (((evalBinOp .ne a_msg (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).fields = ((defaultCEnv "set_notshareableerror" [a_tstate, a_cause, (.int 0), a_msg] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).exc = ((defaultCEnv "set_notshareableerror" [a_tstate, a_cause, (.int 0), a_msg] h).2).exc)) ∧
    (((evalBinOp .ne a_msg (.int 0))).truthy = false → ((evalBinOp .eq a_obj (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).fields = ((defaultCEnv "set_notshareableerror" [a_tstate, a_cause, (.int 0), (.str "object does not support cross-interpreter data")] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).exc = ((defaultCEnv "set_notshareableerror" [a_tstate, a_cause, (.int 0), (.str "object does not support cross-interpreter data")] h).2).exc)) ∧
    (((evalBinOp .ne a_msg (.int 0))).truthy = false → ((evalBinOp .eq a_obj (.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).fields = ((defaultCEnv "format_notshareableerror" [a_tstate, a_cause, (.int 0), (.str "%R does not support cross-interpreter data"), a_obj] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn [a_tstate, a_obj, a_msg, a_cause] h).exc = ((defaultCEnv "format_notshareableerror" [a_tstate, a_cause, (.int 0), (.str "%R does not support cross-interpreter data"), a_obj] h).2).exc))

theorem c_Python_crossinterp_c__set_xid_lookup_failure_L412_thm : c_Python_crossinterp_c__set_xid_lookup_failure_L412_spec := by unfold c_Python_crossinterp_c__set_xid_lookup_failure_L412_spec c_Python_crossinterp_c__set_xid_lookup_failure_L412_fn; c_wp

/-- Mirror of `Python/crossinterp.c:448-467` (`_check_xidata`). -/
def c_Python_crossinterp_c__check_xidata_L448_fn : CFunc :=
  { name := "_check_xidata"
    pyFile := "Python/crossinterp.c"
    lineStart := 448
    lineEnd := 467
    params := ["tstate", "xidata"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "xidata") "interpid") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "missing interp")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "xidata") "new_object") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "missing new_object func")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Python_crossinterp_c__check_xidata_L448_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_xidata : Nat),
    (((evalBinOp .lt (h.fields o_xidata "interpid") (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__check_xidata_L448_fn [a_tstate, (.ptr o_xidata)] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__check_xidata_L448_fn [a_tstate, (.ptr o_xidata)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (h.fields o_xidata "interpid") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_xidata "new_object") (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__check_xidata_L448_fn [a_tstate, (.ptr o_xidata)] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__check_xidata_L448_fn [a_tstate, (.ptr o_xidata)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (h.fields o_xidata "interpid") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_xidata "new_object") (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__check_xidata_L448_fn [a_tstate, (.ptr o_xidata)] h = (.int 0)))

theorem c_Python_crossinterp_c__check_xidata_L448_thm : c_Python_crossinterp_c__check_xidata_L448_spec := by unfold c_Python_crossinterp_c__check_xidata_L448_spec c_Python_crossinterp_c__check_xidata_L448_fn; c_wp

/-- Mirror of `Python/crossinterp.c:524-528` (`_PyObject_GetXIDataNoFallback`). -/
def c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_fn : CFunc :=
  { name := "_PyObject_GetXIDataNoFallback"
    pyFile := "Python/crossinterp.c"
    lineStart := 524
    lineEnd := 528
    params := ["tstate", "obj", "xidata"]
    body := (.ret (.call "_get_xidata" [(.var "tstate"), (.var "obj"), (.int 0), (.var "xidata")])) }

def c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_xidata : CVal),
    callCFuncRet c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_fn [a_tstate, a_obj, a_xidata] h = (defaultCEnv "_get_xidata" [a_tstate, a_obj, (.int 0), a_xidata] h).1

theorem c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_thm : c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_spec := by unfold c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_spec c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_fn; c_wp

/-- Mirror of `Python/crossinterp.c:618-626` (`_PyPickle_Dumps`). -/
def c_Python_crossinterp_c__PyPickle_Dumps_L618_fn : CFunc :=
  { name := "_PyPickle_Dumps"
    pyFile := "Python/crossinterp.c"
    lineStart := 618
    lineEnd := 626
    params := ["ctx", "obj"]
    body := (.seq (.callAssign "dumps" "_get_pickle_dumps" [(.field (.var "ctx") "tstate")]) (.seq (.ifElse (.binop .eq (.var "dumps") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyObject_CallOneArg" [(.var "dumps"), (.var "obj")])))) }

def c_Python_crossinterp_c__PyPickle_Dumps_L618_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "_get_pickle_dumps" [(h.fields o_ctx "tstate")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_Dumps_L618_fn [(.ptr o_ctx), a_obj] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_pickle_dumps" [(h.fields o_ctx "tstate")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyPickle_Dumps_L618_fn [(.ptr o_ctx), a_obj] h = (defaultCEnv "PyObject_CallOneArg" [(defaultCEnv "_get_pickle_dumps" [(h.fields o_ctx "tstate")] h).1, a_obj] (defaultCEnv "_get_pickle_dumps" [(h.fields o_ctx "tstate")] h).2).1))

theorem c_Python_crossinterp_c__PyPickle_Dumps_L618_thm : c_Python_crossinterp_c__PyPickle_Dumps_L618_spec := by unfold c_Python_crossinterp_c__PyPickle_Dumps_L618_spec c_Python_crossinterp_c__PyPickle_Dumps_L618_fn; c_wp

/-- Mirror of `Python/crossinterp.c:637-640` (`_unpickle_context_clear`). -/
def c_Python_crossinterp_c__unpickle_context_clear_L637_fn : CFunc :=
  { name := "_unpickle_context_clear"
    pyFile := "Python/crossinterp.c"
    lineStart := 637
    lineEnd := 640
    params := ["ctx"]
    body := (.exprStmt (.call "sync_module_clear" [(.unop .addr (.field (.var "ctx") "main"))])) }

def c_Python_crossinterp_c__unpickle_context_clear_L637_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (callCFuncHeap c_Python_crossinterp_c__unpickle_context_clear_L637_fn [(.ptr o_ctx)] h).fields = ((defaultCEnv "sync_module_clear" [(evalUnOp .addr (h.fields o_ctx "main"))] h).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__unpickle_context_clear_L637_fn [(.ptr o_ctx)] h).exc = ((defaultCEnv "sync_module_clear" [(evalUnOp .addr (h.fields o_ctx "main"))] h).2).exc

theorem c_Python_crossinterp_c__unpickle_context_clear_L637_thm : c_Python_crossinterp_c__unpickle_context_clear_L637_spec := by unfold c_Python_crossinterp_c__unpickle_context_clear_L637_spec c_Python_crossinterp_c__unpickle_context_clear_L637_fn; c_wp

/-- Mirror of `Python/crossinterp.c:865-884` (`_PyMarshal_GetXIData`). -/
def c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn : CFunc :=
  { name := "_PyMarshal_GetXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 865
    lineEnd := 884
    params := ["tstate", "obj", "xidata"]
    body := (.seq (.callAssign "bytes" "PyMarshal_WriteObjectToString" [(.var "obj"), (.int 6)]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.str "object could not be marshalled"), (.var "cause")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cause")])) (.ret (.unop .neg (.int 1))))))) .nop) (.seq (.assignLocal "size" (.opaque "sizeof__PyBytes_data_t" [])) (.seq (.callAssign "shared" "_PyBytes_GetXIDataWrapped" [(.var "tstate"), (.var "bytes"), (.var "size"), (.var "_PyMarshal_ReadObjectFromXIData"), (.var "xidata")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytes")])) (.seq (.ifElse (.binop .eq (.var "shared") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Python_crossinterp_c__PyMarshal_GetXIData_L865_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_xidata : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn [a_tstate, a_obj, a_xidata] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyBytes_GetXIDataWrapped" [a_tstate, (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).1, (.opaque "sizeof__PyBytes_data_t" []), .null, a_xidata] (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn [a_tstate, a_obj, a_xidata] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyBytes_GetXIDataWrapped" [a_tstate, (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).1, (.opaque "sizeof__PyBytes_data_t" []), .null, a_xidata] (defaultCEnv "PyMarshal_WriteObjectToString" [a_obj, (.int 6)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn [a_tstate, a_obj, a_xidata] h = (.int 0)))

theorem c_Python_crossinterp_c__PyMarshal_GetXIData_L865_thm : c_Python_crossinterp_c__PyMarshal_GetXIData_L865_spec := by unfold c_Python_crossinterp_c__PyMarshal_GetXIData_L865_spec c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2117-2126` (`_sharednsitem_has_value`). -/
def c_Python_crossinterp_c__sharednsitem_has_value_L2117_fn : CFunc :=
  { name := "_sharednsitem_has_value"
    pyFile := "Python/crossinterp.c"
    lineStart := 2117
    lineEnd := 2126
    params := ["item", "p_interpid"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "item") "xidata") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "p_interpid") (.int 0)) (.exprStmt (.field (.field (.var "item") "xidata") "interpid")) .nop) (.ret (.int 1)))) }

def c_Python_crossinterp_c__sharednsitem_has_value_L2117_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_p_interpid : CVal),
    (((evalBinOp .eq (h.fields o_item "xidata") (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_has_value_L2117_fn [(.ptr o_item), a_p_interpid] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_item "xidata") (.int 0))).truthy = false → ((evalBinOp .ne a_p_interpid (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_has_value_L2117_fn [(.ptr o_item), a_p_interpid] h = (.int 1))) ∧
    (((evalBinOp .eq (h.fields o_item "xidata") (.int 0))).truthy = false → ((evalBinOp .ne a_p_interpid (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_has_value_L2117_fn [(.ptr o_item), a_p_interpid] h = (.int 1)))

theorem c_Python_crossinterp_c__sharednsitem_has_value_L2117_thm : c_Python_crossinterp_c__sharednsitem_has_value_L2117_spec := by unfold c_Python_crossinterp_c__sharednsitem_has_value_L2117_spec c_Python_crossinterp_c__sharednsitem_has_value_L2117_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2161-2168` (`_sharednsitem_clear`). -/
def c_Python_crossinterp_c__sharednsitem_clear_L2161_fn : CFunc :=
  { name := "_sharednsitem_clear"
    pyFile := "Python/crossinterp.c"
    lineStart := 2161
    lineEnd := 2168
    params := ["item"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "item") "name") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.field (.var "item") "name")])) (.assignField (.var "item") "name" (.int 0))) .nop) (.exprStmt (.call "_sharednsitem_clear_value" [(.var "item")]))) }

def c_Python_crossinterp_c__sharednsitem_clear_L2161_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .ne (h.fields o_item "name") (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_L2161_fn [(.ptr o_item)] h).fields = ((defaultCEnv "_sharednsitem_clear_value" [(.ptr o_item)] ((defaultCEnv "PyMem_RawFree" [(h.fields o_item "name")] h).2.setField o_item "name" (.int 0))).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_L2161_fn [(.ptr o_item)] h).exc = ((defaultCEnv "_sharednsitem_clear_value" [(.ptr o_item)] ((defaultCEnv "PyMem_RawFree" [(h.fields o_item "name")] h).2.setField o_item "name" (.int 0))).2).exc)) ∧
    (((evalBinOp .ne (h.fields o_item "name") (.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_L2161_fn [(.ptr o_item)] h).fields = ((defaultCEnv "_sharednsitem_clear_value" [(.ptr o_item)] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__sharednsitem_clear_L2161_fn [(.ptr o_item)] h).exc = ((defaultCEnv "_sharednsitem_clear_value" [(.ptr o_item)] h).2).exc))

theorem c_Python_crossinterp_c__sharednsitem_clear_L2161_thm : c_Python_crossinterp_c__sharednsitem_clear_L2161_spec := by unfold c_Python_crossinterp_c__sharednsitem_clear_L2161_spec c_Python_crossinterp_c__sharednsitem_clear_L2161_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2171-2188` (`_sharednsitem_copy_from_ns`). -/
def c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn : CFunc :=
  { name := "_sharednsitem_copy_from_ns"
    pyFile := "Python/crossinterp.c"
    lineStart := 2171
    lineEnd := 2188
    params := ["item", "ns", "fallback"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "item") "name") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "item") "xidata") (.int 0))])) (.seq (.callAssign "value" "PyDict_GetItemString" [(.var "ns"), (.field (.var "item") "name")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_sharednsitem_set_value" [(.var "item"), (.var "value"), (.var "fallback")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_ns : CVal) (a_fallback : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1 (.int 0))).truthy = true → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).2).1).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn [(.ptr o_item), a_ns, a_fallback] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1 (.int 0))).truthy = true → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).2).1).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn [(.ptr o_item), a_ns, a_fallback] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_sharednsitem_set_value" [(.ptr o_item), (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1, a_fallback] (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn [(.ptr o_item), a_ns, a_fallback] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_sharednsitem_set_value" [(.ptr o_item), (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).1, a_fallback] (defaultCEnv "PyDict_GetItemString" [a_ns, (h.fields o_item "name")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn [(.ptr o_item), a_ns, a_fallback] h = (.int 0)))

theorem c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_thm : c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_spec := by unfold c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_spec c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2465-2469` (`_sharedns_free_pending`). -/
def c_Python_crossinterp_c__sharedns_free_pending_L2465_fn : CFunc :=
  { name := "_sharedns_free_pending"
    pyFile := "Python/crossinterp.c"
    lineStart := 2465
    lineEnd := 2469
    params := ["data"]
    body := (.seq (.exprStmt (.call "_sharedns_free" [(.var "data")])) (.ret (.int 0))) }

def c_Python_crossinterp_c__sharedns_free_pending_L2465_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal),
    callCFuncRet c_Python_crossinterp_c__sharedns_free_pending_L2465_fn [a_data] h = (.int 0)

theorem c_Python_crossinterp_c__sharedns_free_pending_L2465_thm : c_Python_crossinterp_c__sharedns_free_pending_L2465_spec := by unfold c_Python_crossinterp_c__sharedns_free_pending_L2465_spec c_Python_crossinterp_c__sharedns_free_pending_L2465_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2552-2560` (`_PyXI_NewSession`). -/
def c_Python_crossinterp_c__PyXI_NewSession_L2552_fn : CFunc :=
  { name := "_PyXI_NewSession"
    pyFile := "Python/crossinterp.c"
    lineStart := 2552
    lineEnd := 2560
    params := []
    body := (.seq (.callAssign "session" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXI_session" [])]) (.seq (.ifElse (.binop .eq (.var "session") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.ret (.var "session")))) }

def c_Python_crossinterp_c__PyXI_NewSession_L2552_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXI_session" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_NewSession_L2552_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_NewSession_L2552_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXI_session" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_NewSession_L2552_fn [] h = (defaultCEnv "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXI_session" [])] h).1))

theorem c_Python_crossinterp_c__PyXI_NewSession_L2552_thm : c_Python_crossinterp_c__PyXI_NewSession_L2552_spec := by unfold c_Python_crossinterp_c__PyXI_NewSession_L2552_spec c_Python_crossinterp_c__PyXI_NewSession_L2552_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2563-2567` (`_PyXI_FreeSession`). -/
def c_Python_crossinterp_c__PyXI_FreeSession_L2563_fn : CFunc :=
  { name := "_PyXI_FreeSession"
    pyFile := "Python/crossinterp.c"
    lineStart := 2563
    lineEnd := 2567
    params := ["session"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "session") "status") (.int 0))])) (.exprStmt (.call "PyMem_RawFree" [(.var "session")]))) }

def c_Python_crossinterp_c__PyXI_FreeSession_L2563_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat),
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeSession_L2563_fn [(.ptr o_session)] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_session)] h).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeSession_L2563_fn [(.ptr o_session)] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_session)] h).2).exc

theorem c_Python_crossinterp_c__PyXI_FreeSession_L2563_thm : c_Python_crossinterp_c__PyXI_FreeSession_L2563_spec := by unfold c_Python_crossinterp_c__PyXI_FreeSession_L2563_spec c_Python_crossinterp_c__PyXI_FreeSession_L2563_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-crossinterp-c-PyXIData-New-L307"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_New"]
    statement := "_PyXIData_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:307-314"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_New_L307_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_New_L307_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-mpd-radix-L5158"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_dec_mpd_radix"]
    statement := "_dec_mpd_radix satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5158-5169"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_spec
    thm := some ``c_Modules__decimal__decimal_c__dec_mpd_radix_L5158_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-radix-impl-L5183"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_radix_impl"]
    statement := "_decimal_Decimal_radix_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:5183-5188"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_radix_impl_L5183_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-copy-impl-L5780"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal___copy___impl"]
    statement := "_decimal_Decimal___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:5780-5784"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal___copy___impl_L5780_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-deepcopy-L5795"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal___deepcopy__"]
    statement := "_decimal_Decimal___deepcopy__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:5795-5799"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal___deepcopy___L5795_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-reduce-impl-L5952"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal___reduce___impl"]
    statement := "_decimal_Decimal___reduce___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5952-5966"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal___reduce___impl_L5952_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-sizeof-impl-L5977"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal___sizeof___impl"]
    statement := "_decimal_Decimal___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5977-5985"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal___sizeof___impl_L5977_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-real-L6006"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_real"]
    statement := "dec_real satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:6006-6009"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_real_L6006_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_real_L6006_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-radix-impl-L6834"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_radix_impl"]
    statement := "_decimal_Context_radix_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_decimal/_decimal.c:6834-6839"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_radix_impl_L6834_thm },
  { id := "c-wp-Python-crossinterp-c-PyCode-GetScriptXIData-L1005"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyCode_GetScriptXIData"]
    statement := "_PyCode_GetScriptXIData satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1005-1009"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_spec
    thm := some ``c_Python_crossinterp_c__PyCode_GetScriptXIData_L1005_thm },
  { id := "c-wp-Python-crossinterp-c-PyCode-GetPureScriptXIData-L1012"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyCode_GetPureScriptXIData"]
    statement := "_PyCode_GetPureScriptXIData satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1012-1016"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_spec
    thm := some ``c_Python_crossinterp_c__PyCode_GetPureScriptXIData_L1012_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-NewObject-L1022"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_NewObject"]
    statement := "_PyXIData_NewObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1022-1025"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_NewObject_L1022_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_NewObject_L1022_thm },
  { id := "c-wp-Python-crossinterp-c-call-clear-xidata-L1028"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_call_clear_xidata"]
    statement := "_call_clear_xidata satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1028-1032"
    status := .proven
    prop := ``c_Python_crossinterp_c__call_clear_xidata_L1028_spec
    thm := some ``c_Python_crossinterp_c__call_clear_xidata_L1028_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-Release-L1072"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_Release"]
    statement := "_PyXIData_Release satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1072-1075"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_Release_L1072_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_Release_L1072_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-ReleaseAndRawFree-L1078"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_ReleaseAndRawFree"]
    statement := "_PyXIData_ReleaseAndRawFree satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1078-1081"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_ReleaseAndRawFree_L1078_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-FreeExcInfo-L1716"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_FreeExcInfo"]
    statement := "_PyXI_FreeExcInfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:1716-1721"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_spec
    thm := some ``c_Python_crossinterp_c__PyXI_FreeExcInfo_L1716_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-FormatExcInfo-L1724"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_FormatExcInfo"]
    statement := "_PyXI_FormatExcInfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1724-1727"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_spec
    thm := some ``c_Python_crossinterp_c__PyXI_FormatExcInfo_L1724_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-ExcInfoAsObject-L1730"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_ExcInfoAsObject"]
    statement := "_PyXI_ExcInfoAsObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1730-1733"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_spec
    thm := some ``c_Python_crossinterp_c__PyXI_ExcInfoAsObject_L1730_thm },
  { id := "c-wp-Python-crossinterp-c-copy-xi-failure-L1814"
    pyFile := "Python/crossinterp.c"
    pyFns := ["copy_xi_failure"]
    statement := "copy_xi_failure satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:1814-1818"
    status := .proven
    prop := ``c_Python_crossinterp_c_copy_xi_failure_L1814_spec
    thm := some ``c_Python_crossinterp_c_copy_xi_failure_L1814_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-Free-L317"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_Free"]
    statement := "_PyXIData_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:317-322"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_Free_L317_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_Free_L317_thm },
  { id := "c-wp-Python-crossinterp-c-xidata-init-L328"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_xidata_init"]
    statement := "_xidata_init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:328-336"
    status := .proven
    prop := ``c_Python_crossinterp_c__xidata_init_L328_spec
    thm := some ``c_Python_crossinterp_c__xidata_init_L328_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-InitWithSize-L379"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_InitWithSize"]
    statement := "_PyXIData_InitWithSize satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:379-395"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_InitWithSize_L379_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_InitWithSize_L379_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-Clear-L398"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_Clear"]
    statement := "_PyXIData_Clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:398-406"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_Clear_L398_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_Clear_L398_thm },
  { id := "c-wp-Python-crossinterp-c-set-xid-lookup-failure-L412"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_set_xid_lookup_failure"]
    statement := "_set_xid_lookup_failure satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:412-427"
    status := .proven
    prop := ``c_Python_crossinterp_c__set_xid_lookup_failure_L412_spec
    thm := some ``c_Python_crossinterp_c__set_xid_lookup_failure_L412_thm },
  { id := "c-wp-Python-crossinterp-c-check-xidata-L448"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_check_xidata"]
    statement := "_check_xidata satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:448-467"
    status := .proven
    prop := ``c_Python_crossinterp_c__check_xidata_L448_spec
    thm := some ``c_Python_crossinterp_c__check_xidata_L448_thm },
  { id := "c-wp-Python-crossinterp-c-PyObject-GetXIDataNoFallback-L524"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyObject_GetXIDataNoFallback"]
    statement := "_PyObject_GetXIDataNoFallback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:524-528"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_spec
    thm := some ``c_Python_crossinterp_c__PyObject_GetXIDataNoFallback_L524_thm },
  { id := "c-wp-Python-crossinterp-c-PyPickle-Dumps-L618"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyPickle_Dumps"]
    statement := "_PyPickle_Dumps satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:618-626"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyPickle_Dumps_L618_spec
    thm := some ``c_Python_crossinterp_c__PyPickle_Dumps_L618_thm },
  { id := "c-wp-Python-crossinterp-c-unpickle-context-clear-L637"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_unpickle_context_clear"]
    statement := "_unpickle_context_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:637-640"
    status := .proven
    prop := ``c_Python_crossinterp_c__unpickle_context_clear_L637_spec
    thm := some ``c_Python_crossinterp_c__unpickle_context_clear_L637_thm },
  { id := "c-wp-Python-crossinterp-c-PyMarshal-GetXIData-L865"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyMarshal_GetXIData"]
    statement := "_PyMarshal_GetXIData satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:865-884"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyMarshal_GetXIData_L865_spec
    thm := some ``c_Python_crossinterp_c__PyMarshal_GetXIData_L865_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-has-value-L2117"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_has_value"]
    statement := "_sharednsitem_has_value satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:2117-2126"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_has_value_L2117_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_has_value_L2117_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-clear-L2161"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_clear"]
    statement := "_sharednsitem_clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:2161-2168"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_clear_L2161_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_clear_L2161_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-copy-from-ns-L2171"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_copy_from_ns"]
    statement := "_sharednsitem_copy_from_ns satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:2171-2188"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_thm },
  { id := "c-wp-Python-crossinterp-c-sharedns-free-pending-L2465"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharedns_free_pending"]
    statement := "_sharedns_free_pending satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:2465-2469"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharedns_free_pending_L2465_spec
    thm := some ``c_Python_crossinterp_c__sharedns_free_pending_L2465_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-NewSession-L2552"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_NewSession"]
    statement := "_PyXI_NewSession satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:2552-2560"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_NewSession_L2552_spec
    thm := some ``c_Python_crossinterp_c__PyXI_NewSession_L2552_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-FreeSession-L2563"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_FreeSession"]
    statement := "_PyXI_FreeSession satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:2563-2567"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_FreeSession_L2563_spec
    thm := some ``c_Python_crossinterp_c__PyXI_FreeSession_L2563_thm }
]

end PyLean.CWP.CWave14b
