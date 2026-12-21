import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/errors.c:1935-1950` (`PyErr_SyntaxLocationEx`). -/
def c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn : CFunc :=
  { name := "PyErr_SyntaxLocationEx"
    pyFile := "Python/errors.c"
    lineStart := 1935
    lineEnd := 1950
    params := ["filename", "lineno", "col_offset"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .ne (.var "filename") (.int 0)) (.seq (.callAssign "fileobj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.ifElse (.binop .eq (.var "fileobj") (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop)) (.assignLocal "fileobj" (.int 0))) (.seq (.exprStmt (.call "PyErr_SyntaxLocationObject" [(.var "fileobj"), (.var "lineno"), (.var "col_offset")])) (.exprStmt (.call "Py_XDECREF" [(.var "fileobj")]))))) }

def c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal) (a_col_offset : CVal),
    (((evalBinOp .ne a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).fields = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyErr_SyntaxLocationObject" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_lineno, a_col_offset] (defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).exc = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyErr_SyntaxLocationObject" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_lineno, a_col_offset] (defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).2).exc)) ∧
    (((evalBinOp .ne a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).fields = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyErr_SyntaxLocationObject" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_lineno, a_col_offset] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).exc = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyErr_SyntaxLocationObject" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_lineno, a_col_offset] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).exc)) ∧
    (((evalBinOp .ne a_filename (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).fields = ((defaultCEnv "Py_XDECREF" [(CVal.int 0)] (defaultCEnv "PyErr_SyntaxLocationObject" [(CVal.int 0), a_lineno, a_col_offset] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn [a_filename, a_lineno, a_col_offset] h).exc = ((defaultCEnv "Py_XDECREF" [(CVal.int 0)] (defaultCEnv "PyErr_SyntaxLocationObject" [(CVal.int 0), a_lineno, a_col_offset] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc))

theorem c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_thm : c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_spec := by unfold c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_spec c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn; c_wp_ext

/-- Mirror of `Python/errors.c:1980-1997` (`_PyErr_EmitSyntaxWarning`). -/
def c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn : CFunc :=
  { name := "_PyErr_EmitSyntaxWarning"
    pyFile := "Python/errors.c"
    lineStart := 1980
    lineEnd := 1997
    params := ["msg", "filename", "lineno", "col_offset", "end_lineno", "end_col_offset", "module"]
    body := (.seq (.ifElse (.binop .lt (.call "PyErr_WarnExplicitObject" [(.var "PyExc_SyntaxWarning"), (.var "msg"), (.var "filename"), (.var "lineno"), (.var "module"), (.int 0)]) (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_SyntaxWarning")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "_PyErr_RaiseSyntaxError" [(.var "msg"), (.var "filename"), (.var "lineno"), (.var "col_offset"), (.var "end_lineno"), (.var "end_col_offset")]))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_filename : CVal) (a_lineno : CVal) (a_col_offset : CVal) (a_end_lineno : CVal) (a_end_col_offset : CVal) (a_module : CVal),
    (((evalBinOp .lt (defaultCEnv "PyErr_WarnExplicitObject" [CVal.null, a_msg, a_filename, a_lineno, a_module, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_WarnExplicitObject" [CVal.null, a_msg, a_filename, a_lineno, a_module, (CVal.int 0)] h).2).1).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset, a_module] h).exc = none ∧ callCFuncRet c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset, a_module] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyErr_WarnExplicitObject" [CVal.null, a_msg, a_filename, a_lineno, a_module, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_WarnExplicitObject" [CVal.null, a_msg, a_filename, a_lineno, a_module, (CVal.int 0)] h).2).1).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset, a_module] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyErr_WarnExplicitObject" [CVal.null, a_msg, a_filename, a_lineno, a_module, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset, a_module] h = (CVal.int 0)))

theorem c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_thm : c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_spec := by unfold c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_spec c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:2917-2927` (`PyEval_GetFuncName`). -/
def c_Python_ceval_c_PyEval_GetFuncName_L2917_fn : CFunc :=
  { name := "PyEval_GetFuncName"
    pyFile := "Python/ceval.c"
    lineStart := 2917
    lineEnd := 2927
    params := ["func"]
    body := (.ifElse (.binop .eq (.field (.var "func") "ob_type") (.unop .addr (.var "PyMethod_Type"))) (.ret (.call "PyEval_GetFuncName" [(.call "PyMethod_GET_FUNCTION" [(.var "func")])])) (.ifElse (.binop .eq (.field (.var "func") "ob_type") (.unop .addr (.var "PyFunction_Type"))) (.ret (.call "PyUnicode_AsUTF8" [(.field (.var "func") "func_name")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "func"), (.unop .addr (.var "PyCFunction_Type"))]) (.ret (.field (.field (.var "func") "m_ml") "ml_name")) (.ret (.field (.call "_Py_TYPE_impl" [(.var "func")]) "tp_name"))))) }

def c_Python_ceval_c_PyEval_GetFuncName_L2917_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat),
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncName_L2917_fn [(CVal.ptr o_func)] h = (defaultCEnv "PyEval_GetFuncName" [(defaultCEnv "PyMethod_GET_FUNCTION" [(CVal.ptr o_func)] h).1] (defaultCEnv "PyMethod_GET_FUNCTION" [(CVal.ptr o_func)] h).2).1)) ∧
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr CVal.null))).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncName_L2917_fn [(CVal.ptr o_func)] h = (fieldVal (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).2.fields o_func "m_ml") "ml_name"))) ∧
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr CVal.null))).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncName_L2917_fn [(CVal.ptr o_func)] h = (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_func)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).2).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_func)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] h).2).1 "tp_name")))

theorem c_Python_ceval_c_PyEval_GetFuncName_L2917_thm : c_Python_ceval_c_PyEval_GetFuncName_L2917_spec := by unfold c_Python_ceval_c_PyEval_GetFuncName_L2917_spec c_Python_ceval_c_PyEval_GetFuncName_L2917_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:2958-2979` (`_PyEval_SliceIndexNotNone`). -/
def c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn : CFunc :=
  { name := "_PyEval_SliceIndexNotNone"
    pyFile := "Python/ceval.c"
    lineStart := 2958
    lineEnd := 2979
    params := ["v", "pi"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "v") "ob_type") (.unop .addr (.var "PyLong_Type"))) (.call "_PyLong_IsCompact" [(.var "v")])) (.seq (.exprStmt (.call "_PyLong_CompactValue" [(.var "v")])) (.ret (.int 1))) .nop) (.seq (.ifElse (.call "_PyIndex_Check" [(.var "v")]) (.seq (.callAssign "x" "PyNumber_AsSsize_t" [(.var "v"), (.int 0)]) (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "_PyErr_Occurred" [(.var "tstate")])) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "slice indices must be integers or have an __index__ method")])) (.ret (.int 0)))) (.seq (.exprStmt (.var "x")) (.ret (.int 1)))))) }

def c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (a_pi : CVal),
    (((evalBinOp .and (evalBinOp .eq ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_v "ob_type") (evalUnOp .addr CVal.null)) (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn [(CVal.ptr o_v), a_pi] h = (CVal.int 1))) ∧
    (((evalBinOp .and (evalBinOp .eq ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_v "ob_type") (evalUnOp .addr CVal.null)) (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = false → ((defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_v), (CVal.int 0)] (defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_v), (CVal.int 0)] (defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn [(CVal.ptr o_v), a_pi] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_v "ob_type") (evalUnOp .addr CVal.null)) (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = false → ((defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_v), (CVal.int 0)] (defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_v), (CVal.int 0)] (defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).1)).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn [(CVal.ptr o_v), a_pi] h = (CVal.int 1))) ∧
    (((evalBinOp .and (evalBinOp .eq ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_v "ob_type") (evalUnOp .addr CVal.null)) (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = false → ((defaultCEnv "_PyIndex_Check" [(CVal.ptr o_v)] (defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_v)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn [(CVal.ptr o_v), a_pi] h = (CVal.int 0)))

theorem c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_thm : c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_spec := by unfold c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_spec c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:3478-3492` (`_PyEval_FormatExcUnbound`). -/
def c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn : CFunc :=
  { name := "_PyEval_FormatExcUnbound"
    pyFile := "Python/ceval.c"
    lineStart := 3478
    lineEnd := 3492
    params := ["tstate", "co", "oparg"]
    body := (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.ret .void) .nop) (.seq (.assignLocal "name" (.index (.field (.field (.var "co") "co_localsplusnames") "ob_item") (.var "oparg"))) (.ifElse (.binop .lt (.var "oparg") (.call "PyUnstable_Code_GetFirstFree" [(.var "co")])) (.exprStmt (.call "_PyEval_FormatExcCheckArg" [(.var "tstate"), (.var "PyExc_UnboundLocalError"), (.str "cannot access local variable '%s' where it is not associated with a value"), (.var "name")])) (.exprStmt (.call "_PyEval_FormatExcCheckArg" [(.var "tstate"), (.var "PyExc_NameError"), (.str "cannot access free variable '%s' where it is not associated with a value in encl"), (.var "name")]))))) }

