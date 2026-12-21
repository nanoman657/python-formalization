import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/compile.c:1804-1808` (`PyCode_Optimize`). -/
def c_Python_compile_c_PyCode_Optimize_L1804_fn : CFunc :=
  { name := "PyCode_Optimize"
    pyFile := "Python/compile.c"
    lineStart := 1804
    lineEnd := 1808
    params := ["code", "_unused_consts", "_unused_names", "_unused_lnotab_obj"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "code")])) }

def c_Python_compile_c_PyCode_Optimize_L1804_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a__unused_consts : CVal) (a__unused_names : CVal) (a__unused_lnotab_obj : CVal),
    callCFuncRet c_Python_compile_c_PyCode_Optimize_L1804_fn [(.ptr o_code), a__unused_consts, a__unused_names, a__unused_lnotab_obj] h = (.ptr o_code)

theorem c_Python_compile_c_PyCode_Optimize_L1804_thm : c_Python_compile_c_PyCode_Optimize_L1804_spec := by unfold c_Python_compile_c_PyCode_Optimize_L1804_spec c_Python_compile_c_PyCode_Optimize_L1804_fn; c_wp

/-- Mirror of `Python/getargs.c:2920-2930` (`_PyArg_UnpackStack`). -/
def c_Python_getargs_c__PyArg_UnpackStack_L2920_fn : CFunc :=
  { name := "_PyArg_UnpackStack"
    pyFile := "Python/getargs.c"
    lineStart := 2920
    lineEnd := 2930
    params := ["args", "nargs", "name", "min", "max"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "max")])) (.seq (.callAssign "retval" "unpack_stack" [(.var "args"), (.var "nargs"), (.var "name"), (.var "min"), (.var "max"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_UnpackStack_L2920_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (a_name : CVal) (a_min : CVal) (a_max : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_UnpackStack_L2920_fn [a_args, a_nargs, a_name, a_min, a_max] h = (defaultCEnv "unpack_stack" [a_args, a_nargs, a_name, a_min, a_max, .null] (defaultCEnv "__builtin_va_start" [.null, a_max] h).2).1

theorem c_Python_getargs_c__PyArg_UnpackStack_L2920_thm : c_Python_getargs_c__PyArg_UnpackStack_L2920_spec := by unfold c_Python_getargs_c__PyArg_UnpackStack_L2920_spec c_Python_getargs_c__PyArg_UnpackStack_L2920_fn; c_wp

/-- Mirror of `Python/getargs.c:2943-2959` (`_PyArg_NoKeywords`). -/
def c_Python_getargs_c__PyArg_NoKeywords_L2943_fn : CFunc :=
  { name := "_PyArg_NoKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 2943
    lineEnd := 2959
    params := ["funcname", "kwargs"]
    body := (.seq (.ifElse (.binop .eq (.var "kwargs") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "kwargs"), (.unop .addr (.var "PyDict_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2949)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "__cwp_PyDict_GET_SIZE" [(.var "kwargs")]) (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s() takes no keyword arguments"), (.var "funcname")])) (.ret (.int 0)))))) }

def c_Python_getargs_c__PyArg_NoKeywords_L2943_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (o_kwargs : Nat),
    (((evalBinOp .eq (.ptr o_kwargs) (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoKeywords_L2943_fn [a_funcname, (.ptr o_kwargs)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_kwargs) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_kwargs), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoKeywords_L2943_fn [a_funcname, (.ptr o_kwargs)] h = (.int 0))) ∧
    (((evalBinOp .eq (.ptr o_kwargs) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_kwargs), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_kwargs), (evalUnOp .addr .null)] h).2.fields o_kwargs "__size__") (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoKeywords_L2943_fn [a_funcname, (.ptr o_kwargs)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_kwargs) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_kwargs), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_kwargs), (evalUnOp .addr .null)] h).2.fields o_kwargs "__size__") (.int 0))).truthy = false → ((callCFuncHeap c_Python_getargs_c__PyArg_NoKeywords_L2943_fn [a_funcname, (.ptr o_kwargs)] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_NoKeywords_L2943_fn [a_funcname, (.ptr o_kwargs)] h = (.int 0)))

theorem c_Python_getargs_c__PyArg_NoKeywords_L2943_thm : c_Python_getargs_c__PyArg_NoKeywords_L2943_spec := by unfold c_Python_getargs_c__PyArg_NoKeywords_L2943_spec c_Python_getargs_c__PyArg_NoKeywords_L2943_fn; c_wp

/-- Mirror of `Python/getargs.c:2962-2976` (`_PyArg_NoPositional`). -/
def c_Python_getargs_c__PyArg_NoPositional_L2962_fn : CFunc :=
  { name := "_PyArg_NoPositional"
    pyFile := "Python/getargs.c"
    lineStart := 2962
    lineEnd := 2976
    params := ["funcname", "args"]
    body := (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "args"), (.unop .addr (.var "PyTuple_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2967)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s() takes no positional arguments"), (.var "funcname")])) (.ret (.int 0)))))) }

def c_Python_getargs_c__PyArg_NoPositional_L2962_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (o_args : Nat),
    (((evalBinOp .eq (.ptr o_args) (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoPositional_L2962_fn [a_funcname, (.ptr o_args)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_args) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_args), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoPositional_L2962_fn [a_funcname, (.ptr o_args)] h = (.int 0))) ∧
    (((evalBinOp .eq (.ptr o_args) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_args), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_args), (evalUnOp .addr .null)] h).2.fields o_args "__size__") (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoPositional_L2962_fn [a_funcname, (.ptr o_args)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_args) (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_args), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_args), (evalUnOp .addr .null)] h).2.fields o_args "__size__") (.int 0))).truthy = false → ((callCFuncHeap c_Python_getargs_c__PyArg_NoPositional_L2962_fn [a_funcname, (.ptr o_args)] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_NoPositional_L2962_fn [a_funcname, (.ptr o_args)] h = (.int 0)))

theorem c_Python_getargs_c__PyArg_NoPositional_L2962_thm : c_Python_getargs_c__PyArg_NoPositional_L2962_spec := by unfold c_Python_getargs_c__PyArg_NoPositional_L2962_spec c_Python_getargs_c__PyArg_NoPositional_L2962_fn; c_wp

/-- Mirror of `Python/getargs.c:2979-2993` (`_PyArg_NoKwnames`). -/
def c_Python_getargs_c__PyArg_NoKwnames_L2979_fn : CFunc :=
  { name := "_PyArg_NoKwnames"
    pyFile := "Python/getargs.c"
    lineStart := 2979
    lineEnd := 2993
    params := ["funcname", "kwnames"]
    body := (.seq (.ifElse (.binop .eq (.var "kwnames") (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "kwnames"), (.unop .addr (.var "PyTuple_Type"))])])) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%s() takes no keyword arguments"), (.var "funcname")])) (.ret (.int 0)))))) }

def c_Python_getargs_c__PyArg_NoKwnames_L2979_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (o_kwnames : Nat),
    (((evalBinOp .eq (.ptr o_kwnames) (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoKwnames_L2979_fn [a_funcname, (.ptr o_kwnames)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_kwnames) (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_kwnames "__size__") (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_NoKwnames_L2979_fn [a_funcname, (.ptr o_kwnames)] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_kwnames) (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_kwnames "__size__") (.int 0))).truthy = false → ((callCFuncHeap c_Python_getargs_c__PyArg_NoKwnames_L2979_fn [a_funcname, (.ptr o_kwnames)] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_NoKwnames_L2979_fn [a_funcname, (.ptr o_kwnames)] h = (.int 0)))

theorem c_Python_getargs_c__PyArg_NoKwnames_L2979_thm : c_Python_getargs_c__PyArg_NoKwnames_L2979_spec := by unfold c_Python_getargs_c__PyArg_NoKwnames_L2979_spec c_Python_getargs_c__PyArg_NoKwnames_L2979_fn; c_wp

/-- Mirror of `Python/pythonrun.c:94-114` (`PyRun_AnyFileExFlags`). -/
def c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn : CFunc :=
  { name := "PyRun_AnyFileExFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 94
    lineEnd := 114
    params := ["fp", "filename", "closeit", "flags"]
    body := (.seq (.assignLocal "filename_obj" (.int 0)) (.seq (.ifElse (.binop .ne (.var "filename") (.int 0)) (.seq (.callAssign "filename_obj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.callAssign "result" "_PyRun_AnyFile" [(.var "fp"), (.var "filename_obj"), (.var "closeit"), (.var "flags")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "filename_obj")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))))) }

def c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_closeit : CVal) (a_flags : CVal),
    (((evalBinOp .ne a_filename (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn [a_fp, a_filename, a_closeit, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne a_filename (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_AnyFile" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_closeit, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn [a_fp, a_filename, a_closeit, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne a_filename (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_AnyFile" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_closeit, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn [a_fp, a_filename, a_closeit, a_flags] h = (.int 0))) ∧
    (((evalBinOp .ne a_filename (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_AnyFile" [a_fp, (.int 0), a_closeit, a_flags] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn [a_fp, a_filename, a_closeit, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne a_filename (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_AnyFile" [a_fp, (.int 0), a_closeit, a_flags] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn [a_fp, a_filename, a_closeit, a_flags] h = (.int 0)))

theorem c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_thm : c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_spec := by unfold c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_spec c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_fn; c_wp

/-- Mirror of `Python/pythonrun.c:195-211` (`PyRun_InteractiveLoopFlags`). -/
def c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_fn : CFunc :=
  { name := "PyRun_InteractiveLoopFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 195
    lineEnd := 211
    params := ["fp", "filename", "flags"]
    body := (.seq (.callAssign "filename_obj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "_PyRun_InteractiveLoop" [(.var "fp"), (.var "filename_obj"), (.var "flags")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename_obj")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))))) }

def c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_fn [a_fp, a_filename, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_InteractiveLoop" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_fn [a_fp, a_filename, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_InteractiveLoop" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_fn [a_fp, a_filename, a_flags] h = (.int 0)))

theorem c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_thm : c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_spec := by unfold c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_spec c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_fn; c_wp

/-- Mirror of `Python/pythonrun.c:378-386` (`PyRun_InteractiveOneObject`). -/
def c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_fn : CFunc :=
  { name := "PyRun_InteractiveOneObject"
    pyFile := "Python/pythonrun.c"
    lineStart := 378
    lineEnd := 386
    params := ["fp", "filename", "flags"]
    body := (.seq (.callAssign "res" "_PyRun_InteractiveOne" [(.var "fp"), (.var "filename"), (.var "flags")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Print" [])) (.exprStmt (.call "flush_io" []))) .nop) (.ret (.var "res")))) }

def c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyRun_InteractiveOne" [a_fp, a_filename, a_flags] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_fn [a_fp, a_filename, a_flags] h = (defaultCEnv "_PyRun_InteractiveOne" [a_fp, a_filename, a_flags] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyRun_InteractiveOne" [a_fp, a_filename, a_flags] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_fn [a_fp, a_filename, a_flags] h = (defaultCEnv "_PyRun_InteractiveOne" [a_fp, a_filename, a_flags] h).1))

theorem c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_thm : c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_spec := by unfold c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_spec c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_fn; c_wp

/-- Mirror of `Python/pythonrun.c:389-402` (`PyRun_InteractiveOneFlags`). -/
def c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_fn : CFunc :=
  { name := "PyRun_InteractiveOneFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 389
    lineEnd := 402
    params := ["fp", "filename_str", "flags"]
    body := (.seq (.callAssign "filename" "PyUnicode_DecodeFSDefault" [(.var "filename_str")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PyRun_InteractiveOneObject" [(.var "fp"), (.var "filename"), (.var "flags")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename")])) (.ret (.var "res")))))) }

def c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename_str : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_fn [a_fp, a_filename_str, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_fn [a_fp, a_filename_str, a_flags] h = (defaultCEnv "PyRun_InteractiveOneObject" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).2).1))

theorem c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_thm : c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_spec := by unfold c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_spec c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_fn; c_wp

/-- Mirror of `Python/pythonrun.c:554-569` (`PyRun_SimpleFileExFlags`). -/
def c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_fn : CFunc :=
  { name := "PyRun_SimpleFileExFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 554
    lineEnd := 569
    params := ["fp", "filename", "closeit", "flags"]
    body := (.seq (.callAssign "filename_obj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "_PyRun_SimpleFile" [(.var "fp"), (.var "filename_obj"), (.var "closeit"), (.var "flags")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename_obj")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_closeit : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_fn [a_fp, a_filename, a_closeit, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_SimpleFile" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_closeit, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_fn [a_fp, a_filename, a_closeit, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyRun_SimpleFile" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_closeit, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_fn [a_fp, a_filename, a_closeit, a_flags] h = (.int 0)))

theorem c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_thm : c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_spec := by unfold c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_spec c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_fn; c_wp

/-- Mirror of `Python/pythonrun.c:573-586` (`_PyRun_SimpleString`). -/
def c_Python_pythonrun_c__PyRun_SimpleString_L573_fn : CFunc :=
  { name := "_PyRun_SimpleString"
    pyFile := "Python/pythonrun.c"
    lineStart := 573
    lineEnd := 586
    params := ["command", "name", "flags"]
    body := (.seq (.callAssign "main_module" "PyImport_AddModuleRef" [(.str "__main__")]) (.seq (.ifElse (.binop .eq (.var "main_module") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict" "PyModule_GetDict" [(.var "main_module")]) (.seq (.callAssign "res" "_PyRun_String" [(.var "command"), (.var "name"), (.int 257), (.var "dict"), (.var "dict"), (.var "flags"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "main_module")])) (.ret (.var "res"))))))) }

def c_Python_pythonrun_c__PyRun_SimpleString_L573_spec : Prop :=
  ∀ (h : CHeap) (a_command : CVal) (a_name : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_SimpleString_L573_fn [a_command, a_name, a_flags] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_SimpleString_L573_fn [a_command, a_name, a_flags] h = (defaultCEnv "_PyRun_String" [a_command, a_name, (.int 257), (defaultCEnv "PyModule_GetDict" [(defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).1] (defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).2).1, (defaultCEnv "PyModule_GetDict" [(defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).1] (defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).2).1, a_flags, (.int 0)] (defaultCEnv "PyModule_GetDict" [(defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).1] (defaultCEnv "PyImport_AddModuleRef" [(.str "__main__")] h).2).2).1))

theorem c_Python_pythonrun_c__PyRun_SimpleString_L573_thm : c_Python_pythonrun_c__PyRun_SimpleString_L573_spec := by unfold c_Python_pythonrun_c__PyRun_SimpleString_L573_spec c_Python_pythonrun_c__PyRun_SimpleString_L573_fn; c_wp

/-- Mirror of `Python/pythonrun.c:589-598` (`PyRun_SimpleStringFlags`). -/
def c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_fn : CFunc :=
  { name := "PyRun_SimpleStringFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 589
    lineEnd := 598
    params := ["command", "flags"]
    body := (.seq (.callAssign "res" "_PyRun_SimpleString" [(.var "command"), (.int 0), (.var "flags")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0))))) }

def c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_spec : Prop :=
  ∀ (h : CHeap) (a_command : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyRun_SimpleString" [a_command, (.int 0), a_flags] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_fn [a_command, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyRun_SimpleString" [a_command, (.int 0), a_flags] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_fn [a_command, a_flags] h = (.int 0)))

theorem c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_thm : c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_spec := by unfold c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_spec c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_fn; c_wp

/-- Mirror of `Python/pythonrun.c:687-693` (`handle_system_exit`). -/
def c_Python_pythonrun_c_handle_system_exit_L687_fn : CFunc :=
  { name := "handle_system_exit"
    pyFile := "Python/pythonrun.c"
    lineStart := 687
    lineEnd := 693
    params := []
    body := (.ifElse (.call "_Py_HandleSystemExitAndKeyboardInterrupt" [(.unop .addr (.var "exitcode"))]) (.exprStmt (.call "Py_Exit" [(.var "exitcode")])) .nop) }

def c_Python_pythonrun_c_handle_system_exit_L687_spec : Prop :=
  ∀ (h : CHeap),
    (((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).1).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_handle_system_exit_L687_fn [] h).fields = ((defaultCEnv "Py_Exit" [.null] (defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).2).2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_handle_system_exit_L687_fn [] h).exc = ((defaultCEnv "Py_Exit" [.null] (defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).2).2).exc)) ∧
    (((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).1).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_handle_system_exit_L687_fn [] h).fields = ((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_handle_system_exit_L687_fn [] h).exc = ((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).2).exc))

theorem c_Python_pythonrun_c_handle_system_exit_L687_thm : c_Python_pythonrun_c_handle_system_exit_L687_spec := by unfold c_Python_pythonrun_c_handle_system_exit_L687_spec c_Python_pythonrun_c_handle_system_exit_L687_fn; c_wp

/-- Mirror of `Python/pythonrun.c:771-774` (`_PyErr_Print`). -/
def c_Python_pythonrun_c__PyErr_Print_L771_fn : CFunc :=
  { name := "_PyErr_Print"
    pyFile := "Python/pythonrun.c"
    lineStart := 771
    lineEnd := 774
    params := ["tstate"]
    body := (.exprStmt (.call "_PyErr_PrintEx" [(.var "tstate"), (.int 1)])) }

def c_Python_pythonrun_c__PyErr_Print_L771_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_pythonrun_c__PyErr_Print_L771_fn [a_tstate] h).fields = ((defaultCEnv "_PyErr_PrintEx" [a_tstate, (.int 1)] h).2).fields ∧
    (callCFuncHeap c_Python_pythonrun_c__PyErr_Print_L771_fn [a_tstate] h).exc = ((defaultCEnv "_PyErr_PrintEx" [a_tstate, (.int 1)] h).2).exc

theorem c_Python_pythonrun_c__PyErr_Print_L771_thm : c_Python_pythonrun_c__PyErr_Print_L771_spec := by unfold c_Python_pythonrun_c__PyErr_Print_L771_spec c_Python_pythonrun_c__PyErr_Print_L771_fn; c_wp

/-- Mirror of `Python/pythonrun.c:777-781` (`PyErr_PrintEx`). -/
def c_Python_pythonrun_c_PyErr_PrintEx_L777_fn : CFunc :=
  { name := "PyErr_PrintEx"
    pyFile := "Python/pythonrun.c"
    lineStart := 777
    lineEnd := 781
    params := ["set_sys_last_vars"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_PrintEx" [(.var "tstate"), (.var "set_sys_last_vars")]))) }

def c_Python_pythonrun_c_PyErr_PrintEx_L777_spec : Prop :=
  ∀ (h : CHeap) (a_set_sys_last_vars : CVal),
    (callCFuncHeap c_Python_pythonrun_c_PyErr_PrintEx_L777_fn [a_set_sys_last_vars] h).fields = ((defaultCEnv "_PyErr_PrintEx" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_set_sys_last_vars] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_pythonrun_c_PyErr_PrintEx_L777_fn [a_set_sys_last_vars] h).exc = ((defaultCEnv "_PyErr_PrintEx" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_set_sys_last_vars] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_pythonrun_c_PyErr_PrintEx_L777_thm : c_Python_pythonrun_c_PyErr_PrintEx_L777_spec := by unfold c_Python_pythonrun_c_PyErr_PrintEx_L777_spec c_Python_pythonrun_c_PyErr_PrintEx_L777_fn; c_wp

/-- Mirror of `Python/pythonrun.c:784-787` (`PyErr_Print`). -/
def c_Python_pythonrun_c_PyErr_Print_L784_fn : CFunc :=
  { name := "PyErr_Print"
    pyFile := "Python/pythonrun.c"
    lineStart := 784
    lineEnd := 787
    params := []
    body := (.exprStmt (.call "PyErr_PrintEx" [(.int 1)])) }

def c_Python_pythonrun_c_PyErr_Print_L784_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pythonrun_c_PyErr_Print_L784_fn [] h).fields = ((defaultCEnv "PyErr_PrintEx" [(.int 1)] h).2).fields ∧
    (callCFuncHeap c_Python_pythonrun_c_PyErr_Print_L784_fn [] h).exc = ((defaultCEnv "PyErr_PrintEx" [(.int 1)] h).2).exc

theorem c_Python_pythonrun_c_PyErr_Print_L784_thm : c_Python_pythonrun_c_PyErr_Print_L784_spec := by unfold c_Python_pythonrun_c_PyErr_Print_L784_spec c_Python_pythonrun_c_PyErr_Print_L784_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1225-1228` (`_PyErr_DisplayException`). -/
def c_Python_pythonrun_c__PyErr_DisplayException_L1225_fn : CFunc :=
  { name := "_PyErr_DisplayException"
    pyFile := "Python/pythonrun.c"
    lineStart := 1225
    lineEnd := 1228
    params := ["file", "exc"]
    body := (.exprStmt (.call "_PyErr_Display" [(.var "file"), (.int 0), (.var "exc"), (.int 0)])) }

