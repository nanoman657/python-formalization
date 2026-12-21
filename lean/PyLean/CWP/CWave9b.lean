import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/frameobject.c:1025-1033` (`frame_lineno_get_impl`). -/
def c_Objects_frameobject_c_frame_lineno_get_impl_L1025_fn : CFunc :=
  { name := "frame_lineno_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1025
    lineEnd := 1033
    params := ["self"]
    body := (.seq (.callAssign "lineno" "PyFrame_GetLineNumber" [(.var "self")]) (.seq (.ifElse (.binop .lt (.var "lineno") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyLong_FromLong" [(.var "lineno")])))) }

def c_Objects_frameobject_c_frame_lineno_get_impl_L1025_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .lt (defaultCEnv "PyFrame_GetLineNumber" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_lineno_get_impl_L1025_fn [a_self] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .lt (defaultCEnv "PyFrame_GetLineNumber" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_lineno_get_impl_L1025_fn [a_self] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "PyFrame_GetLineNumber" [a_self] h).1] (defaultCEnv "PyFrame_GetLineNumber" [a_self] h).2).1))

theorem c_Objects_frameobject_c_frame_lineno_get_impl_L1025_thm : c_Objects_frameobject_c_frame_lineno_get_impl_L1025_spec := by unfold c_Objects_frameobject_c_frame_lineno_get_impl_L1025_spec c_Objects_frameobject_c_frame_lineno_get_impl_L1025_fn; c_wp

/-- Mirror of `Objects/frameobject.c:1044-1052` (`frame_lasti_get_impl`). -/
def c_Objects_frameobject_c_frame_lasti_get_impl_L1044_fn : CFunc :=
  { name := "frame_lasti_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1044
    lineEnd := 1052
    params := ["self"]
    body := (.seq (.callAssign "lasti" "PyUnstable_InterpreterFrame_GetLasti" [(.field (.var "self") "f_frame")]) (.seq (.ifElse (.binop .lt (.var "lasti") (.int 0)) (.ret (.call "PyLong_FromLong" [(.unop .neg (.int 1))])) .nop) (.ret (.call "PyLong_FromLong" [(.var "lasti")])))) }

def c_Objects_frameobject_c_frame_lasti_get_impl_L1044_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (defaultCEnv "PyUnstable_InterpreterFrame_GetLasti" [(h.fields o_self "f_frame")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_lasti_get_impl_L1044_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [(evalUnOp .neg (.int 1))] (defaultCEnv "PyUnstable_InterpreterFrame_GetLasti" [(h.fields o_self "f_frame")] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "PyUnstable_InterpreterFrame_GetLasti" [(h.fields o_self "f_frame")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_lasti_get_impl_L1044_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "PyUnstable_InterpreterFrame_GetLasti" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "PyUnstable_InterpreterFrame_GetLasti" [(h.fields o_self "f_frame")] h).2).1))

theorem c_Objects_frameobject_c_frame_lasti_get_impl_L1044_thm : c_Objects_frameobject_c_frame_lasti_get_impl_L1044_spec := by unfold c_Objects_frameobject_c_frame_lasti_get_impl_L1044_spec c_Objects_frameobject_c_frame_lasti_get_impl_L1044_fn; c_wp

/-- Mirror of `Objects/frameobject.c:1100-1107` (`frame_code_get_impl`). -/
def c_Objects_frameobject_c_frame_code_get_impl_L1100_fn : CFunc :=
  { name := "frame_code_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1100
    lineEnd := 1107
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "self"), (.str "f_code")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyFrame_GetCode" [(.var "self")]))) }

def c_Objects_frameobject_c_frame_code_get_impl_L1100_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_self, (.str "f_code")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_code_get_impl_L1100_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_self, (.str "f_code")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_code_get_impl_L1100_fn [a_self] h = (defaultCEnv "PyFrame_GetCode" [a_self] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_self, (.str "f_code")] h).2).1))

theorem c_Objects_frameobject_c_frame_code_get_impl_L1100_thm : c_Objects_frameobject_c_frame_code_get_impl_L1100_spec := by unfold c_Objects_frameobject_c_frame_code_get_impl_L1100_spec c_Objects_frameobject_c_frame_code_get_impl_L1100_fn; c_wp

/-- Mirror of `Objects/frameobject.c:1116-1124` (`frame_back_get_impl`). -/
def c_Objects_frameobject_c_frame_back_get_impl_L1116_fn : CFunc :=
  { name := "frame_back_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1116
    lineEnd := 1124
    params := ["self"]
    body := (.seq (.callAssign "res" "PyFrame_GetBack" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.var "res")))) }

def c_Objects_frameobject_c_frame_back_get_impl_L1116_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFrame_GetBack" [a_self] h).1 (.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFrame_GetBack" [a_self] h).2).1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_back_get_impl_L1116_fn [a_self] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFrame_GetBack" [a_self] h).1 (.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFrame_GetBack" [a_self] h).2).1))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_back_get_impl_L1116_fn [a_self] h = (defaultCEnv "PyFrame_GetBack" [a_self] h).1))

theorem c_Objects_frameobject_c_frame_back_get_impl_L1116_thm : c_Objects_frameobject_c_frame_back_get_impl_L1116_spec := by unfold c_Objects_frameobject_c_frame_back_get_impl_L1116_spec c_Objects_frameobject_c_frame_back_get_impl_L1116_fn; c_wp

/-- Mirror of `Objects/frameobject.c:1855-1863` (`frame_trace_get_impl`). -/
def c_Objects_frameobject_c_frame_trace_get_impl_L1855_fn : CFunc :=
  { name := "frame_trace_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1855
    lineEnd := 1863
    params := ["self"]
    body := (.seq (.assignLocal "trace" (.field (.var "self") "f_trace")) (.seq (.ifElse (.binop .eq (.var "trace") (.int 0)) (.assignLocal "trace" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "trace")])))) }

def c_Objects_frameobject_c_frame_trace_get_impl_L1855_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "f_trace") (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_trace_get_impl_L1855_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "f_trace") (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_trace_get_impl_L1855_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "f_trace")] h).1))

theorem c_Objects_frameobject_c_frame_trace_get_impl_L1855_thm : c_Objects_frameobject_c_frame_trace_get_impl_L1855_spec := by unfold c_Objects_frameobject_c_frame_trace_get_impl_L1855_spec c_Objects_frameobject_c_frame_trace_get_impl_L1855_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2035-2043` (`frame___sizeof___impl`). -/
def c_Objects_frameobject_c_frame___sizeof___impl_L2035_fn : CFunc :=
  { name := "frame___sizeof___impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 2035
    lineEnd := 2043
    params := ["self"]
    body := (.seq (.assignLocal "res" (.binop .add (.opaque "OffsetOfExpr" []) (.opaque "OffsetOfExpr" []))) (.seq (.callAssign "code" "_PyFrame_GetCode" [(.field (.var "self") "f_frame")]) (.seq (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.call "_PyFrame_NumSlotsForCodeObject" [(.var "code")]) (.opaque "sizeof_PyObject__" [])))) (.ret (.call "PyLong_FromSsize_t" [(.var "res")]))))) }