def c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_co : Nat) (i_oparg : Int),
    (((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn [a_tstate, (CVal.ptr o_co), (CVal.int i_oparg)] h = CVal.void)) ∧
    (((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = false → ((evalBinOp .lt (CVal.int i_oparg) (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1)).truthy = true → ((callCFuncHeap c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn [a_tstate, (CVal.ptr o_co), (CVal.int i_oparg)] h).fields = ((defaultCEnv "_PyEval_FormatExcCheckArg" [a_tstate, CVal.null, (CVal.str "cannot access local variable '%s' where it is not associated with a value"), (indexVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 (fieldVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).2.fields o_co "co_localsplusnames") "ob_item") (CVal.int i_oparg))] (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn [a_tstate, (CVal.ptr o_co), (CVal.int i_oparg)] h).exc = ((defaultCEnv "_PyEval_FormatExcCheckArg" [a_tstate, CVal.null, (CVal.str "cannot access local variable '%s' where it is not associated with a value"), (indexVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 (fieldVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).2.fields o_co "co_localsplusnames") "ob_item") (CVal.int i_oparg))] (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).exc)) ∧
    (((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = false → ((evalBinOp .lt (CVal.int i_oparg) (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1)).truthy = false → ((callCFuncHeap c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn [a_tstate, (CVal.ptr o_co), (CVal.int i_oparg)] h).fields = ((defaultCEnv "_PyEval_FormatExcCheckArg" [a_tstate, CVal.null, (CVal.str "cannot access free variable '%s' where it is not associated with a value in encl"), (indexVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 (fieldVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).2.fields o_co "co_localsplusnames") "ob_item") (CVal.int i_oparg))] (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn [a_tstate, (CVal.ptr o_co), (CVal.int i_oparg)] h).exc = ((defaultCEnv "_PyEval_FormatExcCheckArg" [a_tstate, CVal.null, (CVal.str "cannot access free variable '%s' where it is not associated with a value in encl"), (indexVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 (fieldVal (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2 ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).2.fields o_co "co_localsplusnames") "ob_item") (CVal.int i_oparg))] (defaultCEnv "PyUnstable_Code_GetFirstFree" [(CVal.ptr o_co)] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).exc))

theorem c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_thm : c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_spec := by unfold c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_spec c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:3515-3542` (`PyUnstable_Eval_RequestCodeExtraIndex`). -/
def c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_fn : CFunc :=
  { name := "PyUnstable_Eval_RequestCodeExtraIndex"
    pyFile := "Python/ceval.c"
    lineStart := 3515
    lineEnd := 3542
    params := ["free"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .ge (.field (.var "interp") "co_extra_user_count") (.binop .sub (.int 255) (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "new_index" (.field (.var "interp") "co_extra_user_count")) (.seq (.assignIndex (.field (.var "interp") "co_extra_freefuncs") (.var "new_index") (.var "free")) (.seq (.assignField (.var "interp") "co_extra_user_count" (.binop .add (.var "new_index") (.int 1))) (.ret (.var "new_index"))))))) }

def c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_spec : Prop :=
  ∀ (h : CHeap) (a_free : CVal),
    (((evalBinOp .ge (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "co_extra_user_count") (evalBinOp .sub (CVal.int 255) (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_fn [a_free] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ge (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "co_extra_user_count") (evalBinOp .sub (CVal.int 255) (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_fn [a_free] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "co_extra_user_count")))

theorem c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_thm : c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_spec := by unfold c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_spec c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:3752-3769` (`_PyEval_SpecialMethodCanSuggest`). -/
def c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn : CFunc :=
  { name := "_PyEval_SpecialMethodCanSuggest"
    pyFile := "Python/ceval.c"
    lineStart := 3752
    lineEnd := 3769
    params := ["self", "oparg"]
    body := (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "self")]) (.switch (.var "oparg") [(0, .nop), (2, .nop)] (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "unsupported special method")])))) }

def c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (i_oparg : Int),
    (i_oparg = 0 → ((callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2).exc)) ∧
    (i_oparg = 2 → ((callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2).exc)) ∧
    ((i_oparg == 0) = false → (i_oparg == 2) = false → ((callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).fields = ((defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "unsupported special method")] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn [a_self, (CVal.int i_oparg)] h).exc = ((defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "unsupported special method")] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).2).exc))

theorem c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_thm : c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_spec := by unfold c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_spec c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_fn; c_wp_ext

/-- Mirror of `Modules/_sre/sre.c:619-630` (`state_fini`). -/
def c_Modules__sre_sre_c_state_fini_L619_fn : CFunc :=
  { name := "state_fini"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 619
    lineEnd := 630
    params := ["state"]
    body := (.seq (.ifElse (.field (.field (.var "state") "buffer") "buf") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.field (.var "state") "buffer"))])) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "state") "string")])) (.seq (.exprStmt (.call "data_stack_dealloc" [(.var "state")])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "state") "mark")])) (.seq (.assignField (.var "state") "mark" (.int 0)) (.exprStmt (.call "repeat_pool_clear" [(.var "state")]))))))) }

