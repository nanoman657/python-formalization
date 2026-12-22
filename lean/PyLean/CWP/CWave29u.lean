import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29u

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/frameobject.c:794-844` (`framelocalsproxy_pop`). -/
def c_Objects_frameobject_c_framelocalsproxy_pop_L794_fn : CFunc :=
  { name := "framelocalsproxy_pop"
    pyFile := "Objects/frameobject.c"
    lineStart := 794
    lineEnd := 844
    params := ["self", "args", "nargs"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 1) (.var "nargs")) (.binop .le (.var "nargs") (.int 2))) (.call "_PyArg_CheckPositional" [(.str "pop"), (.var "nargs"), (.int 1), (.int 2)]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "key" (.index (.var "args") (.int 0))) (.seq (.assignLocal "default_value" (.int 0)) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 2)) (.assignLocal "default_value" (.index (.var "args") (.int 1))) .nop) (.seq (.assignLocal "frame" (.field (.var "self") "frame")) (.seq (.callAssign "i" "framelocalsproxy_getkeyindex" [(.var "frame"), (.var "key"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "i") (.unop .neg (.int 2))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ge (.var "i") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot remove local variables from FrameLocalsProxy")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "frame") "f_extra_locals") (.int 0)) (.ifElse (.binop .ne (.var "default_value") (.int 0)) (.ret (.call "_Py_XNewRef" [(.var "default_value")])) (.seq (.exprStmt (.call "_PyErr_SetKeyError" [(.var "key")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Pop" [(.field (.var "frame") "f_extra_locals"), (.var "key"), (.unop .addr (.var "result"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ifElse (.binop .ne (.var "default_value") (.int 0)) (.ret (.call "_Py_XNewRef" [(.var "default_value")])) (.seq (.exprStmt (.call "_PyErr_SetKeyError" [(.var "key")])) (.ret (.int 0)))) .nop) (.ret (.var "result")))))))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_pop_L794_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_args : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "pop"), a_nargs, (CVal.int 1), (CVal.int 2)] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_pop_L794_fn [(CVal.ptr o_self), (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "pop"), a_nargs, (CVal.int 1), (CVal.int 2)] h; let s_2 := defaultCEnv "framelocalsproxy_getkeyindex" [(s_1.2.fields o_self "frame"), (s_1.2.arr o_args 0), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 2))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_pop_L794_fn [(CVal.ptr o_self), (CVal.ptr o_args), a_nargs] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_framelocalsproxy_pop_L794_thm : c_Objects_frameobject_c_framelocalsproxy_pop_L794_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_pop_L794_spec c_Objects_frameobject_c_framelocalsproxy_pop_L794_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:973-994` (`frame_locals_get_impl`). -/
def c_Objects_frameobject_c_frame_locals_get_impl_L973_fn : CFunc :=
  { name := "frame_locals_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 973
    lineEnd := 994
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "co" "_PyFrame_GetCode" [(.field (.var "self") "f_frame")]) (.seq (.ifElse (.binop .and (.unop .not (.binop .band (.field (.var "co") "co_flags") (.int 1))) (.unop .not (.call "_PyFrame_HasHiddenLocals" [(.field (.var "self") "f_frame")]))) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "f_frame") "f_locals") (.int 0)) (.seq (.assignField (.field (.var "self") "f_frame") "f_locals" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.field (.var "self") "f_frame") "f_locals") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.ret (.call "_Py_NewRef" [(.field (.field (.var "self") "f_frame") "f_locals")]))) .nop) (.ret (.call "_PyFrameLocalsProxy_New" [(.var "self")]))))) }

