import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/ceval_gil.c:811-825` (`Py_AddPendingCall`). -/
def c_Python_ceval_gil_c_Py_AddPendingCall_L811_fn : CFunc :=
  { name := "Py_AddPendingCall"
    pyFile := "Python/ceval_gil.c"
    lineStart := 811
    lineEnd := 825
    params := ["func", "arg"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_Main" []) (.seq (.callAssign "r" "_PyEval_AddPendingCall" [(.var "interp"), (.var "func"), (.var "arg"), (.int 1)]) (.ifElse (.binop .eq (.var "r") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "r") (.int 0))])) (.ret (.int 0)))))) }

def c_Python_ceval_gil_c_Py_AddPendingCall_L811_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyEval_AddPendingCall" [(defaultCEnv "_PyInterpreterState_Main" [] h).1, a_func, a_arg, (.int 1)] (defaultCEnv "_PyInterpreterState_Main" [] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_Py_AddPendingCall_L811_fn [a_func, a_arg] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyEval_AddPendingCall" [(defaultCEnv "_PyInterpreterState_Main" [] h).1, a_func, a_arg, (.int 1)] (defaultCEnv "_PyInterpreterState_Main" [] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_ceval_gil_c_Py_AddPendingCall_L811_fn [a_func, a_arg] h = (.int 0)))

theorem c_Python_ceval_gil_c_Py_AddPendingCall_L811_thm : c_Python_ceval_gil_c_Py_AddPendingCall_L811_spec := by unfold c_Python_ceval_gil_c_Py_AddPendingCall_L811_spec c_Python_ceval_gil_c_Py_AddPendingCall_L811_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:892-899` (`signal_pending_calls`). -/
def c_Python_ceval_gil_c_signal_pending_calls_L892_fn : CFunc :=
  { name := "signal_pending_calls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 892
    lineEnd := 899
    params := ["tstate", "interp"]
    body := (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 2))])) }

def c_Python_ceval_gil_c_signal_pending_calls_L892_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_interp : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_signal_pending_calls_L892_fn [a_tstate, a_interp] h).fields = ((defaultCEnv "_Py_set_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 2))] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_signal_pending_calls_L892_fn [a_tstate, a_interp] h).exc = ((defaultCEnv "_Py_set_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 2))] h).2).exc

theorem c_Python_ceval_gil_c_signal_pending_calls_L892_thm : c_Python_ceval_gil_c_signal_pending_calls_L892_spec := by unfold c_Python_ceval_gil_c_signal_pending_calls_L892_spec c_Python_ceval_gil_c_signal_pending_calls_L892_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:902-909` (`unsignal_pending_calls`). -/
def c_Python_ceval_gil_c_unsignal_pending_calls_L902_fn : CFunc :=
  { name := "unsignal_pending_calls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 902
    lineEnd := 909
    params := ["tstate", "interp"]
    body := (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 2))])) }

def c_Python_ceval_gil_c_unsignal_pending_calls_L902_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_interp : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_unsignal_pending_calls_L902_fn [a_tstate, a_interp] h).fields = ((defaultCEnv "_Py_unset_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 2))] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_unsignal_pending_calls_L902_fn [a_tstate, a_interp] h).exc = ((defaultCEnv "_Py_unset_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 2))] h).2).exc

theorem c_Python_ceval_gil_c_unsignal_pending_calls_L902_thm : c_Python_ceval_gil_c_unsignal_pending_calls_L902_spec := by unfold c_Python_ceval_gil_c_unsignal_pending_calls_L902_spec c_Python_ceval_gil_c_unsignal_pending_calls_L902_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:1074-1077` (`_PyEval_InitState`). -/
def c_Python_ceval_gil_c__PyEval_InitState_L1074_fn : CFunc :=
  { name := "_PyEval_InitState"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1074
    lineEnd := 1077
    params := ["interp"]
    body := (.exprStmt (.call "_gil_initialize" [(.unop .addr (.field (.var "interp") "_gil"))])) }

def c_Python_ceval_gil_c__PyEval_InitState_L1074_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_InitState_L1074_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "_gil_initialize" [(evalUnOp .addr (h.fields o_interp "_gil"))] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_InitState_L1074_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "_gil_initialize" [(evalUnOp .addr (h.fields o_interp "_gil"))] h).2).exc