def c_Modules__sre_sre_c_state_fini_L619_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((fieldVal h (h.fields o_state "buffer") "buf")).truthy = true → ((callCFuncHeap c_Modules__sre_sre_c_state_fini_L619_fn [(CVal.ptr o_state)] h).fields = ((defaultCEnv "repeat_pool_clear" [(CVal.ptr o_state)] ((defaultCEnv "data_stack_dealloc" [(CVal.ptr o_state)] (defaultCEnv "Py_XDECREF" [((defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_state "buffer"))] h).2.fields o_state "string")] (defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_state "buffer"))] h).2).2).2.setField o_state "mark" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Modules__sre_sre_c_state_fini_L619_fn [(CVal.ptr o_state)] h).exc = ((defaultCEnv "repeat_pool_clear" [(CVal.ptr o_state)] ((defaultCEnv "data_stack_dealloc" [(CVal.ptr o_state)] (defaultCEnv "Py_XDECREF" [((defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_state "buffer"))] h).2.fields o_state "string")] (defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_state "buffer"))] h).2).2).2.setField o_state "mark" (CVal.int 0))).2).exc)) ∧
    (((fieldVal h (h.fields o_state "buffer") "buf")).truthy = false → ((callCFuncHeap c_Modules__sre_sre_c_state_fini_L619_fn [(CVal.ptr o_state)] h).fields = ((defaultCEnv "repeat_pool_clear" [(CVal.ptr o_state)] ((defaultCEnv "data_stack_dealloc" [(CVal.ptr o_state)] (defaultCEnv "Py_XDECREF" [(h.fields o_state "string")] h).2).2.setField o_state "mark" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Modules__sre_sre_c_state_fini_L619_fn [(CVal.ptr o_state)] h).exc = ((defaultCEnv "repeat_pool_clear" [(CVal.ptr o_state)] ((defaultCEnv "data_stack_dealloc" [(CVal.ptr o_state)] (defaultCEnv "Py_XDECREF" [(h.fields o_state "string")] h).2).2.setField o_state "mark" (CVal.int 0))).2).exc))

theorem c_Modules__sre_sre_c_state_fini_L619_thm : c_Modules__sre_sre_c_state_fini_L619_spec := by unfold c_Modules__sre_sre_c_state_fini_L619_spec c_Modules__sre_sre_c_state_fini_L619_fn; c_wp_ext

/-- Mirror of `Modules/_sre/sre.c:2684-2696` (`match_lastgroup_get`). -/
def c_Modules__sre_sre_c_match_lastgroup_get_L2684_fn : CFunc :=
  { name := "match_lastgroup_get"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2684
    lineEnd := 2696
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .and (.binop .and (.field (.field (.var "self") "pattern") "indexgroup") (.binop .ge (.field (.var "self") "lastindex") (.int 0))) (.binop .lt (.field (.var "self") "lastindex") (.call "PyTuple_GET_SIZE" [(.field (.field (.var "self") "pattern") "indexgroup")]))) (.seq (.assignLocal "result" (.index (.field (.field (.field (.var "self") "pattern") "indexgroup") "ob_item") (.field (.var "self") "lastindex"))) (.ret (.call "_Py_NewRef" [(.var "result")]))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sre_sre_c_match_lastgroup_get_L2684_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .and (evalBinOp .and (fieldVal h (h.fields o_op "pattern") "indexgroup") (evalBinOp .ge (h.fields o_op "lastindex") (CVal.int 0))) (evalBinOp .lt (h.fields o_op "lastindex") (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).1))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_match_lastgroup_get_L2684_fn [(CVal.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(indexVal (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2 (fieldVal (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2 (fieldVal (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2 ((defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2.fields o_op "pattern") "indexgroup") "ob_item") ((defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2.fields o_op "lastindex"))] (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).2).1)) ∧
    (((evalBinOp .and (evalBinOp .and (fieldVal h (h.fields o_op "pattern") "indexgroup") (evalBinOp .ge (h.fields o_op "lastindex") (CVal.int 0))) (evalBinOp .lt (h.fields o_op "lastindex") (defaultCEnv "PyTuple_GET_SIZE" [(fieldVal h (h.fields o_op "pattern") "indexgroup")] h).1))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_match_lastgroup_get_L2684_fn [(CVal.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Modules__sre_sre_c_match_lastgroup_get_L2684_thm : c_Modules__sre_sre_c_match_lastgroup_get_L2684_spec := by unfold c_Modules__sre_sre_c_match_lastgroup_get_L2684_spec c_Modules__sre_sre_c_match_lastgroup_get_L2684_fn; c_wp_ext

/-- Mirror of `Modules/_sre/sre.c:2834-2848` (`scanner_begin`). -/
def c_Modules__sre_sre_c_scanner_begin_L2834_fn : CFunc :=
  { name := "scanner_begin"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2834
    lineEnd := 2848
    params := ["self"]
    body := (.seq (.assignLocal "was_executing" (.field (.var "self") "executing")) (.seq (.assignField (.var "self") "executing" (.int 1)) (.seq (.ifElse (.var "was_executing") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "regular expression scanner already executing")])) (.ret (.int 0))) .nop) (.ret (.int 1))))) }

def c_Modules__sre_sre_c_scanner_begin_L2834_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "executing")).truthy = true → ((callCFuncHeap c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h).fields o_self "executing" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "executing" → (callCFuncHeap c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ (callCFuncHeap c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((h.fields o_self "executing")).truthy = false → ((callCFuncHeap c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h).fields o_self "executing" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "executing" → (callCFuncHeap c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__sre_sre_c_scanner_begin_L2834_fn [(CVal.ptr o_self)] h = (CVal.int 1)))

theorem c_Modules__sre_sre_c_scanner_begin_L2834_thm : c_Modules__sre_sre_c_scanner_begin_L2834_spec := by unfold c_Modules__sre_sre_c_scanner_begin_L2834_spec c_Modules__sre_sre_c_scanner_begin_L2834_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:34-55` (`_Py_ReachedRecursionLimitWithMargin`). -/
def c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn : CFunc :=
  { name := "_Py_ReachedRecursionLimitWithMargin"
    pyFile := "Python/ceval.c"
    lineStart := 34
    lineEnd := 55
    params := ["tstate", "margin_count"]
    body := (.seq (.callAssign "here_addr" "_Py_get_machine_stack_pointer" []) (.seq (.assignLocal "_tstate" (.var "tstate")) (.seq (.ifElse (.binop .gt (.var "here_addr") (.binop .add (.field (.var "_tstate") "c_stack_soft_limit") (.binop .mul (.var "margin_count") (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" []))))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "_tstate") "c_stack_hard_limit") (.int 0)) (.exprStmt (.call "_Py_InitializeRecursionLimits" [(.var "tstate")])) .nop) (.ret (.binop .and (.binop .le (.var "here_addr") (.binop .add (.field (.var "_tstate") "c_stack_soft_limit") (.binop .mul (.var "margin_count") (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" []))))) (.binop .ge (.var "here_addr") (.binop .sub (.field (.var "_tstate") "c_stack_soft_limit") (.binop .mul (.int 2) (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" []))))))))))) }

def c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_margin_count : CVal),
    (((evalBinOp .gt (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .add ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul a_margin_count (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" [])))))).truthy = true → (callCFuncRet c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn [(CVal.ptr o_tstate), a_margin_count] h = (CVal.int 0))) ∧
    (((evalBinOp .gt (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .add ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul a_margin_count (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" [])))))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_hard_limit") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn [(CVal.ptr o_tstate), a_margin_count] h = (evalBinOp .and (evalBinOp .le (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .add ((defaultCEnv "_Py_InitializeRecursionLimits" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul a_margin_count (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" []))))) (evalBinOp .ge (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .sub ((defaultCEnv "_Py_InitializeRecursionLimits" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul (CVal.int 2) (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" [])))))))) ∧
    (((evalBinOp .gt (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .add ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul a_margin_count (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" [])))))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_hard_limit") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn [(CVal.ptr o_tstate), a_margin_count] h = (evalBinOp .and (evalBinOp .le (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .add ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul a_margin_count (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" []))))) (evalBinOp .ge (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 (evalBinOp .sub ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit") (evalBinOp .mul (CVal.int 2) (evalBinOp .mul (evalBinOp .shl (CVal.int 1) (CVal.int 11)) (CVal.opaque "sizeof_void__" []))))))))

theorem c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_thm : c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_spec := by unfold c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_spec c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:1099-1108` (`stop_tracing_and_jit`). -/
def c_Python_ceval_c_stop_tracing_and_jit_L1099_fn : CFunc :=
  { name := "stop_tracing_and_jit"
    pyFile := "Python/ceval.c"
    lineStart := 1099
    lineEnd := 1108
    params := ["tstate", "frame"]
    body := (.seq (.assignLocal "_is_sys_tracing" (.binop .or (.binop .ne (.field (.var "tstate") "c_tracefunc") (.int 0)) (.binop .ne (.field (.var "tstate") "c_profilefunc") (.int 0)))) (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.binop .and (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.unop .not (.var "_is_sys_tracing"))) (.callAssign "err" "_PyOptimizer_Optimize" [(.var "frame"), (.var "tstate")]) .nop) (.seq (.exprStmt (.call "_PyJit_FinalizeTracing" [(.var "tstate"), (.var "err")])) (.ret (.var "err")))))) }

def c_Python_ceval_c_stop_tracing_and_jit_L1099_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_frame : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h).1) (evalUnOp .not (evalBinOp .or (evalBinOp .ne (h.fields o_tstate "c_tracefunc") (CVal.int 0)) (evalBinOp .ne (h.fields o_tstate "c_profilefunc") (CVal.int 0)))))).truthy = true → (callCFuncRet c_Python_ceval_c_stop_tracing_and_jit_L1099_fn [(CVal.ptr o_tstate), a_frame] h = (defaultCEnv "_PyOptimizer_Optimize" [a_frame, (CVal.ptr o_tstate)] (defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h).2).1)) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h).1) (evalUnOp .not (evalBinOp .or (evalBinOp .ne (h.fields o_tstate "c_tracefunc") (CVal.int 0)) (evalBinOp .ne (h.fields o_tstate "c_profilefunc") (CVal.int 0)))))).truthy = false → (callCFuncRet c_Python_ceval_c_stop_tracing_and_jit_L1099_fn [(CVal.ptr o_tstate), a_frame] h = (CVal.int 0)))

theorem c_Python_ceval_c_stop_tracing_and_jit_L1099_thm : c_Python_ceval_c_stop_tracing_and_jit_L1099_spec := by unfold c_Python_ceval_c_stop_tracing_and_jit_L1099_spec c_Python_ceval_c_stop_tracing_and_jit_L1099_fn; c_wp_ext

/-- Mirror of `Python/ceval.c:2651-2658` (`_PyEval_GetBuiltin`). -/
def c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn : CFunc :=
  { name := "_PyEval_GetBuiltin"
    pyFile := "Python/ceval.c"
    lineStart := 2651
    lineEnd := 2658
    params := ["name"]
    body := (.seq (.ifElse (.binop .eq (.call "PyMapping_GetOptionalItem" [(.call "PyEval_GetBuiltins" []), (.var "name"), (.unop .addr (.var "attr"))]) (.int 0)) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.var "name")])) .nop) (.ret (.var "attr"))) }

def c_Python_ceval_c__PyEval_GetBuiltin_L2651_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMapping_GetOptionalItem" [(defaultCEnv "PyEval_GetBuiltins" [] h).1, a_name, (evalUnOp .addr CVal.null)] (defaultCEnv "PyEval_GetBuiltins" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn [a_name] h = CVal.null)) ∧
    (((evalBinOp .eq (defaultCEnv "PyMapping_GetOptionalItem" [(defaultCEnv "PyEval_GetBuiltins" [] h).1, a_name, (evalUnOp .addr CVal.null)] (defaultCEnv "PyEval_GetBuiltins" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn [a_name] h = CVal.null))

theorem c_Python_ceval_c__PyEval_GetBuiltin_L2651_thm : c_Python_ceval_c__PyEval_GetBuiltin_L2651_spec := by unfold c_Python_ceval_c__PyEval_GetBuiltin_L2651_spec c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn; c_wp_ext

/-- Mirror of `Python/pythonrun.c:601-622` (`parse_exit_code`). -/
def c_Python_pythonrun_c_parse_exit_code_L601_fn : CFunc :=
  { name := "parse_exit_code"
    pyFile := "Python/pythonrun.c"
    lineStart := 601
    lineEnd := 622
    params := ["code", "exitcode_p"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "code")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "exitcode" "PyLong_AsLongLong" [(.var "code")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "exitcode") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.unop .neg (.int 1))) (.ret (.int 1)))) .nop) (.seq (.exprStmt (.var "exitcode")) (.ret (.int 1))))) (.ifElse (.binop .eq (.var "code") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.int 0)) (.ret (.int 1))) .nop)) (.ret (.int 0))) }

def c_Python_pythonrun_c_parse_exit_code_L601_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_exitcode_p : CVal),
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLong" [a_code] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_code] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).2).2).1)).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_parse_exit_code_L601_fn [a_code, a_exitcode_p] h).exc = none ∧ callCFuncRet c_Python_pythonrun_c_parse_exit_code_L601_fn [a_code, a_exitcode_p] h = (CVal.int 1))) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLong" [a_code] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLong" [a_code] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).2).2).1)).truthy = false → (callCFuncRet c_Python_pythonrun_c_parse_exit_code_L601_fn [a_code, a_exitcode_p] h = (CVal.int 1))) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).1).truthy = false → ((evalBinOp .eq a_code (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_pythonrun_c_parse_exit_code_L601_fn [a_code, a_exitcode_p] h = (CVal.int 1))) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_code] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_code] h).2).1).truthy = false → ((evalBinOp .eq a_code (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Python_pythonrun_c_parse_exit_code_L601_fn [a_code, a_exitcode_p] h = (CVal.int 0)))