def c_Objects_frameobject_c_frame_locals_get_impl_L973_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(s_1.2.fields o_self "f_frame")] s_1.2; let s_3 := defaultCEnv "_PyFrameLocalsProxy_New" [(CVal.ptr o_self)] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_locals_get_impl_L973_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_self "f_frame")] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(s_1.2.fields o_self "f_frame")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(fieldVal s_2.2 (s_2.2.fields o_self "f_frame") "f_locals")] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 (s_2.2.fields o_self "f_frame") "f_locals") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_locals_get_impl_L973_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_frameobject_c_frame_locals_get_impl_L973_thm : c_Objects_frameobject_c_frame_locals_get_impl_L973_spec := by unfold c_Objects_frameobject_c_frame_locals_get_impl_L973_spec c_Objects_frameobject_c_frame_locals_get_impl_L973_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:997-1014` (`PyFrame_GetLineNumber`). -/
def c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_fn : CFunc :=
  { name := "PyFrame_GetLineNumber"
    pyFile := "Objects/frameobject.c"
    lineStart := 997
    lineEnd := 1014
    params := ["f"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "f") "f_lineno") (.unop .neg (.int 1))) (.seq (.assignField (.var "f") "f_lineno" (.call "PyUnstable_InterpreterFrame_GetLine" [(.field (.var "f") "f_frame")])) (.ifElse (.binop .lt (.field (.var "f") "f_lineno") (.int 0)) (.seq (.assignField (.var "f") "f_lineno" (.int 0)) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "f") "f_lineno") (.int 0)) (.ret (.field (.var "f") "f_lineno")) .nop) (.ret (.call "PyUnstable_InterpreterFrame_GetLine" [(.field (.var "f") "f_frame")]))))) }

def c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_spec : Prop :=
  ∀ (h : CHeap) (o_f : Nat),
    (((evalBinOp .eq (h.fields o_f "f_lineno") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (h.fields o_f "f_lineno") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_fn [(CVal.ptr o_f)] h = (h.fields o_f "f_lineno"))) ∧
    (let s_1 := defaultCEnv "PyUnstable_InterpreterFrame_GetLine" [(h.fields o_f "f_frame")] h; (((evalBinOp .eq (h.fields o_f "f_lineno") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (h.fields o_f "f_lineno") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_fn [(CVal.ptr o_f)] h = s_1.1)))

theorem c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_thm : c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_spec := by unfold c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_spec c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:1148-1167` (`frame_trace_opcodes_set_impl`). -/
def c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn : CFunc :=
  { name := "frame_trace_opcodes_set_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1148
    lineEnd := 1167
    params := ["self", "value"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "value"), (.unop .addr (.var "PyBool_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "attribute value type must be bool")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.bool true))) (.seq (.assignField (.var "self") "f_trace_opcodes" (.int 1)) (.ifElse (.field (.var "self") "f_trace") (.ret (.call "_PyEval_SetOpcodeTrace" [(.var "self"), (.int 1)])) .nop)) (.seq (.assignField (.var "self") "f_trace_opcodes" (.int 0)) (.ret (.call "_PyEval_SetOpcodeTrace" [(.var "self"), (.int 0)])))) (.ret (.int 0)))) }

def c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_value, (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_value, (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_value (evalUnOp .addr (CVal.bool true)))).truthy = true → (((s_1.2.setField o_self "f_trace_opcodes" (CVal.int 1)).fields o_self "f_trace")).truthy = false → ((callCFuncHeap c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn [(CVal.ptr o_self), a_value] h).fields o_self "f_trace_opcodes" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "f_trace_opcodes" → (callCFuncHeap c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn [(CVal.ptr o_self), a_value] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_thm : c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_spec := by unfold c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_spec c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2133-2169` (`PyFrame_New`). -/
def c_Objects_frameobject_c_PyFrame_New_L2133_fn : CFunc :=
  { name := "PyFrame_New"
    pyFile := "Objects/frameobject.c"
    lineStart := 2133
    lineEnd := 2169
    params := ["tstate", "code", "globals", "locals"]
    body := (.seq (.callAssign "builtins" "_PyDict_LoadBuiltinsFromGlobals" [(.var "globals")]) (.seq (.ifElse (.binop .eq (.var "builtins") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "desc" (.opaque "init_list" [(.var "globals"), (.var "builtins"), (.field (.var "code") "co_name"), (.field (.var "code") "co_name")])) (.seq (.callAssign "func" "_PyFunction_FromConstructor" [(.unop .addr (.var "desc"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "builtins")])) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "f" "_PyFrame_New_NoTrack" [(.var "code")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "init_frame" [(.var "tstate"), (.field (.var "f") "_f_frame_data"), (.var "func"), (.var "locals")])) (.seq (.assignField (.var "f") "f_frame" (.field (.var "f") "_f_frame_data")) (.seq (.assignField (.field (.var "f") "f_frame") "owner" (.int 2)) (.seq (.assignField (.field (.var "f") "f_frame") "instr_ptr" (.binop .add (.binop .add (.field (.var "code") "co_code_adaptive") (.field (.var "code") "_co_firsttraceable")) (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/frameobject.c"), (.int 2167), (.var "f")])) (.ret (.var "f"))))))))))))))))) }

def c_Objects_frameobject_c_PyFrame_New_L2133_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_code : Nat) (a_globals : CVal) (a_locals : CVal),
    (let s_1 := defaultCEnv "_PyDict_LoadBuiltinsFromGlobals" [a_globals] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_New_L2133_fn [a_tstate, (CVal.ptr o_code), a_globals, a_locals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyDict_LoadBuiltinsFromGlobals" [a_globals] h; let s_2 := defaultCEnv "_PyFunction_FromConstructor" [(evalUnOp .addr (CVal.opaque "init_list" [a_globals, s_1.1, (s_1.2.fields o_code "co_name"), (s_1.2.fields o_code "co_name")]))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_New_L2133_fn [a_tstate, (CVal.ptr o_code), a_globals, a_locals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyDict_LoadBuiltinsFromGlobals" [a_globals] h; let s_2 := defaultCEnv "_PyFunction_FromConstructor" [(evalUnOp .addr (CVal.opaque "init_list" [a_globals, s_1.1, (s_1.2.fields o_code "co_name"), (s_1.2.fields o_code "co_name")]))] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyFrame_New_NoTrack" [(CVal.ptr o_code)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_New_L2133_fn [a_tstate, (CVal.ptr o_code), a_globals, a_locals] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_PyFrame_New_L2133_thm : c_Objects_frameobject_c_PyFrame_New_L2133_spec := by unfold c_Objects_frameobject_c_PyFrame_New_L2133_spec c_Objects_frameobject_c_PyFrame_New_L2133_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2201-2246` (`frame_get_var`). -/
def c_Objects_frameobject_c_frame_get_var_L2201_fn : CFunc :=
  { name := "frame_get_var"
    pyFile := "Objects/frameobject.c"
    lineStart := 2201
    lineEnd := 2246
    params := ["frame", "co", "i", "pvalue"]
    body := (.seq (.callAssign "kind" "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.seq (.ifElse (.binop .and (.binop .band (.var "kind") (.int 128)) (.unop .not (.binop .band (.field (.var "co") "co_flags") (.int 1)))) (.ret (.int 0)) .nop) (.seq (.assignLocal "value" (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "frame") "stackpointer") (.int 0)) (.binop .gt (.field (.var "frame") "stackpointer") (.binop .add (.field (.var "frame") "localsplus") (.var "i")))) (.seq (.callAssign "value" "PyStackRef_AsPyObjectBorrow" [(.index (.field (.var "frame") "localsplus") (.var "i"))]) (.ifElse (.binop .band (.var "kind") (.int 128)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "value" "PyCell_GetRef" [(.var "value")])) (.ifElse (.binop .band (.var "kind") (.int 64)) (.ifElse (.binop .ne (.var "value") (.int 0)) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "value"), (.unop .addr (.var "PyCell_Type"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "value" "PyCell_GetRef" [(.var "value")])) (.exprStmt (.call "Py_INCREF" [(.var "value")]))) .nop) (.exprStmt (.call "Py_XINCREF" [(.var "value")]))))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 1))))))) }

def c_Objects_frameobject_c_frame_get_var_L2201_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat) (o_co : Nat) (i_i : Int) (a_pvalue : CVal),
    (let s_1 := defaultCEnv "_PyLocals_GetKind" [(h.fields o_co "co_localspluskinds"), (CVal.int i_i)] h; (((evalBinOp .and (evalBinOp .band s_1.1 (CVal.int 128)) (evalUnOp .not (evalBinOp .band (s_1.2.fields o_co "co_flags") (CVal.int 1))))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_get_var_L2201_fn [(CVal.ptr o_frame), (CVal.ptr o_co), (CVal.int i_i), a_pvalue] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLocals_GetKind" [(h.fields o_co "co_localspluskinds"), (CVal.int i_i)] h; (((evalBinOp .and (evalBinOp .band s_1.1 (CVal.int 128)) (evalUnOp .not (evalBinOp .band (s_1.2.fields o_co "co_flags") (CVal.int 1))))).truthy = false → ((evalBinOp .or (evalBinOp .eq (s_1.2.fields o_frame "stackpointer") (CVal.int 0)) (evalBinOp .gt (s_1.2.fields o_frame "stackpointer") (evalBinOp .add (s_1.2.fields o_frame "localsplus") (CVal.int i_i))))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_get_var_L2201_fn [(CVal.ptr o_frame), (CVal.ptr o_co), (CVal.int i_i), a_pvalue] h = (CVal.int 1))))

theorem c_Objects_frameobject_c_frame_get_var_L2201_thm : c_Objects_frameobject_c_frame_get_var_L2201_spec := by unfold c_Objects_frameobject_c_frame_get_var_L2201_spec c_Objects_frameobject_c_frame_get_var_L2201_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:539-583` (`func_get_annotation_dict`). -/
def c_Objects_funcobject_c_func_get_annotation_dict_L539_fn (fuel : Nat) : CFunc :=
  { name := "func_get_annotation_dict"
    pyFile := "Objects/funcobject.c"
    lineStart := 539
    lineEnd := 583
    params := ["op"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "op") "func_annotations") (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "op") "func_annotate") (.int 0)) (.unop .not (.call "PyCallable_Check" [(.field (.var "op") "func_annotate")]))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "one" "_PyLong_GetOne" []) (.seq (.callAssign "ann_dict" "PyObject_CallOneArg" [(.field (.var "op") "func_annotate"), (.var "one")]) (.seq (.ifElse (.binop .eq (.var "ann_dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "ann_dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "__annotate__() must return a dict, not %T"), (.var "ann_dict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ann_dict")])) (.ret (.int 0)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "op") "func_annotations"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "ann_dict")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.var "ann_dict")))))))) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "op") "func_annotations"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.assignLocal "ann_tuple" (.field (.var "op") "func_annotations")) (.seq (.callAssign "ann_dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "ann_dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyTuple_GET_SIZE" [(.var "ann_tuple")])) (.seq (.seq (.callAssign "err" "PyDict_SetItem" [(.var "ann_dict"), (.index (.field (.var "ann_tuple") "ob_item") (.var "i")), (.index (.field (.var "ann_tuple") "ob_item") (.binop .add (.var "i") (.int 1)))]) (.ifElse (.binop .lt (.var "err") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ann_dict")])) (.ret (.int 0))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 2)))))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "op") "func_annotations"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "ann_dict")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.field (.var "op") "func_annotations"))))) }

def c_Objects_funcobject_c_func_get_annotation_dict_L539_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyCallable_Check" [(h.fields o_op "func_annotate")] h; (((evalBinOp .eq (h.fields o_op "func_annotations") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.fields o_op "func_annotate") (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → (callCFuncRet (c_Objects_funcobject_c_func_get_annotation_dict_L539_fn (fuel + 2)) [(CVal.ptr o_op)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_op "func_annotations"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; (((evalBinOp .eq (h.fields o_op "func_annotations") (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_funcobject_c_func_get_annotation_dict_L539_fn (fuel + 2)) [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_func_get_annotation_dict_L539_thm : c_Objects_funcobject_c_func_get_annotation_dict_L539_spec := by unfold c_Objects_funcobject_c_func_get_annotation_dict_L539_spec c_Objects_funcobject_c_func_get_annotation_dict_L539_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:655-706` (`func_set_code`). -/
def c_Objects_funcobject_c_func_set_code_L655_fn : CFunc :=
  { name := "func_set_code"
    pyFile := "Objects/funcobject.c"
    lineStart := 655
    lineEnd := 706
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "value"), (.unop .addr (.var "PyCode_Type"))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__code__ must be set to a code object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__setattr__"), (.str "OsO"), (.var "op"), (.str "__code__"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "nfree" (.field (.var "value") "co_nfreevars")) (.seq (.assignLocal "nclosure" (.ite (.binop .eq (.field (.var "op") "func_closure") (.int 0)) (.int 0) (.call "PyTuple_GET_SIZE" [(.field (.var "op") "func_closure")]))) (.seq (.ifElse (.binop .ne (.var "nclosure") (.var "nfree")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%U() requires a code object with %zd free vars, not %d"), (.field (.var "op") "func_name"), (.var "nclosure"), (.var "nfree")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "func_code" "PyFunction_GET_CODE" [(.var "op")]) (.seq (.assignLocal "old_flags" (.field (.var "func_code") "co_flags")) (.seq (.assignLocal "new_flags" (.field (.var "value") "co_flags")) (.seq (.assignLocal "mask" (.binop .bor (.binop .bor (.int 32) (.int 128)) (.int 512))) (.seq (.ifElse (.binop .ne (.binop .band (.var "old_flags") (.var "mask")) (.binop .band (.var "new_flags") (.var "mask"))) (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "Assigning a code object of non-matching type is deprecated (e.g., from a generat"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.exprStmt (.call "handle_func_event" [(.int 2), (.var "op"), (.var "value")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "op")])) (.seq (.assignLocal "old_code" (.field (.var "op") "func_code")) (.seq (.assignField (.var "op") "func_code" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_code")])) (.ret (.int 0))))))))))))))))))))) }

def c_Objects_funcobject_c_func_set_code_L655_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_value : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_value) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_code_L655_fn [(CVal.ptr o_self), (CVal.ptr o_value), a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_code_L655_fn [(CVal.ptr o_self), (CVal.ptr o_value), a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "object.__setattr__"), (CVal.str "OsO"), (CVal.ptr o_self), (CVal.str "__code__"), (CVal.ptr o_value)] s_1.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_value) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_set_code_L655_fn [(CVal.ptr o_self), (CVal.ptr o_value), a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_func_set_code_L655_thm : c_Objects_funcobject_c_func_set_code_L655_spec := by unfold c_Objects_funcobject_c_func_set_code_L655_spec c_Objects_funcobject_c_func_set_code_L655_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:827-858` (`func_set_defaults`). -/
def c_Objects_funcobject_c_func_set_defaults_L827_fn : CFunc :=
  { name := "func_set_defaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 827
    lineEnd := 858
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "value" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__defaults__ must be set to a tuple object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "value") (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__setattr__"), (.str "OsO"), (.var "op"), (.str "__defaults__"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__delattr__"), (.str "Os"), (.var "op"), (.str "__defaults__")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.exprStmt (.call "handle_func_event" [(.int 3), (.var "op"), (.var "value")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "op")])) (.seq (.assignLocal "old_defaults" (.field (.var "op") "func_defaults")) (.seq (.assignField (.var "op") "func_defaults" (.call "_Py_XNewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_defaults")])) (.ret (.int 0)))))))))))))) }

def c_Objects_funcobject_c_func_set_defaults_L827_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_defaults_L827_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_defaults_L827_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_defaults_L827_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_defaults_L827_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_func_set_defaults_L827_thm : c_Objects_funcobject_c_func_set_defaults_L827_spec := by unfold c_Objects_funcobject_c_func_set_defaults_L827_spec c_Objects_funcobject_c_func_set_defaults_L827_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:875-906` (`func_set_kwdefaults`). -/
def c_Objects_funcobject_c_func_set_kwdefaults_L875_fn : CFunc :=
  { name := "func_set_kwdefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 875
    lineEnd := 906
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "value" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__kwdefaults__ must be set to a dict object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "value") (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__setattr__"), (.str "OsO"), (.var "op"), (.str "__kwdefaults__"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__delattr__"), (.str "Os"), (.var "op"), (.str "__kwdefaults__")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.exprStmt (.call "handle_func_event" [(.int 4), (.var "op"), (.var "value")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "op")])) (.seq (.assignLocal "old_kwdefaults" (.field (.var "op") "func_kwdefaults")) (.seq (.assignField (.var "op") "func_kwdefaults" (.call "_Py_XNewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_kwdefaults")])) (.ret (.int 0)))))))))))))) }