def c_Objects_frameobject_c_frame___sizeof___impl_L2035_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_frameobject_c_frame___sizeof___impl_L2035_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .add (evalBinOp .add (.opaque "OffsetOfExpr" []) (.opaque "OffsetOfExpr" [])) (evalBinOp .mul (defaultCEnv "_PyFrame_NumSlotsForCodeObject" [(defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h).2).1 (.opaque "sizeof_PyObject__" [])))] (defaultCEnv "_PyFrame_NumSlotsForCodeObject" [(defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h).2).2).1

theorem c_Objects_frameobject_c_frame___sizeof___impl_L2035_thm : c_Objects_frameobject_c_frame___sizeof___impl_L2035_spec := by unfold c_Objects_frameobject_c_frame___sizeof___impl_L2035_spec c_Objects_frameobject_c_frame___sizeof___impl_L2035_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2103-2109` (`init_frame`). -/
def c_Objects_frameobject_c_init_frame_L2103_fn : CFunc :=
  { name := "init_frame"
    pyFile := "Objects/frameobject.c"
    lineStart := 2103
    lineEnd := 2109
    params := ["tstate", "frame", "func", "locals"]
    body := (.seq (.assignLocal "code" (.field (.var "func") "func_code")) (.exprStmt (.call "_PyFrame_Initialize" [(.var "tstate"), (.var "frame"), (.call "_PyStackRef_FromPyObjectNew" [(.var "func")]), (.call "_Py_XNewRef" [(.var "locals")]), (.var "code"), (.int 0), (.int 0)]))) }

def c_Objects_frameobject_c_init_frame_L2103_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_frame : CVal) (o_func : Nat) (a_locals : CVal),
    (callCFuncHeap c_Objects_frameobject_c_init_frame_L2103_fn [a_tstate, a_frame, (.ptr o_func), a_locals] h).fields = ((defaultCEnv "_PyFrame_Initialize" [a_tstate, a_frame, (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).1, (defaultCEnv "_Py_XNewRef" [a_locals] (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).2).1, (h.fields o_func "func_code"), (.int 0), (.int 0)] (defaultCEnv "_Py_XNewRef" [a_locals] (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).2).2).2).fields ∧
    (callCFuncHeap c_Objects_frameobject_c_init_frame_L2103_fn [a_tstate, a_frame, (.ptr o_func), a_locals] h).exc = ((defaultCEnv "_PyFrame_Initialize" [a_tstate, a_frame, (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).1, (defaultCEnv "_Py_XNewRef" [a_locals] (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).2).1, (h.fields o_func "func_code"), (.int 0), (.int 0)] (defaultCEnv "_Py_XNewRef" [a_locals] (defaultCEnv "_PyStackRef_FromPyObjectNew" [(.ptr o_func)] h).2).2).2).exc

theorem c_Objects_frameobject_c_init_frame_L2103_thm : c_Objects_frameobject_c_init_frame_L2103_spec := by unfold c_Objects_frameobject_c_init_frame_L2103_spec c_Objects_frameobject_c_init_frame_L2103_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2336-2345` (`PyFrame_GetVarString`). -/
def c_Objects_frameobject_c_PyFrame_GetVarString_L2336_fn : CFunc :=
  { name := "PyFrame_GetVarString"
    pyFile := "Objects/frameobject.c"
    lineStart := 2336
    lineEnd := 2345
    params := ["frame", "name"]
    body := (.seq (.callAssign "name_obj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "value" "PyFrame_GetVar" [(.var "frame"), (.var "name_obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name_obj")])) (.ret (.var "value")))))) }

def c_Objects_frameobject_c_PyFrame_GetVarString_L2336_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetVarString_L2336_fn [a_frame, a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetVarString_L2336_fn [a_frame, a_name] h = (defaultCEnv "PyFrame_GetVar" [a_frame, (defaultCEnv "PyUnicode_FromString" [a_name] h).1] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Objects_frameobject_c_PyFrame_GetVarString_L2336_thm : c_Objects_frameobject_c_PyFrame_GetVarString_L2336_spec := by unfold c_Objects_frameobject_c_PyFrame_GetVarString_L2336_spec c_Objects_frameobject_c_PyFrame_GetVarString_L2336_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2349-2354` (`PyFrame_FastToLocalsWithError`). -/
def c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_fn : CFunc :=
  { name := "PyFrame_FastToLocalsWithError"
    pyFile := "Objects/frameobject.c"
    lineStart := 2349
    lineEnd := 2354
    params := ["f"]
    body := (.ret (.int 0)) }

def c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_fn [a_f] h = (.int 0)

theorem c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_thm : c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_spec := by unfold c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_spec c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2357-2362` (`PyFrame_FastToLocals`). -/
def c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_fn : CFunc :=
  { name := "PyFrame_FastToLocals"
    pyFile := "Objects/frameobject.c"
    lineStart := 2357
    lineEnd := 2362
    params := ["f"]
    body := (.ret .void) }

def c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_fn [a_f] h = .void

theorem c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_thm : c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_spec := by unfold c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_spec c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2365-2370` (`PyFrame_LocalsToFast`). -/
def c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_fn : CFunc :=
  { name := "PyFrame_LocalsToFast"
    pyFile := "Objects/frameobject.c"
    lineStart := 2365
    lineEnd := 2370
    params := ["f", "clear"]
    body := (.ret .void) }

def c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_clear : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_fn [a_f, a_clear] h = .void

theorem c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_thm : c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_spec := by unfold c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_spec c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2382-2391` (`PyFrame_GetCode`). -/
def c_Objects_frameobject_c_PyFrame_GetCode_L2382_fn : CFunc :=
  { name := "PyFrame_GetCode"
    pyFile := "Objects/frameobject.c"
    lineStart := 2382
    lineEnd := 2391
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "code" "_Py_NewRef" [(.call "_PyFrame_GetCode" [(.field (.var "frame") "f_frame")])])) (.ret (.var "code")))) }

def c_Objects_frameobject_c_PyFrame_GetCode_L2382_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetCode_L2382_fn [(.ptr o_frame)] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h).1] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h).2).1