theorem c_Python_pythonrun_c_parse_exit_code_L601_thm : c_Python_pythonrun_c_parse_exit_code_L601_spec := by unfold c_Python_pythonrun_c_parse_exit_code_L601_spec c_Python_pythonrun_c_parse_exit_code_L601_fn; c_wp_ext

/-- Mirror of `Python/pythonrun.c:1353-1365` (`flush_io_stream`). -/
def c_Python_pythonrun_c_flush_io_stream_L1353_fn : CFunc :=
  { name := "flush_io_stream"
    pyFile := "Python/pythonrun.c"
    lineStart := 1353
    lineEnd := 1365
    params := ["tstate", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.var "name"), (.unop .addr (.var "f"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ifElse (.binop .ne (.var "f") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "f")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "f")]))) .nop)) }

def c_Python_pythonrun_c_flush_io_stream_L1353_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [CVal.null] ((defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2.setExc none)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = none)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [CVal.null] ((defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2.setExc none)).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = none)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = none)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [CVal.null] (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = none)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [CVal.null] (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).fields = ((defaultCEnv "Py_DECREF" [CVal.null] (defaultCEnv "_PyFile_Flush" [CVal.null] (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = ((defaultCEnv "Py_DECREF" [CVal.null] (defaultCEnv "_PyFile_Flush" [CVal.null] (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).fields = ((defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_flush_io_stream_L1353_fn [a_tstate, a_name] h).exc = ((defaultCEnv "PySys_GetOptionalAttr" [a_name, (evalUnOp .addr CVal.null)] h).2).exc))

theorem c_Python_pythonrun_c_flush_io_stream_L1353_thm : c_Python_pythonrun_c_flush_io_stream_L1353_spec := by unfold c_Python_pythonrun_c_flush_io_stream_L1353_spec c_Python_pythonrun_c_flush_io_stream_L1353_fn; c_wp_ext

/-- Mirror of `Python/pythonrun.c:1402-1422` (`get_interactive_filename`). -/
def c_Python_pythonrun_c_get_interactive_filename_L1402_fn : CFunc :=
  { name := "get_interactive_filename"
    pyFile := "Python/pythonrun.c"
    lineStart := 1402
    lineEnd := 1422
    params := ["filename", "count"]
    body := (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "filename")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .ge (.var "len") (.int 2)) (.binop .eq (.call "PyUnicode_ReadChar" [(.var "filename"), (.int 0)]) (.int 60))) (.binop .eq (.call "PyUnicode_ReadChar" [(.var "filename"), (.binop .sub (.var "len") (.int 1))]) (.int 62))) (.seq (.callAssign "middle" "PyUnicode_Substring" [(.var "filename"), (.int 1), (.binop .sub (.var "len") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "middle") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "<%U-%zd>"), (.var "middle"), (.var "count")]) (.exprStmt (.call "Py_DECREF" [(.var "middle")]))))) (.callAssign "result" "PyUnicode_FromFormat" [(.str "%U-%zd"), (.var "filename"), (.var "count")])) (.ret (.var "result")))) }

def c_Python_pythonrun_c_get_interactive_filename_L1402_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_count : CVal),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ge (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 2)) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).1 (CVal.int 60))) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).1 (CVal.int 62)))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_Substring" [a_filename, (CVal.int 1), (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_get_interactive_filename_L1402_fn [a_filename, a_count] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ge (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 2)) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).1 (CVal.int 60))) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).1 (CVal.int 62)))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_Substring" [a_filename, (CVal.int 1), (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_get_interactive_filename_L1402_fn [a_filename, a_count] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%U-%zd>"), (defaultCEnv "PyUnicode_Substring" [a_filename, (CVal.int 1), (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).2).1, a_count] (defaultCEnv "PyUnicode_Substring" [a_filename, (CVal.int 1), (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ge (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 2)) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).1 (CVal.int 60))) (evalBinOp .eq (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).1 (CVal.int 62)))).truthy = false → (callCFuncRet c_Python_pythonrun_c_get_interactive_filename_L1402_fn [a_filename, a_count] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U-%zd"), a_filename, a_count] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (evalBinOp .sub (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).1 (CVal.int 1))] (defaultCEnv "PyUnicode_ReadChar" [a_filename, (CVal.int 0)] (defaultCEnv "PyUnicode_GET_LENGTH" [a_filename] h).2).2).2).1))

theorem c_Python_pythonrun_c_get_interactive_filename_L1402_thm : c_Python_pythonrun_c_get_interactive_filename_L1402_spec := by unfold c_Python_pythonrun_c_get_interactive_filename_L1402_spec c_Python_pythonrun_c_get_interactive_filename_L1402_fn; c_wp_ext

/-- Mirror of `Modules/cmathmodule.c:649-661` (`cmath_log10_impl`). -/
def c_Modules_cmathmodule_c_cmath_log10_impl_L649_fn : CFunc :=
  { name := "cmath_log10_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 649
    lineEnd := 661
    params := ["module", "z"]
    body := (.seq (.callAssign "r" "c_log" [(.var "z")]) (.seq (.assignLocal "errno_save" (.unop .deref (.call "__errno_location" []))) (.seq (.assignField (.var "r") "real" (.binop .div (.field (.var "r") "real") (.opaque "float_2.3025850929940459" []))) (.seq (.assignField (.var "r") "imag" (.binop .div (.field (.var "r") "imag") (.opaque "float_2.3025850929940459" []))) (.seq (.exprStmt (.var "errno_save")) (.ret (.var "r"))))))) }

def c_Modules_cmathmodule_c_cmath_log10_impl_L649_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_z : CVal),
    callCFuncRet c_Modules_cmathmodule_c_cmath_log10_impl_L649_fn [a_module, a_z] h = (defaultCEnv "c_log" [a_z] h).1

theorem c_Modules_cmathmodule_c_cmath_log10_impl_L649_thm : c_Modules_cmathmodule_c_cmath_log10_impl_L649_spec := by unfold c_Modules_cmathmodule_c_cmath_log10_impl_L649_spec c_Modules_cmathmodule_c_cmath_log10_impl_L649_fn; c_wp_ext

/-- Mirror of `Modules/pyexpat.c:148-154` (`set_xml_error_attr_code`). -/
def c_Modules_pyexpat_c_set_xml_error_attr_code_L148_fn : CFunc :=
  { name := "set_xml_error_attr_code"
    pyFile := "Modules/pyexpat.c"
    lineStart := 148
    lineEnd := 154
    params := ["err", "code"]
    body := (.seq (.callAssign "v" "PyLong_FromLong" [(.var "code")]) (.seq (.assignLocal "ok" (.binop .and (.binop .ne (.var "v") (.int 0)) (.binop .ne (.call "PyObject_SetAttr" [(.var "err"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_code") "_ascii") "ob_base")), (.var "v")]) (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "v")])) (.ret (.var "ok"))))) }

def c_Modules_pyexpat_c_set_xml_error_attr_code_L148_spec : Prop :=
  ∀ (h : CHeap) (a_err : CVal) (a_code : CVal),
    callCFuncRet c_Modules_pyexpat_c_set_xml_error_attr_code_L148_fn [a_err, a_code] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "PyLong_FromLong" [a_code] h).1 (CVal.int 0)) (evalBinOp .ne (defaultCEnv "PyObject_SetAttr" [a_err, (evalUnOp .addr (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 (fieldVal (defaultCEnv "PyLong_FromLong" [a_code] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_code") "_ascii") "ob_base")), (defaultCEnv "PyLong_FromLong" [a_code] h).1] (defaultCEnv "PyLong_FromLong" [a_code] h).2).1 (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_pyexpat_c_set_xml_error_attr_code_L148_thm : c_Modules_pyexpat_c_set_xml_error_attr_code_L148_spec := by unfold c_Modules_pyexpat_c_set_xml_error_attr_code_L148_spec c_Modules_pyexpat_c_set_xml_error_attr_code_L148_fn; c_wp_ext

/-- Mirror of `Modules/pyexpat.c:531-550` (`invalid_expat_handler_rv`). -/
def c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn : CFunc :=
  { name := "invalid_expat_handler_rv"
    pyFile := "Modules/pyexpat.c"
    lineStart := 531
    lineEnd := 550
    params := ["name"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "exc") (.int 0))])) (.seq (.callAssign "note" "PyUnicode_FromFormat" [(.str "invalid '%s' event handler return value"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "note") (.int 0)) .nop .nop) (.seq (.callAssign "rc" "_PyException_AddNote" [(.var "exc"), (.var "note")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "note")])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))))))))) }

def c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyException_AddNote" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn [a_name] h).exc = none)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyException_AddNote" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn [a_name] h).exc = none)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyException_AddNote" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn [a_name] h).exc = none)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyException_AddNote" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "invalid '%s' event handler return value"), a_name] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn [a_name] h).exc = none))

theorem c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_thm : c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_spec := by unfold c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_spec c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn; c_wp_ext