def c_Objects_funcobject_c_func_set_kwdefaults_L875_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_kwdefaults_L875_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_kwdefaults_L875_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_kwdefaults_L875_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_kwdefaults_L875_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_func_set_kwdefaults_L875_thm : c_Objects_funcobject_c_func_set_kwdefaults_L875_spec := by unfold c_Objects_funcobject_c_func_set_kwdefaults_L875_spec c_Objects_funcobject_c_func_set_kwdefaults_L875_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1105-1181` (`func_new_impl`). -/
def c_Objects_funcobject_c_func_new_impl_L1105_fn (fuel : Nat) : CFunc :=
  { name := "func_new_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 1105
    lineEnd := 1181
    params := ["type", "code", "globals", "name", "defaults", "closure", "kwdefaults"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "name") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "arg 3 (name) must be None or string")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "defaults") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "defaults")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "arg 4 (defaults) must be None or tuple")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "closure")]), (.binop .shl (.int 1) (.int 26))])) (.ifElse (.binop .and (.field (.var "code") "co_nfreevars") (.binop .eq (.var "closure") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "arg 5 (closure) must be tuple")])) (.ret (.int 0))) (.ifElse (.binop .ne (.var "closure") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "arg 5 (closure) must be None or tuple")])) (.ret (.int 0))) .nop)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwdefaults") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "kwdefaults")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "arg 6 (kwdefaults) must be None or dict")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "nclosure" (.ite (.binop .eq (.var "closure") (.unop .addr (.opaque "Py_None" []))) (.int 0) (.call "PyTuple_GET_SIZE" [(.var "closure")]))) (.seq (.ifElse (.binop .ne (.field (.var "code") "co_nfreevars") (.var "nclosure")) (.ret (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%U requires closure of length %d, not %zd"), (.field (.var "code") "co_name"), (.field (.var "code") "co_nfreevars"), (.var "nclosure")])) .nop) (.seq (.ifElse (.var "nclosure") (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nclosure")) (.seq (.seq (.assignLocal "o" (.index (.field (.var "closure") "ob_item") (.var "i"))) (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyCell_Type"))])) (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "arg 5 (closure) expected cell, found %s"), (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_name")])) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "function.__new__"), (.str "O"), (.var "code")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newfunc" "PyFunction_New" [(.var "code"), (.var "globals")]) (.seq (.ifElse (.binop .eq (.var "newfunc") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "name") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "newfunc") "func_name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "name")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.ifElse (.binop .ne (.var "defaults") (.unop .addr (.opaque "Py_None" []))) (.assignField (.var "newfunc") "func_defaults" (.call "_Py_NewRef" [(.var "defaults")])) .nop) (.seq (.ifElse (.binop .ne (.var "closure") (.unop .addr (.opaque "Py_None" []))) (.assignField (.var "newfunc") "func_closure" (.call "_Py_NewRef" [(.var "closure")])) .nop) (.seq (.ifElse (.binop .ne (.var "kwdefaults") (.unop .addr (.opaque "Py_None" []))) (.assignField (.var "newfunc") "func_kwdefaults" (.call "_Py_NewRef" [(.var "kwdefaults")])) .nop) (.ret (.var "newfunc")))))))))))))))) }

def c_Objects_funcobject_c_func_new_impl_L1105_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_code : Nat) (a_globals : CVal) (a_name : CVal) (a_defaults : CVal) (o_closure : Nat) (a_kwdefaults : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .and (evalBinOp .ne a_name (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap (c_Objects_funcobject_c_func_new_impl_L1105_fn (fuel + 2)) [a_type, (CVal.ptr o_code), a_globals, a_name, a_defaults, (CVal.ptr o_closure), a_kwdefaults] h).exc.isSome = true ∧ callCFuncRet (c_Objects_funcobject_c_func_new_impl_L1105_fn (fuel + 2)) [a_type, (CVal.ptr o_code), a_globals, a_name, a_defaults, (CVal.ptr o_closure), a_kwdefaults] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_func_new_impl_L1105_thm : c_Objects_funcobject_c_func_new_impl_L1105_spec := by unfold c_Objects_funcobject_c_func_new_impl_L1105_spec c_Objects_funcobject_c_func_new_impl_L1105_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1320-1374` (`_PyFunction_VerifyStateless`). -/
def c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_fn : CFunc :=
  { name := "_PyFunction_VerifyStateless"
    pyFile := "Objects/funcobject.c"
    lineStart := 1320
    lineEnd := 1374
    params := ["tstate", "func"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "globalsns" "PyFunction_GET_GLOBALS" [(.var "func")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "globalsns") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "globalsns")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "unsupported globals %R"), (.var "globalsns")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "builtinsns" "_PyFunction_GET_BUILTINS" [(.var "func")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "builtinsns") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "builtinsns")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "unsupported builtins %R"), (.var "builtinsns")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "defaults" "PyFunction_GET_DEFAULTS" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "defaults") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .gt (.call "PyTuple_GET_SIZE" [(.var "defaults")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "defaults not supported")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.callAssign "kwdefaults" "PyFunction_GET_KW_DEFAULTS" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "kwdefaults") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .gt (.call "PyDict_Size" [(.var "kwdefaults")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "keyword defaults not supported")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.callAssign "closure" "PyFunction_GET_CLOSURE" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "closure") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .gt (.call "PyTuple_GET_SIZE" [(.var "closure")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "closures not supported")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.callAssign "co" "PyFunction_GET_CODE" [(.var "func")]) (.seq (.ifElse (.binop .lt (.call "_PyCode_VerifyStateless" [(.var "tstate"), (.var "co"), (.int 0), (.var "globalsns"), (.var "builtinsns")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))) }

def c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_func : CVal),
    (let s_1 := defaultCEnv "PyFunction_GET_GLOBALS" [a_func] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_fn [a_tstate, a_func] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyFunction_GET_GLOBALS" [a_func] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "_PyFunction_GET_BUILTINS" [a_func] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_5.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_4.1 (CVal.int 0)) (evalUnOp .not s_6.1))).truthy = true → (callCFuncRet c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_fn [a_tstate, a_func] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_thm : c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_spec := by unfold c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_spec c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:56-88` (`ga_repr_items_list`). -/
def c_Objects_genericaliasobject_c_ga_repr_items_list_L56_fn (fuel : Nat) : CFunc :=
  { name := "ga_repr_items_list"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 56
    lineEnd := 88
    params := ["writer", "p"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "len" "PyList_GET_SIZE" [(.var "p")]) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 91)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.ifElse (.binop .gt (.var "i") (.int 0)) (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str ", "), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.callAssign "item" "PyList_GetItemRef" [(.var "p"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_typing_type_repr" [(.var "writer"), (.var "item")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "item")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 93)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Objects_genericaliasobject_c_ga_repr_items_list_L56_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (a_p : CVal),
    (let s_1 := defaultCEnv "PyList_GET_SIZE" [a_p] h; let s_2 := defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (CVal.int 91)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_ga_repr_items_list_L56_fn (fuel + 2)) [a_writer, a_p] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyList_GET_SIZE" [a_p] h; let s_2 := defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (CVal.int 91)] s_1.2; let s_3 := defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (CVal.int 93)] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_ga_repr_items_list_L56_fn (fuel + 2)) [a_writer, a_p] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c_ga_repr_items_list_L56_thm : c_Objects_genericaliasobject_c_ga_repr_items_list_L56_spec := by unfold c_Objects_genericaliasobject_c_ga_repr_items_list_L56_spec c_Objects_genericaliasobject_c_ga_repr_items_list_L56_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:91-146` (`ga_repr`). -/
def c_Objects_genericaliasobject_c_ga_repr_L91_fn (fuel : Nat) : CFunc :=
  { name := "ga_repr"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 91
    lineEnd := 146
    params := ["self"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "len" "PyTuple_GET_SIZE" [(.field (.var "alias") "args")]) (.seq (.assignLocal "estimate" (.ite (.binop .le (.var "len") (.binop .div (.int 9223372036854775807) (.int 5))) (.binop .mul (.var "len") (.int 5)) (.var "len"))) (.seq (.assignLocal "estimate" (.binop .add (.binop .add (.binop .add (.int 3) (.int 1)) (.var "estimate")) (.int 1))) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.var "estimate")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "alias") "starred") (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 42)]) (.int 0)) .nop .nop) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_typing_type_repr" [(.var "writer"), (.field (.var "alias") "origin")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 91)]) (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.ifElse (.binop .gt (.var "i") (.int 0)) (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str ", "), (.int 2)]) (.int 0)) .nop .nop) .nop) (.seq (.assignLocal "p" (.index (.field (.field (.var "alias") "args") "ob_item") (.var "i"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "p"), (.unop .addr (.var "PyList_Type"))]) (.ifElse (.binop .lt (.call "ga_repr_items_list" [(.var "writer"), (.var "p")]) (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "_Py_typing_type_repr" [(.var "writer"), (.var "p")]) (.int 0)) .nop .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str "()"), (.int 2)]) (.int 0)) .nop .nop) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 93)]) (.int 0)) .nop .nop) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))))))) }