def c_Python_pythonrun_c__PyErr_DisplayException_L1225_spec : Prop :=
  ∀ (h : CHeap) (a_file : CVal) (a_exc : CVal),
    (callCFuncHeap c_Python_pythonrun_c__PyErr_DisplayException_L1225_fn [a_file, a_exc] h).fields = ((defaultCEnv "_PyErr_Display" [a_file, (.int 0), a_exc, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_pythonrun_c__PyErr_DisplayException_L1225_fn [a_file, a_exc] h).exc = ((defaultCEnv "_PyErr_Display" [a_file, (.int 0), a_exc, (.int 0)] h).2).exc

theorem c_Python_pythonrun_c__PyErr_DisplayException_L1225_thm : c_Python_pythonrun_c__PyErr_DisplayException_L1225_spec := by unfold c_Python_pythonrun_c__PyErr_DisplayException_L1225_spec c_Python_pythonrun_c__PyErr_DisplayException_L1225_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1230-1233` (`PyErr_DisplayException`). -/
def c_Python_pythonrun_c_PyErr_DisplayException_L1230_fn : CFunc :=
  { name := "PyErr_DisplayException"
    pyFile := "Python/pythonrun.c"
    lineStart := 1230
    lineEnd := 1233
    params := ["exc"]
    body := (.exprStmt (.call "PyErr_Display" [(.int 0), (.var "exc"), (.int 0)])) }

def c_Python_pythonrun_c_PyErr_DisplayException_L1230_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    (callCFuncHeap c_Python_pythonrun_c_PyErr_DisplayException_L1230_fn [a_exc] h).fields = ((defaultCEnv "PyErr_Display" [(.int 0), a_exc, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_pythonrun_c_PyErr_DisplayException_L1230_fn [a_exc] h).exc = ((defaultCEnv "PyErr_Display" [(.int 0), a_exc, (.int 0)] h).2).exc

theorem c_Python_pythonrun_c_PyErr_DisplayException_L1230_thm : c_Python_pythonrun_c_PyErr_DisplayException_L1230_spec := by unfold c_Python_pythonrun_c_PyErr_DisplayException_L1230_spec c_Python_pythonrun_c_PyErr_DisplayException_L1230_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1236-1245` (`check_start`). -/
def c_Python_pythonrun_c_check_start_L1236_fn : CFunc :=
  { name := "check_start"
    pyFile := "Python/pythonrun.c"
    lineStart := 1236
    lineEnd := 1245
    params := ["start"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .eq (.var "start") (.int 256)) (.binop .eq (.var "start") (.int 257))) (.binop .eq (.var "start") (.int 258))) (.binop .eq (.var "start") (.int 345))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid start argument")])) (.ret (.unop .neg (.int 1))))) }

def c_Python_pythonrun_c_check_start_L1236_spec : Prop :=
  ∀ (h : CHeap) (a_start : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_start (.int 256)) (evalBinOp .eq a_start (.int 257))) (evalBinOp .eq a_start (.int 258))) (evalBinOp .eq a_start (.int 345)))).truthy = true → (callCFuncRet c_Python_pythonrun_c_check_start_L1236_fn [a_start] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_start (.int 256)) (evalBinOp .eq a_start (.int 257))) (evalBinOp .eq a_start (.int 258))) (evalBinOp .eq a_start (.int 345)))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_check_start_L1236_fn [a_start] h).exc.isSome = true ∧ callCFuncRet c_Python_pythonrun_c_check_start_L1236_fn [a_start] h = (evalUnOp .neg (.int 1))))