/-- Mirror of `Modules/pyexpat.c:1681-1692` (`xmlparse_handler_getter`). -/
def c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_fn : CFunc :=
  { name := "xmlparse_handler_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1681
    lineEnd := 1692
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "hi" (.var "closure")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .sub (.var "hi") (.var "handler_info")) (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)))])) (.seq (.assignLocal "handlernum" (.binop .sub (.var "hi") (.var "handler_info"))) (.seq (.assignLocal "result" (.index (.field (.var "self") "handlers") (.var "handlernum"))) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.assignLocal "result" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "result")])))))))) }

def c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    (((evalBinOp .eq (indexVal h (h.fields o_op "handlers") (evalBinOp .sub a_closure CVal.null)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (indexVal h (h.fields o_op "handlers") (evalBinOp .sub a_closure CVal.null)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "__cwp_Py_NewRef" [(indexVal h (h.fields o_op "handlers") (evalBinOp .sub a_closure CVal.null))] h).1))

theorem c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_thm : c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_spec := by unfold c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_spec c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_fn; c_wp_ext

/-- Mirror of `Objects/object.c:596-631` (`PyObject_CallFinalizerFromDealloc`). -/
def c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn : CFunc :=
  { name := "PyObject_CallFinalizerFromDealloc"
    pyFile := "Objects/object.c"
    lineStart := 596
    lineEnd := 631
    params := ["self"]
    body := (.seq (.ifElse (.binop .ne (.call "_Py_REFCNT" [(.var "self")]) (.int 0)) (.exprStmt (.call "_PyObject_AssertFailed" [(.var "self"), (.int 0), (.str "PyObject_CallFinalizerFromDealloc called on object with a non-zero refcount"), (.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/object.c"), (.int 601), (.str "__func__")])) .nop) (.seq (.exprStmt (.call "_PyObject_ResurrectStart" [(.var "self")])) (.seq (.exprStmt (.call "PyObject_CallFinalizer" [(.var "self")])) (.seq (.ifElse (.call "_PyObject_ResurrectEnd" [(.var "self")]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_REFCNT" [a_self] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyObject_ResurrectEnd" [a_self] (defaultCEnv "PyObject_CallFinalizer" [a_self] (defaultCEnv "_PyObject_ResurrectStart" [a_self] (defaultCEnv "_PyObject_AssertFailed" [a_self, (CVal.int 0), (CVal.str "PyObject_CallFinalizerFromDealloc called on object with a non-zero refcount"), (CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/object.c"), (CVal.int 601), (CVal.str "__func__")] (defaultCEnv "_Py_REFCNT" [a_self] h).2).2).2).2).1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn [a_self] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_REFCNT" [a_self] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyObject_ResurrectEnd" [a_self] (defaultCEnv "PyObject_CallFinalizer" [a_self] (defaultCEnv "_PyObject_ResurrectStart" [a_self] (defaultCEnv "_PyObject_AssertFailed" [a_self, (CVal.int 0), (CVal.str "PyObject_CallFinalizerFromDealloc called on object with a non-zero refcount"), (CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/object.c"), (CVal.int 601), (CVal.str "__func__")] (defaultCEnv "_Py_REFCNT" [a_self] h).2).2).2).2).1).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_REFCNT" [a_self] h).1 (CVal.int 0))).truthy = false → ((defaultCEnv "_PyObject_ResurrectEnd" [a_self] (defaultCEnv "PyObject_CallFinalizer" [a_self] (defaultCEnv "_PyObject_ResurrectStart" [a_self] (defaultCEnv "_Py_REFCNT" [a_self] h).2).2).2).1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn [a_self] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_REFCNT" [a_self] h).1 (CVal.int 0))).truthy = false → ((defaultCEnv "_PyObject_ResurrectEnd" [a_self] (defaultCEnv "PyObject_CallFinalizer" [a_self] (defaultCEnv "_PyObject_ResurrectStart" [a_self] (defaultCEnv "_Py_REFCNT" [a_self] h).2).2).2).1).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn [a_self] h = (CVal.int 0)))

theorem c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_thm : c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_spec := by unfold c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_spec c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_fn; c_wp_ext

/-- Mirror of `Objects/object.c:1180-1192` (`PyObject_GetAttrString`). -/
def c_Objects_object_c_PyObject_GetAttrString_L1180_fn : CFunc :=
  { name := "PyObject_GetAttrString"
    pyFile := "Objects/object.c"
    lineStart := 1180
    lineEnd := 1192
    params := ["v", "name"]
    body := (.seq (.ifElse (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_getattr") (.int 0)) (.ret (.call "indirect_call" [(.var "v"), (.var "name")])) .nop) (.seq (.callAssign "w" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_GetAttr" [(.var "v"), (.var "w")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "w")])) (.ret (.var "res"))))))) }

def c_Objects_object_c_PyObject_GetAttrString_L1180_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_v] h).2 (defaultCEnv "_Py_TYPE_impl" [a_v] h).1 "tp_getattr") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_GetAttrString_L1180_fn [a_v, a_name] h = (defaultCEnv "indirect_call" [a_v, a_name] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_v] h).2 (defaultCEnv "_Py_TYPE_impl" [a_v] h).1 "tp_getattr") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_GetAttrString_L1180_fn [a_v, a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_v] h).2 (defaultCEnv "_Py_TYPE_impl" [a_v] h).1 "tp_getattr") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_GetAttrString_L1180_fn [a_v, a_name] h = (defaultCEnv "PyObject_GetAttr" [a_v, (defaultCEnv "PyUnicode_FromString" [a_name] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1] (defaultCEnv "PyUnicode_FromString" [a_name] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1))

theorem c_Objects_object_c_PyObject_GetAttrString_L1180_thm : c_Objects_object_c_PyObject_GetAttrString_L1180_spec := by unfold c_Objects_object_c_PyObject_GetAttrString_L1180_spec c_Objects_object_c_PyObject_GetAttrString_L1180_fn; c_wp_ext

/-- Mirror of `Objects/object.c:1252-1266` (`_PyObject_IsAbstract`). -/
def c_Objects_object_c__PyObject_IsAbstract_L1252_fn : CFunc :=
  { name := "_PyObject_IsAbstract"
    pyFile := "Objects/object.c"
    lineStart := 1252
    lineEnd := 1266
    params := ["obj"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_GetOptionalAttr" [(.var "obj"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___isabstractmethod__") "_ascii") "ob_base")), (.unop .addr (.var "isabstract"))]) (.seq (.ifElse (.binop .gt (.var "res") (.int 0)) (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "isabstract")]) (.exprStmt (.call "Py_DECREF" [(.var "isabstract")]))) .nop) (.ret (.var "res"))))) }

def c_Objects_object_c__PyObject_IsAbstract_L1252_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_IsAbstract_L1252_fn [a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___isabstractmethod__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_IsAbstract_L1252_fn [a_obj] h = (defaultCEnv "PyObject_IsTrue" [CVal.null] (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___isabstractmethod__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___isabstractmethod__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_IsAbstract_L1252_fn [a_obj] h = (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___isabstractmethod__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_object_c__PyObject_IsAbstract_L1252_thm : c_Objects_object_c__PyObject_IsAbstract_L1252_spec := by unfold c_Objects_object_c__PyObject_IsAbstract_L1252_spec c_Objects_object_c__PyObject_IsAbstract_L1252_fn; c_wp_ext

/-- Mirror of `Objects/typevarobject.c:228-240` (`constevaluator_alloc`). -/
def c_Objects_typevarobject_c_constevaluator_alloc_L228_fn : CFunc :=
  { name := "constevaluator_alloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 228
    lineEnd := 240
    params := ["value"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "constevaluator_type")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ce" "_PyObject_GC_New" [(.var "tp")]) (.seq (.ifElse (.binop .eq (.var "ce") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ce") "value" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 237), (.var "ce")])) (.ret (.var "ce")))))))) }