def c_Objects_genericaliasobject_c_ga_repr_L91_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "args")] h; let s_2 := defaultCEnv "PyUnicodeWriter_Create" [(evalBinOp .add (evalBinOp .add (evalBinOp .add (CVal.int 3) (CVal.int 1)) (if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 5)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 5)), s_1.2) else (s_1.1, s_1.2)).1) (CVal.int 1))] (if ((evalBinOp .le s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 5)))).truthy then ((evalBinOp .mul s_1.1 (CVal.int 5)), s_1.2) else (s_1.1, s_1.2)).2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_ga_repr_L91_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c_ga_repr_L91_thm : c_Objects_genericaliasobject_c_ga_repr_L91_spec := by unfold c_Objects_genericaliasobject_c_ga_repr_L91_spec c_Objects_genericaliasobject_c_ga_repr_L91_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:187-270` (`_Py_make_parameters`). -/
def c_Objects_genericaliasobject_c__Py_make_parameters_L187_fn (fuel : Nat) : CFunc :=
  { name := "_Py_make_parameters"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 187
    lineEnd := 270
    params := ["args"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.call "Py_EnterRecursiveCall" [(.str " in __parameter__ calculation")]) (.ret (.int 0)) .nop) (.seq (.callAssign "is_args_list" "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 25))]) (.seq (.assignLocal "tuple_args" (.int 0)) (.seq (.ifElse (.var "is_args_list") (.seq (.assignLocal "args" (.call "PySequence_Tuple" [(.var "args")])) (.ifElse (.binop .eq (.var "args") (.int 0)) .nop .nop)) .nop) (.seq (.callAssign "nargs" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.assignLocal "len" (.var "nargs")) (.seq (.callAssign "parameters" "PyTuple_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "parameters") (.int 0)) .nop .nop) (.seq (.assignLocal "iparam" (.int 0)) (.seq (.seq (.assignLocal "iarg" (.int 0)) (.whileLoop fuel (.binop .lt (.var "iarg") (.var "nargs")) (.seq (.seq (.assignLocal "t" (.index (.field (.var "args") "ob_item") (.var "iarg"))) (.seq (.ifElse (.call "PyType_Check" [(.var "t")]) .nop .nop) (.seq (.callAssign "rc" "PyObject_HasAttrWithError" [(.var "t"), (.unop .addr (.opaque "_Py_ID:__typing_subst__" []))]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop) (.ifElse (.var "rc") (.assignLocal "iparam" (.binop .add (.var "iparam") (.call "tuple_add" [(.var "parameters"), (.var "iparam"), (.var "t")]))) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "t"), (.unop .addr (.opaque "_Py_ID:__parameters__" [])), (.unop .addr (.var "subparams"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.unop .not (.var "subparams")) (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "t")]), (.binop .shl (.int 1) (.int 26))]) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "t")]), (.binop .shl (.int 1) (.int 25))]))) (.seq (.callAssign "subparams" "_Py_make_parameters" [(.var "t")]) (.ifElse (.binop .eq (.var "subparams") (.int 0)) .nop .nop)) .nop) (.seq (.ifElse (.binop .and (.var "subparams") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "subparams")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.callAssign "len2" "PyTuple_GET_SIZE" [(.var "subparams")]) (.seq (.assignLocal "needed" (.binop .sub (.binop .sub (.var "len2") (.int 1)) (.binop .sub (.var "iarg") (.var "iparam")))) (.seq (.ifElse (.binop .gt (.var "needed") (.int 0)) (.seq (.assignLocal "len" (.binop .add (.var "len") (.var "needed"))) (.ifElse (.binop .lt (.call "_PyTuple_Resize" [(.unop .addr (.var "parameters")), (.var "len")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subparams")])) (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")]))) .nop)) .nop) (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "len2")) (.seq (.seq (.assignLocal "t2" (.index (.field (.var "subparams") "ob_item") (.var "j"))) (.assignLocal "iparam" (.binop .add (.var "iparam") (.call "tuple_add" [(.var "parameters"), (.var "iparam"), (.var "t2")])))) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))))))) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "subparams")])))))))))) (.assignLocal "iarg" (.binop .add (.var "iarg") (.int 1)))))) (.seq (.ifElse (.binop .lt (.var "iparam") (.var "len")) (.ifElse (.binop .lt (.call "_PyTuple_Resize" [(.unop .addr (.var "parameters")), (.var "iparam")]) (.int 0)) .nop .nop) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.seq (.ret (.var "parameters")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "parameters")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.ret (.int 0)))))))))))))))))))) }

def c_Objects_genericaliasobject_c__Py_make_parameters_L187_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_args : Nat),
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " in __parameter__ calculation")] h; ((s_1.1).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c__Py_make_parameters_L187_fn (fuel + 2)) [(CVal.ptr o_args)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " in __parameter__ calculation")] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "PySequence_Tuple" [(CVal.ptr o_args)] s_3.2; let s_5 := defaultCEnv "PyTuple_GET_SIZE" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyTuple_New" [s_5.1] s_5.2; ((s_1.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_5.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_5.1)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c__Py_make_parameters_L187_fn (fuel + 2)) [(CVal.ptr o_args)] h = s_6.1)))

theorem c_Objects_genericaliasobject_c__Py_make_parameters_L187_thm : c_Objects_genericaliasobject_c__Py_make_parameters_L187_spec := by unfold c_Objects_genericaliasobject_c__Py_make_parameters_L187_spec c_Objects_genericaliasobject_c__Py_make_parameters_L187_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:278-326` (`subs_tvars`). -/
def c_Objects_genericaliasobject_c_subs_tvars_L278_fn (fuel : Nat) : CFunc :=
  { name := "subs_tvars"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 278
    lineEnd := 326
    params := ["obj", "params", "argitems", "nargs"]
    body := (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__parameters__" [])), (.unop .addr (.var "subparams"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .and (.var "subparams") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "subparams")]), (.binop .shl (.int 1) (.int 26))])) (.call "PyTuple_GET_SIZE" [(.var "subparams")])) (.seq (.callAssign "nparams" "PyTuple_GET_SIZE" [(.var "params")]) (.seq (.callAssign "nsubargs" "PyTuple_GET_SIZE" [(.var "subparams")]) (.seq (.callAssign "subargs" "PyTuple_New" [(.var "nsubargs")]) (.seq (.ifElse (.binop .eq (.var "subargs") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subparams")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "j" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nsubargs")) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "subparams") "ob_item") (.var "i"))) (.seq (.callAssign "iparam" "tuple_index" [(.var "params"), (.var "nparams"), (.var "arg")]) (.seq (.ifElse (.binop .ge (.var "iparam") (.int 0)) (.seq (.assignLocal "param" (.index (.field (.var "params") "ob_item") (.var "iparam"))) (.seq (.assignLocal "arg" (.index (.var "argitems") (.var "iparam"))) (.ifElse (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "param")]) "tp_iter") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.callAssign "j" "tuple_extend" [(.unop .addr (.var "subargs")), (.var "j"), (.unop .addr (.index (.field (.var "arg") "ob_item") (.int 0))), (.call "PyTuple_GET_SIZE" [(.var "arg")])]) (.ifElse (.binop .lt (.var "j") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subparams")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0)))) .nop)) .nop))) .nop) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "subargs"), (.var "j"), (.call "_Py_NewRef" [(.var "arg")])])) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "PyObject_GetItem" [(.var "obj"), (.var "subargs")]) (.exprStmt (.call "Py_DECREF" [(.var "subargs")])))))))))) (.exprStmt (.call "Py_INCREF" [(.var "obj")]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "subparams")])) (.ret (.var "obj"))))) }

def c_Objects_genericaliasobject_c_subs_tvars_L278_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal) (o_params : Nat) (o_argitems : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__parameters__" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_subs_tvars_L278_fn (fuel + 2)) [a_obj, (CVal.ptr o_params), (CVal.ptr o_argitems), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__parameters__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [CVal.null] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and CVal.null s_3.1) s_4.1)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_subs_tvars_L278_fn (fuel + 2)) [a_obj, (CVal.ptr o_params), (CVal.ptr o_argitems), a_nargs] h = a_obj)))

theorem c_Objects_genericaliasobject_c_subs_tvars_L278_thm : c_Objects_genericaliasobject_c_subs_tvars_L278_spec := by unfold c_Objects_genericaliasobject_c_subs_tvars_L278_spec c_Objects_genericaliasobject_c_subs_tvars_L278_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:410-582` (`_Py_subs_parameters`). -/
def c_Objects_genericaliasobject_c__Py_subs_parameters_L410_fn (fuel : Nat) : CFunc :=
  { name := "_Py_subs_parameters"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 410
    lineEnd := 582
    params := ["self", "args", "parameters", "item"]
    body := (.seq (.callAssign "nparams" "PyTuple_GET_SIZE" [(.var "parameters")]) (.seq (.ifElse (.binop .eq (.var "nparams") (.int 0)) (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%R is not a generic class"), (.var "self")])) .nop) (.seq (.callAssign "item" "_unpack_args" [(.var "item")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nparams")) (.seq (.seq (.assignLocal "param" (.index (.field (.var "parameters") "ob_item") (.var "i"))) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "param"), (.unop .addr (.opaque "_Py_ID:__typing_prepare_subst__" [])), (.unop .addr (.var "prepare"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ret (.int 0))) .nop) (.ifElse (.binop .and (.var "prepare") (.binop .ne (.var "prepare") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "item")]), (.binop .shl (.int 1) (.int 26))]) (.callAssign "tmp" "PyObject_CallFunction" [(.var "prepare"), (.str "OO"), (.var "self"), (.var "item")]) (.callAssign "tmp" "PyObject_CallFunction" [(.var "prepare"), (.str "O(O)"), (.var "self"), (.var "item")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "prepare")])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "item"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "tmp")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.int 0)) .nop)))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "is_tuple" "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "item")]), (.binop .shl (.int 1) (.int 26))]) (.seq (.assignLocal "nitems" (.ite (.var "is_tuple") (.call "PyTuple_GET_SIZE" [(.var "item")]) (.int 1))) (.seq (.assignLocal "argitems" (.ite (.var "is_tuple") (.unop .addr (.index (.field (.var "item") "ob_item") (.int 0))) (.unop .addr (.var "item")))) (.seq (.ifElse (.binop .ne (.var "nitems") (.var "nparams")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Too %s arguments for %R; actual %zd, expected %zd"), (.ite (.binop .gt (.var "nitems") (.var "nparams")) (.str "many") (.str "few")), (.var "self"), (.var "nitems"), (.var "nparams")]))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "is_args_list" "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 25))]) (.seq (.assignLocal "tuple_args" (.int 0)) (.seq (.ifElse (.var "is_args_list") (.seq (.assignLocal "args" (.call "PySequence_Tuple" [(.var "args")])) (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ret (.int 0))) .nop)) .nop) (.seq (.callAssign "nargs" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.callAssign "newargs" "PyTuple_New" [(.var "nargs")]) (.seq (.ifElse (.binop .eq (.var "newargs") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0)))) .nop) (.seq (.seq (.seq (.assignLocal "iarg" (.int 0)) (.assignLocal "jarg" (.int 0))) (.whileLoop fuel (.binop .lt (.var "iarg") (.var "nargs")) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "args") "ob_item") (.var "iarg"))) (.seq (.ifElse (.call "PyType_Check" [(.var "arg")]) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newargs"), (.var "jarg"), (.call "_Py_NewRef" [(.var "arg")])])) (.assignLocal "jarg" (.binop .add (.var "jarg") (.int 1)))) .nop) (.seq (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 26))]) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 25))])) (.seq (.callAssign "subargs" "_Py_subs_parameters" [(.var "self"), (.var "arg"), (.var "parameters"), (.var "item")]) (.seq (.ifElse (.binop .eq (.var "subargs") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 26))]) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newargs"), (.var "jarg"), (.var "subargs")])) (.seq (.callAssign "subargs_list" "PySequence_List" [(.var "subargs")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "subargs")])) (.seq (.ifElse (.binop .eq (.var "subargs_list") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0))))) .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newargs"), (.var "jarg"), (.var "subargs_list")])))))) (.assignLocal "jarg" (.binop .add (.var "jarg") (.int 1)))))) .nop) (.seq (.callAssign "unpack" "_is_unpacked_typevartuple" [(.var "arg")]) (.seq (.ifElse (.binop .lt (.var "unpack") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "arg"), (.unop .addr (.opaque "_Py_ID:__typing_subst__" [])), (.unop .addr (.var "subst"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.var "subst") (.seq (.callAssign "iparam" "tuple_index" [(.var "parameters"), (.var "nparams"), (.var "arg")]) (.seq (.ifElse (.binop .lt (.var "iparam") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument %R with __typing_subst__ was not found in __parameters__"), (.var "arg")])) (.assignLocal "arg" (.int 0))) (.callAssign "arg" "PyObject_CallOneArg" [(.var "subst"), (.index (.var "argitems") (.var "iparam"))])) (.exprStmt (.call "Py_DECREF" [(.var "subst")])))) (.callAssign "arg" "subs_tvars" [(.var "arg"), (.var "parameters"), (.var "argitems"), (.var "nitems")])) (.seq (.ifElse (.binop .eq (.var "arg") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.int 0))))) .nop) (.ifElse (.var "unpack") (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "arg")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.assignLocal "original" (.index (.field (.var "args") "ob_item") (.var "iarg"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected __typing_subst__ of %T objects to return a tuple, not %T"), (.var "original"), (.var "arg")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "arg")])) (.ret (.int 0)))))))) .nop) (.seq (.callAssign "jarg" "tuple_extend" [(.unop .addr (.var "newargs")), (.var "jarg"), (.unop .addr (.index (.field (.var "arg") "ob_item") (.int 0))), (.call "PyTuple_GET_SIZE" [(.var "arg")])]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "arg")])) (.ifElse (.binop .lt (.var "jarg") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))))) .nop)))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newargs"), (.var "jarg"), (.var "arg")])) (.assignLocal "jarg" (.binop .add (.var "jarg") (.int 1))))))))))))) (.assignLocal "iarg" (.binop .add (.var "iarg") (.int 1)))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "tuple_args")])) (.ret (.var "newargs"))))))))))))))))))))) }

def c_Objects_genericaliasobject_c__Py_subs_parameters_L410_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (o_args : Nat) (o_parameters : Nat) (o_item : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_parameters)] h; let s_2 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "%R is not a generic class"), a_self] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c__Py_subs_parameters_L410_fn (fuel + 2)) [a_self, (CVal.ptr o_args), (CVal.ptr o_parameters), (CVal.ptr o_item)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_parameters)] h; let s_2 := defaultCEnv "_unpack_args" [(CVal.ptr o_item)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c__Py_subs_parameters_L410_fn (fuel + 2)) [a_self, (CVal.ptr o_args), (CVal.ptr o_parameters), (CVal.ptr o_item)] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c__Py_subs_parameters_L410_thm : c_Objects_genericaliasobject_c__Py_subs_parameters_L410_spec := by unfold c_Objects_genericaliasobject_c__Py_subs_parameters_L410_spec c_Objects_genericaliasobject_c__Py_subs_parameters_L410_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:700-728` (`ga_getattro`). -/
def c_Objects_genericaliasobject_c_ga_getattro_L700_fn (fuel : Nat) : CFunc :=
  { name := "ga_getattro"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 700
    lineEnd := 728
    params := ["self", "name"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.seq (.assignLocal "p" (.var "attr_blocked")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) .nop .nop) (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.unop .deref (.var "p"))]) .nop .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.assignLocal "p" (.var "attr_exceptions")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) (.ret (.call "PyObject_GetAttr" [(.field (.var "alias") "origin"), (.var "name")])) .nop) (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.unop .deref (.var "p"))]) .nop .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1))))))) .nop) (.ret (.call "PyObject_GenericGetAttr" [(.var "self"), (.var "name")])))) }