theorem c_Objects_frameobject_c_PyFrame_GetCode_L2382_thm : c_Objects_frameobject_c_PyFrame_GetCode_L2382_spec := by unfold c_Objects_frameobject_c_PyFrame_GetCode_L2382_spec c_Objects_frameobject_c_PyFrame_GetCode_L2382_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2414-2418` (`PyFrame_GetLocals`). -/
def c_Objects_frameobject_c_PyFrame_GetLocals_L2414_fn : CFunc :=
  { name := "PyFrame_GetLocals"
    pyFile := "Objects/frameobject.c"
    lineStart := 2414
    lineEnd := 2418
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "frame_locals_get" [(.var "frame"), (.int 0)]))) }

def c_Objects_frameobject_c_PyFrame_GetLocals_L2414_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetLocals_L2414_fn [a_frame] h = (defaultCEnv "frame_locals_get" [a_frame, (.int 0)] h).1

theorem c_Objects_frameobject_c_PyFrame_GetLocals_L2414_thm : c_Objects_frameobject_c_PyFrame_GetLocals_L2414_spec := by unfold c_Objects_frameobject_c_PyFrame_GetLocals_L2414_spec c_Objects_frameobject_c_PyFrame_GetLocals_L2414_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2421-2425` (`PyFrame_GetGlobals`). -/
def c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_fn : CFunc :=
  { name := "PyFrame_GetGlobals"
    pyFile := "Objects/frameobject.c"
    lineStart := 2421
    lineEnd := 2425
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "frame_globals_get" [(.var "frame"), (.int 0)]))) }

def c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_fn [a_frame] h = (defaultCEnv "frame_globals_get" [a_frame, (.int 0)] h).1

theorem c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_thm : c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_spec := by unfold c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_spec c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1390-1403` (`builtin_hasattr_impl`). -/
def c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_fn : CFunc :=
  { name := "builtin_hasattr_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1390
    lineEnd := 1403
    params := ["module", "obj", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "obj"), (.var "name"), (.unop .addr (.var "v"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "__cwp_Py_False" [])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.call "__cwp_Py_True" []))))) }

def c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_fn [a_module, a_obj, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_fn [a_module, a_obj, a_name] h = (.bool false))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_obj, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_fn [a_module, a_obj, a_name] h = (.bool true)))

theorem c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_thm : c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_spec := by unfold c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_spec c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1424-1435` (`builtin_id_impl`). -/
def c_Python_bltinmodule_c_builtin_id_impl_L1424_fn : CFunc :=
  { name := "builtin_id_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1424
    lineEnd := 1435
    params := ["self", "v"]
    body := (.seq (.callAssign "id" "PyLong_FromVoidPtr" [(.var "v")]) (.seq (.ifElse (.binop .and (.var "id") (.binop .lt (.call "PySys_Audit" [(.str "builtins.id"), (.str "O"), (.var "id")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.ret (.int 0))) .nop) (.ret (.var "id")))) }

def c_Python_bltinmodule_c_builtin_id_impl_L1424_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_v : CVal),
    (((evalBinOp .and (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "builtins.id"), (.str "O"), (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).1] (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).2).1 (.int 0)))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_id_impl_L1424_fn [a_self, a_v] h = (.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "builtins.id"), (.str "O"), (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).1] (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).2).1 (.int 0)))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_id_impl_L1424_fn [a_self, a_v] h = (defaultCEnv "PyLong_FromVoidPtr" [a_v] h).1))