def c_Objects_typevarobject_c_constevaluator_alloc_L228_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cached_objects") "constevaluator_type")] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_constevaluator_alloc_L228_fn [a_value] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cached_objects") "constevaluator_type")] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_constevaluator_alloc_L228_fn [a_value] h = (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cached_objects") "constevaluator_type")] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1))

theorem c_Objects_typevarobject_c_constevaluator_alloc_L228_thm : c_Objects_typevarobject_c_constevaluator_alloc_L228_spec := by unfold c_Objects_typevarobject_c_constevaluator_alloc_L228_spec c_Objects_typevarobject_c_constevaluator_alloc_L228_fn; c_wp_ext

/-- Mirror of `Python/context.c:205-220` (`PyContext_ClearWatcher`). -/
def c_Python_context_c_PyContext_ClearWatcher_L205_fn : CFunc :=
  { name := "PyContext_ClearWatcher"
    pyFile := "Python/context.c"
    lineStart := 205
    lineEnd := 220
    params := ["watcher_id"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "interp") "_initialized")])) (.seq (.ifElse (.binop .or (.binop .lt (.var "watcher_id") (.int 0)) (.binop .ge (.var "watcher_id") (.int 8))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid context watcher ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "context_watchers") (.var "watcher_id"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "No context watcher set for ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignIndex (.field (.var "interp") "context_watchers") (.var "watcher_id") (.int 0)) (.seq (.assignField (.var "interp") "active_context_watchers" (.binop .band (.field (.var "interp") "active_context_watchers") (.unop .bnot (.binop .shl (.int 1) (.var "watcher_id"))))) (.ret (.int 0)))))))) }

def c_Python_context_c_PyContext_ClearWatcher_L205_spec : Prop :=
  ∀ (h : CHeap) (i_watcher_id : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Python_context_c_PyContext_ClearWatcher_L205_fn [(CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContext_ClearWatcher_L205_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "context_watchers") (CVal.int i_watcher_id)))).truthy = true → ((callCFuncHeap c_Python_context_c_PyContext_ClearWatcher_L205_fn [(CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContext_ClearWatcher_L205_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "context_watchers") (CVal.int i_watcher_id)))).truthy = false → (callCFuncRet c_Python_context_c_PyContext_ClearWatcher_L205_fn [(CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Python_context_c_PyContext_ClearWatcher_L205_thm : c_Python_context_c_PyContext_ClearWatcher_L205_spec := by unfold c_Python_context_c_PyContext_ClearWatcher_L205_spec c_Python_context_c_PyContext_ClearWatcher_L205_fn; c_wp_ext

/-- Mirror of `Python/context.c:469-485` (`_context_alloc`). -/
def c_Python_context_c__context_alloc_L469_fn : CFunc :=
  { name := "_context_alloc"
    pyFile := "Python/context.c"
    lineStart := 469
    lineEnd := 485
    params := []
    body := (.seq (.callAssign "ctx" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "contexts"))]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.seq (.callAssign "ctx" "_PyObject_GC_New" [(.unop .addr (.var "PyContext_Type"))]) (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.assignField (.var "ctx") "ctx_vars" (.int 0)) (.seq (.assignField (.var "ctx") "ctx_prev" (.int 0)) (.seq (.assignField (.var "ctx") "ctx_entered" (.int 0)) (.seq (.assignField (.var "ctx") "ctx_weakreflist" (.int 0)) (.ret (.var "ctx")))))))) }

def c_Python_context_c__context_alloc_L469_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c__context_alloc_L469_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c__context_alloc_L469_fn [] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c__context_alloc_L469_fn [] h = (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "contexts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1))

theorem c_Python_context_c__context_alloc_L469_thm : c_Python_context_c__context_alloc_L469_spec := by unfold c_Python_context_c__context_alloc_L469_spec c_Python_context_c__context_alloc_L469_fn; c_wp_ext

/-- Mirror of `Python/context.c:489-504` (`context_new_empty`). -/
def c_Python_context_c_context_new_empty_L489_fn : CFunc :=
  { name := "context_new_empty"
    pyFile := "Python/context.c"
    lineStart := 489
    lineEnd := 504
    params := []
    body := (.seq (.callAssign "ctx" "_context_alloc" []) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ctx") "ctx_vars" (.call "_PyHamt_New" [])) (.seq (.ifElse (.binop .eq (.field (.var "ctx") "ctx_vars") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ctx")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/context.c"), (.int 502), (.var "ctx")])) (.ret (.var "ctx"))))))) }

def c_Python_context_c_context_new_empty_L489_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_context_alloc" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_new_empty_L489_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_context_alloc" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "_PyHamt_New" [] (defaultCEnv "_context_alloc" [] h).2).2 (defaultCEnv "_context_alloc" [] h).1 "ctx_vars" (defaultCEnv "_PyHamt_New" [] (defaultCEnv "_context_alloc" [] h).2).1) (defaultCEnv "_context_alloc" [] h).1 "ctx_vars") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_new_empty_L489_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_context_alloc" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "_PyHamt_New" [] (defaultCEnv "_context_alloc" [] h).2).2 (defaultCEnv "_context_alloc" [] h).1 "ctx_vars" (defaultCEnv "_PyHamt_New" [] (defaultCEnv "_context_alloc" [] h).2).1) (defaultCEnv "_context_alloc" [] h).1 "ctx_vars") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c_context_new_empty_L489_fn [] h = (defaultCEnv "_context_alloc" [] h).1))

theorem c_Python_context_c_context_new_empty_L489_thm : c_Python_context_c_context_new_empty_L489_spec := by unfold c_Python_context_c_context_new_empty_L489_spec c_Python_context_c_context_new_empty_L489_fn; c_wp_ext

/-- Mirror of `Python/context.c:523-536` (`context_get`). -/
def c_Python_context_c_context_get_L523_fn : CFunc :=
  { name := "context_get"
    pyFile := "Python/context.c"
    lineStart := 523
    lineEnd := 536
    params := []
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "ts") (.int 0))])) (.seq (.assignLocal "current_ctx" (.field (.var "ts") "context")) (.seq (.ifElse (.binop .eq (.var "current_ctx") (.int 0)) (.seq (.callAssign "current_ctx" "context_new_empty" []) (.seq (.ifElse (.binop .eq (.var "current_ctx") (.int 0)) (.ret (.int 0)) .nop) (.assignField (.var "ts") "context" (.var "current_ctx")))) .nop) (.ret (.var "current_ctx")))))) }

def c_Python_context_c_context_get_L523_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "context") (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "context_new_empty" [] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_get_L523_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "context") (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "context_new_empty" [] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c_context_get_L523_fn [] h = (defaultCEnv "context_new_empty" [] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "context") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c_context_get_L523_fn [] h = (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "context")))

theorem c_Python_context_c_context_get_L523_thm : c_Python_context_c_context_get_L523_spec := by unfold c_Python_context_c_context_get_L523_spec c_Python_context_c_context_get_L523_fn; c_wp_ext