theorem c_Python_ceval_gil_c__PyEval_InitState_L1074_thm : c_Python_ceval_gil_c__PyEval_InitState_L1074_spec := by unfold c_Python_ceval_gil_c__PyEval_InitState_L1074_spec c_Python_ceval_gil_c__PyEval_InitState_L1074_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:1198-1217` (`run_remote_debugger_source`). -/
def c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn : CFunc :=
  { name := "run_remote_debugger_source"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1198
    lineEnd := 1217
    params := ["source"]
    body := (.seq (.callAssign "str" "PyBytes_AsString" [(.var "source")]) (.seq (.ifElse (.unop .not (.var "str")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ns" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "ns")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyRun_StringFlags" [(.var "str"), (.int 257), (.var "ns"), (.var "ns"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ns")])) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0)))))))))) }

def c_Python_ceval_gil_c_run_remote_debugger_source_L1198_spec : Prop :=
  ∀ (h : CHeap) (a_source : CVal),
    (((evalUnOp .not (defaultCEnv "PyBytes_AsString" [a_source] h).1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn [a_source] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyBytes_AsString" [a_source] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn [a_source] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyBytes_AsString" [a_source] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyRun_StringFlags" [(defaultCEnv "PyBytes_AsString" [a_source] h).1, (.int 257), (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1, (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1, (.int 0)] (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).2).1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn [a_source] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyBytes_AsString" [a_source] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyRun_StringFlags" [(defaultCEnv "PyBytes_AsString" [a_source] h).1, (.int 257), (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1, (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).1, (.int 0)] (defaultCEnv "PyDict_New" [] (defaultCEnv "PyBytes_AsString" [a_source] h).2).2).1)).truthy = false → (callCFuncRet c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn [a_source] h = (.int 0)))

theorem c_Python_ceval_gil_c_run_remote_debugger_source_L1198_thm : c_Python_ceval_gil_c_run_remote_debugger_source_L1198_spec := by unfold c_Python_ceval_gil_c_run_remote_debugger_source_L1198_spec c_Python_ceval_gil_c_run_remote_debugger_source_L1198_fn; c_wp

/-- Mirror of `Python/compile.c:172-185` (`new_compiler`). -/
def c_Python_compile_c_new_compiler_L172_fn : CFunc :=
  { name := "new_compiler"
    pyFile := "Python/compile.c"
    lineStart := 172
    lineEnd := 185
    params := ["mod", "filename", "pflags", "optimize", "arena", "module"]
    body := (.seq (.callAssign "c" "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])]) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "compiler_setup" [(.var "c"), (.var "mod"), (.var "filename"), (.var "pflags"), (.var "optimize"), (.var "arena"), (.var "module")]) (.int 0)) (.seq (.exprStmt (.call "compiler_free" [(.var "c")])) (.ret (.int 0))) .nop) (.ret (.var "c"))))) }

def c_Python_compile_c_new_compiler_L172_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_filename : CVal) (a_pflags : CVal) (a_optimize : CVal) (a_arena : CVal) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_compile_c_new_compiler_L172_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h).exc.isSome = true ∧ callCFuncRet c_Python_compile_c_new_compiler_L172_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "compiler_setup" [(defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1, a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_new_compiler_L172_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "compiler_setup" [(defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1, a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_compile_c_new_compiler_L172_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h = (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_compiler" [])] h).1))

theorem c_Python_compile_c_new_compiler_L172_thm : c_Python_compile_c_new_compiler_L172_spec := by unfold c_Python_compile_c_new_compiler_L172_spec c_Python_compile_c_new_compiler_L172_fn; c_wp

/-- Mirror of `Python/compile.c:455-458` (`merge_consts_recursive`). -/
def c_Python_compile_c_merge_consts_recursive_L455_fn : CFunc :=
  { name := "merge_consts_recursive"
    pyFile := "Python/compile.c"
    lineStart := 455
    lineEnd := 458
    params := ["const_cache", "o"]
    body := (.ret (.call "const_cache_insert" [(.var "const_cache"), (.var "o"), (.int 1)])) }

def c_Python_compile_c_merge_consts_recursive_L455_spec : Prop :=
  ∀ (h : CHeap) (a_const_cache : CVal) (a_o : CVal),
    callCFuncRet c_Python_compile_c_merge_consts_recursive_L455_fn [a_const_cache, a_o] h = (defaultCEnv "const_cache_insert" [a_const_cache, a_o, (.int 1)] h).1

theorem c_Python_compile_c_merge_consts_recursive_L455_thm : c_Python_compile_c_merge_consts_recursive_L455_spec := by unfold c_Python_compile_c_merge_consts_recursive_L455_spec c_Python_compile_c_merge_consts_recursive_L455_fn; c_wp

/-- Mirror of `Python/compile.c:937-944` (`dict_lookup_arg`). -/
def c_Python_compile_c_dict_lookup_arg_L937_fn : CFunc :=
  { name := "dict_lookup_arg"
    pyFile := "Python/compile.c"
    lineStart := 937
    lineEnd := 944
    params := ["dict", "name"]
    body := (.seq (.callAssign "v" "PyDict_GetItemWithError" [(.var "dict"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyLong_AsLong" [(.var "v")])))) }

def c_Python_compile_c_dict_lookup_arg_L937_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemWithError" [a_dict, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_dict_lookup_arg_L937_fn [a_dict, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_GetItemWithError" [a_dict, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_compile_c_dict_lookup_arg_L937_fn [a_dict, a_name] h = (defaultCEnv "PyLong_AsLong" [(defaultCEnv "PyDict_GetItemWithError" [a_dict, a_name] h).1] (defaultCEnv "PyDict_GetItemWithError" [a_dict, a_name] h).2).1))

theorem c_Python_compile_c_dict_lookup_arg_L937_thm : c_Python_compile_c_dict_lookup_arg_L937_spec := by unfold c_Python_compile_c_dict_lookup_arg_L937_spec c_Python_compile_c_dict_lookup_arg_L937_fn; c_wp

/-- Mirror of `Python/getargs.c:78-87` (`PyArg_Parse`). -/
def c_Python_getargs_c_PyArg_Parse_L78_fn : CFunc :=
  { name := "PyArg_Parse"
    pyFile := "Python/getargs.c"
    lineStart := 78
    lineEnd := 87
    params := ["args", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "va")), (.int 1)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c_PyArg_Parse_L78_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c_PyArg_Parse_L78_fn [a_args, a_format] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 1)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c_PyArg_Parse_L78_thm : c_Python_getargs_c_PyArg_Parse_L78_spec := by unfold c_Python_getargs_c_PyArg_Parse_L78_spec c_Python_getargs_c_PyArg_Parse_L78_fn; c_wp

/-- Mirror of `Python/getargs.c:89-99` (`_PyArg_Parse_SizeT`). -/
def c_Python_getargs_c__PyArg_Parse_SizeT_L89_fn : CFunc :=
  { name := "_PyArg_Parse_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 89
    lineEnd := 99
    params := ["args", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "va")), (.int 1)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_Parse_SizeT_L89_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_Parse_SizeT_L89_fn [a_args, a_format] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 1)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c__PyArg_Parse_SizeT_L89_thm : c_Python_getargs_c__PyArg_Parse_SizeT_L89_spec := by unfold c_Python_getargs_c__PyArg_Parse_SizeT_L89_spec c_Python_getargs_c__PyArg_Parse_SizeT_L89_fn; c_wp

/-- Mirror of `Python/getargs.c:103-112` (`PyArg_ParseTuple`). -/
def c_Python_getargs_c_PyArg_ParseTuple_L103_fn : CFunc :=
  { name := "PyArg_ParseTuple"
    pyFile := "Python/getargs.c"
    lineStart := 103
    lineEnd := 112
    params := ["args", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c_PyArg_ParseTuple_L103_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c_PyArg_ParseTuple_L103_fn [a_args, a_format] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c_PyArg_ParseTuple_L103_thm : c_Python_getargs_c_PyArg_ParseTuple_L103_spec := by unfold c_Python_getargs_c_PyArg_ParseTuple_L103_spec c_Python_getargs_c_PyArg_ParseTuple_L103_fn; c_wp

/-- Mirror of `Python/getargs.c:115-124` (`_PyArg_ParseTuple_SizeT`). -/
def c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_fn : CFunc :=
  { name := "_PyArg_ParseTuple_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 115
    lineEnd := 124
    params := ["args", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_fn [a_args, a_format] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_thm : c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_spec := by unfold c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_spec c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_fn; c_wp

/-- Mirror of `Python/getargs.c:128-137` (`_PyArg_ParseStack`). -/
def c_Python_getargs_c__PyArg_ParseStack_L128_fn : CFunc :=
  { name := "_PyArg_ParseStack"
    pyFile := "Python/getargs.c"
    lineStart := 128
    lineEnd := 137
    params := ["args", "nargs", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1_impl" [(.int 0), (.var "args"), (.var "nargs"), (.var "format"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseStack_L128_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseStack_L128_fn [a_args, a_nargs, a_format] h = (defaultCEnv "vgetargs1_impl" [(.int 0), a_args, a_nargs, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c__PyArg_ParseStack_L128_thm : c_Python_getargs_c__PyArg_ParseStack_L128_spec := by unfold c_Python_getargs_c__PyArg_ParseStack_L128_spec c_Python_getargs_c__PyArg_ParseStack_L128_fn; c_wp

/-- Mirror of `Python/getargs.c:140-147` (`PyArg_ParseArray`). -/
def c_Python_getargs_c_PyArg_ParseArray_L140_fn : CFunc :=
  { name := "PyArg_ParseArray"
    pyFile := "Python/getargs.c"
    lineStart := 140
    lineEnd := 147
    params := ["args", "nargs", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "vgetargs1_impl" [(.int 0), (.var "args"), (.var "nargs"), (.var "format"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c_PyArg_ParseArray_L140_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (a_format : CVal),
    callCFuncRet c_Python_getargs_c_PyArg_ParseArray_L140_fn [a_args, a_nargs, a_format] h = (defaultCEnv "vgetargs1_impl" [(.int 0), a_args, a_nargs, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_getargs_c_PyArg_ParseArray_L140_thm : c_Python_getargs_c_PyArg_ParseArray_L140_spec := by unfold c_Python_getargs_c_PyArg_ParseArray_L140_spec c_Python_getargs_c_PyArg_ParseArray_L140_fn; c_wp

/-- Mirror of `Python/getargs.c:150-170` (`PyArg_ParseArrayAndKeywords`). -/
def c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_fn : CFunc :=
  { name := "PyArg_ParseArrayAndKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 150
    lineEnd := 170
    params := ["args", "nargs", "kwnames", "format", "kwlist"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .and (.binop .eq (.var "args") (.int 0)) (.binop .ne (.var "nargs") (.int 0))) (.binop .and (.binop .ne (.var "kwnames") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwnames")]), (.binop .shl (.int 1) (.int 26))])))) (.binop .eq (.var "format") (.int 0))) (.binop .eq (.var "kwlist") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 160)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "kwlist")])) (.seq (.callAssign "retval" "vgetargskeywords_impl" [(.var "args"), (.var "nargs"), (.int 0), (.var "kwnames"), (.var "format"), (.var "kwlist"), (.unop .addr (.var "va"))]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval")))))) }

def c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (o_kwnames : Nat) (a_format : CVal) (a_kwlist : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .eq a_args (.int 0)) (evalBinOp .ne a_nargs (.int 0))) (evalBinOp .and (evalBinOp .ne (.ptr o_kwnames) (.int 0)) (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_kwnames "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1))) (evalBinOp .eq a_format (.int 0))) (evalBinOp .eq a_kwlist (.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_fn [a_args, a_nargs, (.ptr o_kwnames), a_format, a_kwlist] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .eq a_args (.int 0)) (evalBinOp .ne a_nargs (.int 0))) (evalBinOp .and (evalBinOp .ne (.ptr o_kwnames) (.int 0)) (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_kwnames "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1))) (evalBinOp .eq a_format (.int 0))) (evalBinOp .eq a_kwlist (.int 0)))).truthy = false → (callCFuncRet c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_fn [a_args, a_nargs, (.ptr o_kwnames), a_format, a_kwlist] h = (defaultCEnv "vgetargskeywords_impl" [a_args, a_nargs, (.int 0), (.ptr o_kwnames), a_format, a_kwlist, (evalUnOp .addr .null)] (defaultCEnv "__builtin_va_start" [.null, a_kwlist] (defaultCEnv "PyType_HasFeature" [(h.fields o_kwnames "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2).2).1))

theorem c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_thm : c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_spec := by unfold c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_spec c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_fn; c_wp

/-- Mirror of `Python/getargs.c:174-184` (`PyArg_VaParse`). -/
def c_Python_getargs_c_PyArg_VaParse_L174_fn : CFunc :=
  { name := "PyArg_VaParse"
    pyFile := "Python/getargs.c"
    lineStart := 174
    lineEnd := 184
    params := ["args", "format", "va"]
    body := (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "lva"), (.var "va")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "lva")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "lva")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c_PyArg_VaParse_L174_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal) (a_va : CVal),
    callCFuncRet c_Python_getargs_c_PyArg_VaParse_L174_fn [a_args, a_format, a_va] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_copy" [.null, a_va] h).2).1

theorem c_Python_getargs_c_PyArg_VaParse_L174_thm : c_Python_getargs_c_PyArg_VaParse_L174_spec := by unfold c_Python_getargs_c_PyArg_VaParse_L174_spec c_Python_getargs_c_PyArg_VaParse_L174_fn; c_wp

/-- Mirror of `Python/getargs.c:187-197` (`_PyArg_VaParse_SizeT`). -/
def c_Python_getargs_c__PyArg_VaParse_SizeT_L187_fn : CFunc :=
  { name := "_PyArg_VaParse_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 187
    lineEnd := 197
    params := ["args", "format", "va"]
    body := (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "lva"), (.var "va")])) (.seq (.callAssign "retval" "vgetargs1" [(.var "args"), (.var "format"), (.unop .addr (.var "lva")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "lva")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_VaParse_SizeT_L187_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal) (a_va : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_VaParse_SizeT_L187_fn [a_args, a_format, a_va] h = (defaultCEnv "vgetargs1" [a_args, a_format, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_copy" [.null, a_va] h).2).1

theorem c_Python_getargs_c__PyArg_VaParse_SizeT_L187_thm : c_Python_getargs_c__PyArg_VaParse_SizeT_L187_spec := by unfold c_Python_getargs_c__PyArg_VaParse_SizeT_L187_spec c_Python_getargs_c__PyArg_VaParse_SizeT_L187_fn; c_wp

/-- Mirror of `Python/getargs.c:203-209` (`cleanup_ptr`). -/
def c_Python_getargs_c_cleanup_ptr_L203_fn : CFunc :=
  { name := "cleanup_ptr"
    pyFile := "Python/getargs.c"
    lineStart := 203
    lineEnd := 209
    params := ["self", "ptr"]
    body := (.seq (.assignLocal "pptr" (.var "ptr")) (.seq (.exprStmt (.call "PyMem_Free" [(.unop .deref (.var "pptr"))])) (.seq (.exprStmt (.int 0)) (.ret (.int 0))))) }

def c_Python_getargs_c_cleanup_ptr_L203_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_ptr : CVal),
    callCFuncRet c_Python_getargs_c_cleanup_ptr_L203_fn [a_self, a_ptr] h = (.int 0)

theorem c_Python_getargs_c_cleanup_ptr_L203_thm : c_Python_getargs_c_cleanup_ptr_L203_spec := by unfold c_Python_getargs_c_cleanup_ptr_L203_spec c_Python_getargs_c_cleanup_ptr_L203_fn; c_wp

/-- Mirror of `Python/getargs.c:212-219` (`cleanup_buffer`). -/
def c_Python_getargs_c_cleanup_buffer_L212_fn : CFunc :=
  { name := "cleanup_buffer"
    pyFile := "Python/getargs.c"
    lineStart := 212
    lineEnd := 219
    params := ["self", "ptr"]
    body := (.seq (.assignLocal "buf" (.var "ptr")) (.seq (.ifElse (.var "buf") (.exprStmt (.call "PyBuffer_Release" [(.var "buf")])) .nop) (.ret (.int 0)))) }

def c_Python_getargs_c_cleanup_buffer_L212_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_ptr : CVal),
    ((a_ptr).truthy = true → (callCFuncRet c_Python_getargs_c_cleanup_buffer_L212_fn [a_self, a_ptr] h = (.int 0))) ∧
    ((a_ptr).truthy = false → (callCFuncRet c_Python_getargs_c_cleanup_buffer_L212_fn [a_self, a_ptr] h = (.int 0)))

theorem c_Python_getargs_c_cleanup_buffer_L212_thm : c_Python_getargs_c_cleanup_buffer_L212_spec := by unfold c_Python_getargs_c_cleanup_buffer_L212_spec c_Python_getargs_c_cleanup_buffer_L212_fn; c_wp

/-- Mirror of `Python/getargs.c:413-436` (`vgetargs1`). -/
def c_Python_getargs_c_vgetargs1_L413_fn : CFunc :=
  { name := "vgetargs1"
    pyFile := "Python/getargs.c"
    lineStart := 413
    lineEnd := 436
    params := ["args", "format", "p_va", "flags"]
    body := (.seq (.ifElse (.unop .not (.binop .band (.var "flags") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "args") (.int 0))])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "new style getargs format but argument is not a tuple")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "stack" (.field (.var "args") "ob_item")) (.callAssign "nargs" "__cwp_PyTuple_GET_SIZE" [(.var "args")])))) (.seq (.assignLocal "stack" (.int 0)) (.assignLocal "nargs" (.int 0)))) (.ret (.call "vgetargs1_impl" [(.var "args"), (.var "stack"), (.var "nargs"), (.var "format"), (.var "p_va"), (.var "flags")]))) }

def c_Python_getargs_c_vgetargs1_L413_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (a_format : CVal) (a_p_va : CVal) (a_flags : CVal),
    (((evalUnOp .not (evalBinOp .band a_flags (.int 1)))).truthy = true → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1)).truthy = true → ((callCFuncHeap c_Python_getargs_c_vgetargs1_L413_fn [(.ptr o_args), a_format, a_p_va, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c_vgetargs1_L413_fn [(.ptr o_args), a_format, a_p_va, a_flags] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .band a_flags (.int 1)))).truthy = true → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1)).truthy = false → (callCFuncRet c_Python_getargs_c_vgetargs1_L413_fn [(.ptr o_args), a_format, a_p_va, a_flags] h = (defaultCEnv "vgetargs1_impl" [(.ptr o_args), ((defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2.fields o_args "ob_item"), ((defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2.fields o_args "__size__"), a_format, a_p_va, a_flags] (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2).1)) ∧
    (((evalUnOp .not (evalBinOp .band a_flags (.int 1)))).truthy = false → (callCFuncRet c_Python_getargs_c_vgetargs1_L413_fn [(.ptr o_args), a_format, a_p_va, a_flags] h = (defaultCEnv "vgetargs1_impl" [(.ptr o_args), (.int 0), (.int 0), a_format, a_p_va, a_flags] h).1))

theorem c_Python_getargs_c_vgetargs1_L413_thm : c_Python_getargs_c_vgetargs1_L413_spec := by unfold c_Python_getargs_c_vgetargs1_L413_spec c_Python_getargs_c_vgetargs1_L413_fn; c_wp

/-- Mirror of `Python/getargs.c:663-670` (`_PyArg_BadArgument`). -/
def c_Python_getargs_c__PyArg_BadArgument_L663_fn : CFunc :=
  { name := "_PyArg_BadArgument"
    pyFile := "Python/getargs.c"
    lineStart := 663
    lineEnd := 670
    params := ["fname", "displayname", "expected", "arg"]
    body := (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s() %.200s must be %.50s, not %.50s"), (.var "fname"), (.var "displayname"), (.var "expected"), (.ite (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.str "None") (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_name"))])) }

def c_Python_getargs_c__PyArg_BadArgument_L663_spec : Prop :=
  ∀ (h : CHeap) (a_fname : CVal) (a_displayname : CVal) (a_expected : CVal) (o_arg : Nat),
    (callCFuncHeap c_Python_getargs_c__PyArg_BadArgument_L663_fn [a_fname, a_displayname, a_expected, (.ptr o_arg)] h).exc.isSome = true

theorem c_Python_getargs_c__PyArg_BadArgument_L663_thm : c_Python_getargs_c__PyArg_BadArgument_L663_spec := by unfold c_Python_getargs_c__PyArg_BadArgument_L663_spec c_Python_getargs_c__PyArg_BadArgument_L663_fn; c_wp

/-- Mirror of `Python/getargs.c:673-687` (`converterr`). -/
def c_Python_getargs_c_converterr_L673_fn : CFunc :=
  { name := "converterr"
    pyFile := "Python/getargs.c"
    lineStart := 673
    lineEnd := 687
    params := ["expected", "arg", "msgbuf", "bufsize"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "expected") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "arg") (.int 0))])) (.seq (.ifElse (.binop .eq (.index (.var "expected") (.int 0)) (.int 40)) (.exprStmt (.call "PyOS_snprintf" [(.var "msgbuf"), (.var "bufsize"), (.str "%.100s"), (.var "expected")])) (.exprStmt (.call "PyOS_snprintf" [(.var "msgbuf"), (.var "bufsize"), (.str "must be %.50s, not %.50s"), (.var "expected"), (.ite (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.str "None") (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_name"))]))) (.ret (.var "msgbuf"))))) }

def c_Python_getargs_c_converterr_L673_spec : Prop :=
  ∀ (h : CHeap) (o_expected : Nat) (o_arg : Nat) (a_msgbuf : CVal) (a_bufsize : CVal),
    (((evalBinOp .eq (h.arr o_expected 0) (.int 40))).truthy = true → (callCFuncRet c_Python_getargs_c_converterr_L673_fn [(.ptr o_expected), (.ptr o_arg), a_msgbuf, a_bufsize] h = a_msgbuf)) ∧
    (((evalBinOp .eq (h.arr o_expected 0) (.int 40))).truthy = false → (callCFuncRet c_Python_getargs_c_converterr_L673_fn [(.ptr o_expected), (.ptr o_arg), a_msgbuf, a_bufsize] h = a_msgbuf))

theorem c_Python_getargs_c_converterr_L673_thm : c_Python_getargs_c_converterr_L673_spec := by unfold c_Python_getargs_c_converterr_L673_spec c_Python_getargs_c_converterr_L673_fn; c_wp

/-- Mirror of `Python/getargs.c:690-698` (`convertcharerr`). -/
def c_Python_getargs_c_convertcharerr_L690_fn : CFunc :=
  { name := "convertcharerr"
    pyFile := "Python/getargs.c"
    lineStart := 690
    lineEnd := 698
    params := ["expected", "what", "size", "msgbuf", "bufsize"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "expected") (.int 0))])) (.seq (.exprStmt (.call "PyOS_snprintf" [(.var "msgbuf"), (.var "bufsize"), (.str "must be %.50s, not %.50s of length %zd"), (.var "expected"), (.var "what"), (.var "size")])) (.ret (.var "msgbuf")))) }

def c_Python_getargs_c_convertcharerr_L690_spec : Prop :=
  ∀ (h : CHeap) (a_expected : CVal) (a_what : CVal) (a_size : CVal) (a_msgbuf : CVal) (a_bufsize : CVal),
    callCFuncRet c_Python_getargs_c_convertcharerr_L690_fn [a_expected, a_what, a_size, a_msgbuf, a_bufsize] h = a_msgbuf

theorem c_Python_getargs_c_convertcharerr_L690_thm : c_Python_getargs_c_convertcharerr_L690_spec := by unfold c_Python_getargs_c_convertcharerr_L690_spec c_Python_getargs_c_convertcharerr_L690_fn; c_wp

/-- Mirror of `Python/getargs.c:1406-1415` (`getbuffer`). -/
def c_Python_getargs_c_getbuffer_L1406_fn : CFunc :=
  { name := "getbuffer"
    pyFile := "Python/getargs.c"
    lineStart := 1406
    lineEnd := 1415
    params := ["arg", "view", "errmsg"]
    body := (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "arg"), (.var "view"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.str "bytes-like object")) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyBuffer_IsContiguous" [(.var "view"), (.int 67)])])) (.ret (.int 0)))) }

def c_Python_getargs_c_getbuffer_L1406_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_view : CVal) (a_errmsg : CVal),
    (((evalBinOp .ne (defaultCEnv "PyObject_GetBuffer" [a_arg, a_view, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c_getbuffer_L1406_fn [a_arg, a_view, a_errmsg] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "PyObject_GetBuffer" [a_arg, a_view, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_getargs_c_getbuffer_L1406_fn [a_arg, a_view, a_errmsg] h = (.int 0)))

theorem c_Python_getargs_c_getbuffer_L1406_thm : c_Python_getargs_c_getbuffer_L1406_spec := by unfold c_Python_getargs_c_getbuffer_L1406_spec c_Python_getargs_c_getbuffer_L1406_fn; c_wp

/-- Mirror of `Python/getargs.c:1522-1533` (`_PyArg_ParseTupleAndKeywordsFast`). -/
def c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_fn : CFunc :=
  { name := "_PyArg_ParseTupleAndKeywordsFast"
    pyFile := "Python/getargs.c"
    lineStart := 1522
    lineEnd := 1533
    params := ["args", "keywords", "parser"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "parser")])) (.seq (.callAssign "retval" "vgetargskeywordsfast" [(.var "args"), (.var "keywords"), (.var "parser"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_keywords : CVal) (a_parser : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_fn [a_args, a_keywords, a_parser] h = (defaultCEnv "vgetargskeywordsfast" [a_args, a_keywords, a_parser, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_parser] h).2).1

theorem c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_thm : c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_spec := by unfold c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_spec c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_fn; c_wp

/-- Mirror of `Python/getargs.c:1536-1546` (`_PyArg_ParseTupleAndKeywordsFast_SizeT`). -/
def c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_fn : CFunc :=
  { name := "_PyArg_ParseTupleAndKeywordsFast_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 1536
    lineEnd := 1546
    params := ["args", "keywords", "parser"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "parser")])) (.seq (.callAssign "retval" "vgetargskeywordsfast" [(.var "args"), (.var "keywords"), (.var "parser"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_keywords : CVal) (a_parser : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_fn [a_args, a_keywords, a_parser] h = (defaultCEnv "vgetargskeywordsfast" [a_args, a_keywords, a_parser, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_parser] h).2).1

theorem c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_thm : c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_spec := by unfold c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_spec c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_fn; c_wp

/-- Mirror of `Python/getargs.c:1549-1559` (`_PyArg_ParseStackAndKeywords`). -/
def c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_fn : CFunc :=
  { name := "_PyArg_ParseStackAndKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 1549
    lineEnd := 1559
    params := ["args", "nargs", "kwnames", "parser"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "parser")])) (.seq (.callAssign "retval" "vgetargskeywordsfast_impl" [(.var "args"), (.var "nargs"), (.int 0), (.var "kwnames"), (.var "parser"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal) (a_parser : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_fn [a_args, a_nargs, a_kwnames, a_parser] h = (defaultCEnv "vgetargskeywordsfast_impl" [a_args, a_nargs, (.int 0), a_kwnames, a_parser, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_parser] h).2).1

theorem c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_thm : c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_spec := by unfold c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_spec c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_fn; c_wp

/-- Mirror of `Python/getargs.c:1562-1572` (`_PyArg_ParseStackAndKeywords_SizeT`). -/
def c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_fn : CFunc :=
  { name := "_PyArg_ParseStackAndKeywords_SizeT"
    pyFile := "Python/getargs.c"
    lineStart := 1562
    lineEnd := 1572
    params := ["args", "nargs", "kwnames", "parser"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "parser")])) (.seq (.callAssign "retval" "vgetargskeywordsfast_impl" [(.var "args"), (.var "nargs"), (.int 0), (.var "kwnames"), (.var "parser"), (.unop .addr (.var "va")), (.int 0)]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal) (a_parser : CVal),
    callCFuncRet c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_fn [a_args, a_nargs, a_kwnames, a_parser] h = (defaultCEnv "vgetargskeywordsfast_impl" [a_args, a_nargs, (.int 0), a_kwnames, a_parser, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_parser] h).2).1

theorem c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_thm : c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_spec := by unfold c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_spec c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_fn; c_wp

/-- Mirror of `Python/getargs.c:1639-1651` (`PyArg_ValidateKeywordArguments`). -/
def c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn : CFunc :=
  { name := "PyArg_ValidateKeywordArguments"
    pyFile := "Python/getargs.c"
    lineStart := 1639
    lineEnd := 1651
    params := ["kwargs"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 1642)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "_PyDict_HasOnlyStringKeys" [(.var "kwargs")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "keywords must be strings")])) (.ret (.int 0))) .nop) (.ret (.int 1)))) }

def c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_spec : Prop :=
  ∀ (h : CHeap) (o_kwargs : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_kwargs "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = true → (callCFuncRet c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn [(.ptr o_kwargs)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_kwargs "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyDict_HasOnlyStringKeys" [(.ptr o_kwargs)] (defaultCEnv "PyType_HasFeature" [(h.fields o_kwargs "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1)).truthy = true → ((callCFuncHeap c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn [(.ptr o_kwargs)] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn [(.ptr o_kwargs)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_kwargs "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyDict_HasOnlyStringKeys" [(.ptr o_kwargs)] (defaultCEnv "PyType_HasFeature" [(h.fields o_kwargs "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1)).truthy = false → (callCFuncRet c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn [(.ptr o_kwargs)] h = (.int 1)))

theorem c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_thm : c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_spec := by unfold c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_spec c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_fn; c_wp

/-- Mirror of `Python/getargs.c:2015-2023` (`vgetargskeywords`). -/
def c_Python_getargs_c_vgetargskeywords_L2015_fn : CFunc :=
  { name := "vgetargskeywords"
    pyFile := "Python/getargs.c"
    lineStart := 2015
    lineEnd := 2023
    params := ["argstuple", "kwargs", "format", "kwlist", "p_va", "flags"]
    body := (.seq (.assignLocal "args" (.field (.var "argstuple") "ob_item")) (.seq (.callAssign "nargs" "__cwp_PyTuple_GET_SIZE" [(.var "argstuple")]) (.ret (.call "vgetargskeywords_impl" [(.var "args"), (.var "nargs"), (.var "kwargs"), (.int 0), (.var "format"), (.var "kwlist"), (.var "p_va")])))) }

def c_Python_getargs_c_vgetargskeywords_L2015_spec : Prop :=
  ∀ (h : CHeap) (o_argstuple : Nat) (a_kwargs : CVal) (a_format : CVal) (a_kwlist : CVal) (a_p_va : CVal) (a_flags : CVal),
    callCFuncRet c_Python_getargs_c_vgetargskeywords_L2015_fn [(.ptr o_argstuple), a_kwargs, a_format, a_kwlist, a_p_va, a_flags] h = (defaultCEnv "vgetargskeywords_impl" [(h.fields o_argstuple "ob_item"), (h.fields o_argstuple "__size__"), a_kwargs, (.int 0), a_format, a_kwlist, a_p_va] h).1

theorem c_Python_getargs_c_vgetargskeywords_L2015_thm : c_Python_getargs_c_vgetargskeywords_L2015_spec := by unfold c_Python_getargs_c_vgetargskeywords_L2015_spec c_Python_getargs_c_vgetargskeywords_L2015_fn; c_wp

/-- Mirror of `Python/getargs.c:2227-2230` (`parser_init`). -/
def c_Python_getargs_c_parser_init_L2227_fn : CFunc :=
  { name := "parser_init"
    pyFile := "Python/getargs.c"
    lineStart := 2227
    lineEnd := 2230
    params := ["parser"]
    body := (.ret (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "parser") "once")), (.unop .addr (.var "_parser_init")), (.var "parser")])) }

def c_Python_getargs_c_parser_init_L2227_spec : Prop :=
  ∀ (h : CHeap) (o_parser : Nat),
    callCFuncRet c_Python_getargs_c_parser_init_L2227_fn [(.ptr o_parser)] h = (defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (h.fields o_parser "once")), (evalUnOp .addr .null), (.ptr o_parser)] h).1

theorem c_Python_getargs_c_parser_init_L2227_thm : c_Python_getargs_c_parser_init_L2227_spec := by unfold c_Python_getargs_c_parser_init_L2227_spec c_Python_getargs_c_parser_init_L2227_fn; c_wp

/-- Mirror of `Python/getargs.c:2898-2917` (`PyArg_UnpackTuple`). -/
def c_Python_getargs_c_PyArg_UnpackTuple_L2898_fn : CFunc :=
  { name := "PyArg_UnpackTuple"
    pyFile := "Python/getargs.c"
    lineStart := 2898
    lineEnd := 2917
    params := ["args", "name", "min", "max"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyArg_UnpackTuple() argument list is not a tuple")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "stack" (.field (.var "args") "ob_item")) (.seq (.callAssign "nargs" "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "max")])) (.seq (.callAssign "retval" "unpack_stack" [(.var "stack"), (.var "nargs"), (.var "name"), (.var "min"), (.var "max"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "retval")))))))) }

def c_Python_getargs_c_PyArg_UnpackTuple_L2898_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat) (a_name : CVal) (a_min : CVal) (a_max : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1)).truthy = true → ((callCFuncHeap c_Python_getargs_c_PyArg_UnpackTuple_L2898_fn [(.ptr o_args), a_name, a_min, a_max] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c_PyArg_UnpackTuple_L2898_fn [(.ptr o_args), a_name, a_min, a_max] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).1)).truthy = false → (callCFuncRet c_Python_getargs_c_PyArg_UnpackTuple_L2898_fn [(.ptr o_args), a_name, a_min, a_max] h = (defaultCEnv "unpack_stack" [((defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2.fields o_args "ob_item"), ((defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2.fields o_args "__size__"), a_name, a_min, a_max, .null] (defaultCEnv "__builtin_va_start" [.null, a_max] (defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (.int 1) (.int 26))] h).2).2).1))

theorem c_Python_getargs_c_PyArg_UnpackTuple_L2898_thm : c_Python_getargs_c_PyArg_UnpackTuple_L2898_spec := by unfold c_Python_getargs_c_PyArg_UnpackTuple_L2898_spec c_Python_getargs_c_PyArg_UnpackTuple_L2898_fn; c_wp

/-- Mirror of `Python/compile.c:1333-1336` (`_PyCompile_Symtable`). -/
def c_Python_compile_c__PyCompile_Symtable_L1333_fn : CFunc :=
  { name := "_PyCompile_Symtable"
    pyFile := "Python/compile.c"
    lineStart := 1333
    lineEnd := 1336
    params := ["c"]
    body := (.ret (.field (.var "c") "c_st")) }

def c_Python_compile_c__PyCompile_Symtable_L1333_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_Symtable_L1333_fn [(.ptr o_c)] h = (h.fields o_c "c_st")

theorem c_Python_compile_c__PyCompile_Symtable_L1333_thm : c_Python_compile_c__PyCompile_Symtable_L1333_spec := by unfold c_Python_compile_c__PyCompile_Symtable_L1333_spec c_Python_compile_c__PyCompile_Symtable_L1333_fn; c_wp

/-- Mirror of `Python/compile.c:1345-1348` (`_PyCompile_OptimizationLevel`). -/
def c_Python_compile_c__PyCompile_OptimizationLevel_L1345_fn : CFunc :=
  { name := "_PyCompile_OptimizationLevel"
    pyFile := "Python/compile.c"
    lineStart := 1345
    lineEnd := 1348
    params := ["c"]
    body := (.ret (.field (.var "c") "c_optimize")) }

def c_Python_compile_c__PyCompile_OptimizationLevel_L1345_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_OptimizationLevel_L1345_fn [(.ptr o_c)] h = (h.fields o_c "c_optimize")

theorem c_Python_compile_c__PyCompile_OptimizationLevel_L1345_thm : c_Python_compile_c__PyCompile_OptimizationLevel_L1345_spec := by unfold c_Python_compile_c__PyCompile_OptimizationLevel_L1345_spec c_Python_compile_c__PyCompile_OptimizationLevel_L1345_fn; c_wp

/-- Mirror of `Python/compile.c:1509-1525` (`_PyCompile_OptimizeAndAssemble`). -/
def c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_fn : CFunc :=
  { name := "_PyCompile_OptimizeAndAssemble"
    pyFile := "Python/compile.c"
    lineStart := 1509
    lineEnd := 1525
    params := ["c", "addNone"]
    body := (.seq (.assignLocal "u" (.field (.var "c") "u")) (.seq (.assignLocal "const_cache" (.field (.var "c") "c_const_cache")) (.seq (.assignLocal "filename" (.field (.var "c") "c_filename")) (.seq (.callAssign "code_flags" "compute_code_flags" [(.var "c")]) (.seq (.ifElse (.binop .lt (.var "code_flags") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyCodegen_AddReturnAtEnd" [(.var "c"), (.var "addNone")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "optimize_and_assemble_code_unit" [(.var "u"), (.var "const_cache"), (.var "code_flags"), (.var "filename")])))))))) }

def c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_addNone : CVal),
    (((evalBinOp .lt (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_fn [(.ptr o_c), a_addNone] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyCodegen_AddReturnAtEnd" [(.ptr o_c), a_addNone] (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_fn [(.ptr o_c), a_addNone] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyCodegen_AddReturnAtEnd" [(.ptr o_c), a_addNone] (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_fn [(.ptr o_c), a_addNone] h = (defaultCEnv "optimize_and_assemble_code_unit" [(h.fields o_c "u"), (h.fields o_c "c_const_cache"), (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).1, (h.fields o_c "c_filename")] (defaultCEnv "_PyCodegen_AddReturnAtEnd" [(.ptr o_c), a_addNone] (defaultCEnv "compute_code_flags" [(.ptr o_c)] h).2).2).1))

theorem c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_thm : c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_spec := by unfold c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_spec c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-ceval-gil-c-Py-AddPendingCall-L811"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["Py_AddPendingCall"]
    statement := "Py_AddPendingCall satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:811-825"
    status := .proven
    prop := ``c_Python_ceval_gil_c_Py_AddPendingCall_L811_spec
    thm := some ``c_Python_ceval_gil_c_Py_AddPendingCall_L811_thm },
  { id := "c-wp-Python-ceval-gil-c-signal-pending-calls-L892"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["signal_pending_calls"]
    statement := "signal_pending_calls satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:892-899"
    status := .proven
    prop := ``c_Python_ceval_gil_c_signal_pending_calls_L892_spec
    thm := some ``c_Python_ceval_gil_c_signal_pending_calls_L892_thm },
  { id := "c-wp-Python-ceval-gil-c-unsignal-pending-calls-L902"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["unsignal_pending_calls"]
    statement := "unsignal_pending_calls satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:902-909"
    status := .proven
    prop := ``c_Python_ceval_gil_c_unsignal_pending_calls_L902_spec
    thm := some ``c_Python_ceval_gil_c_unsignal_pending_calls_L902_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-InitState-L1074"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_InitState"]
    statement := "_PyEval_InitState satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:1074-1077"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_InitState_L1074_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_InitState_L1074_thm },
  { id := "c-wp-Python-ceval-gil-c-run-remote-debugger-source-L1198"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["run_remote_debugger_source"]
    statement := "run_remote_debugger_source satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval_gil.c:1198-1217"
    status := .proven
    prop := ``c_Python_ceval_gil_c_run_remote_debugger_source_L1198_spec
    thm := some ``c_Python_ceval_gil_c_run_remote_debugger_source_L1198_thm },
  { id := "c-wp-Python-compile-c-new-compiler-L172"
    pyFile := "Python/compile.c"
    pyFns := ["new_compiler"]
    statement := "new_compiler satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:172-185"
    status := .proven
    prop := ``c_Python_compile_c_new_compiler_L172_spec
    thm := some ``c_Python_compile_c_new_compiler_L172_thm },
  { id := "c-wp-Python-compile-c-merge-consts-recursive-L455"
    pyFile := "Python/compile.c"
    pyFns := ["merge_consts_recursive"]
    statement := "merge_consts_recursive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:455-458"
    status := .proven
    prop := ``c_Python_compile_c_merge_consts_recursive_L455_spec
    thm := some ``c_Python_compile_c_merge_consts_recursive_L455_thm },
  { id := "c-wp-Python-compile-c-dict-lookup-arg-L937"
    pyFile := "Python/compile.c"
    pyFns := ["dict_lookup_arg"]
    statement := "dict_lookup_arg satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:937-944"
    status := .proven
    prop := ``c_Python_compile_c_dict_lookup_arg_L937_spec
    thm := some ``c_Python_compile_c_dict_lookup_arg_L937_thm },
  { id := "c-wp-Python-getargs-c-PyArg-Parse-L78"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_Parse"]
    statement := "PyArg_Parse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:78-87"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_Parse_L78_spec
    thm := some ``c_Python_getargs_c_PyArg_Parse_L78_thm },
  { id := "c-wp-Python-getargs-c-PyArg-Parse-SizeT-L89"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_Parse_SizeT"]
    statement := "_PyArg_Parse_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:89-99"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_Parse_SizeT_L89_spec
    thm := some ``c_Python_getargs_c__PyArg_Parse_SizeT_L89_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTuple-L103"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_ParseTuple"]
    statement := "PyArg_ParseTuple satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:103-112"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_ParseTuple_L103_spec
    thm := some ``c_Python_getargs_c_PyArg_ParseTuple_L103_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTuple-SizeT-L115"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseTuple_SizeT"]
    statement := "_PyArg_ParseTuple_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:115-124"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseTuple_SizeT_L115_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseStack-L128"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseStack"]
    statement := "_PyArg_ParseStack satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:128-137"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseStack_L128_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseStack_L128_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseArray-L140"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_ParseArray"]
    statement := "PyArg_ParseArray satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:140-147"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_ParseArray_L140_spec
    thm := some ``c_Python_getargs_c_PyArg_ParseArray_L140_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseArrayAndKeywords-L150"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_ParseArrayAndKeywords"]
    statement := "PyArg_ParseArrayAndKeywords satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:150-170"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_spec
    thm := some ``c_Python_getargs_c_PyArg_ParseArrayAndKeywords_L150_thm },
  { id := "c-wp-Python-getargs-c-PyArg-VaParse-L174"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_VaParse"]
    statement := "PyArg_VaParse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:174-184"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_VaParse_L174_spec
    thm := some ``c_Python_getargs_c_PyArg_VaParse_L174_thm },
  { id := "c-wp-Python-getargs-c-PyArg-VaParse-SizeT-L187"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_VaParse_SizeT"]
    statement := "_PyArg_VaParse_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:187-197"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_VaParse_SizeT_L187_spec
    thm := some ``c_Python_getargs_c__PyArg_VaParse_SizeT_L187_thm },
  { id := "c-wp-Python-getargs-c-cleanup-ptr-L203"
    pyFile := "Python/getargs.c"
    pyFns := ["cleanup_ptr"]
    statement := "cleanup_ptr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:203-209"
    status := .proven
    prop := ``c_Python_getargs_c_cleanup_ptr_L203_spec
    thm := some ``c_Python_getargs_c_cleanup_ptr_L203_thm },
  { id := "c-wp-Python-getargs-c-cleanup-buffer-L212"
    pyFile := "Python/getargs.c"
    pyFns := ["cleanup_buffer"]
    statement := "cleanup_buffer satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:212-219"
    status := .proven
    prop := ``c_Python_getargs_c_cleanup_buffer_L212_spec
    thm := some ``c_Python_getargs_c_cleanup_buffer_L212_thm },
  { id := "c-wp-Python-getargs-c-vgetargs1-L413"
    pyFile := "Python/getargs.c"
    pyFns := ["vgetargs1"]
    statement := "vgetargs1 satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/getargs.c:413-436"
    status := .proven
    prop := ``c_Python_getargs_c_vgetargs1_L413_spec
    thm := some ``c_Python_getargs_c_vgetargs1_L413_thm },
  { id := "c-wp-Python-getargs-c-PyArg-BadArgument-L663"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_BadArgument"]
    statement := "_PyArg_BadArgument satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:663-670"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_BadArgument_L663_spec
    thm := some ``c_Python_getargs_c__PyArg_BadArgument_L663_thm },
  { id := "c-wp-Python-getargs-c-converterr-L673"
    pyFile := "Python/getargs.c"
    pyFns := ["converterr"]
    statement := "converterr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:673-687"
    status := .proven
    prop := ``c_Python_getargs_c_converterr_L673_spec
    thm := some ``c_Python_getargs_c_converterr_L673_thm },
  { id := "c-wp-Python-getargs-c-convertcharerr-L690"
    pyFile := "Python/getargs.c"
    pyFns := ["convertcharerr"]
    statement := "convertcharerr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:690-698"
    status := .proven
    prop := ``c_Python_getargs_c_convertcharerr_L690_spec
    thm := some ``c_Python_getargs_c_convertcharerr_L690_thm },
  { id := "c-wp-Python-getargs-c-getbuffer-L1406"
    pyFile := "Python/getargs.c"
    pyFns := ["getbuffer"]
    statement := "getbuffer satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:1406-1415"
    status := .proven
    prop := ``c_Python_getargs_c_getbuffer_L1406_spec
    thm := some ``c_Python_getargs_c_getbuffer_L1406_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTupleAndKeywordsFast-L1522"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseTupleAndKeywordsFast"]
    statement := "_PyArg_ParseTupleAndKeywordsFast satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:1522-1533"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_L1522_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseTupleAndKeywordsFast-SizeT-L1536"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseTupleAndKeywordsFast_SizeT"]
    statement := "_PyArg_ParseTupleAndKeywordsFast_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:1536-1546"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseTupleAndKeywordsFast_SizeT_L1536_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseStackAndKeywords-L1549"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseStackAndKeywords"]
    statement := "_PyArg_ParseStackAndKeywords satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:1549-1559"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseStackAndKeywords_L1549_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ParseStackAndKeywords-SizeT-L1562"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_ParseStackAndKeywords_SizeT"]
    statement := "_PyArg_ParseStackAndKeywords_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:1562-1572"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_spec
    thm := some ``c_Python_getargs_c__PyArg_ParseStackAndKeywords_SizeT_L1562_thm },
  { id := "c-wp-Python-getargs-c-PyArg-ValidateKeywordArguments-L1639"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_ValidateKeywordArguments"]
    statement := "PyArg_ValidateKeywordArguments satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/getargs.c:1639-1651"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_spec
    thm := some ``c_Python_getargs_c_PyArg_ValidateKeywordArguments_L1639_thm },
  { id := "c-wp-Python-getargs-c-vgetargskeywords-L2015"
    pyFile := "Python/getargs.c"
    pyFns := ["vgetargskeywords"]
    statement := "vgetargskeywords satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:2015-2023"
    status := .proven
    prop := ``c_Python_getargs_c_vgetargskeywords_L2015_spec
    thm := some ``c_Python_getargs_c_vgetargskeywords_L2015_thm },
  { id := "c-wp-Python-getargs-c-parser-init-L2227"
    pyFile := "Python/getargs.c"
    pyFns := ["parser_init"]
    statement := "parser_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/getargs.c:2227-2230"
    status := .proven
    prop := ``c_Python_getargs_c_parser_init_L2227_spec
    thm := some ``c_Python_getargs_c_parser_init_L2227_thm },
  { id := "c-wp-Python-getargs-c-PyArg-UnpackTuple-L2898"
    pyFile := "Python/getargs.c"
    pyFns := ["PyArg_UnpackTuple"]
    statement := "PyArg_UnpackTuple satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/getargs.c:2898-2917"
    status := .proven
    prop := ``c_Python_getargs_c_PyArg_UnpackTuple_L2898_spec
    thm := some ``c_Python_getargs_c_PyArg_UnpackTuple_L2898_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Symtable-L1333"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Symtable"]
    statement := "_PyCompile_Symtable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1333-1336"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Symtable_L1333_spec
    thm := some ``c_Python_compile_c__PyCompile_Symtable_L1333_thm },
  { id := "c-wp-Python-compile-c-PyCompile-OptimizationLevel-L1345"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_OptimizationLevel"]
    statement := "_PyCompile_OptimizationLevel satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1345-1348"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_OptimizationLevel_L1345_spec
    thm := some ``c_Python_compile_c__PyCompile_OptimizationLevel_L1345_thm },
  { id := "c-wp-Python-compile-c-PyCompile-OptimizeAndAssemble-L1509"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_OptimizeAndAssemble"]
    statement := "_PyCompile_OptimizeAndAssemble satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:1509-1525"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_spec
    thm := some ``c_Python_compile_c__PyCompile_OptimizeAndAssemble_L1509_thm }
]

end PyLean.CWP.CWave8e