def c_Objects_genericaliasobject_c_ga_getattro_L700_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GenericGetAttr" [(CVal.ptr o_self), a_name] s_2.2; ((s_2.1).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_ga_getattro_L700_fn (fuel + 2)) [(CVal.ptr o_self), a_name] h = s_3.1)))

theorem c_Objects_genericaliasobject_c_ga_getattro_L700_thm : c_Objects_genericaliasobject_c_ga_getattro_L700_spec := by unfold c_Objects_genericaliasobject_c_ga_getattro_L700_spec c_Objects_genericaliasobject_c_ga_getattro_L700_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:731-765` (`ga_richcompare`). -/
def c_Objects_genericaliasobject_c_ga_richcompare_L731_fn : CFunc :=
  { name := "ga_richcompare"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 731
    lineEnd := 765
    params := ["a", "b", "op"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "PyObject_TypeCheck" [(.var "b"), (.unop .addr (.var "Py_GenericAliasType"))])) (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3)))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.seq (.callAssign "eq" "ga_richcompare" [(.var "a"), (.var "b"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "eq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "eq")])) (.ifElse (.binop .eq (.var "eq") (.unop .addr (.bool true))) (.ret (.unop .addr (.bool false))) (.ret (.unop .addr (.bool true))))))) .nop) (.seq (.assignLocal "aa" (.var "a")) (.seq (.assignLocal "bb" (.var "b")) (.seq (.ifElse (.binop .ne (.field (.var "aa") "starred") (.field (.var "bb") "starred")) (.ret (.unop .addr (.bool false))) .nop) (.seq (.callAssign "eq" "PyObject_RichCompareBool" [(.field (.var "aa") "origin"), (.field (.var "bb") "origin"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "eq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "eq")) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "PyObject_RichCompare" [(.field (.var "aa") "args"), (.field (.var "bb") "args"), (.int 2)])))))))))) }

def c_Objects_genericaliasobject_c_ga_richcompare_L731_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_b), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalUnOp .not s_1.1) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_richcompare_L731_fn [(CVal.ptr o_a), (CVal.ptr o_b), a_op] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_b), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalUnOp .not s_1.1) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = false → ((evalBinOp .eq a_op (CVal.int 3))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_a "starred") (s_1.2.fields o_b "starred"))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_richcompare_L731_fn [(CVal.ptr o_a), (CVal.ptr o_b), a_op] h = (evalUnOp .addr (CVal.bool false)))))

theorem c_Objects_genericaliasobject_c_ga_richcompare_L731_thm : c_Objects_genericaliasobject_c_ga_richcompare_L731_spec := by unfold c_Objects_genericaliasobject_c_ga_richcompare_L731_spec c_Objects_genericaliasobject_c_ga_richcompare_L731_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:809-844` (`ga_dir`). -/
def c_Objects_genericaliasobject_c_ga_dir_L809_fn (fuel : Nat) : CFunc :=
  { name := "ga_dir"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 809
    lineEnd := 844
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "dir" "PyObject_Dir" [(.field (.var "alias") "origin")]) (.seq (.ifElse (.binop .eq (.var "dir") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "dir_entry" (.int 0)) (.seq (.seq (.assignLocal "p" (.var "attr_exceptions")) (.whileLoop fuel (.bool true) (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) .nop (.seq (.callAssign "dir_entry" "PyUnicode_FromString" [(.unop .deref (.var "p"))]) (.seq (.ifElse (.binop .eq (.var "dir_entry") (.int 0)) .nop .nop) (.seq (.callAssign "contains" "PySequence_Contains" [(.var "dir"), (.var "dir_entry")]) (.seq (.ifElse (.binop .lt (.var "contains") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "contains") (.int 0)) (.binop .lt (.call "PyList_Append" [(.var "dir"), (.var "dir_entry")]) (.int 0))) .nop .nop) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "dir_entry"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))))))))) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.ret (.var "dir")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dir")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dir_entry")])) (.ret (.int 0)))))))))) }

def c_Objects_genericaliasobject_c_ga_dir_L809_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyObject_Dir" [(h.fields o_self "origin")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_ga_dir_L809_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c_ga_dir_L809_thm : c_Objects_genericaliasobject_c_ga_dir_L809_spec := by unfold c_Objects_genericaliasobject_c_ga_dir_L809_spec c_Objects_genericaliasobject_c_ga_dir_L809_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:863-874` (`ga_parameters_lock_held`). -/
def c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn : CFunc :=
  { name := "ga_parameters_lock_held"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 863
    lineEnd := 874
    params := ["self"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "alias") "parameters") (.int 0)) (.seq (.assignField (.var "alias") "parameters" (.call "_Py_make_parameters" [(.field (.var "alias") "args")])) (.ifElse (.binop .eq (.field (.var "alias") "parameters") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "alias") "parameters")])))) }

def c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_NewRef" [(h.fields o_self "parameters")] h; (((evalBinOp .eq (h.fields o_self "parameters") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_make_parameters" [(h.fields o_self "args")] h; (((evalBinOp .eq (h.fields o_self "parameters") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_1.2.setField o_self "parameters" s_1.1).fields o_self "parameters") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn [(CVal.ptr o_self)] h).fields o_self "parameters" = s_1.1 ∧ (∀ f' : String, f' ≠ "parameters" → (callCFuncHeap c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_thm : c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_spec := by unfold c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_spec c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:933-952` (`ga_new`). -/
def c_Objects_genericaliasobject_c_ga_new_L933_fn : CFunc :=
  { name := "ga_new"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 933
    lineEnd := 952
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "GenericAlias"), (.var "kwds")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 2) (.call "PyTuple_GET_SIZE" [(.var "args")])) (.binop .le (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 2))) (.call "_PyArg_CheckPositional" [(.str "GenericAlias"), (.call "PyTuple_GET_SIZE" [(.var "args")]), (.int 2), (.int 2)]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "origin" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.assignLocal "arguments" (.index (.field (.var "args") "ob_item") (.int 1))) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "setup_ga" [(.var "self"), (.var "origin"), (.var "arguments")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.ret (.var "self"))))))))) }

def c_Objects_genericaliasobject_c_ga_new_L933_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "GenericAlias"), a_kwds] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_new_L933_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "GenericAlias"), a_kwds] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_3.2; let s_5 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "GenericAlias"), s_4.1, (CVal.int 2), (CVal.int 2)] s_4.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) s_2.1) (evalBinOp .le s_3.1 (CVal.int 2))) s_5.1))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_new_L933_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c_ga_new_L933_thm : c_Objects_genericaliasobject_c_ga_new_L933_spec := by unfold c_Objects_genericaliasobject_c_ga_new_L933_spec c_Objects_genericaliasobject_c_ga_new_L933_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:178-203` (`_PyGen_ClearFrame`). -/
def c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel : Nat) : CFunc :=
  { name := "_PyGen_ClearFrame"
    pyFile := "Objects/genobject.c"
    lineStart := 178
    lineEnd := 203
    params := ["gen"]
    body := (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.seq (.seq (.ifElse (.binop .eq (.var "frame_state") (.int 5)) (.ret (.int 0)) (.ifElse (.binop .eq (.var "frame_state") (.int 4)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot clear an executing frame")])) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .and (.binop .ge (.var "frame_state") (.int 1)) (.binop .le (.var "frame_state") (.int 3))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot clear an suspended frame")])) (.ret (.unop .neg (.int 1)))) .nop))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) (.whileLoop fuel (.unop .not (.int 1)) (.seq (.ifElse (.binop .eq (.var "frame_state") (.int 5)) (.ret (.int 0)) (.ifElse (.binop .eq (.var "frame_state") (.int 4)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot clear an executing frame")])) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .and (.binop .ge (.var "frame_state") (.int 1)) (.binop .le (.var "frame_state") (.int 3))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot clear an suspended frame")])) (.ret (.unop .neg (.int 1)))) .nop))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))))) (.seq (.ifElse (.binop .band (.field (.call "_PyGen_GetCode" [(.var "gen")]) "co_flags") (.int 128)) (.exprStmt (.call "_PyErr_WarnUnawaitedCoroutine" [(.var "gen")])) .nop) (.seq (.exprStmt (.call "gen_clear_frame" [(.var "gen")])) (.ret (.int 0)))))) }