/-- Mirror of `Python/context.c:1100-1114` (`_contextvars_ContextVar_get_impl`). -/
def c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn : CFunc :=
  { name := "_contextvars_ContextVar_get_impl"
    pyFile := "Python/context.c"
    lineStart := 1100
    lineEnd := 1114
    params := ["self", "default_value"]
    body := (.seq (.ifElse (.binop .lt (.call "PyContextVar_Get" [(.var "self"), (.var "default_value"), (.unop .addr (.var "val"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "val") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_LookupError"), (.var "self")])) (.ret (.int 0))) .nop) (.ret (.var "val")))) }

def c_Python_context_c__contextvars_ContextVar_get_impl_L1100_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_default_value : CVal),
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [a_self, a_default_value, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn [a_self, a_default_value] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [a_self, a_default_value, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn [a_self, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn [a_self, a_default_value] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyContextVar_Get" [a_self, a_default_value, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn [a_self, a_default_value] h = CVal.null))

theorem c_Python_context_c__contextvars_ContextVar_get_impl_L1100_thm : c_Python_context_c__contextvars_ContextVar_get_impl_L1100_spec := by unfold c_Python_context_c__contextvars_ContextVar_get_impl_L1100_spec c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:138-151` (`new_previous_version`). -/
def c_Modules_unicodedata_c_new_previous_version_L138_fn : CFunc :=
  { name := "new_previous_version"
    pyFile := "Modules/unicodedata.c"
    lineStart := 138
    lineEnd := 151
    params := ["ucd_type", "name", "getrecord", "normalization"]
    body := (.seq (.callAssign "self" "_PyObject_GC_New" [(.var "ucd_type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "name" (.var "name")) (.seq (.assignField (.var "self") "getrecord" (.var "getrecord")) (.seq (.assignField (.var "self") "normalization" (.var "normalization")) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.ret (.var "self")))))))) }

def c_Modules_unicodedata_c_new_previous_version_L138_spec : Prop :=
  ∀ (h : CHeap) (a_ucd_type : CVal) (a_name : CVal) (a_getrecord : CVal) (a_normalization : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_ucd_type] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_new_previous_version_L138_fn [a_ucd_type, a_name, a_getrecord, a_normalization] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_ucd_type] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_new_previous_version_L138_fn [a_ucd_type, a_name, a_getrecord, a_normalization] h = (defaultCEnv "_PyObject_GC_New" [a_ucd_type] h).1))

theorem c_Modules_unicodedata_c_new_previous_version_L138_thm : c_Modules_unicodedata_c_new_previous_version_L138_spec := by unfold c_Modules_unicodedata_c_new_previous_version_L138_spec c_Modules_unicodedata_c_new_previous_version_L138_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:305-317` (`unicodedata_UCD_category_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_fn : CFunc :=
  { name := "unicodedata_UCD_category_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 305
    lineEnd := 317
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "category")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .ne (.field (.var "old") "category_changed") (.int 255)) (.assignLocal "index" (.field (.var "old") "category_changed")) .nop)) .nop) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_CategoryNames") (.var "index"))]))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chr : CVal),
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .ne (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 255))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_fn [(CVal.ptr o_self), a_chr] h = (defaultCEnv "PyUnicode_FromString" [(indexVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 CVal.null (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed"))] (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .ne (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 255))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_fn [(CVal.ptr o_self), a_chr] h = (defaultCEnv "PyUnicode_FromString" [(indexVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 CVal.null (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "category"))] (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_fn [(CVal.ptr o_self), a_chr] h = (defaultCEnv "PyUnicode_FromString" [(indexVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2 CVal.null (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "category"))] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1))

theorem c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_thm : c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_spec c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:363-375` (`unicodedata_UCD_combining_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_fn : CFunc :=
  { name := "unicodedata_UCD_combining_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 363
    lineEnd := 375
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "combining")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.assignLocal "index" (.int 0)) .nop)) .nop) (.ret (.var "index"))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chr : CVal),
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_fn [(CVal.ptr o_self), a_chr] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_fn [(CVal.ptr o_self), a_chr] h = (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "combining"))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_fn [(CVal.ptr o_self), a_chr] h = (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "combining")))

theorem c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_thm : c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_spec c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:392-406` (`unicodedata_UCD_mirrored_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn : CFunc :=
  { name := "unicodedata_UCD_mirrored_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 392
    lineEnd := 406
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "mirrored")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.assignLocal "index" (.int 0)) (.ifElse (.binop .ne (.field (.var "old") "mirrored_changed") (.int 255)) (.assignLocal "index" (.field (.var "old") "mirrored_changed")) .nop))) .nop) (.ret (.var "index"))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chr : CVal),
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn [(CVal.ptr o_self), a_chr] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "mirrored_changed") (CVal.int 255))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn [(CVal.ptr o_self), a_chr] h = (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "mirrored_changed"))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).2 (defaultCEnv "getrecord" [a_chr] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).2).1 "mirrored_changed") (CVal.int 255))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn [(CVal.ptr o_self), a_chr] h = (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "mirrored"))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn [(CVal.ptr o_self), a_chr] h = (fieldVal (defaultCEnv "_getrecord_ex" [a_chr] h).2 (defaultCEnv "_getrecord_ex" [a_chr] h).1 "mirrored")))

theorem c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_thm : c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_spec c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:534-557` (`get_decomp_record`). -/
def c_Modules_unicodedata_c_get_decomp_record_L534_fn : CFunc :=
  { name := "get_decomp_record"
    pyFile := "Modules/unicodedata.c"
    lineStart := 534
    lineEnd := 557
    params := ["self", "code", "index", "prefix", "count"]
    body := (.seq (.ifElse (.binop .ge (.var "code") (.int 1114112)) (.exprStmt (.int 0)) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.binop .eq (.field (.call "getrecord" [(.var "code")]) "category_changed") (.int 0))) (.exprStmt (.int 0)) (.seq (.exprStmt (.index (.var "decomp_index1") (.binop .shr (.var "code") (.int 7)))) (.exprStmt (.index (.var "decomp_index2") (.binop .add (.binop .shl (.unop .deref (.var "index")) (.int 7)) (.binop .band (.var "code") (.binop .sub (.binop .shl (.int 1) (.int 7)) (.int 1))))))))) (.seq (.exprStmt (.binop .shr (.index (.var "decomp_data") (.unop .deref (.var "index"))) (.int 8))) (.exprStmt (.binop .band (.index (.var "decomp_data") (.unop .deref (.var "index"))) (.int 255))))) }

def c_Modules_unicodedata_c_get_decomp_record_L534_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_code : CVal) (a_index : CVal) (a_prefix : CVal) (a_count : CVal),
    (((evalBinOp .ge a_code (CVal.int 1114112))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_get_decomp_record_L534_fn [(CVal.ptr o_self), a_code, a_index, a_prefix, a_count] h) = h)) ∧
    (((evalBinOp .ge a_code (CVal.int 1114112))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).1)) (evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2 (defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).1 "category_changed") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_get_decomp_record_L534_fn [(CVal.ptr o_self), a_code, a_index, a_prefix, a_count] h).fields = ((defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2).fields ∧ (callCFuncHeap c_Modules_unicodedata_c_get_decomp_record_L534_fn [(CVal.ptr o_self), a_code, a_index, a_prefix, a_count] h).exc = ((defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2).exc)) ∧
    (((evalBinOp .ge a_code (CVal.int 1114112))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).1)) (evalBinOp .eq (fieldVal (defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2 (defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).1 "category_changed") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Modules_unicodedata_c_get_decomp_record_L534_fn [(CVal.ptr o_self), a_code, a_index, a_prefix, a_count] h).fields = ((defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2).fields ∧ (callCFuncHeap c_Modules_unicodedata_c_get_decomp_record_L534_fn [(CVal.ptr o_self), a_code, a_index, a_prefix, a_count] h).exc = ((defaultCEnv "getrecord" [a_code] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h).2).2).exc))

theorem c_Modules_unicodedata_c_get_decomp_record_L534_thm : c_Modules_unicodedata_c_get_decomp_record_L534_spec := by unfold c_Modules_unicodedata_c_get_decomp_record_L534_spec c_Modules_unicodedata_c_get_decomp_record_L534_fn; c_wp_ext

/-- Mirror of `Modules/unicodedata.c:1810-1824` (`update_ext_pict_state`). -/
def c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn : CFunc :=
  { name := "update_ext_pict_state"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1810
    lineEnd := 1824
    params := ["state", "gcb", "ext_pict"]
    body := (.seq (.ifElse (.var "ext_pict") (.ret (.ite (.binop .eq (.var "state") (.int 2)) (.int 3) (.int 1))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "state") (.int 1)) (.binop .eq (.var "state") (.int 3))) (.seq (.ifElse (.binop .eq (.var "gcb") (.int 5)) (.ret (.int 1)) .nop) (.ifElse (.binop .eq (.var "gcb") (.int 13)) (.ret (.int 2)) .nop)) .nop) (.ret (.int 0)))) }

def c_Modules_unicodedata_c_update_ext_pict_state_L1810_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_gcb : CVal) (a_ext_pict : CVal),
    ((a_ext_pict).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn [a_state, a_gcb, a_ext_pict] h = (if ((evalBinOp .eq a_state (CVal.int 2))).truthy then ((CVal.int 3), h) else ((CVal.int 1), h)).1)) ∧
    ((a_ext_pict).truthy = false → ((evalBinOp .or (evalBinOp .eq a_state (CVal.int 1)) (evalBinOp .eq a_state (CVal.int 3)))).truthy = true → ((evalBinOp .eq a_gcb (CVal.int 5))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn [a_state, a_gcb, a_ext_pict] h = (CVal.int 1))) ∧
    ((a_ext_pict).truthy = false → ((evalBinOp .or (evalBinOp .eq a_state (CVal.int 1)) (evalBinOp .eq a_state (CVal.int 3)))).truthy = true → ((evalBinOp .eq a_gcb (CVal.int 5))).truthy = false → ((evalBinOp .eq a_gcb (CVal.int 13))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn [a_state, a_gcb, a_ext_pict] h = (CVal.int 2))) ∧
    ((a_ext_pict).truthy = false → ((evalBinOp .or (evalBinOp .eq a_state (CVal.int 1)) (evalBinOp .eq a_state (CVal.int 3)))).truthy = true → ((evalBinOp .eq a_gcb (CVal.int 5))).truthy = false → ((evalBinOp .eq a_gcb (CVal.int 13))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn [a_state, a_gcb, a_ext_pict] h = (CVal.int 0))) ∧
    ((a_ext_pict).truthy = false → ((evalBinOp .or (evalBinOp .eq a_state (CVal.int 1)) (evalBinOp .eq a_state (CVal.int 3)))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn [a_state, a_gcb, a_ext_pict] h = (CVal.int 0)))