theorem c_Python_bltinmodule_c_builtin_id_impl_L1424_thm : c_Python_bltinmodule_c_builtin_id_impl_L1424_spec := by unfold c_Python_bltinmodule_c_builtin_id_impl_L1424_spec c_Python_bltinmodule_c_builtin_id_impl_L1424_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1685-1694` (`map_setstate`). -/
def c_Python_bltinmodule_c_map_setstate_L1685_fn : CFunc :=
  { name := "map_setstate"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1685
    lineEnd := 1694
    params := ["self", "state"]
    body := (.seq (.callAssign "strict" "PyObject_IsTrue" [(.var "state")]) (.seq (.ifElse (.binop .lt (.var "strict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "lz" (.var "self")) (.seq (.assignField (.var "lz") "strict" (.var "strict")) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Python_bltinmodule_c_map_setstate_L1685_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_state : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_state] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_map_setstate_L1685_fn [(.ptr o_self), a_state] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_state] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_map_setstate_L1685_fn [(.ptr o_self), a_state] h = (.opaque "Py_None" [])))

theorem c_Python_bltinmodule_c_map_setstate_L1685_thm : c_Python_bltinmodule_c_map_setstate_L1685_spec := by unfold c_Python_bltinmodule_c_map_setstate_L1685_spec c_Python_bltinmodule_c_map_setstate_L1685_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1816-1823` (`builtin_setattr_impl`). -/
def c_Python_bltinmodule_c_builtin_setattr_impl_L1816_fn : CFunc :=
  { name := "builtin_setattr_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1816
    lineEnd := 1823
    params := ["module", "obj", "name", "value"]
    body := (.seq (.ifElse (.binop .ne (.call "PyObject_SetAttr" [(.var "obj"), (.var "name"), (.var "value")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Python_bltinmodule_c_builtin_setattr_impl_L1816_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_name : CVal) (a_value : CVal),
    (((evalBinOp .ne (defaultCEnv "PyObject_SetAttr" [a_obj, a_name, a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_setattr_impl_L1816_fn [a_module, a_obj, a_name, a_value] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "PyObject_SetAttr" [a_obj, a_name, a_value] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_setattr_impl_L1816_fn [a_module, a_obj, a_name, a_value] h = (.opaque "Py_None" [])))

theorem c_Python_bltinmodule_c_builtin_setattr_impl_L1816_thm : c_Python_bltinmodule_c_builtin_setattr_impl_L1816_spec := by unfold c_Python_bltinmodule_c_builtin_setattr_impl_L1816_spec c_Python_bltinmodule_c_builtin_setattr_impl_L1816_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1839-1846` (`builtin_delattr_impl`). -/
def c_Python_bltinmodule_c_builtin_delattr_impl_L1839_fn : CFunc :=
  { name := "builtin_delattr_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1839
    lineEnd := 1846
    params := ["module", "obj", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PyObject_DelAttr" [(.var "obj"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Python_bltinmodule_c_builtin_delattr_impl_L1839_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_DelAttr" [a_obj, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_delattr_impl_L1839_fn [a_module, a_obj, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_DelAttr" [a_obj, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_delattr_impl_L1839_fn [a_module, a_obj, a_name] h = (.opaque "Py_None" [])))

theorem c_Python_bltinmodule_c_builtin_delattr_impl_L1839_thm : c_Python_bltinmodule_c_builtin_delattr_impl_L1839_spec := by unfold c_Python_bltinmodule_c_builtin_delattr_impl_L1839_spec c_Python_bltinmodule_c_builtin_delattr_impl_L1839_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1864-1873` (`builtin_hash`). -/
def c_Python_bltinmodule_c_builtin_hash_L1864_fn : CFunc :=
  { name := "builtin_hash"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1864
    lineEnd := 1873
    params := ["module", "obj"]
    body := (.seq (.callAssign "x" "PyObject_Hash" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "x") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "x")])))) }

def c_Python_bltinmodule_c_builtin_hash_L1864_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_obj] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_hash_L1864_fn [a_module, a_obj] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_obj] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_hash_L1864_fn [a_module, a_obj] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "PyObject_Hash" [a_obj] h).1] (defaultCEnv "PyObject_Hash" [a_obj] h).2).1))