def c_Objects_genobject_c__PyGen_ClearFrame_L178_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_gen : Nat),
    (((evalBinOp .eq (h.fields o_gen "gi_frame_state") (CVal.int 5))).truthy = true → (callCFuncRet (c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel + 2)) [(CVal.ptr o_gen)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_gen "gi_frame_state") (CVal.int 5))).truthy = false → ((evalBinOp .eq (h.fields o_gen "gi_frame_state") (CVal.int 4))).truthy = true → ((callCFuncHeap (c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel + 2)) [(CVal.ptr o_gen)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel + 2)) [(CVal.ptr o_gen)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_gen "gi_frame_state") (CVal.int 5))).truthy = false → ((evalBinOp .eq (h.fields o_gen "gi_frame_state") (CVal.int 4))).truthy = false → ((evalBinOp .and (evalBinOp .ge (h.fields o_gen "gi_frame_state") (CVal.int 1)) (evalBinOp .le (h.fields o_gen "gi_frame_state") (CVal.int 3)))).truthy = true → ((callCFuncHeap (c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel + 2)) [(CVal.ptr o_gen)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_genobject_c__PyGen_ClearFrame_L178_fn (fuel + 2)) [(CVal.ptr o_gen)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_genobject_c__PyGen_ClearFrame_L178_thm : c_Objects_genobject_c__PyGen_ClearFrame_L178_spec := by unfold c_Objects_genobject_c__PyGen_ClearFrame_L178_spec c_Objects_genobject_c__PyGen_ClearFrame_L178_fn; c_wp_loop

/-- Mirror of `Objects/interpolationobject.c:164-186` (`_PyInterpolation_InitTypes`). -/
def c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_fn : CFunc :=
  { name := "_PyInterpolation_InitTypes"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 164
    lineEnd := 186
    params := ["interp"]
    body := (.seq (.callAssign "tuple" "Py_BuildValue" [(.str "(ssss)"), (.str "value"), (.str "expression"), (.str "conversion"), (.str "format_spec")]) (.seq (.ifElse (.unop .not (.var "tuple")) .nop .nop) (.seq (.callAssign "dict" "_PyType_GetDict" [(.unop .addr (.var "_PyInterpolation_Type"))]) (.seq (.ifElse (.unop .not (.var "dict")) (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) .nop) (.seq (.callAssign "status" "PyDict_SetItemString" [(.var "dict"), (.str "__match_args__"), (.var "tuple")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) (.seq (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop) (.seq (.ret (.opaque "compound_lit" [])) (.ret (.opaque "compound_lit" [])))))))))) }

def c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (let s_1 := defaultCEnv "Py_BuildValue" [(CVal.str "(ssss)"), (CVal.str "value"), (CVal.str "expression"), (CVal.str "conversion"), (CVal.str "format_spec")] h; let s_2 := defaultCEnv "_PyType_GetDict" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_2.1, (CVal.str "__match_args__"), s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_fn [a_interp] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "Py_BuildValue" [(CVal.str "(ssss)"), (CVal.str "value"), (CVal.str "expression"), (CVal.str "conversion"), (CVal.str "format_spec")] h; let s_2 := defaultCEnv "_PyType_GetDict" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_2.1, (CVal.str "__match_args__"), s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_fn [a_interp] h = (CVal.opaque "compound_lit" []))))

theorem c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_thm : c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_spec := by unfold c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_spec c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_fn; c_wp_loop

/-- Mirror of `Objects/interpolationobject.c:189-225` (`_PyInterpolation_Build`). -/
def c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn : CFunc :=
  { name := "_PyInterpolation_Build"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 189
    lineEnd := 225
    params := ["value", "str", "conversion", "format_spec"]
    body := (.seq (.callAssign "interpolation" "_PyObject_GC_New" [(.unop .addr (.var "_PyInterpolation_Type"))]) (.seq (.ifElse (.unop .not (.var "interpolation")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "interpolation") "value" (.call "_Py_NewRef" [(.var "value")])) (.seq (.assignField (.var "interpolation") "expression" (.call "_Py_NewRef" [(.var "str")])) (.seq (.assignField (.var "interpolation") "format_spec" (.call "_Py_NewRef" [(.var "format_spec")])) (.seq (.assignField (.var "interpolation") "conversion" (.int 0)) (.seq (.ifElse (.binop .eq (.var "conversion") (.int 0)) (.assignField (.var "interpolation") "conversion" (.unop .addr (.opaque "Py_None" []))) (.switch (.var "conversion") [(3, (.assignField (.var "interpolation") "conversion" (.ite (.binop .lt (.int 97) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 97))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 97) (.int 128))))))), (2, (.assignField (.var "interpolation") "conversion" (.ite (.binop .lt (.int 114) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 114))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 114) (.int 128))))))), (1, (.assignField (.var "interpolation") "conversion" (.ite (.binop .lt (.int 115) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 115))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 115) (.int 128)))))))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Interpolation() argument 'conversion' must be one of 's', 'a' or 'r'")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interpolation")])) (.ret (.int 0)))))) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "interpolation")])) (.ret (.var "interpolation")))))))))) }

def c_Objects_interpolationobject_c__PyInterpolation_Build_L189_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_str : CVal) (i_conversion : Int) (a_format_spec : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn [a_value, a_str, (CVal.int i_conversion), a_format_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int i_conversion) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn [a_value, a_str, (CVal.int i_conversion), a_format_spec] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int i_conversion) (CVal.int 0))).truthy = false → (i_conversion == 3) = false → (i_conversion == 2) = false → (i_conversion == 1) = false → ((callCFuncHeap c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn [a_value, a_str, (CVal.int i_conversion), a_format_spec] h).exc.isSome = true ∧ callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn [a_value, a_str, (CVal.int i_conversion), a_format_spec] h = (CVal.int 0))))

theorem c_Objects_interpolationobject_c__PyInterpolation_Build_L189_thm : c_Objects_interpolationobject_c__PyInterpolation_Build_L189_spec := by unfold c_Objects_interpolationobject_c__PyInterpolation_Build_L189_spec c_Objects_interpolationobject_c__PyInterpolation_Build_L189_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:38-85` (`_PyLazyImport_New`). -/
def c_Objects_lazyimportobject_c__PyLazyImport_New_L38_fn : CFunc :=
  { name := "_PyLazyImport_New"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 38
    lineEnd := 85
    params := ["frame", "builtins", "name", "fromlist"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "name")) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "_Py_IS_TYPE_impl" [(.var "name"), (.unop .addr (.var "PyLazyImport_Type"))])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected str or lazy_import for name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "fromlist") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "fromlist") (.int 0))) (.assignLocal "fromlist" (.int 0)) (.ifElse (.binop .and (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "lazy_import: fromlist must be None, a string, or a tuple")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "name"), (.unop .addr (.var "PyLazyImport_Type"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) (.seq (.callAssign "m" "_PyObject_GC_New" [(.unop .addr (.var "PyLazyImport_Type"))]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "m") "lz_builtins" (.call "_Py_XNewRef" [(.var "builtins")])) (.seq (.assignField (.var "m") "lz_from" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "m") "lz_attr" (.call "_Py_XNewRef" [(.var "fromlist")])) (.seq (.assignField (.var "m") "lz_code" (.int 0)) (.seq (.assignField (.var "m") "lz_instr_offset" (.unop .neg (.int 1))) (.seq (.assignField (.var "m") "lz_active" (.int 0)) (.seq (.ifElse (.binop .ne (.var "frame") (.int 0)) (.seq (.assignField (.var "m") "lz_code" (.call "_Py_NewRef" [(.call "_PyFrame_GetCode" [(.var "frame")])])) (.assignField (.var "m") "lz_instr_offset" (.binop .sub (.field (.var "frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.var "frame")])))) .nop) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/lazyimportobject.c"), (.int 83), (.var "m")])) (.ret (.var "m"))))))))))))))) }

def c_Objects_lazyimportobject_c__PyLazyImport_New_L38_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat) (a_builtins : CVal) (a_name : CVal) (a_fromlist : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_name] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_name, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or (evalUnOp .not a_name) (evalUnOp .not (evalBinOp .or s_2.1 s_3.1)))).truthy = true → ((callCFuncHeap c_Objects_lazyimportobject_c__PyLazyImport_New_L38_fn [(CVal.ptr o_frame), a_builtins, a_name, a_fromlist] h).exc.isSome = true ∧ callCFuncRet c_Objects_lazyimportobject_c__PyLazyImport_New_L38_fn [(CVal.ptr o_frame), a_builtins, a_name, a_fromlist] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c__PyLazyImport_New_L38_thm : c_Objects_lazyimportobject_c__PyLazyImport_New_L38_spec := by unfold c_Objects_lazyimportobject_c__PyLazyImport_New_L38_spec c_Objects_lazyimportobject_c__PyLazyImport_New_L38_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:91-130` (`lazy_import_get_loaded_attr`). -/
def c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_fn : CFunc :=
  { name := "lazy_import_get_loaded_attr"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 91
    lineEnd := 130
    params := ["tstate", "name", "attr_name"]
    body := (.seq (.seq (.assignLocal "mod" (.int 0)) (.seq (.assignLocal "spec" (.int 0)) (.seq (.assignLocal "current" (.int 0)) (.assignLocal "attr" (.int 0))))) (.seq (.callAssign "modules" "_Py_XNewRef" [(.call "_PyImport_GetModules" [(.field (.var "tstate") "interp")])]) (.seq (.ifElse (.binop .eq (.var "modules") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "modules"), (.var "name"), (.unop .addr (.var "mod"))]) (.seq (.ifElse (.binop .or (.binop .le (.var "rc") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))]))) .nop .nop) (.seq (.callAssign "dict" "_PyModule_GetDict" [(.var "mod")]) (.seq (.ifElse (.binop .or (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "mod"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]) (.int 0)) (.binop .ne (.call "_PyModuleSpec_IsInitializing" [(.var "spec")]) (.int 0))) .nop .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .ne (.var "modules") (.call "_PyImport_GetModules" [(.field (.var "tstate") "interp")])) (.binop .le (.call "PyMapping_GetOptionalItem" [(.var "modules"), (.var "name"), (.unop .addr (.var "current"))]) (.int 0))) (.binop .ne (.var "current") (.var "mod"))) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "dict"), (.var "attr_name"), (.unop .addr (.var "attr"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "attr") (.int 0)) (.call "_Py_IS_TYPE_impl" [(.var "attr"), (.unop .addr (.var "PyLazyImport_Type"))])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "attr"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "current")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "spec")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "mod")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "modules")])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_Exception")]) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ret (.var "attr"))))))))))))))))) }