theorem c_Python_pythonrun_c_check_start_L1236_thm : c_Python_pythonrun_c_check_start_L1236_spec := by unfold c_Python_pythonrun_c_check_start_L1236_spec c_Python_pythonrun_c_check_start_L1236_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1336-1350` (`PyRun_FileExFlags`). -/
def c_Python_pythonrun_c_PyRun_FileExFlags_L1336_fn : CFunc :=
  { name := "PyRun_FileExFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 1336
    lineEnd := 1350
    params := ["fp", "filename", "start", "globals", "locals", "closeit", "flags"]
    body := (.seq (.callAssign "filename_obj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "_PyRun_File" [(.var "fp"), (.var "filename_obj"), (.var "start"), (.var "globals"), (.var "locals"), (.var "closeit"), (.var "flags")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename_obj")])) (.ret (.var "res")))))) }

def c_Python_pythonrun_c_PyRun_FileExFlags_L1336_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_start : CVal) (a_globals : CVal) (a_locals : CVal) (a_closeit : CVal) (a_flags : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyRun_FileExFlags_L1336_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_PyRun_FileExFlags_L1336_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (defaultCEnv "_PyRun_File" [a_fp, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_start, a_globals, a_locals, a_closeit, a_flags] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1))

theorem c_Python_pythonrun_c_PyRun_FileExFlags_L1336_thm : c_Python_pythonrun_c_PyRun_FileExFlags_L1336_spec := by unfold c_Python_pythonrun_c_PyRun_FileExFlags_L1336_spec c_Python_pythonrun_c_PyRun_FileExFlags_L1336_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1550-1554` (`Py_CompileStringObject`). -/
def c_Python_pythonrun_c_Py_CompileStringObject_L1550_fn : CFunc :=
  { name := "Py_CompileStringObject"
    pyFile := "Python/pythonrun.c"
    lineStart := 1550
    lineEnd := 1554
    params := ["str", "filename", "start", "flags", "optimize"]
    body := (.ret (.call "_Py_CompileString" [(.var "str"), (.var "filename"), (.var "start"), (.var "flags"), (.var "optimize"), (.int 0)])) }