theorem c_Python_bltinmodule_c_builtin_hash_L1864_thm : c_Python_bltinmodule_c_builtin_hash_L1864_spec := by unfold c_Python_bltinmodule_c_builtin_hash_L1864_spec c_Python_bltinmodule_c_builtin_hash_L1864_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1889-1893` (`builtin_hex`). -/
def c_Python_bltinmodule_c_builtin_hex_L1889_fn : CFunc :=
  { name := "builtin_hex"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1889
    lineEnd := 1893
    params := ["module", "integer"]
    body := (.ret (.call "PyNumber_ToBase" [(.var "integer"), (.int 16)])) }

def c_Python_bltinmodule_c_builtin_hex_L1889_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_integer : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_hex_L1889_fn [a_module, a_integer] h = (defaultCEnv "PyNumber_ToBase" [a_integer, (.int 16)] h).1

theorem c_Python_bltinmodule_c_builtin_hex_L1889_thm : c_Python_bltinmodule_c_builtin_hex_L1889_spec := by unfold c_Python_bltinmodule_c_builtin_hex_L1889_spec c_Python_bltinmodule_c_builtin_hex_L1889_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1936-1940` (`builtin_aiter`). -/
def c_Python_bltinmodule_c_builtin_aiter_L1936_fn : CFunc :=
  { name := "builtin_aiter"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1936
    lineEnd := 1940
    params := ["module", "async_iterable"]
    body := (.ret (.call "PyObject_GetAIter" [(.var "async_iterable")])) }

def c_Python_bltinmodule_c_builtin_aiter_L1936_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_async_iterable : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_aiter_L1936_fn [a_module, a_async_iterable] h = (defaultCEnv "PyObject_GetAIter" [a_async_iterable] h).1

theorem c_Python_bltinmodule_c_builtin_aiter_L1936_thm : c_Python_bltinmodule_c_builtin_aiter_L1936_spec := by unfold c_Python_bltinmodule_c_builtin_aiter_L1936_spec c_Python_bltinmodule_c_builtin_aiter_L1936_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1998-2009` (`builtin_len`). -/
def c_Python_bltinmodule_c_builtin_len_L1998_fn : CFunc :=
  { name := "builtin_len"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1998
    lineEnd := 2009
    params := ["module", "obj"]
    body := (.seq (.callAssign "res" "PyObject_Size" [(.var "obj")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "res")])))) }

def c_Python_bltinmodule_c_builtin_len_L1998_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_Size" [a_obj] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_len_L1998_fn [a_module, a_obj] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_Size" [a_obj] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_len_L1998_fn [a_module, a_obj] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "PyObject_Size" [a_obj] h).1] (defaultCEnv "PyObject_Size" [a_obj] h).2).1))

theorem c_Python_bltinmodule_c_builtin_len_L1998_thm : c_Python_bltinmodule_c_builtin_len_L1998_spec := by unfold c_Python_bltinmodule_c_builtin_len_L1998_spec c_Python_bltinmodule_c_builtin_len_L1998_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2165-2168` (`builtin_min`). -/
def c_Python_bltinmodule_c_builtin_min_L2165_fn : CFunc :=
  { name := "builtin_min"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2165
    lineEnd := 2168
    params := ["self", "args", "nargs", "kwnames"]
    body := (.ret (.call "min_max" [(.var "args"), (.var "nargs"), (.var "kwnames"), (.int 0)])) }

def c_Python_bltinmodule_c_builtin_min_L2165_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_min_L2165_fn [a_self, a_args, a_nargs, a_kwnames] h = (defaultCEnv "min_max" [a_args, a_nargs, a_kwnames, (.int 0)] h).1

theorem c_Python_bltinmodule_c_builtin_min_L2165_thm : c_Python_bltinmodule_c_builtin_min_L2165_spec := by unfold c_Python_bltinmodule_c_builtin_min_L2165_spec c_Python_bltinmodule_c_builtin_min_L2165_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2182-2185` (`builtin_max`). -/
def c_Python_bltinmodule_c_builtin_max_L2182_fn : CFunc :=
  { name := "builtin_max"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2182
    lineEnd := 2185
    params := ["self", "args", "nargs", "kwnames"]
    body := (.ret (.call "min_max" [(.var "args"), (.var "nargs"), (.var "kwnames"), (.int 4)])) }

def c_Python_bltinmodule_c_builtin_max_L2182_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_max_L2182_fn [a_self, a_args, a_nargs, a_kwnames] h = (defaultCEnv "min_max" [a_args, a_nargs, a_kwnames, (.int 4)] h).1

theorem c_Python_bltinmodule_c_builtin_max_L2182_thm : c_Python_bltinmodule_c_builtin_max_L2182_spec := by unfold c_Python_bltinmodule_c_builtin_max_L2182_spec c_Python_bltinmodule_c_builtin_max_L2182_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2210-2214` (`builtin_oct`). -/
def c_Python_bltinmodule_c_builtin_oct_L2210_fn : CFunc :=
  { name := "builtin_oct"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2210
    lineEnd := 2214
    params := ["module", "integer"]
    body := (.ret (.call "PyNumber_ToBase" [(.var "integer"), (.int 8)])) }

def c_Python_bltinmodule_c_builtin_oct_L2210_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_integer : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_oct_L2210_fn [a_module, a_integer] h = (defaultCEnv "PyNumber_ToBase" [a_integer, (.int 8)] h).1