def c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_name : CVal) (a_attr_name : CVal),
    (let s_1 := defaultCEnv "_PyImport_GetModules" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "_Py_XNewRef" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_fn [(CVal.ptr o_tstate), a_name, a_attr_name] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_thm : c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_spec c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:204-234` (`lazy_import_path`). -/
def c_Objects_lazyimportobject_c_lazy_import_path_L204_fn : CFunc :=
  { name := "lazy_import_path"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 204
    lineEnd := 234
    params := ["m"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "m") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))]) (.seq (.ifElse (.call "_Py_EnterRecursiveCall" [(.str " while getting the name of a lazy import")]) (.ret (.int 0)) .nop) (.seq (.callAssign "base" "lazy_import_path" [(.field (.var "m") "lz_from")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.seq (.ifElse (.binop .eq (.var "base") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "%U.%U"), (.var "base"), (.field (.var "m") "lz_attr")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "base")])) (.ret (.var "res")))))))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "m") "lz_attr") (.int 0)) (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "m") "lz_attr")]), (.binop .shl (.int 1) (.int 26))])) (.binop .gt (.call "PyTuple_GET_SIZE" [(.field (.var "m") "lz_attr")]) (.int 0)))) (.ret (.call "_Py_NewRef" [(.field (.var "m") "lz_from")])) .nop) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.field (.var "m") "lz_from"), (.int 46), (.int 0), (.call "PyUnicode_GET_LENGTH" [(.field (.var "m") "lz_from")]), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "dot") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "m") "lz_from")])) .nop) (.ret (.call "PyUnicode_Substring" [(.field (.var "m") "lz_from"), (.int 0), (.var "dot")]))))))) }

def c_Objects_lazyimportobject_c_lazy_import_path_L204_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_m "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " while getting the name of a lazy import")] s_1.2; ((s_1.1).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_path_L204_fn [(CVal.ptr o_m)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_m "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " while getting the name of a lazy import")] s_1.2; let s_3 := defaultCEnv "lazy_import_path" [(s_2.2.fields o_m "lz_from")] s_2.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_path_L204_fn [(CVal.ptr o_m)] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c_lazy_import_path_L204_thm : c_Objects_lazyimportobject_c_lazy_import_path_L204_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_path_L204_spec c_Objects_lazyimportobject_c_lazy_import_path_L204_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:300-355` (`lazy_import_add_exception_cause`). -/
def c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_fn : CFunc :=
  { name := "lazy_import_add_exception_cause"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 300
    lineEnd := 355
    params := ["tstate", "lz"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.unop .not (.call "PyErr_Occurred" [])) (.binop .eq (.field (.var "lz") "lz_code") (.int 0))) (.binop .lt (.field (.var "lz") "lz_instr_offset") (.int 0))) (.ret .void) .nop) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "name" "lazy_import_name" [(.var "lz")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) .nop .nop) (.seq (.callAssign "lineno" "PyCode_Addr2Line" [(.field (.var "lz") "lz_code"), (.binop .mul (.field (.var "lz") "lz_instr_offset") (.int 2))]) (.seq (.callAssign "filename" "PyUnicode_AsUTF8" [(.field (.field (.var "lz") "lz_code") "co_filename")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) .nop .nop) (.seq (.callAssign "funcname" "PyUnicode_AsUTF8" [(.field (.field (.var "lz") "lz_code") "co_name")]) (.seq (.ifElse (.binop .eq (.var "funcname") (.int 0)) .nop .nop) (.seq (.assignLocal "base_exc" (.var "exc")) (.seq (.ifElse (.binop .or (.binop .or (.binop .ne (.field (.var "base_exc") "cause") (.int 0)) (.binop .ne (.field (.var "base_exc") "context") (.int 0))) (.field (.var "base_exc") "suppress_context")) (.seq (.callAssign "note" "PyUnicode_FromFormat" [(.str "lazy import of '%U' declared in %s at %s:%d"), (.var "name"), (.var "funcname"), (.var "filename"), (.var "lineno")]) (.ifElse (.binop .ne (.var "note") (.int 0)) (.seq (.ifElse (.binop .ge (.call "PyObject_GetOptionalAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:__notes__" [])), (.unop .addr (.var "notes"))]) (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.var "notes") (.int 0)) (.binop .eq (.call "PySequence_Contains" [(.var "notes"), (.var "note")]) (.int 0))) (.exprStmt (.call "_PyException_AddNote" [(.var "exc"), (.var "note")])) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "notes")]))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "note")]))) .nop)) .nop) (.seq (.callAssign "msg" "PyUnicode_FromFormat" [(.str "lazy import of '%U' raised an exception during resolution"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) .nop .nop) (.seq (.callAssign "cause" "PyObject_CallOneArg" [(.var "PyExc_ImportError"), (.var "msg")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "msg")])) (.seq (.ifElse (.binop .eq (.var "cause") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "cause")])) (.seq (.exprStmt (.call "_PyTraceback_Add" [(.var "funcname"), (.var "filename"), (.var "lineno")])) (.seq (.exprStmt (.call "PyException_SetCause" [(.var "exc"), (.call "_PyErr_GetRaisedException" [(.var "tstate")])])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "name")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))))))))))))))))))) }

def c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_lz : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) (evalBinOp .eq (s_1.2.fields o_lz "lz_code") (CVal.int 0))) (evalBinOp .lt (s_1.2.fields o_lz "lz_instr_offset") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_fn [a_tstate, (CVal.ptr o_lz)] h = CVal.void)))