theorem c_Modules_unicodedata_c_update_ext_pict_state_L1810_thm : c_Modules_unicodedata_c_update_ext_pict_state_L1810_spec := by unfold c_Modules_unicodedata_c_update_ext_pict_state_L1810_spec c_Modules_unicodedata_c_update_ext_pict_state_L1810_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-errors-c-PyErr-SyntaxLocationEx-L1935"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SyntaxLocationEx"]
    statement := "PyErr_SyntaxLocationEx satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:1935-1950"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_spec
    thm := some ``c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_thm },
  { id := "c-wp-Python-errors-c-PyErr-EmitSyntaxWarning-L1980"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_EmitSyntaxWarning"]
    statement := "_PyErr_EmitSyntaxWarning satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:1980-1997"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_spec
    thm := some ``c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFuncName-L2917"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFuncName"]
    statement := "PyEval_GetFuncName satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:2917-2927"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFuncName_L2917_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFuncName_L2917_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SliceIndexNotNone-L2958"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_SliceIndexNotNone"]
    statement := "_PyEval_SliceIndexNotNone satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:2958-2979"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_spec
    thm := some ``c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_thm },
  { id := "c-wp-Python-ceval-c-PyEval-FormatExcUnbound-L3478"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_FormatExcUnbound"]
    statement := "_PyEval_FormatExcUnbound satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:3478-3492"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_spec
    thm := some ``c_Python_ceval_c__PyEval_FormatExcUnbound_L3478_thm },
  { id := "c-wp-Python-ceval-c-PyUnstable-Eval-RequestCodeExtraIndex-L3515"
    pyFile := "Python/ceval.c"
    pyFns := ["PyUnstable_Eval_RequestCodeExtraIndex"]
    statement := "PyUnstable_Eval_RequestCodeExtraIndex satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:3515-3542"
    status := .proven
    prop := ``c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_spec
    thm := some ``c_Python_ceval_c_PyUnstable_Eval_RequestCodeExtraIndex_L3515_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SpecialMethodCanSuggest-L3752"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_SpecialMethodCanSuggest"]
    statement := "_PyEval_SpecialMethodCanSuggest satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:3752-3769"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_spec
    thm := some ``c_Python_ceval_c__PyEval_SpecialMethodCanSuggest_L3752_thm },
  { id := "c-wp-Modules-sre-sre-c-state-fini-L619"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["state_fini"]
    statement := "state_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:619-630"
    status := .proven
    prop := ``c_Modules__sre_sre_c_state_fini_L619_spec
    thm := some ``c_Modules__sre_sre_c_state_fini_L619_thm },
  { id := "c-wp-Modules-sre-sre-c-match-lastgroup-get-L2684"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["match_lastgroup_get"]
    statement := "match_lastgroup_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2684-2696"
    status := .proven
    prop := ``c_Modules__sre_sre_c_match_lastgroup_get_L2684_spec
    thm := some ``c_Modules__sre_sre_c_match_lastgroup_get_L2684_thm },
  { id := "c-wp-Modules-sre-sre-c-scanner-begin-L2834"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["scanner_begin"]
    statement := "scanner_begin satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2834-2848"
    status := .proven
    prop := ``c_Modules__sre_sre_c_scanner_begin_L2834_spec
    thm := some ``c_Modules__sre_sre_c_scanner_begin_L2834_thm },
  { id := "c-wp-Python-ceval-c-Py-ReachedRecursionLimitWithMargin-L34"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_ReachedRecursionLimitWithMargin"]
    statement := "_Py_ReachedRecursionLimitWithMargin satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:34-55"
    status := .proven
    prop := ``c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_spec
    thm := some ``c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_thm },
  { id := "c-wp-Python-ceval-c-stop-tracing-and-jit-L1099"
    pyFile := "Python/ceval.c"
    pyFns := ["stop_tracing_and_jit"]
    statement := "stop_tracing_and_jit satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:1099-1108"
    status := .proven
    prop := ``c_Python_ceval_c_stop_tracing_and_jit_L1099_spec
    thm := some ``c_Python_ceval_c_stop_tracing_and_jit_L1099_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetBuiltin-L2651"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetBuiltin"]
    statement := "_PyEval_GetBuiltin satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2651-2658"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetBuiltin_L2651_spec
    thm := some ``c_Python_ceval_c__PyEval_GetBuiltin_L2651_thm },
  { id := "c-wp-Python-pythonrun-c-parse-exit-code-L601"
    pyFile := "Python/pythonrun.c"
    pyFns := ["parse_exit_code"]
    statement := "parse_exit_code satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pythonrun.c:601-622"
    status := .proven
    prop := ``c_Python_pythonrun_c_parse_exit_code_L601_spec
    thm := some ``c_Python_pythonrun_c_parse_exit_code_L601_thm },
  { id := "c-wp-Python-pythonrun-c-flush-io-stream-L1353"
    pyFile := "Python/pythonrun.c"
    pyFns := ["flush_io_stream"]
    statement := "flush_io_stream satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/pythonrun.c:1353-1365"
    status := .proven
    prop := ``c_Python_pythonrun_c_flush_io_stream_L1353_spec
    thm := some ``c_Python_pythonrun_c_flush_io_stream_L1353_thm },
  { id := "c-wp-Python-pythonrun-c-get-interactive-filename-L1402"
    pyFile := "Python/pythonrun.c"
    pyFns := ["get_interactive_filename"]
    statement := "get_interactive_filename satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pythonrun.c:1402-1422"
    status := .proven
    prop := ``c_Python_pythonrun_c_get_interactive_filename_L1402_spec
    thm := some ``c_Python_pythonrun_c_get_interactive_filename_L1402_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-log10-impl-L649"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_log10_impl"]
    statement := "cmath_log10_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:649-661"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_log10_impl_L649_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_log10_impl_L649_thm },
  { id := "c-wp-Modules-pyexpat-c-set-xml-error-attr-code-L148"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_xml_error_attr_code"]
    statement := "set_xml_error_attr_code satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:148-154"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_xml_error_attr_code_L148_spec
    thm := some ``c_Modules_pyexpat_c_set_xml_error_attr_code_L148_thm },
  { id := "c-wp-Modules-pyexpat-c-invalid-expat-handler-rv-L531"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["invalid_expat_handler_rv"]
    statement := "invalid_expat_handler_rv satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/pyexpat.c:531-550"
    status := .proven
    prop := ``c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_spec
    thm := some ``c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-handler-getter-L1681"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_handler_getter"]
    statement := "xmlparse_handler_getter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:1681-1692"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_handler_getter_L1681_thm },
  { id := "c-wp-Objects-object-c-PyObject-CallFinalizerFromDealloc-L596"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_CallFinalizerFromDealloc"]
    statement := "PyObject_CallFinalizerFromDealloc satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/object.c:596-631"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_spec
    thm := some ``c_Objects_object_c_PyObject_CallFinalizerFromDealloc_L596_thm },
  { id := "c-wp-Objects-object-c-PyObject-GetAttrString-L1180"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GetAttrString"]
    statement := "PyObject_GetAttrString satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/object.c:1180-1192"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GetAttrString_L1180_spec
    thm := some ``c_Objects_object_c_PyObject_GetAttrString_L1180_thm },
  { id := "c-wp-Objects-object-c-PyObject-IsAbstract-L1252"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_IsAbstract"]
    statement := "_PyObject_IsAbstract satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/object.c:1252-1266"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_IsAbstract_L1252_spec
    thm := some ``c_Objects_object_c__PyObject_IsAbstract_L1252_thm },
  { id := "c-wp-Objects-typevarobject-c-constevaluator-alloc-L228"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["constevaluator_alloc"]
    statement := "constevaluator_alloc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:228-240"
    status := .proven
    prop := ``c_Objects_typevarobject_c_constevaluator_alloc_L228_spec
    thm := some ``c_Objects_typevarobject_c_constevaluator_alloc_L228_thm },
  { id := "c-wp-Python-context-c-PyContext-ClearWatcher-L205"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_ClearWatcher"]
    statement := "PyContext_ClearWatcher satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:205-220"
    status := .proven
    prop := ``c_Python_context_c_PyContext_ClearWatcher_L205_spec
    thm := some ``c_Python_context_c_PyContext_ClearWatcher_L205_thm },
  { id := "c-wp-Python-context-c-context-alloc-L469"
    pyFile := "Python/context.c"
    pyFns := ["_context_alloc"]
    statement := "_context_alloc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:469-485"
    status := .proven
    prop := ``c_Python_context_c__context_alloc_L469_spec
    thm := some ``c_Python_context_c__context_alloc_L469_thm },
  { id := "c-wp-Python-context-c-context-new-empty-L489"
    pyFile := "Python/context.c"
    pyFns := ["context_new_empty"]
    statement := "context_new_empty satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:489-504"
    status := .proven
    prop := ``c_Python_context_c_context_new_empty_L489_spec
    thm := some ``c_Python_context_c_context_new_empty_L489_thm },
  { id := "c-wp-Python-context-c-context-get-L523"
    pyFile := "Python/context.c"
    pyFns := ["context_get"]
    statement := "context_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:523-536"
    status := .proven
    prop := ``c_Python_context_c_context_get_L523_spec
    thm := some ``c_Python_context_c_context_get_L523_thm },
  { id := "c-wp-Python-context-c-contextvars-ContextVar-get-impl-L1100"
    pyFile := "Python/context.c"
    pyFns := ["_contextvars_ContextVar_get_impl"]
    statement := "_contextvars_ContextVar_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/context.c:1100-1114"
    status := .proven
    prop := ``c_Python_context_c__contextvars_ContextVar_get_impl_L1100_spec
    thm := some ``c_Python_context_c__contextvars_ContextVar_get_impl_L1100_thm },
  { id := "c-wp-Modules-unicodedata-c-new-previous-version-L138"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["new_previous_version"]
    statement := "new_previous_version satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/unicodedata.c:138-151"
    status := .proven
    prop := ``c_Modules_unicodedata_c_new_previous_version_L138_spec
    thm := some ``c_Modules_unicodedata_c_new_previous_version_L138_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-category-impl-L305"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_category_impl"]
    statement := "unicodedata_UCD_category_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:305-317"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_category_impl_L305_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-combining-impl-L363"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_combining_impl"]
    statement := "unicodedata_UCD_combining_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:363-375"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_combining_impl_L363_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-mirrored-impl-L392"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_mirrored_impl"]
    statement := "unicodedata_UCD_mirrored_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/unicodedata.c:392-406"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_mirrored_impl_L392_thm },
  { id := "c-wp-Modules-unicodedata-c-get-decomp-record-L534"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["get_decomp_record"]
    statement := "get_decomp_record satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:534-557"
    status := .proven
    prop := ``c_Modules_unicodedata_c_get_decomp_record_L534_spec
    thm := some ``c_Modules_unicodedata_c_get_decomp_record_L534_thm },
  { id := "c-wp-Modules-unicodedata-c-update-ext-pict-state-L1810"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["update_ext_pict_state"]
    statement := "update_ext_pict_state satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/unicodedata.c:1810-1824"
    status := .proven
    prop := ``c_Modules_unicodedata_c_update_ext_pict_state_L1810_spec
    thm := some ``c_Modules_unicodedata_c_update_ext_pict_state_L1810_thm }
]

end PyLean.CWP.CWave21e