theorem c_Python_bltinmodule_c_builtin_oct_L2210_thm : c_Python_bltinmodule_c_builtin_oct_L2210_spec := by unfold c_Python_bltinmodule_c_builtin_oct_L2210_spec c_Python_bltinmodule_c_builtin_oct_L2210_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2428-2432` (`PyFrame_GetBuiltins`). -/
def c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_fn : CFunc :=
  { name := "PyFrame_GetBuiltins"
    pyFile := "Objects/frameobject.c"
    lineStart := 2428
    lineEnd := 2432
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "frame_builtins_get" [(.var "frame"), (.int 0)]))) }

def c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_fn [a_frame] h = (defaultCEnv "frame_builtins_get" [a_frame, (.int 0)] h).1

theorem c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_thm : c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_spec := by unfold c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_spec c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_fn; c_wp

/-- Mirror of `Objects/frameobject.c:2447-2451` (`PyFrame_GetGenerator`). -/
def c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_fn : CFunc :=
  { name := "PyFrame_GetGenerator"
    pyFile := "Objects/frameobject.c"
    lineStart := 2447
    lineEnd := 2451
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "frame_generator_get" [(.var "frame"), (.int 0)]))) }

def c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_fn [a_frame] h = (defaultCEnv "frame_generator_get" [a_frame, (.int 0)] h).1

theorem c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_thm : c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_spec := by unfold c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_spec c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:368-372` (`builtin_abs`). -/
def c_Python_bltinmodule_c_builtin_abs_L368_fn : CFunc :=
  { name := "builtin_abs"
    pyFile := "Python/bltinmodule.c"
    lineStart := 368
    lineEnd := 372
    params := ["module", "number"]
    body := (.ret (.call "PyNumber_Absolute" [(.var "number")])) }

def c_Python_bltinmodule_c_builtin_abs_L368_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_number : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_abs_L368_fn [a_module, a_number] h = (defaultCEnv "PyNumber_Absolute" [a_number] h).1

theorem c_Python_bltinmodule_c_builtin_abs_L368_thm : c_Python_bltinmodule_c_builtin_abs_L368_spec := by unfold c_Python_bltinmodule_c_builtin_abs_L368_spec c_Python_bltinmodule_c_builtin_abs_L368_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:487-491` (`builtin_ascii`). -/
def c_Python_bltinmodule_c_builtin_ascii_L487_fn : CFunc :=
  { name := "builtin_ascii"
    pyFile := "Python/bltinmodule.c"
    lineStart := 487
    lineEnd := 491
    params := ["module", "obj"]
    body := (.ret (.call "PyObject_ASCII" [(.var "obj")])) }

def c_Python_bltinmodule_c_builtin_ascii_L487_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_ascii_L487_fn [a_module, a_obj] h = (defaultCEnv "PyObject_ASCII" [a_obj] h).1

theorem c_Python_bltinmodule_c_builtin_ascii_L487_thm : c_Python_bltinmodule_c_builtin_ascii_L487_spec := by unfold c_Python_bltinmodule_c_builtin_ascii_L487_spec c_Python_bltinmodule_c_builtin_ascii_L487_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:507-511` (`builtin_bin`). -/
def c_Python_bltinmodule_c_builtin_bin_L507_fn : CFunc :=
  { name := "builtin_bin"
    pyFile := "Python/bltinmodule.c"
    lineStart := 507
    lineEnd := 511
    params := ["module", "integer"]
    body := (.ret (.call "PyNumber_ToBase" [(.var "integer"), (.int 2)])) }

def c_Python_bltinmodule_c_builtin_bin_L507_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_integer : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_bin_L507_fn [a_module, a_integer] h = (defaultCEnv "PyNumber_ToBase" [a_integer, (.int 2)] h).1

theorem c_Python_bltinmodule_c_builtin_bin_L507_thm : c_Python_bltinmodule_c_builtin_bin_L507_spec := by unfold c_Python_bltinmodule_c_builtin_bin_L507_spec c_Python_bltinmodule_c_builtin_bin_L507_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:527-531` (`builtin_callable`). -/
def c_Python_bltinmodule_c_builtin_callable_L527_fn : CFunc :=
  { name := "builtin_callable"
    pyFile := "Python/bltinmodule.c"
    lineStart := 527
    lineEnd := 531
    params := ["module", "obj"]
    body := (.ret (.call "PyBool_FromLong" [(.call "PyCallable_Check" [(.var "obj")])])) }

def c_Python_bltinmodule_c_builtin_callable_L527_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_callable_L527_fn [a_module, a_obj] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "PyCallable_Check" [a_obj] h).1] (defaultCEnv "PyCallable_Check" [a_obj] h).2).1

theorem c_Python_bltinmodule_c_builtin_callable_L527_thm : c_Python_bltinmodule_c_builtin_callable_L527_spec := by unfold c_Python_bltinmodule_c_builtin_callable_L527_spec c_Python_bltinmodule_c_builtin_callable_L527_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:534-549` (`builtin_breakpoint`). -/
def c_Python_bltinmodule_c_builtin_breakpoint_L534_fn : CFunc :=
  { name := "builtin_breakpoint"
    pyFile := "Python/bltinmodule.c"
    lineStart := 534
    lineEnd := 549
    params := ["self", "args", "nargs", "keywords"]
    body := (.seq (.callAssign "hook" "PySys_GetAttrString" [(.str "breakpointhook")]) (.seq (.ifElse (.binop .eq (.var "hook") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "builtins.breakpoint"), (.str "O"), (.var "hook")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "hook")])) (.ret (.int 0))) .nop) (.seq (.callAssign "retval" "PyObject_Vectorcall" [(.var "hook"), (.var "args"), (.var "nargs"), (.var "keywords")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "hook")])) (.ret (.var "retval"))))))) }