theorem c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_thm : c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_spec c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:368-562` (`lazy_import_resolve_impl`). -/
def c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_fn (fuel : Nat) : CFunc :=
  { name := "lazy_import_resolve_impl"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 368
    lineEnd := 562
    params := ["tstate", "lazy_import", "imported_module"]
    body := (.seq (.assignLocal "obj" (.int 0)) (.seq (.assignLocal "fromlist" (.int 0)) (.seq (.assignLocal "import_func" (.int 0)) (.seq (.assignLocal "resolving" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "lz" (.var "lazy_import")) (.seq (.seq (.assignLocal "root" (.var "lz")) (.assignLocal "first" (.int 0))) (.seq (.whileLoop fuel (.call "_Py_IS_TYPE_impl" [(.field (.var "root") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))]) (.seq (.assignLocal "first" (.var "root")) (.assignLocal "root" (.field (.var "root") "lz_from")))) (.seq (.ifElse (.call "_PyLazyImport_IsResolving" [(.var "tstate"), (.var "lazy_import")]) (.seq (.callAssign "name" "lazy_import_name" [(.var "lz")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "errmsg" "PyUnicode_FromFormat" [(.str "cannot import name %R (most likely due to a circular import)"), (.var "name")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .ne (.var "errmsg") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetImportErrorSubclass" [(.var "PyExc_ImportCycleError"), (.var "errmsg"), (.field (.var "root") "lz_from"), (.int 0)])) (.exprStmt (.call "Py_DECREF" [(.var "errmsg")]))) .nop) (.ret (.int 0))))))) .nop) (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " while resolving a lazy import")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "ts" (.var "tstate")) (.seq (.ifElse (.binop .eq (.field (.var "ts") "lazy_imports") (.int 0)) (.seq (.assignField (.var "ts") "lazy_imports" (.call "PySet_New" [(.int 0)])) (.ifElse (.binop .eq (.field (.var "ts") "lazy_imports") (.int 0)) .nop .nop)) .nop) (.seq (.assignLocal "resolving" (.field (.var "ts") "lazy_imports")) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.var "resolving"), (.var "lazy_import")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "first") (.int 0)) (.binop .ne (.field (.var "root") "lz_attr") (.int 0))) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "root") "lz_attr")]), (.binop .shl (.int 1) (.int 26))])) (.binop .gt (.call "PyTuple_GET_SIZE" [(.field (.var "root") "lz_attr")]) (.int 0))) (.callAssign "fromlist" "PyTuple_Pack" [(.int 1), (.field (.var "first") "lz_attr")]) (.callAssign "fromlist" "_Py_NewRef" [(.ite (.binop .ne (.field (.var "root") "lz_attr") (.int 0)) (.field (.var "root") "lz_attr") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.ifElse (.binop .eq (.var "fromlist") (.int 0)) .nop .nop) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.assignLocal "globals" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .lt (.call "PyMapping_GetOptionalItem" [(.field (.var "root") "lz_builtins"), (.unop .addr (.opaque "_Py_ID:__import__" [])), (.unop .addr (.var "import_func"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "import_func") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ImportError"), (.str "__import__ not found")])) .nop) (.seq (.callAssign "name" "_Py_NewRef" [(.field (.var "root") "lz_from")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .eq (.var "first") (.int 0)) (.binop .or (.binop .eq (.var "fromlist") (.unop .addr (.opaque "Py_None" []))) (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 26))]) (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "fromlist")]) (.int 0))))) (.call "_PyImport_IsDefaultImportFunc" [(.field (.var "tstate") "interp"), (.var "import_func")])) (.binop .eq (.field (.var "root") "lz_builtins") (.field (.field (.var "tstate") "interp") "builtins"))) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.call "PyUnicode_GET_LENGTH" [(.var "name")]), (.int 1)]) (.seq (.ifElse (.binop .ge (.var "dot") (.int 0)) (.seq (.assignLocal "regular" (.int 1)) (.seq (.assignLocal "complete" (.int 1)) (.seq (.callAssign "end" "PyUnicode_GET_LENGTH" [(.var "name")]) (.seq (.seq (.assignLocal "i" (.var "dot")) (.whileLoop fuel (.binop .and (.binop .ge (.var "i") (.int 0)) (.var "regular")) (.seq (.seq (.callAssign "prefix" "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "i")]) (.seq (.assignLocal "cached" (.ite (.binop .eq (.var "prefix") (.int 0)) (.int 0) (.call "lazy_import_get_loaded_attr" [(.var "tstate"), (.var "prefix"), (.unop .addr (.opaque "_Py_ID:__name__" []))]))) (.seq (.ifElse (.binop .eq (.var "cached") (.int 0)) (.seq (.assignLocal "complete" (.int 0)) (.exprStmt (.call "Py_XDECREF" [(.var "prefix")]))) .nop) (.seq (.callAssign "path" "lazy_import_get_loaded_attr" [(.var "tstate"), (.var "prefix"), (.unop .addr (.opaque "_Py_ID:__path__" []))]) (.seq (.assignLocal "regular" (.binop .and (.binop .and (.binop .ne (.var "path") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cached")]), (.binop .shl (.int 1) (.int 28))])) (.binop .eq (.call "PyUnicode_Compare" [(.var "cached"), (.var "prefix")]) (.int 0)))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "path")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cached")])) (.exprStmt (.call "Py_DECREF" [(.var "prefix")]))))))))) (.callAssign "i" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.binop .add (.var "i") (.int 1)), (.var "end"), (.int 1)])))) (.seq (.callAssign "loaded" "lazy_import_get_loaded_attr" [(.var "tstate"), (.var "name"), (.unop .addr (.opaque "_Py_ID:__name__" []))]) (.seq (.ifElse (.binop .and (.binop .and (.var "regular") (.binop .or (.unop .not (.var "complete")) (.binop .eq (.var "loaded") (.int 0)))) (.unop .not (.call "PyErr_Occurred" []))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "dot")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "loaded")])) (.ifElse (.call "PyErr_Occurred" []) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "name"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop)))))))) (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "name"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop)) (.ifElse (.binop .eq (.var "name") (.int 0)) .nop .nop))) .nop) (.seq (.callAssign "obj" "_PyEval_ImportNameWithImport" [(.var "tstate"), (.var "import_func"), (.var "globals"), (.var "globals"), (.var "name"), (.var "fromlist"), (.call "_PyLong_GetZero" [])]) (.seq (.ifElse (.binop .and (.binop .ne (.var "obj") (.int 0)) (.binop .ne (.var "name") (.field (.var "root") "lz_from"))) (.seq (.assignField (.var "root") "lz_active" (.int 1)) (.seq (.assignField (.field (.field (.var "tstate") "interp") "imports") "has_lazy_submodules" (.int 1)) (.seq (.assignLocal "package" (.ite (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyModule_Type"))]) (.call "PyDict_Contains" [(.call "_PyModule_GetDict" [(.var "obj")]), (.unop .addr (.opaque "_Py_ID:__path__" []))]) (.int 0))) (.ifElse (.binop .lt (.var "package") (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ifElse (.unop .not (.var "package")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.callAssign "obj" "_PyEval_ImportNameWithImport" [(.var "tstate"), (.var "import_func"), (.var "globals"), (.var "globals"), (.field (.var "root") "lz_from"), (.var "fromlist"), (.call "_PyLong_GetZero" [])])) .nop))))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "obj") (.int 0)) (.binop .eq (.var "name") (.field (.var "root") "lz_from"))) (.call "_PyImport_IsDefaultImportFunc" [(.field (.var "tstate") "interp"), (.var "import_func")])) (.binop .lt (.call "_PyImport_ClearLazySubmodule" [(.var "tstate"), (.var "name"), (.int 0)]) (.int 0))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.callAssign "obj" "lazy_import_resolve_result" [(.var "tstate"), (.var "obj")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "imported_module") (.int 0)) (.binop .ne (.var "obj") (.int 0))) (.call "PyObject_TypeCheck" [(.var "obj"), (.unop .addr (.var "PyModule_Type"))])) (.call "_PyImport_IsDefaultImportFunc" [(.field (.var "tstate") "interp"), (.var "import_func")])) (.exprStmt (.call "_Py_NewRef" [(.var "obj")])) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "obj") (.int 0)) (.binop .ne (.var "first") (.int 0))) (.seq (.assignLocal "from" (.var "obj")) (.seq (.callAssign "obj" "lazy_import_replay_from" [(.var "tstate"), (.var "from"), (.var "lz")]) (.exprStmt (.call "Py_DECREF" [(.var "from")])))) .nop) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.exprStmt (.call "lazy_import_add_exception_cause" [(.var "tstate"), (.var "lz")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.seq (.callAssign "name" "lazy_import_path" [(.var "lz")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "name") (.int 0)) (.binop .lt (.call "_PyImport_DiscardLazyModule" [(.field (.var "tstate") "interp"), (.var "name")]) (.int 0))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "name")])))) .nop) (.seq (.ifElse (.binop .ne (.var "resolving") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PySet_Discard" [(.var "resolving"), (.var "lazy_import")]) (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.ifElse (.binop .eq (.call "PySet_GET_SIZE" [(.var "resolving")]) (.int 0)) (.exprStmt (.call "PySet_Clear" [(.var "resolving")])) .nop)) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "fromlist")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "import_func")])) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "obj"))))))))))))))))))))))))))))))))))))))) }

def c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (o_lazy_import : Nat) (a_imported_module : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lazy_import "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyLazyImport_IsResolving" [(CVal.ptr o_tstate), (CVal.ptr o_lazy_import)] s_1.2; let s_3 := defaultCEnv "lazy_import_name" [(CVal.ptr o_lazy_import)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_lazy_import), a_imported_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lazy_import "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyLazyImport_IsResolving" [(CVal.ptr o_tstate), (CVal.ptr o_lazy_import)] s_1.2; let s_3 := defaultCEnv "_Py_EnterRecursiveCallTstate" [(CVal.ptr o_tstate), (CVal.str " while resolving a lazy import")] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet (c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_lazy_import), a_imported_module] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_thm : c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_spec c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-pop-L794"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_pop"]
    statement := "framelocalsproxy_pop satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/frameobject.c:794-844"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_pop_L794_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_pop_L794_thm },
  { id := "c-wp-Objects-frameobject-c-frame-locals-get-impl-L973"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_locals_get_impl"]
    statement := "frame_locals_get_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:973-994"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_locals_get_impl_L973_spec
    thm := some ``c_Objects_frameobject_c_frame_locals_get_impl_L973_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetLineNumber-L997"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetLineNumber"]
    statement := "PyFrame_GetLineNumber satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:997-1014"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetLineNumber_L997_thm },
  { id := "c-wp-Objects-frameobject-c-frame-trace-opcodes-set-impl-L1148"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_trace_opcodes_set_impl"]
    statement := "frame_trace_opcodes_set_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:1148-1167"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_spec
    thm := some ``c_Objects_frameobject_c_frame_trace_opcodes_set_impl_L1148_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-New-L2133"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_New"]
    statement := "PyFrame_New satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/frameobject.c:2133-2169"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_New_L2133_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_New_L2133_thm },
  { id := "c-wp-Objects-frameobject-c-frame-get-var-L2201"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_get_var"]
    statement := "frame_get_var satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:2201-2246"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_get_var_L2201_spec
    thm := some ``c_Objects_frameobject_c_frame_get_var_L2201_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-annotation-dict-L539"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_annotation_dict"]
    statement := "func_get_annotation_dict satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/funcobject.c:539-583"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_annotation_dict_L539_spec
    thm := some ``c_Objects_funcobject_c_func_get_annotation_dict_L539_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-code-L655"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_code"]
    statement := "func_set_code satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/funcobject.c:655-706"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_code_L655_spec
    thm := some ``c_Objects_funcobject_c_func_set_code_L655_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-defaults-L827"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_defaults"]
    statement := "func_set_defaults satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/funcobject.c:827-858"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_defaults_L827_spec
    thm := some ``c_Objects_funcobject_c_func_set_defaults_L827_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-kwdefaults-L875"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_kwdefaults"]
    statement := "func_set_kwdefaults satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/funcobject.c:875-906"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_kwdefaults_L875_spec
    thm := some ``c_Objects_funcobject_c_func_set_kwdefaults_L875_thm },
  { id := "c-wp-Objects-funcobject-c-func-new-impl-L1105"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_new_impl"]
    statement := "func_new_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/funcobject.c:1105-1181"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_new_impl_L1105_spec
    thm := some ``c_Objects_funcobject_c_func_new_impl_L1105_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-VerifyStateless-L1320"
    pyFile := "Objects/funcobject.c"
    pyFns := ["_PyFunction_VerifyStateless"]
    statement := "_PyFunction_VerifyStateless satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/funcobject.c:1320-1374"
    status := .proven
    prop := ``c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_spec
    thm := some ``c_Objects_funcobject_c__PyFunction_VerifyStateless_L1320_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-repr-items-list-L56"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_repr_items_list"]
    statement := "ga_repr_items_list satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/genericaliasobject.c:56-88"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_repr_items_list_L56_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_repr_items_list_L56_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-repr-L91"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_repr"]
    statement := "ga_repr satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/genericaliasobject.c:91-146"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_repr_L91_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_repr_L91_thm },
  { id := "c-wp-Objects-genericaliasobject-c-Py-make-parameters-L187"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["_Py_make_parameters"]
    statement := "_Py_make_parameters satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/genericaliasobject.c:187-270"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c__Py_make_parameters_L187_spec
    thm := some ``c_Objects_genericaliasobject_c__Py_make_parameters_L187_thm },
  { id := "c-wp-Objects-genericaliasobject-c-subs-tvars-L278"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["subs_tvars"]
    statement := "subs_tvars satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/genericaliasobject.c:278-326"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_subs_tvars_L278_spec
    thm := some ``c_Objects_genericaliasobject_c_subs_tvars_L278_thm },
  { id := "c-wp-Objects-genericaliasobject-c-Py-subs-parameters-L410"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["_Py_subs_parameters"]
    statement := "_Py_subs_parameters satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/genericaliasobject.c:410-582"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c__Py_subs_parameters_L410_spec
    thm := some ``c_Objects_genericaliasobject_c__Py_subs_parameters_L410_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-getattro-L700"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_getattro"]
    statement := "ga_getattro satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/genericaliasobject.c:700-728"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_getattro_L700_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_getattro_L700_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-richcompare-L731"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_richcompare"]
    statement := "ga_richcompare satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/genericaliasobject.c:731-765"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_richcompare_L731_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_richcompare_L731_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-dir-L809"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_dir"]
    statement := "ga_dir satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/genericaliasobject.c:809-844"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_dir_L809_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_dir_L809_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-parameters-lock-held-L863"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_parameters_lock_held"]
    statement := "ga_parameters_lock_held satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/genericaliasobject.c:863-874"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_parameters_lock_held_L863_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-new-L933"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_new"]
    statement := "ga_new satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/genericaliasobject.c:933-952"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_new_L933_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_new_L933_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-ClearFrame-L178"
    pyFile := "Objects/genobject.c"
    pyFns := ["_PyGen_ClearFrame"]
    statement := "_PyGen_ClearFrame satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Objects/genobject.c:178-203"
    status := .proven
    prop := ``c_Objects_genobject_c__PyGen_ClearFrame_L178_spec
    thm := some ``c_Objects_genobject_c__PyGen_ClearFrame_L178_thm },
  { id := "c-wp-Objects-interpolationobject-c-PyInterpolation-InitTypes-L164"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["_PyInterpolation_InitTypes"]
    statement := "_PyInterpolation_InitTypes satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/interpolationobject.c:164-186"
    status := .proven
    prop := ``c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_spec
    thm := some ``c_Objects_interpolationobject_c__PyInterpolation_InitTypes_L164_thm },
  { id := "c-wp-Objects-interpolationobject-c-PyInterpolation-Build-L189"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["_PyInterpolation_Build"]
    statement := "_PyInterpolation_Build satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/interpolationobject.c:189-225"
    status := .proven
    prop := ``c_Objects_interpolationobject_c__PyInterpolation_Build_L189_spec
    thm := some ``c_Objects_interpolationobject_c__PyInterpolation_Build_L189_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyLazyImport-New-L38"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyLazyImport_New"]
    statement := "_PyLazyImport_New satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/lazyimportobject.c:38-85"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyLazyImport_New_L38_spec
    thm := some ``c_Objects_lazyimportobject_c__PyLazyImport_New_L38_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-get-loaded-attr-L91"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_get_loaded_attr"]
    statement := "lazy_import_get_loaded_attr satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/lazyimportobject.c:91-130"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_get_loaded_attr_L91_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-path-L204"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_path"]
    statement := "lazy_import_path satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/lazyimportobject.c:204-234"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_path_L204_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_path_L204_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-add-exception-cause-L300"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_add_exception_cause"]
    statement := "lazy_import_add_exception_cause satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/lazyimportobject.c:300-355"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_add_exception_cause_L300_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-resolve-impl-L368"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_resolve_impl"]
    statement := "lazy_import_resolve_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/lazyimportobject.c:368-562"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_resolve_impl_L368_thm }
]

end PyLean.CWP.CWave29u