def c_Python_pythonrun_c_Py_CompileStringObject_L1550_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_filename : CVal) (a_start : CVal) (a_flags : CVal) (a_optimize : CVal),
    callCFuncRet c_Python_pythonrun_c_Py_CompileStringObject_L1550_fn [a_str, a_filename, a_start, a_flags, a_optimize] h = (defaultCEnv "_Py_CompileString" [a_str, a_filename, a_start, a_flags, a_optimize, (.int 0)] h).1

theorem c_Python_pythonrun_c_Py_CompileStringObject_L1550_thm : c_Python_pythonrun_c_Py_CompileStringObject_L1550_spec := by unfold c_Python_pythonrun_c_Py_CompileStringObject_L1550_spec c_Python_pythonrun_c_Py_CompileStringObject_L1550_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1593-1603` (`Py_CompileStringExFlags`). -/
def c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_fn : CFunc :=
  { name := "Py_CompileStringExFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 1593
    lineEnd := 1603
    params := ["str", "filename_str", "start", "flags", "optimize"]
    body := (.seq (.callAssign "filename" "PyUnicode_DecodeFSDefault" [(.var "filename_str")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "co" "Py_CompileStringObject" [(.var "str"), (.var "filename"), (.var "start"), (.var "flags"), (.var "optimize")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename")])) (.ret (.var "co")))))) }

def c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_filename_str : CVal) (a_start : CVal) (a_flags : CVal) (a_optimize : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_fn [a_str, a_filename_str, a_start, a_flags, a_optimize] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_fn [a_str, a_filename_str, a_start, a_flags, a_optimize] h = (defaultCEnv "Py_CompileStringObject" [a_str, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).1, a_start, a_flags, a_optimize] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] h).2).1))

theorem c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_thm : c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_spec := by unfold c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_spec c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1693-1697` (`PyRun_AnyFile`). -/
def c_Python_pythonrun_c_PyRun_AnyFile_L1693_fn : CFunc :=
  { name := "PyRun_AnyFile"
    pyFile := "Python/pythonrun.c"
    lineStart := 1693
    lineEnd := 1697
    params := ["fp", "name"]
    body := (.ret (.call "PyRun_AnyFileExFlags" [(.var "fp"), (.var "name"), (.int 0), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_AnyFile_L1693_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_name : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_AnyFile_L1693_fn [a_fp, a_name] h = (defaultCEnv "PyRun_AnyFileExFlags" [a_fp, a_name, (.int 0), (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_AnyFile_L1693_thm : c_Python_pythonrun_c_PyRun_AnyFile_L1693_spec := by unfold c_Python_pythonrun_c_PyRun_AnyFile_L1693_spec c_Python_pythonrun_c_PyRun_AnyFile_L1693_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1700-1704` (`PyRun_AnyFileEx`). -/
def c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_fn : CFunc :=
  { name := "PyRun_AnyFileEx"
    pyFile := "Python/pythonrun.c"
    lineStart := 1700
    lineEnd := 1704
    params := ["fp", "name", "closeit"]
    body := (.ret (.call "PyRun_AnyFileExFlags" [(.var "fp"), (.var "name"), (.var "closeit"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_name : CVal) (a_closeit : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_fn [a_fp, a_name, a_closeit] h = (defaultCEnv "PyRun_AnyFileExFlags" [a_fp, a_name, a_closeit, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_thm : c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_spec := by unfold c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_spec c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1707-1711` (`PyRun_AnyFileFlags`). -/
def c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_fn : CFunc :=
  { name := "PyRun_AnyFileFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 1707
    lineEnd := 1711
    params := ["fp", "name", "flags"]
    body := (.ret (.call "PyRun_AnyFileExFlags" [(.var "fp"), (.var "name"), (.int 0), (.var "flags")])) }

def c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_name : CVal) (a_flags : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_fn [a_fp, a_name, a_flags] h = (defaultCEnv "PyRun_AnyFileExFlags" [a_fp, a_name, (.int 0), a_flags] h).1

theorem c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_thm : c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_spec := by unfold c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_spec c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1714-1718` (`PyRun_File`). -/
def c_Python_pythonrun_c_PyRun_File_L1714_fn : CFunc :=
  { name := "PyRun_File"
    pyFile := "Python/pythonrun.c"
    lineStart := 1714
    lineEnd := 1718
    params := ["fp", "p", "s", "g", "l"]
    body := (.ret (.call "PyRun_FileExFlags" [(.var "fp"), (.var "p"), (.var "s"), (.var "g"), (.var "l"), (.int 0), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_File_L1714_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_p : CVal) (a_s : CVal) (a_g : CVal) (a_l : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_File_L1714_fn [a_fp, a_p, a_s, a_g, a_l] h = (defaultCEnv "PyRun_FileExFlags" [a_fp, a_p, a_s, a_g, a_l, (.int 0), (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_File_L1714_thm : c_Python_pythonrun_c_PyRun_File_L1714_spec := by unfold c_Python_pythonrun_c_PyRun_File_L1714_spec c_Python_pythonrun_c_PyRun_File_L1714_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1721-1725` (`PyRun_FileEx`). -/
def c_Python_pythonrun_c_PyRun_FileEx_L1721_fn : CFunc :=
  { name := "PyRun_FileEx"
    pyFile := "Python/pythonrun.c"
    lineStart := 1721
    lineEnd := 1725
    params := ["fp", "p", "s", "g", "l", "c"]
    body := (.ret (.call "PyRun_FileExFlags" [(.var "fp"), (.var "p"), (.var "s"), (.var "g"), (.var "l"), (.var "c"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_FileEx_L1721_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_p : CVal) (a_s : CVal) (a_g : CVal) (a_l : CVal) (a_c : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_FileEx_L1721_fn [a_fp, a_p, a_s, a_g, a_l, a_c] h = (defaultCEnv "PyRun_FileExFlags" [a_fp, a_p, a_s, a_g, a_l, a_c, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_FileEx_L1721_thm : c_Python_pythonrun_c_PyRun_FileEx_L1721_spec := by unfold c_Python_pythonrun_c_PyRun_FileEx_L1721_spec c_Python_pythonrun_c_PyRun_FileEx_L1721_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1728-1733` (`PyRun_FileFlags`). -/
def c_Python_pythonrun_c_PyRun_FileFlags_L1728_fn : CFunc :=
  { name := "PyRun_FileFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 1728
    lineEnd := 1733
    params := ["fp", "p", "s", "g", "l", "flags"]
    body := (.ret (.call "PyRun_FileExFlags" [(.var "fp"), (.var "p"), (.var "s"), (.var "g"), (.var "l"), (.int 0), (.var "flags")])) }

def c_Python_pythonrun_c_PyRun_FileFlags_L1728_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_p : CVal) (a_s : CVal) (a_g : CVal) (a_l : CVal) (a_flags : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_FileFlags_L1728_fn [a_fp, a_p, a_s, a_g, a_l, a_flags] h = (defaultCEnv "PyRun_FileExFlags" [a_fp, a_p, a_s, a_g, a_l, (.int 0), a_flags] h).1

theorem c_Python_pythonrun_c_PyRun_FileFlags_L1728_thm : c_Python_pythonrun_c_PyRun_FileFlags_L1728_spec := by unfold c_Python_pythonrun_c_PyRun_FileFlags_L1728_spec c_Python_pythonrun_c_PyRun_FileFlags_L1728_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1736-1740` (`PyRun_SimpleFile`). -/
def c_Python_pythonrun_c_PyRun_SimpleFile_L1736_fn : CFunc :=
  { name := "PyRun_SimpleFile"
    pyFile := "Python/pythonrun.c"
    lineStart := 1736
    lineEnd := 1740
    params := ["f", "p"]
    body := (.ret (.call "PyRun_SimpleFileExFlags" [(.var "f"), (.var "p"), (.int 0), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_SimpleFile_L1736_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_p : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_SimpleFile_L1736_fn [a_f, a_p] h = (defaultCEnv "PyRun_SimpleFileExFlags" [a_f, a_p, (.int 0), (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_SimpleFile_L1736_thm : c_Python_pythonrun_c_PyRun_SimpleFile_L1736_spec := by unfold c_Python_pythonrun_c_PyRun_SimpleFile_L1736_spec c_Python_pythonrun_c_PyRun_SimpleFile_L1736_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1743-1747` (`PyRun_SimpleFileEx`). -/
def c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_fn : CFunc :=
  { name := "PyRun_SimpleFileEx"
    pyFile := "Python/pythonrun.c"
    lineStart := 1743
    lineEnd := 1747
    params := ["f", "p", "c"]
    body := (.ret (.call "PyRun_SimpleFileExFlags" [(.var "f"), (.var "p"), (.var "c"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_p : CVal) (a_c : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_fn [a_f, a_p, a_c] h = (defaultCEnv "PyRun_SimpleFileExFlags" [a_f, a_p, a_c, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_thm : c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_spec := by unfold c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_spec c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1751-1755` (`PyRun_String`). -/
def c_Python_pythonrun_c_PyRun_String_L1751_fn : CFunc :=
  { name := "PyRun_String"
    pyFile := "Python/pythonrun.c"
    lineStart := 1751
    lineEnd := 1755
    params := ["str", "s", "g", "l"]
    body := (.ret (.call "PyRun_StringFlags" [(.var "str"), (.var "s"), (.var "g"), (.var "l"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_String_L1751_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_s : CVal) (a_g : CVal) (a_l : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_String_L1751_fn [a_str, a_s, a_g, a_l] h = (defaultCEnv "PyRun_StringFlags" [a_str, a_s, a_g, a_l, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_String_L1751_thm : c_Python_pythonrun_c_PyRun_String_L1751_spec := by unfold c_Python_pythonrun_c_PyRun_String_L1751_spec c_Python_pythonrun_c_PyRun_String_L1751_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1758-1762` (`PyRun_SimpleString`). -/
def c_Python_pythonrun_c_PyRun_SimpleString_L1758_fn : CFunc :=
  { name := "PyRun_SimpleString"
    pyFile := "Python/pythonrun.c"
    lineStart := 1758
    lineEnd := 1762
    params := ["s"]
    body := (.ret (.call "PyRun_SimpleStringFlags" [(.var "s"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_SimpleString_L1758_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_SimpleString_L1758_fn [a_s] h = (defaultCEnv "PyRun_SimpleStringFlags" [a_s, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_SimpleString_L1758_thm : c_Python_pythonrun_c_PyRun_SimpleString_L1758_spec := by unfold c_Python_pythonrun_c_PyRun_SimpleString_L1758_spec c_Python_pythonrun_c_PyRun_SimpleString_L1758_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1765-1769` (`Py_CompileString`). -/
def c_Python_pythonrun_c_Py_CompileString_L1765_fn : CFunc :=
  { name := "Py_CompileString"
    pyFile := "Python/pythonrun.c"
    lineStart := 1765
    lineEnd := 1769
    params := ["str", "p", "s"]
    body := (.ret (.call "Py_CompileStringExFlags" [(.var "str"), (.var "p"), (.var "s"), (.int 0), (.unop .neg (.int 1))])) }

def c_Python_pythonrun_c_Py_CompileString_L1765_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_p : CVal) (a_s : CVal),
    callCFuncRet c_Python_pythonrun_c_Py_CompileString_L1765_fn [a_str, a_p, a_s] h = (defaultCEnv "Py_CompileStringExFlags" [a_str, a_p, a_s, (.int 0), (evalUnOp .neg (.int 1))] h).1

theorem c_Python_pythonrun_c_Py_CompileString_L1765_thm : c_Python_pythonrun_c_Py_CompileString_L1765_spec := by unfold c_Python_pythonrun_c_Py_CompileString_L1765_spec c_Python_pythonrun_c_Py_CompileString_L1765_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1773-1777` (`Py_CompileStringFlags`). -/
def c_Python_pythonrun_c_Py_CompileStringFlags_L1773_fn : CFunc :=
  { name := "Py_CompileStringFlags"
    pyFile := "Python/pythonrun.c"
    lineStart := 1773
    lineEnd := 1777
    params := ["str", "p", "s", "flags"]
    body := (.ret (.call "Py_CompileStringExFlags" [(.var "str"), (.var "p"), (.var "s"), (.var "flags"), (.unop .neg (.int 1))])) }

def c_Python_pythonrun_c_Py_CompileStringFlags_L1773_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_p : CVal) (a_s : CVal) (a_flags : CVal),
    callCFuncRet c_Python_pythonrun_c_Py_CompileStringFlags_L1773_fn [a_str, a_p, a_s, a_flags] h = (defaultCEnv "Py_CompileStringExFlags" [a_str, a_p, a_s, a_flags, (evalUnOp .neg (.int 1))] h).1

theorem c_Python_pythonrun_c_Py_CompileStringFlags_L1773_thm : c_Python_pythonrun_c_Py_CompileStringFlags_L1773_spec := by unfold c_Python_pythonrun_c_Py_CompileStringFlags_L1773_spec c_Python_pythonrun_c_Py_CompileStringFlags_L1773_fn; c_wp

/-- Mirror of `Python/pythonrun.c:1780-1784` (`PyRun_InteractiveOne`). -/
def c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_fn : CFunc :=
  { name := "PyRun_InteractiveOne"
    pyFile := "Python/pythonrun.c"
    lineStart := 1780
    lineEnd := 1784
    params := ["f", "p"]
    body := (.ret (.call "PyRun_InteractiveOneFlags" [(.var "f"), (.var "p"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_p : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_fn [a_f, a_p] h = (defaultCEnv "PyRun_InteractiveOneFlags" [a_f, a_p, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_thm : c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_spec := by unfold c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_spec c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-compile-c-PyCode-Optimize-L1804"
    pyFile := "Python/compile.c"
    pyFns := ["PyCode_Optimize"]
    statement := "PyCode_Optimize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1804-1808"
    status := .proven
    prop := ``c_Python_compile_c_PyCode_Optimize_L1804_spec
    thm := some ``c_Python_compile_c_PyCode_Optimize_L1804_thm },
  { id := "c-wp-Python-getargs-c-PyArg-UnpackStack-L2920"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_UnpackStack"]
    statement := "_PyArg_UnpackStack satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:2920-2930"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_UnpackStack_L2920_spec
    thm := some ``c_Python_getargs_c__PyArg_UnpackStack_L2920_thm },
  { id := "c-wp-Python-getargs-c-PyArg-NoKeywords-L2943"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_NoKeywords"]
    statement := "_PyArg_NoKeywords satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/getargs.c:2943-2959"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_NoKeywords_L2943_spec
    thm := some ``c_Python_getargs_c__PyArg_NoKeywords_L2943_thm },
  { id := "c-wp-Python-getargs-c-PyArg-NoPositional-L2962"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_NoPositional"]
    statement := "_PyArg_NoPositional satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/getargs.c:2962-2976"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_NoPositional_L2962_spec
    thm := some ``c_Python_getargs_c__PyArg_NoPositional_L2962_thm },
  { id := "c-wp-Python-getargs-c-PyArg-NoKwnames-L2979"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_NoKwnames"]
    statement := "_PyArg_NoKwnames satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/getargs.c:2979-2993"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_NoKwnames_L2979_spec
    thm := some ``c_Python_getargs_c__PyArg_NoKwnames_L2979_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-AnyFileExFlags-L94"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_AnyFileExFlags"]
    statement := "PyRun_AnyFileExFlags satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/pythonrun.c:94-114"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_spec
    thm := some ``c_Python_pythonrun_c_PyRun_AnyFileExFlags_L94_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveLoopFlags-L195"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_InteractiveLoopFlags"]
    statement := "PyRun_InteractiveLoopFlags satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pythonrun.c:195-211"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_spec
    thm := some ``c_Python_pythonrun_c_PyRun_InteractiveLoopFlags_L195_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveOneObject-L378"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_InteractiveOneObject"]
    statement := "PyRun_InteractiveOneObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:378-386"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_spec
    thm := some ``c_Python_pythonrun_c_PyRun_InteractiveOneObject_L378_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveOneFlags-L389"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_InteractiveOneFlags"]
    statement := "PyRun_InteractiveOneFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:389-402"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_spec
    thm := some ``c_Python_pythonrun_c_PyRun_InteractiveOneFlags_L389_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleFileExFlags-L554"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_SimpleFileExFlags"]
    statement := "PyRun_SimpleFileExFlags satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pythonrun.c:554-569"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_spec
    thm := some ``c_Python_pythonrun_c_PyRun_SimpleFileExFlags_L554_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleString-L573"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_SimpleString"]
    statement := "_PyRun_SimpleString satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:573-586"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_SimpleString_L573_spec
    thm := some ``c_Python_pythonrun_c__PyRun_SimpleString_L573_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleStringFlags-L589"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_SimpleStringFlags"]
    statement := "PyRun_SimpleStringFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:589-598"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_spec
    thm := some ``c_Python_pythonrun_c_PyRun_SimpleStringFlags_L589_thm },
  { id := "c-wp-Python-pythonrun-c-handle-system-exit-L687"
    pyFile := "Python/pythonrun.c"
    pyFns := ["handle_system_exit"]
    statement := "handle_system_exit satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:687-693"
    status := .proven
    prop := ``c_Python_pythonrun_c_handle_system_exit_L687_spec
    thm := some ``c_Python_pythonrun_c_handle_system_exit_L687_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-Print-L771"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyErr_Print"]
    statement := "_PyErr_Print satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:771-774"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyErr_Print_L771_spec
    thm := some ``c_Python_pythonrun_c__PyErr_Print_L771_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-PrintEx-L777"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyErr_PrintEx"]
    statement := "PyErr_PrintEx satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:777-781"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyErr_PrintEx_L777_spec
    thm := some ``c_Python_pythonrun_c_PyErr_PrintEx_L777_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-Print-L784"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyErr_Print"]
    statement := "PyErr_Print satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:784-787"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyErr_Print_L784_spec
    thm := some ``c_Python_pythonrun_c_PyErr_Print_L784_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-DisplayException-L1225"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyErr_DisplayException"]
    statement := "_PyErr_DisplayException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:1225-1228"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyErr_DisplayException_L1225_spec
    thm := some ``c_Python_pythonrun_c__PyErr_DisplayException_L1225_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-DisplayException-L1230"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyErr_DisplayException"]
    statement := "PyErr_DisplayException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:1230-1233"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyErr_DisplayException_L1230_spec
    thm := some ``c_Python_pythonrun_c_PyErr_DisplayException_L1230_thm },
  { id := "c-wp-Python-pythonrun-c-check-start-L1236"
    pyFile := "Python/pythonrun.c"
    pyFns := ["check_start"]
    statement := "check_start satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:1236-1245"
    status := .proven
    prop := ``c_Python_pythonrun_c_check_start_L1236_spec
    thm := some ``c_Python_pythonrun_c_check_start_L1236_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-FileExFlags-L1336"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_FileExFlags"]
    statement := "PyRun_FileExFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:1336-1350"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_FileExFlags_L1336_spec
    thm := some ``c_Python_pythonrun_c_PyRun_FileExFlags_L1336_thm },
  { id := "c-wp-Python-pythonrun-c-Py-CompileStringObject-L1550"
    pyFile := "Python/pythonrun.c"
    pyFns := ["Py_CompileStringObject"]
    statement := "Py_CompileStringObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1550-1554"
    status := .proven
    prop := ``c_Python_pythonrun_c_Py_CompileStringObject_L1550_spec
    thm := some ``c_Python_pythonrun_c_Py_CompileStringObject_L1550_thm },
  { id := "c-wp-Python-pythonrun-c-Py-CompileStringExFlags-L1593"
    pyFile := "Python/pythonrun.c"
    pyFns := ["Py_CompileStringExFlags"]
    statement := "Py_CompileStringExFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pythonrun.c:1593-1603"
    status := .proven
    prop := ``c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_spec
    thm := some ``c_Python_pythonrun_c_Py_CompileStringExFlags_L1593_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-AnyFile-L1693"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_AnyFile"]
    statement := "PyRun_AnyFile satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1693-1697"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_AnyFile_L1693_spec
    thm := some ``c_Python_pythonrun_c_PyRun_AnyFile_L1693_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-AnyFileEx-L1700"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_AnyFileEx"]
    statement := "PyRun_AnyFileEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1700-1704"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_spec
    thm := some ``c_Python_pythonrun_c_PyRun_AnyFileEx_L1700_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-AnyFileFlags-L1707"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_AnyFileFlags"]
    statement := "PyRun_AnyFileFlags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1707-1711"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_spec
    thm := some ``c_Python_pythonrun_c_PyRun_AnyFileFlags_L1707_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-File-L1714"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_File"]
    statement := "PyRun_File satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1714-1718"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_File_L1714_spec
    thm := some ``c_Python_pythonrun_c_PyRun_File_L1714_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-FileEx-L1721"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_FileEx"]
    statement := "PyRun_FileEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1721-1725"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_FileEx_L1721_spec
    thm := some ``c_Python_pythonrun_c_PyRun_FileEx_L1721_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-FileFlags-L1728"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_FileFlags"]
    statement := "PyRun_FileFlags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1728-1733"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_FileFlags_L1728_spec
    thm := some ``c_Python_pythonrun_c_PyRun_FileFlags_L1728_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleFile-L1736"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_SimpleFile"]
    statement := "PyRun_SimpleFile satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1736-1740"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_SimpleFile_L1736_spec
    thm := some ``c_Python_pythonrun_c_PyRun_SimpleFile_L1736_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleFileEx-L1743"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_SimpleFileEx"]
    statement := "PyRun_SimpleFileEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1743-1747"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_spec
    thm := some ``c_Python_pythonrun_c_PyRun_SimpleFileEx_L1743_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-String-L1751"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_String"]
    statement := "PyRun_String satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1751-1755"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_String_L1751_spec
    thm := some ``c_Python_pythonrun_c_PyRun_String_L1751_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleString-L1758"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_SimpleString"]
    statement := "PyRun_SimpleString satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1758-1762"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_SimpleString_L1758_spec
    thm := some ``c_Python_pythonrun_c_PyRun_SimpleString_L1758_thm },
  { id := "c-wp-Python-pythonrun-c-Py-CompileString-L1765"
    pyFile := "Python/pythonrun.c"
    pyFns := ["Py_CompileString"]
    statement := "Py_CompileString satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1765-1769"
    status := .proven
    prop := ``c_Python_pythonrun_c_Py_CompileString_L1765_spec
    thm := some ``c_Python_pythonrun_c_Py_CompileString_L1765_thm },
  { id := "c-wp-Python-pythonrun-c-Py-CompileStringFlags-L1773"
    pyFile := "Python/pythonrun.c"
    pyFns := ["Py_CompileStringFlags"]
    statement := "Py_CompileStringFlags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1773-1777"
    status := .proven
    prop := ``c_Python_pythonrun_c_Py_CompileStringFlags_L1773_spec
    thm := some ``c_Python_pythonrun_c_Py_CompileStringFlags_L1773_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveOne-L1780"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_InteractiveOne"]
    statement := "PyRun_InteractiveOne satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1780-1784"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_spec
    thm := some ``c_Python_pythonrun_c_PyRun_InteractiveOne_L1780_thm }
]

end PyLean.CWP.CWave8f