def c_Python_bltinmodule_c_builtin_breakpoint_L534_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargs : CVal) (a_keywords : CVal),
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_breakpoint_L534_fn [a_self, a_args, a_nargs, a_keywords] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "builtins.breakpoint"), (.str "O"), (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1] (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_breakpoint_L534_fn [a_self, a_args, a_nargs, a_keywords] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "builtins.breakpoint"), (.str "O"), (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1] (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_breakpoint_L534_fn [a_self, a_args, a_nargs, a_keywords] h = (defaultCEnv "PyObject_Vectorcall" [(defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1, a_args, a_nargs, a_keywords] (defaultCEnv "PySys_Audit" [(.str "builtins.breakpoint"), (.str "O"), (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).1] (defaultCEnv "PySys_GetAttrString" [(.str "breakpointhook")] h).2).2).1))

theorem c_Python_bltinmodule_c_builtin_breakpoint_L534_thm : c_Python_bltinmodule_c_builtin_breakpoint_L534_spec := by unfold c_Python_bltinmodule_c_builtin_breakpoint_L534_spec c_Python_bltinmodule_c_builtin_breakpoint_L534_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:688-692` (`filter_reduce`). -/
def c_Python_bltinmodule_c_filter_reduce_L688_fn : CFunc :=
  { name := "filter_reduce"
    pyFile := "Python/bltinmodule.c"
    lineStart := 688
    lineEnd := 692
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "lz" (.var "self")) (.ret (.call "Py_BuildValue" [(.str "O(OO)"), (.call "__cwp_Py_TYPE" [(.var "lz")]), (.field (.var "lz") "func"), (.field (.var "lz") "it")]))) }

def c_Python_bltinmodule_c_filter_reduce_L688_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Python_bltinmodule_c_filter_reduce_L688_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(OO)"), (h.fields o_self "__type__"), (h.fields o_self "func"), (h.fields o_self "it")] h).1

theorem c_Python_bltinmodule_c_filter_reduce_L688_thm : c_Python_bltinmodule_c_filter_reduce_L688_spec := by unfold c_Python_bltinmodule_c_filter_reduce_L688_spec c_Python_bltinmodule_c_filter_reduce_L688_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:773-777` (`builtin_format_impl`). -/
def c_Python_bltinmodule_c_builtin_format_impl_L773_fn : CFunc :=
  { name := "builtin_format_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 773
    lineEnd := 777
    params := ["module", "value", "format_spec"]
    body := (.ret (.call "PyObject_Format" [(.var "value"), (.var "format_spec")])) }

def c_Python_bltinmodule_c_builtin_format_impl_L773_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_value : CVal) (a_format_spec : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_format_impl_L773_fn [a_module, a_value, a_format_spec] h = (defaultCEnv "PyObject_Format" [a_value, a_format_spec] h).1

theorem c_Python_bltinmodule_c_builtin_format_impl_L773_thm : c_Python_bltinmodule_c_builtin_format_impl_L773_spec := by unfold c_Python_bltinmodule_c_builtin_format_impl_L773_spec c_Python_bltinmodule_c_builtin_format_impl_L773_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-frameobject-c-frame-lineno-get-impl-L1025"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_lineno_get_impl"]
    statement := "frame_lineno_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1025-1033"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_lineno_get_impl_L1025_spec
    thm := some ``c_Objects_frameobject_c_frame_lineno_get_impl_L1025_thm },
  { id := "c-wp-Objects-frameobject-c-frame-lasti-get-impl-L1044"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_lasti_get_impl"]
    statement := "frame_lasti_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1044-1052"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_lasti_get_impl_L1044_spec
    thm := some ``c_Objects_frameobject_c_frame_lasti_get_impl_L1044_thm },
  { id := "c-wp-Objects-frameobject-c-frame-code-get-impl-L1100"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_code_get_impl"]
    statement := "frame_code_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1100-1107"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_code_get_impl_L1100_spec
    thm := some ``c_Objects_frameobject_c_frame_code_get_impl_L1100_thm },
  { id := "c-wp-Objects-frameobject-c-frame-back-get-impl-L1116"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_back_get_impl"]
    statement := "frame_back_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1116-1124"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_back_get_impl_L1116_spec
    thm := some ``c_Objects_frameobject_c_frame_back_get_impl_L1116_thm },
  { id := "c-wp-Objects-frameobject-c-frame-trace-get-impl-L1855"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_trace_get_impl"]
    statement := "frame_trace_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1855-1863"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_trace_get_impl_L1855_spec
    thm := some ``c_Objects_frameobject_c_frame_trace_get_impl_L1855_thm },
  { id := "c-wp-Objects-frameobject-c-frame-sizeof-impl-L2035"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame___sizeof___impl"]
    statement := "frame___sizeof___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2035-2043"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame___sizeof___impl_L2035_spec
    thm := some ``c_Objects_frameobject_c_frame___sizeof___impl_L2035_thm },
  { id := "c-wp-Objects-frameobject-c-init-frame-L2103"
    pyFile := "Objects/frameobject.c"
    pyFns := ["init_frame"]
    statement := "init_frame satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/frameobject.c:2103-2109"
    status := .proven
    prop := ``c_Objects_frameobject_c_init_frame_L2103_spec
    thm := some ``c_Objects_frameobject_c_init_frame_L2103_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetVarString-L2336"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetVarString"]
    statement := "PyFrame_GetVarString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:2336-2345"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetVarString_L2336_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetVarString_L2336_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-FastToLocalsWithError-L2349"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_FastToLocalsWithError"]
    statement := "PyFrame_FastToLocalsWithError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2349-2354"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-FastToLocals-L2357"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_FastToLocals"]
    statement := "PyFrame_FastToLocals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2357-2362"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_FastToLocals_L2357_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-LocalsToFast-L2365"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_LocalsToFast"]
    statement := "PyFrame_LocalsToFast satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2365-2370"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_LocalsToFast_L2365_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetCode-L2382"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetCode"]
    statement := "PyFrame_GetCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2382-2391"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetCode_L2382_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetCode_L2382_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetLocals-L2414"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetLocals"]
    statement := "PyFrame_GetLocals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2414-2418"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetLocals_L2414_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetLocals_L2414_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetGlobals-L2421"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetGlobals"]
    statement := "PyFrame_GetGlobals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2421-2425"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetGlobals_L2421_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-hasattr-impl-L1390"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_hasattr_impl"]
    statement := "builtin_hasattr_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/bltinmodule.c:1390-1403"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_spec
    thm := some ``c_Python_bltinmodule_c_builtin_hasattr_impl_L1390_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-id-impl-L1424"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_id_impl"]
    statement := "builtin_id_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1424-1435"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_id_impl_L1424_spec
    thm := some ``c_Python_bltinmodule_c_builtin_id_impl_L1424_thm },
  { id := "c-wp-Python-bltinmodule-c-map-setstate-L1685"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["map_setstate"]
    statement := "map_setstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1685-1694"
    status := .proven
    prop := ``c_Python_bltinmodule_c_map_setstate_L1685_spec
    thm := some ``c_Python_bltinmodule_c_map_setstate_L1685_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-setattr-impl-L1816"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_setattr_impl"]
    statement := "builtin_setattr_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1816-1823"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_setattr_impl_L1816_spec
    thm := some ``c_Python_bltinmodule_c_builtin_setattr_impl_L1816_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-delattr-impl-L1839"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_delattr_impl"]
    statement := "builtin_delattr_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1839-1846"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_delattr_impl_L1839_spec
    thm := some ``c_Python_bltinmodule_c_builtin_delattr_impl_L1839_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-hash-L1864"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_hash"]
    statement := "builtin_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1864-1873"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_hash_L1864_spec
    thm := some ``c_Python_bltinmodule_c_builtin_hash_L1864_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-hex-L1889"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_hex"]
    statement := "builtin_hex satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:1889-1893"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_hex_L1889_spec
    thm := some ``c_Python_bltinmodule_c_builtin_hex_L1889_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-aiter-L1936"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_aiter"]
    statement := "builtin_aiter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:1936-1940"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_aiter_L1936_spec
    thm := some ``c_Python_bltinmodule_c_builtin_aiter_L1936_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-len-L1998"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_len"]
    statement := "builtin_len satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:1998-2009"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_len_L1998_spec
    thm := some ``c_Python_bltinmodule_c_builtin_len_L1998_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-min-L2165"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_min"]
    statement := "builtin_min satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2165-2168"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_min_L2165_spec
    thm := some ``c_Python_bltinmodule_c_builtin_min_L2165_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-max-L2182"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_max"]
    statement := "builtin_max satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2182-2185"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_max_L2182_spec
    thm := some ``c_Python_bltinmodule_c_builtin_max_L2182_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-oct-L2210"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_oct"]
    statement := "builtin_oct satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2210-2214"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_oct_L2210_spec
    thm := some ``c_Python_bltinmodule_c_builtin_oct_L2210_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetBuiltins-L2428"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetBuiltins"]
    statement := "PyFrame_GetBuiltins satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2428-2432"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetBuiltins_L2428_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetGenerator-L2447"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetGenerator"]
    statement := "PyFrame_GetGenerator satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2447-2451"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetGenerator_L2447_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-abs-L368"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_abs"]
    statement := "builtin_abs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:368-372"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_abs_L368_spec
    thm := some ``c_Python_bltinmodule_c_builtin_abs_L368_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-ascii-L487"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_ascii"]
    statement := "builtin_ascii satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:487-491"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_ascii_L487_spec
    thm := some ``c_Python_bltinmodule_c_builtin_ascii_L487_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-bin-L507"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_bin"]
    statement := "builtin_bin satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:507-511"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_bin_L507_spec
    thm := some ``c_Python_bltinmodule_c_builtin_bin_L507_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-callable-L527"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_callable"]
    statement := "builtin_callable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:527-531"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_callable_L527_spec
    thm := some ``c_Python_bltinmodule_c_builtin_callable_L527_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-breakpoint-L534"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_breakpoint"]
    statement := "builtin_breakpoint satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/bltinmodule.c:534-549"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_breakpoint_L534_spec
    thm := some ``c_Python_bltinmodule_c_builtin_breakpoint_L534_thm },
  { id := "c-wp-Python-bltinmodule-c-filter-reduce-L688"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["filter_reduce"]
    statement := "filter_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:688-692"
    status := .proven
    prop := ``c_Python_bltinmodule_c_filter_reduce_L688_spec
    thm := some ``c_Python_bltinmodule_c_filter_reduce_L688_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-format-impl-L773"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_format_impl"]
    statement := "builtin_format_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:773-777"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_format_impl_L773_spec
    thm := some ``c_Python_bltinmodule_c_builtin_format_impl_L773_thm }
]

end PyLean.CWP.CWave9b
