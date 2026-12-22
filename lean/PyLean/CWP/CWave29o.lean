import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29o

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/gcmodule.c:155-182` (`gc_set_threshold_impl`). -/
def c_Modules_gcmodule_c_gc_set_threshold_impl_L155_fn : CFunc :=
  { name := "gc_set_threshold_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 155
    lineEnd := 182
    params := ["module", "threshold0", "group_right_1", "threshold1", "group_right_2", "threshold2"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.assignField (.index (.field (.var "gcstate") "generations") (.int 0)) "threshold" (.var "threshold0")) (.seq (.ifElse (.var "group_right_1") (.assignField (.index (.field (.var "gcstate") "generations") (.int 1)) "threshold" (.var "threshold1")) .nop) (.seq (.ifElse (.var "group_right_2") (.assignField (.index (.field (.var "gcstate") "generations") (.int 2)) "threshold" (.var "threshold2")) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules_gcmodule_c_gc_set_threshold_impl_L155_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_threshold0 : CVal) (a_group_right_1 : CVal) (a_threshold1 : CVal) (a_group_right_2 : CVal) (a_threshold2 : CVal),
    ((a_group_right_1).truthy = true → (a_group_right_2).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_set_threshold_impl_L155_fn [a_module, a_threshold0, a_group_right_1, a_threshold1, a_group_right_2, a_threshold2] h = (CVal.opaque "Py_None" []))) ∧
    ((a_group_right_1).truthy = false → (a_group_right_2).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_set_threshold_impl_L155_fn [a_module, a_threshold0, a_group_right_1, a_threshold1, a_group_right_2, a_threshold2] h = (CVal.opaque "Py_None" []))) ∧
    ((a_group_right_1).truthy = false → (a_group_right_2).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_set_threshold_impl_L155_fn [a_module, a_threshold0, a_group_right_1, a_threshold1, a_group_right_2, a_threshold2] h = (CVal.opaque "Py_None" [])))

theorem c_Modules_gcmodule_c_gc_set_threshold_impl_L155_thm : c_Modules_gcmodule_c_gc_set_threshold_impl_L155_spec := by unfold c_Modules_gcmodule_c_gc_set_threshold_impl_L155_spec c_Modules_gcmodule_c_gc_set_threshold_impl_L155_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:256-337` (`getpath_joinpath`). -/
def c_Modules_getpath_c_getpath_joinpath_L256_fn (fuel : Nat) : CFunc :=
  { name := "getpath_joinpath"
    pyFile := "Modules/getpath.c"
    lineStart := 256
    lineEnd := 337
    params := ["_unused_self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "requires tuple of arguments")])) (.ret (.int 0))) .nop) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 7)])) .nop) (.seq (.callAssign "parts" "PyMem_Malloc" [(.binop .mul (.var "n") (.opaque "sizeof_wchar_t__" []))]) (.seq (.ifElse (.binop .eq (.var "parts") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memset" [(.var "parts"), (.int 0), (.binop .mul (.var "n") (.opaque "sizeof_wchar_t__" []))])) (.seq (.assignLocal "cchFinal" (.int 0)) (.seq (.assignLocal "first" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "s" (.index (.field (.var "args") "ob_item") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "s") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "cch" (.int 0)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "s")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.assignIndex (.var "parts") (.var "i") (.call "PyUnicode_AsWideCharString" [(.var "s"), (.unop .addr (.var "cch"))])) (.seq (.ifElse (.unop .not (.index (.var "parts") (.var "i"))) (.assignLocal "cchFinal" (.unop .neg (.int 1))) .nop) (.ifElse (.call "_Py_isabs" [(.index (.var "parts") (.var "i"))]) (.assignLocal "first" (.var "i")) .nop))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "all arguments to joinpath() must be str or None")])) (.assignLocal "cchFinal" (.unop .neg (.int 1)))))) (.assignLocal "cchFinal" (.binop .add (.var "cchFinal") (.binop .add (.var "cch") (.int 1)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "final" (.ite (.binop .gt (.var "cchFinal") (.int 0)) (.call "PyMem_Malloc" [(.binop .mul (.var "cchFinal") (.opaque "sizeof_wchar_t" []))]) (.int 0))) (.seq (.ifElse (.unop .not (.var "final")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.exprStmt (.call "PyMem_Free" [(.index (.var "parts") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "parts")])) (.seq (.ifElse (.var "cchFinal") (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.ret (.call "Py_GetConstant" [(.int 7)]))))) .nop) (.seq (.assignIndex (.var "final") (.int 0) (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.ifElse (.unop .not (.index (.var "parts") (.var "i"))) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ge (.var "i") (.var "first")) (.var "final")) (.ifElse (.unop .not (.index (.var "final") (.int 0))) (.exprStmt (.call "wcscpy" [(.var "final"), (.index (.var "parts") (.var "i"))])) (.ifElse (.binop .lt (.call "_Py_add_relfile" [(.var "final"), (.index (.var "parts") (.var "i")), (.var "cchFinal")]) (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.var "final")])) (.assignLocal "final" (.int 0))) .nop)) .nop) (.exprStmt (.call "PyMem_Free" [(.index (.var "parts") (.var "i"))])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "parts")])) (.seq (.ifElse (.unop .not (.var "final")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "failed to join paths")])) (.ret (.int 0))) .nop) (.seq (.callAssign "r" "PyUnicode_FromWideChar" [(.call "_Py_normpath" [(.var "final"), (.unop .neg (.int 1))]), (.unop .neg (.int 1))]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "final")])) (.ret (.var "r"))))))))))))))))))) }

def c_Modules_getpath_c_getpath_joinpath_L256_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a__unused_self : CVal) (o_args : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Modules_getpath_c_getpath_joinpath_L256_fn (fuel + 2)) [a__unused_self, (CVal.ptr o_args)] h).exc.isSome = true ∧ callCFuncRet (c_Modules_getpath_c_getpath_joinpath_L256_fn (fuel + 2)) [a__unused_self, (CVal.ptr o_args)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_2.2; let s_4 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_getpath_c_getpath_joinpath_L256_fn (fuel + 2)) [a__unused_self, (CVal.ptr o_args)] h = s_4.1)))

theorem c_Modules_getpath_c_getpath_joinpath_L256_thm : c_Modules_getpath_c_getpath_joinpath_L256_spec := by unfold c_Modules_getpath_c_getpath_joinpath_L256_spec c_Modules_getpath_c_getpath_joinpath_L256_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:341-423` (`getpath_readlines`). -/
def c_Modules_getpath_c_getpath_readlines_L341_fn (fuel : Nat) : CFunc :=
  { name := "getpath_readlines"
    pyFile := "Modules/getpath.c"
    lineStart := 341
    lineEnd := 423
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "path")) (.ret (.int 0)) .nop) (.seq (.callAssign "fp" "_Py_wfopen" [(.var "path"), (.str "L\"rb\"")]) (.seq (.ifElse (.unop .not (.var "fp")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "path")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "PyMem_Free" [(.var "path")])) (.seq (.callAssign "r" "PyList_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "r")) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "MAX_FILE" (.binop .mul (.int 32) (.int 1024))) (.seq (.callAssign "buffer" "PyMem_Malloc" [(.var "MAX_FILE")]) (.seq (.ifElse (.unop .not (.var "buffer")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "cb" "fread" [(.var "buffer"), (.int 1), (.var "MAX_FILE"), (.var "fp")]) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.seq (.ifElse (.unop .not (.var "cb")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buffer")])) (.ret (.var "r"))) .nop) (.seq (.ifElse (.binop .ge (.var "cb") (.var "MAX_FILE")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buffer")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_MemoryError"), (.str "cannot read file larger than 32KB during initialization")])) (.ret (.int 0))))) .nop) (.seq (.assignIndex (.var "buffer") (.var "cb") (.int 0)) (.seq (.callAssign "wbuffer" "_Py_DecodeUTF8_surrogateescape" [(.var "buffer"), (.var "cb"), (.unop .addr (.var "len"))]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buffer")])) (.seq (.ifElse (.unop .not (.var "wbuffer")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "p1" (.var "wbuffer")) (.seq (.assignLocal "p2" (.var "p1")) (.seq (.whileLoop fuel (.binop .ne (.call "wcschr" [(.var "p1"), (.int 10)]) (.int 0)) (.seq (.assignLocal "cb" (.binop .sub (.var "p2") (.var "p1"))) (.seq (.whileLoop fuel (.binop .and (.binop .ge (.var "cb") (.int 0)) (.binop .or (.binop .eq (.index (.var "p1") (.var "cb")) (.int 10)) (.binop .eq (.index (.var "p1") (.var "cb")) (.int 13)))) (.assignLocal "cb" (.binop .sub (.var "cb") (.int 1)))) (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.var "p1"), (.ite (.binop .ge (.var "cb") (.int 0)) (.binop .add (.var "cb") (.int 1)) (.int 0))]) (.seq (.ifElse (.binop .or (.unop .not (.var "u")) (.binop .lt (.call "PyList_Append" [(.var "r"), (.var "u")]) (.int 0))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "u")])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "r"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "u")])) (.assignLocal "p1" (.binop .add (.var "p2") (.int 1))))))))) (.seq (.ifElse (.binop .and (.binop .and (.var "r") (.var "p1")) (.unop .deref (.var "p1"))) (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.var "p1"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .or (.unop .not (.var "u")) (.binop .lt (.call "PyList_Append" [(.var "r"), (.var "u")]) (.int 0))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "r"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "u")])))) .nop) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wbuffer")])) (.ret (.var "r"))))))))))))))))))))))))))) }

def c_Modules_getpath_c_getpath_readlines_L341_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_getpath_readlines_L341_fn (fuel + 2)) [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_getpath_readlines_L341_fn (fuel + 2)) [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_wfopen" [s_2.1, (CVal.str "L\"rb\"")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_getpath_readlines_L341_fn (fuel + 2)) [a__unused_self, a_args] h = (CVal.int 0))))

theorem c_Modules_getpath_c_getpath_readlines_L341_thm : c_Modules_getpath_c_getpath_readlines_L341_spec := by unfold c_Modules_getpath_c_getpath_readlines_L341_spec c_Modules_getpath_c_getpath_readlines_L341_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:427-565` (`getpath_realpath`). -/
def c_Modules_getpath_c_getpath_realpath_L427_fn (fuel : Nat) : CFunc :=
  { name := "getpath_realpath"
    pyFile := "Modules/getpath.c"
    lineStart := 427
    lineEnd := 565
    params := ["_unused_self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "r" (.int 0)) (.seq (.assignLocal "nlink" (.int 0)) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "path")) .nop .nop) (.seq (.callAssign "path2" "_PyMem_RawWcsdup" [(.var "path")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "path")])) (.seq (.assignLocal "path" (.var "path2")) (.seq (.whileLoop fuel (.var "path") (.seq (.callAssign "linklen" "_Py_wreadlink" [(.var "path"), (.var "resolved"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) (.seq (.ifElse (.binop .eq (.var "linklen") (.unop .neg (.int 1))) (.callAssign "r" "PyUnicode_FromWideChar" [(.var "path"), (.unop .neg (.int 1))]) .nop) (.seq (.ifElse (.call "_Py_isabs" [(.var "resolved")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "path")])) (.callAssign "path" "_PyMem_RawWcsdup" [(.var "resolved")])) (.seq (.callAssign "s" "wcsrchr" [(.var "path"), (.int 47)]) (.seq (.ifElse (.var "s") (.exprStmt (.int 0)) .nop) (.seq (.callAssign "path2" "_Py_join_relfile" [(.var "path"), (.var "resolved")]) (.seq (.ifElse (.var "path2") (.callAssign "path2" "_Py_normpath" [(.var "path2"), (.unop .neg (.int 1))]) .nop) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "path")])) (.assignLocal "path" (.var "path2")))))))) (.seq (.assignLocal "nlink" (.binop .add (.var "nlink") (.int 1))) (.ifElse (.binop .ge (.var "nlink") (.int 40)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OSError"), (.str "maximum number of symbolic links reached")])) .nop)))))) (.seq (.ifElse (.unop .not (.var "path")) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "path")])) (.seq (.ret (.var "r")) (.ret (.call "_Py_NewRef" [(.var "pathobj")])))))))))))))) }

def c_Modules_getpath_c_getpath_realpath_L427_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_getpath_realpath_L427_fn (fuel + 2)) [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyMem_RawWcsdup" [s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (s_3.1).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet (c_Modules_getpath_c_getpath_realpath_L427_fn (fuel + 2)) [a__unused_self, a_args] h = (CVal.int 0))))

theorem c_Modules_getpath_c_getpath_realpath_L427_thm : c_Modules_getpath_c_getpath_realpath_L427_spec := by unfold c_Modules_getpath_c_getpath_realpath_L427_spec c_Modules_getpath_c_getpath_realpath_L427_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:615-639` (`funcs_to_dict`). -/
def c_Modules_getpath_c_funcs_to_dict_L615_fn (fuel : Nat) : CFunc :=
  { name := "funcs_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 615
    lineEnd := 639
    params := ["dict", "warnings"]
    body := (.seq (.seq (.assignLocal "m" (.var "getpath_methods")) (.whileLoop fuel (.field (.var "m") "ml_name") (.seq (.seq (.callAssign "f" "PyCMethod_New" [(.var "m"), (.int 0), (.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.var "f")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.field (.var "m") "ml_name"), (.var "f")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.ret (.int 0))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "f")]))))) (.assignLocal "m" (.binop .add (.var "m") (.int 1)))))) (.seq (.assignLocal "m2" (.ite (.var "warnings") (.unop .addr (.var "getpath_warn_method")) (.unop .addr (.var "getpath_nowarn_method")))) (.seq (.callAssign "f" "PyCMethod_New" [(.var "m2"), (.int 0), (.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.var "f")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.field (.var "m2") "ml_name"), (.var "f")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.ret (.int 1)))))))) }

def c_Modules_getpath_c_funcs_to_dict_L615_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_dict : CVal) (a_warnings : CVal),
    (let s_1 := defaultCEnv "PyCMethod_New" [CVal.null, (CVal.int 0), (CVal.int 0), (CVal.int 0)] h; (((fieldVal h CVal.null "ml_name")).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_funcs_to_dict_L615_fn (fuel + 2)) [a_dict, a_warnings] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCMethod_New" [(if (a_warnings).truthy then ((evalUnOp .addr CVal.null), h) else ((evalUnOp .addr CVal.null), h)).1, (CVal.int 0), (CVal.int 0), (CVal.int 0)] (if (a_warnings).truthy then ((evalUnOp .addr CVal.null), h) else ((evalUnOp .addr CVal.null), h)).2; (((fieldVal h CVal.null "ml_name")).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules_getpath_c_funcs_to_dict_L615_fn (fuel + 2)) [a_dict, a_warnings] h = (CVal.int 0))))

theorem c_Modules_getpath_c_funcs_to_dict_L615_thm : c_Modules_getpath_c_funcs_to_dict_L615_spec := by unfold c_Modules_getpath_c_funcs_to_dict_L615_spec c_Modules_getpath_c_funcs_to_dict_L615_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:688-738` (`env_to_dict`). -/
def c_Modules_getpath_c_env_to_dict_L688_fn : CFunc :=
  { name := "env_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 688
    lineEnd := 738
    params := ["dict", "key", "and_clear"]
    body := (.seq (.assignLocal "u" (.int 0)) (.seq (.assignLocal "r" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "v" "getenv" [(.unop .addr (.index (.var "key") (.int 4)))]) (.seq (.ifElse (.var "v") (.seq (.callAssign "w" "Py_DecodeLocale" [(.var "v"), (.unop .addr (.var "len"))]) (.ifElse (.var "w") (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.var "w"), (.var "len")]) (.seq (.ifElse (.unop .not (.var "u")) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.exprStmt (.call "PyMem_RawFree" [(.var "w")])))) .nop)) .nop) (.seq (.ifElse (.var "u") (.seq (.assignLocal "r" (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.var "u")]) (.int 0))) (.exprStmt (.call "Py_DECREF" [(.var "u")]))) (.assignLocal "r" (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)))) (.seq (.ifElse (.binop .and (.var "r") (.var "and_clear")) (.exprStmt (.call "unsetenv" [(.unop .addr (.index (.var "key") (.int 4)))])) .nop) (.ret (.var "r")))))))))) }

def c_Modules_getpath_c_env_to_dict_L688_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (o_key : Nat) (a_and_clear : CVal),
    (let s_1 := defaultCEnv "getenv" [(evalUnOp .addr (h.arr o_key 4))] h; let s_2 := defaultCEnv "PyDict_SetItemString" [a_dict, (CVal.ptr o_key), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; ((s_1.1).truthy = false → ((CVal.int 0)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) a_and_clear)).truthy = true → (callCFuncRet c_Modules_getpath_c_env_to_dict_L688_fn [a_dict, (CVal.ptr o_key), a_and_clear] h = (evalBinOp .eq s_2.1 (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "getenv" [(evalUnOp .addr (h.arr o_key 4))] h; let s_2 := defaultCEnv "PyDict_SetItemString" [a_dict, (CVal.ptr o_key), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; ((s_1.1).truthy = false → ((CVal.int 0)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) a_and_clear)).truthy = false → (callCFuncRet c_Modules_getpath_c_env_to_dict_L688_fn [a_dict, (CVal.ptr o_key), a_and_clear] h = (evalBinOp .eq s_2.1 (CVal.int 0)))))

theorem c_Modules_getpath_c_env_to_dict_L688_thm : c_Modules_getpath_c_env_to_dict_L688_spec := by unfold c_Modules_getpath_c_env_to_dict_L688_spec c_Modules_getpath_c_env_to_dict_L688_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:862-987` (`_PyConfig_InitPathConfig`). -/
def c_Modules_getpath_c__PyConfig_InitPathConfig_L862_fn : CFunc :=
  { name := "_PyConfig_InitPathConfig"
    pyFile := "Modules/getpath.c"
    lineStart := 862
    lineEnd := 987
    params := ["config", "compute_path_config"]
    body := (.seq (.callAssign "status" "_PyPathConfig_ReadGlobal" [(.var "config")]) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "status") "_type") (.int 0)) (.unop .not (.var "compute_path_config"))) (.ret (.var "status")) .nop) (.seq (.ifElse (.unop .not (.call "_PyThreadState_GET" [])) (.ret (.call "PyStatus_Error" [(.str "cannot calculate path configuration without GIL")])) .nop) (.seq (.callAssign "configDict" "_PyConfig_AsDict" [(.var "config")]) (.seq (.ifElse (.unop .not (.var "configDict")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.call "PyStatus_NoMemory" []))) .nop) (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "dict")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "configDict")])) (.ret (.call "PyStatus_NoMemory" [])))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.str "config"), (.var "configDict")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "configDict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.call "PyStatus_NoMemory" []))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "configDict")])) (.seq (.callAssign "co" "_Py_Get_Getpath_CodeObject" []) (.seq (.ifElse (.binop .or (.unop .not (.var "co")) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "co"), (.unop .addr (.var "PyCode_Type"))]))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "co")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.call "PyStatus_Error" [(.str "error reading frozen getpath.py")]))))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "os_name"), (.str "posix")])) (.unop .not (.call "int_to_dict" [(.var "dict"), (.str "WITH_NEXT_FRAMEWORK"), (.int 0)]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "PREFIX"), (.opaque "RecoveryExpr" [])]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "EXEC_PREFIX"), (.opaque "RecoveryExpr" [])]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "PYTHONPATH"), (.int 0)]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "VPATH"), (.opaque "RecoveryExpr" [])]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "PLATLIBDIR"), (.opaque "RecoveryExpr" [])]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "PYDEBUGEXT"), (.int 0)]))) (.unop .not (.call "int_to_dict" [(.var "dict"), (.str "VERSION_MAJOR"), (.int 3)]))) (.unop .not (.call "int_to_dict" [(.var "dict"), (.str "VERSION_MINOR"), (.int 15)]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "PYWINVER"), (.int 0)]))) (.unop .not (.call "wchar_to_dict" [(.var "dict"), (.str "EXE_SUFFIX"), (.int 0)]))) (.unop .not (.call "env_to_dict" [(.var "dict"), (.str "ENV_PATH"), (.int 0)]))) (.unop .not (.call "env_to_dict" [(.var "dict"), (.str "ENV_PYTHONHOME"), (.int 0)]))) (.unop .not (.call "env_to_dict" [(.var "dict"), (.str "ENV_PYTHONEXECUTABLE"), (.int 0)]))) (.unop .not (.call "env_to_dict" [(.var "dict"), (.str "ENV___PYVENV_LAUNCHER__"), (.int 1)]))) (.unop .not (.call "progname_to_dict" [(.var "dict"), (.str "real_executable")]))) (.unop .not (.call "library_to_dict" [(.var "dict"), (.str "library")]))) (.unop .not (.call "wchar_to_dict" [(.var "dict"), (.str "executable_dir"), (.int 0)]))) (.unop .not (.call "wchar_to_dict" [(.var "dict"), (.str "py_setpath"), (.call "_PyPathConfig_GetGlobalModuleSearchPath" [])]))) (.unop .not (.call "funcs_to_dict" [(.var "dict"), (.field (.var "config") "pathconfig_warnings")]))) (.unop .not (.call "decode_to_dict" [(.var "dict"), (.str "ABI_THREAD"), (.str "")]))) (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.str "winreg"), (.unop .addr (.opaque "Py_None" []))]) (.int 0))) (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.str "__builtins__"), (.call "PyEval_GetBuiltins" [])]) (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while preparing getpath")])) (.ret (.call "PyStatus_Error" [(.str "error evaluating initial values")]))))) .nop) (.seq (.callAssign "r" "PyEval_EvalCode" [(.var "co"), (.var "dict"), (.var "dict")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.seq (.ifElse (.unop .not (.var "r")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while running getpath")])) (.ret (.call "PyStatus_Error" [(.str "error evaluating path")])))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.ifElse (.binop .lt (.call "_PyConfig_FromDict" [(.var "config"), (.var "configDict")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while reading getpath results")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.call "PyStatus_Error" [(.str "error getting getpath results")])))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.opaque "compound_lit" [])))))))))))))))))))) }

def c_Modules_getpath_c__PyConfig_InitPathConfig_L862_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat) (a_compute_path_config : CVal),
    (let s_1 := defaultCEnv "_PyPathConfig_ReadGlobal" [(CVal.ptr o_config)] h; (((evalBinOp .or (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_type") (CVal.int 0)) (evalUnOp .not a_compute_path_config))).truthy = true → (callCFuncRet c_Modules_getpath_c__PyConfig_InitPathConfig_L862_fn [(CVal.ptr o_config), a_compute_path_config] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyPathConfig_ReadGlobal" [(CVal.ptr o_config)] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "PyStatus_Error" [(CVal.str "cannot calculate path configuration without GIL")] s_2.2; (((evalBinOp .or (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_type") (CVal.int 0)) (evalUnOp .not a_compute_path_config))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_getpath_c__PyConfig_InitPathConfig_L862_fn [(CVal.ptr o_config), a_compute_path_config] h = s_3.1)))

theorem c_Modules_getpath_c__PyConfig_InitPathConfig_L862_thm : c_Modules_getpath_c__PyConfig_InitPathConfig_L862_spec := by unfold c_Modules_getpath_c__PyConfig_InitPathConfig_L862_spec c_Modules_getpath_c__PyConfig_InitPathConfig_L862_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:567-596` (`find_hash_info_by_name`). -/
def c_Modules_hmacmodule_c_find_hash_info_by_name_L567_fn : CFunc :=
  { name := "find_hash_info_by_name"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 567
    lineEnd := 596
    params := ["state", "name", "info"]
    body := (.seq (.callAssign "utf8name" "PyUnicode_AsUTF8" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "utf8name") (.int 0)) .nop .nop) (.seq (.ifElse (.call "find_hash_info_by_utf8name" [(.var "state"), (.var "utf8name"), (.var "info")]) (.ret (.int 1)) .nop) (.seq (.callAssign "lower" "PyObject_CallMethodNoArgs" [(.var "name"), (.field (.var "state") "str_lower")]) (.seq (.ifElse (.binop .eq (.var "lower") (.int 0)) .nop .nop) (.seq (.callAssign "utf8lower" "PyUnicode_AsUTF8" [(.var "lower")]) (.seq (.ifElse (.binop .eq (.var "utf8lower") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "lower")])) .nop) (.seq (.callAssign "found" "find_hash_info_by_utf8name" [(.var "state"), (.var "utf8lower"), (.var "info")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "lower")])) (.seq (.ret (.var "found")) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))))))))))))) }

def c_Modules_hmacmodule_c_find_hash_info_by_name_L567_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_name : CVal) (a_info : CVal),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8" [a_name] h; let s_2 := defaultCEnv "find_hash_info_by_utf8name" [(CVal.ptr o_state), s_1.1, a_info] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_by_name_L567_fn [(CVal.ptr o_state), a_name, a_info] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8" [a_name] h; let s_2 := defaultCEnv "find_hash_info_by_utf8name" [(CVal.ptr o_state), s_1.1, a_info] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_by_name_L567_fn [(CVal.ptr o_state), a_name, a_info] h = (CVal.int 1))))

theorem c_Modules_hmacmodule_c_find_hash_info_by_name_L567_thm : c_Modules_hmacmodule_c_find_hash_info_by_name_L567_spec := by unfold c_Modules_hmacmodule_c_find_hash_info_by_name_L567_spec c_Modules_hmacmodule_c_find_hash_info_by_name_L567_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:747-800` (`_hmac_new_impl`). -/
def c_Modules_hmacmodule_c__hmac_new_impl_L747_fn : CFunc :=
  { name := "_hmac_new_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 747
    lineEnd := 800
    params := ["module", "keyobj", "msgobj", "hash_info_ref"]
    body := (.seq (.callAssign "state" "get_hmacmodule_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.var "hash_info_ref") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "new() missing 1 required argument 'digestmod'")])) (.ret (.int 0))) .nop) (.seq (.callAssign "info" "find_hash_info" [(.var "state"), (.var "hash_info_ref")]) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "self" "hmac_new_object" [(.field (.var "state") "hmac_type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "hmac_set_hinfo" [(.var "state"), (.var "self"), (.var "info")])) (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "keyobj"), (.unop .addr (.var "key"))]) (.int 0)) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) .nop) (.seq (.callAssign "rc" "hmac_new_initial_state" [(.var "self"), (.field (.var "key") "buf"), (.field (.var "key") "len")]) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "key"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "msgobj") (.int 0)) (.binop .ne (.var "msgobj") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "msgobj"), (.unop .addr (.var "msg"))]) (.int 0)) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) .nop) (.seq (.ifElse (.binop .gt (.field (.var "msg") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "code" "_hacl_hmac_state_update" [(.field (.var "self") "state"), (.field (.var "msg") "buf"), (.field (.var "msg") "len")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.callAssign "code" "_hacl_hmac_state_update" [(.field (.var "self") "state"), (.field (.var "msg") "buf"), (.field (.var "msg") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msg"))])) (.seq (.callAssign "rc" "_hacl_convert_errno" [(.var "code")]) (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))))))))))))))))) }

def c_Modules_hmacmodule_c__hmac_new_impl_L747_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_keyobj : CVal) (a_msgobj : CVal) (a_hash_info_ref : CVal),
    (((evalBinOp .eq a_hash_info_ref (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c__hmac_new_impl_L747_fn [a_module, a_keyobj, a_msgobj, a_hash_info_ref] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hmac_new_impl_L747_fn [a_module, a_keyobj, a_msgobj, a_hash_info_ref] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "get_hmacmodule_state" [a_module] h; let s_2 := defaultCEnv "find_hash_info" [s_1.1, a_hash_info_ref] s_1.2; (((evalBinOp .eq a_hash_info_ref (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_new_impl_L747_fn [a_module, a_keyobj, a_msgobj, a_hash_info_ref] h = (CVal.int 0))))

theorem c_Modules_hmacmodule_c__hmac_new_impl_L747_thm : c_Modules_hmacmodule_c__hmac_new_impl_L747_spec := by unfold c_Modules_hmacmodule_c__hmac_new_impl_L747_spec c_Modules_hmacmodule_c__hmac_new_impl_L747_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1414-1486` (`py_hmac_hinfo_ht_new`). -/
def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_fn (fuel : Nat) : CFunc :=
  { name := "py_hmac_hinfo_ht_new"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1414
    lineEnd := 1486
    params := []
    body := (.seq (.callAssign "table" "_Py_hashtable_new_full" [(.var "py_hmac_hinfo_ht_hash"), (.var "py_hmac_hinfo_ht_comp"), (.int 0), (.var "py_hmac_hinfo_ht_free"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "table") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.seq (.assignLocal "e" (.var "py_hmac_static_hinfo")) (.whileLoop fuel (.binop .ne (.field (.var "e") "name") (.int 0)) (.seq (.seq (.exprStmt (.call "assert_is_static_hmac_hash_kind" [(.field (.var "e") "kind")])) (.seq (.callAssign "value" "PyMem_Malloc" [(.opaque "sizeof_py_hmac_hinfo" [])]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "value"), (.var "e"), (.opaque "sizeof_py_hmac_hinfo" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "value") "refcnt" (.int 0)) (.seq (.seq (.callAssign "rc" "py_hmac_hinfo_ht_add" [(.var "table"), (.field (.var "e") "name"), (.var "value")]) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ifElse (.binop .eq (.field (.var "value") "refcnt") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.var "value")])) .nop) (.ifElse (.binop .eq (.var "rc") (.int 1)) (.assignField (.var "value") "refcnt" (.binop .add (.field (.var "value") "refcnt") (.int 1))) .nop))) (.seq (.seq (.callAssign "rc" "py_hmac_hinfo_ht_add" [(.var "table"), (.field (.var "e") "hashlib_name"), (.var "value")]) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ifElse (.binop .eq (.field (.var "value") "refcnt") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.var "value")])) .nop) (.ifElse (.binop .eq (.var "rc") (.int 1)) (.assignField (.var "value") "refcnt" (.binop .add (.field (.var "value") "refcnt") (.int 1))) .nop))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "value") "display_name" (.call "PyUnicode_FromString" [(.ite (.binop .eq (.field (.var "e") "hashlib_name") (.int 0)) (.field (.var "e") "name") (.field (.var "e") "hashlib_name"))])) (.ifElse (.binop .eq (.field (.var "value") "display_name") (.int 0)) .nop .nop)))))))))))) (.assignLocal "e" (.binop .add (.var "e") (.int 1)))))) (.seq (.ret (.var "table")) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.var "table")])) (.ret (.int 0))))))) }

def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, (CVal.int 0), CVal.null, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 CVal.null "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_fn (fuel + 2)) [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, (CVal.int 0), CVal.null, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_fn (fuel + 2)) [] h).exc.isSome = true ∧ callCFuncRet (c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_thm : c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_spec := by unfold c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_spec c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1499-1514` (`hmacmodule_init_exceptions`). -/
def c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_fn : CFunc :=
  { name := "hmacmodule_init_exceptions"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1499
    lineEnd := 1514
    params := ["module", "state"]
    body := (.seq (.seq (.assignField (.var "state") "unknown_hash_error" (.call "PyErr_NewException" [(.str "_hmac.UnknownHashError"), (.var "PyExc_ValueError"), (.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "state") "unknown_hash_error") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyModule_AddObjectRef" [(.var "module"), (.str "UnknownHashError"), (.field (.var "state") "unknown_hash_error")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.ret (.int 0))) }

def c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_state : Nat),
    (let s_1 := defaultCEnv "PyErr_NewException" [(CVal.str "_hmac.UnknownHashError"), CVal.null, (CVal.int 0)] h; (((evalBinOp .eq ((s_1.2.setField o_state "unknown_hash_error" s_1.1).fields o_state "unknown_hash_error") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_fn [a_module, (CVal.ptr o_state)] h).fields o_state "unknown_hash_error" = s_1.1 ∧ (∀ f' : String, f' ≠ "unknown_hash_error" → (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_fn [a_module, (CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_fn [a_module, (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_thm : c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_spec c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1517-1529` (`hmacmodule_init_hmac_type`). -/
def c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_fn : CFunc :=
  { name := "hmacmodule_init_hmac_type"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1517
    lineEnd := 1529
    params := ["module", "state"]
    body := (.seq (.assignField (.var "state") "hmac_type" (.call "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "HMAC_Type_spec")), (.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "state") "hmac_type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddType" [(.var "module"), (.field (.var "state") "hmac_type")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_state : Nat),
    (let s_1 := defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq ((s_1.2.setField o_state "hmac_type" s_1.1).fields o_state "hmac_type") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_fn [a_module, (CVal.ptr o_state)] h).fields o_state "hmac_type" = s_1.1 ∧ (∀ f' : String, f' ≠ "hmac_type" → (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_fn [a_module, (CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_fn [a_module, (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_thm : c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_spec c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_fn; c_wp_loop

/-- Mirror of `Modules/main.c:37-78` (`pymain_init`). -/
def c_Modules_main_c_pymain_init_L37_fn : CFunc :=
  { name := "pymain_init"
    pyFile := "Modules/main.c"
    lineStart := 37
    lineEnd := 78
    params := ["args"]
    body := (.seq (.callAssign "status" "_PyRuntime_Initialize" []) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.ret (.var "status")) .nop) (.seq (.exprStmt (.call "PyPreConfig_InitPythonConfig" [(.unop .addr (.var "preconfig"))])) (.seq (.callAssign "status" "_Py_PreInitializeFromPyArgv" [(.unop .addr (.var "preconfig")), (.var "args")]) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.ret (.var "status")) .nop) (.seq (.exprStmt (.call "PyConfig_InitPythonConfig" [(.unop .addr (.var "config"))])) (.seq (.ifElse (.field (.var "args") "use_bytes_argv") (.callAssign "status" "PyConfig_SetBytesArgv" [(.unop .addr (.var "config")), (.field (.var "args") "argc"), (.field (.var "args") "bytes_argv")]) (.callAssign "status" "PyConfig_SetArgv" [(.unop .addr (.var "config")), (.field (.var "args") "argc"), (.field (.var "args") "wchar_argv")])) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) .nop .nop) (.seq (.callAssign "status" "Py_InitializeFromConfig" [(.unop .addr (.var "config"))]) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) .nop .nop) (.seq (.assignLocal "status" (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyConfig_Clear" [(.unop .addr (.var "config"))])) (.ret (.var "status")))))))))))))) }

def c_Modules_main_c_pymain_init_L37_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat),
    (let s_1 := defaultCEnv "_PyRuntime_Initialize" [] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_type") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_init_L37_fn [(CVal.ptr o_args)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyRuntime_Initialize" [] h; let s_2 := defaultCEnv "PyPreConfig_InitPythonConfig" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_PreInitializeFromPyArgv" [(evalUnOp .addr CVal.null), (CVal.ptr o_args)] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "_type") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "_type") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_init_L37_fn [(CVal.ptr o_args)] h = s_3.1)))

theorem c_Modules_main_c_pymain_init_L37_thm : c_Modules_main_c_pymain_init_L37_spec := by unfold c_Modules_main_c_pymain_init_L37_spec c_Modules_main_c_pymain_init_L37_fn; c_wp_loop

/-- Mirror of `Modules/main.c:211-242` (`pymain_import_readline`). -/
def c_Modules_main_c_pymain_import_readline_L211_fn : CFunc :=
  { name := "pymain_import_readline"
    pyFile := "Modules/main.c"
    lineStart := 211
    lineEnd := 242
    params := ["config"]
    body := (.seq (.ifElse (.binop .lt (.call "pymain_check_signals" []) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.var "config") "isolated") (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.unop .not (.field (.var "config") "inspect")) (.call "config_run_code" [(.var "config")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "isatty" [(.call "fileno" [(.var "stdin")])])) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "readline")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "Py_DECREF" [(.var "mod")]))) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "rlcompleter")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "Py_DECREF" [(.var "mod")]))) (.ret (.int 0)))))))))) }

def c_Modules_main_c_pymain_import_readline_L211_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    (let s_1 := defaultCEnv "pymain_check_signals" [] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_import_readline_L211_fn [(CVal.ptr o_config)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pymain_check_signals" [] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_config "isolated")).truthy = true → (callCFuncRet c_Modules_main_c_pymain_import_readline_L211_fn [(CVal.ptr o_config)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pymain_check_signals" [] h; let s_2 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_config "isolated")).truthy = false → ((evalBinOp .and (evalUnOp .not (s_1.2.fields o_config "inspect")) s_2.1)).truthy = true → (callCFuncRet c_Modules_main_c_pymain_import_readline_L211_fn [(CVal.ptr o_config)] h = (CVal.int 0))))

theorem c_Modules_main_c_pymain_import_readline_L211_thm : c_Modules_main_c_pymain_import_readline_L211_spec := by unfold c_Modules_main_c_pymain_import_readline_L211_spec c_Modules_main_c_pymain_import_readline_L211_fn; c_wp_loop

/-- Mirror of `Modules/main.c:246-289` (`pymain_run_command`). -/
def c_Modules_main_c_pymain_run_command_L246_fn : CFunc :=
  { name := "pymain_run_command"
    pyFile := "Modules/main.c"
    lineStart := 246
    lineEnd := 289
    params := ["command"]
    body := (.seq (.callAssign "unicode" "PyUnicode_FromWideChar" [(.var "command"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "cpython.run_command"), (.str "O"), (.var "unicode")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unicode")])) (.ret (.call "pymain_exit_err_print" []))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "unicode"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_PyUnicode_Dedent" [(.var "unicode")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) .nop .nop) (.seq (.callAssign "bytes" "PyUnicode_AsUTF8String" [(.var "unicode")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unicode")])) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) .nop .nop) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignField (.var "cf") "cf_flags" (.binop .bor (.field (.var "cf") "cf_flags") (.int 2048))) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "string_obj" "PyUnicode_FromString" [(.str "<string>")]) (.seq (.ifElse (.binop .ne (.var "string_obj") (.int 0)) (.seq (.callAssign "result" "_PyRun_SimpleString" [(.call "PyBytes_AsString" [(.var "bytes")]), (.var "string_obj"), (.unop .addr (.var "cf"))]) (.exprStmt (.call "Py_DECREF" [(.var "string_obj")]))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "Unable to decode the command from the command line:\\n")])) (.ret (.call "pymain_exit_err_print" []))))))))))))))))))) }

def c_Modules_main_c_pymain_run_command_L246_spec : Prop :=
  ∀ (h : CHeap) (a_command : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_command, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_command"), (CVal.str "O"), s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "pymain_exit_err_print" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_command_L246_fn [a_command] h = s_4.1)))

theorem c_Modules_main_c_pymain_run_command_L246_thm : c_Modules_main_c_pymain_run_command_L246_spec := by unfold c_Modules_main_c_pymain_run_command_L246_spec c_Modules_main_c_pymain_run_command_L246_fn; c_wp_loop

/-- Mirror of `Modules/main.c:293-352` (`pymain_run_pyrepl`). -/
def c_Modules_main_c_pymain_run_pyrepl_L293_fn : CFunc :=
  { name := "pymain_run_pyrepl"
    pyFile := "Modules/main.c"
    lineStart := 293
    lineEnd := 352
    params := ["pythonstartup"]
    body := (.seq (.assignLocal "exitcode" (.int 0)) (.seq (.assignLocal "console" (.int 0)) (.seq (.assignLocal "empty_tuple" (.int 0)) (.seq (.assignLocal "kwargs" (.int 0)) (.seq (.assignLocal "console_result" (.int 0)) (.seq (.assignLocal "main_module" (.int 0)) (.seq (.callAssign "pyrepl" "PyImport_ImportModule" [(.str "_pyrepl.main")]) (.seq (.ifElse (.binop .eq (.var "pyrepl") (.int 0)) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not import _pyrepl.main\\n")])) .nop) (.seq (.callAssign "console" "PyObject_GetAttrString" [(.var "pyrepl"), (.str "interactive_console")]) (.seq (.ifElse (.binop .eq (.var "console") (.int 0)) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not access _pyrepl.main.interactive_console\\n")])) .nop) (.seq (.callAssign "empty_tuple" "PyTuple_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "empty_tuple") (.int 0)) .nop .nop) (.seq (.callAssign "kwargs" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "kwargs") (.int 0)) .nop .nop) (.seq (.callAssign "main_module" "PyImport_AddModuleRef" [(.str "__main__")]) (.seq (.ifElse (.binop .eq (.var "main_module") (.int 0)) .nop .nop) (.seq (.assignLocal "value" (.ite (.var "pythonstartup") (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.seq (.ifElse (.binop .or (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "mainmodule"), (.var "main_module")]) (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "pythonstartup"), (.var "value")])) .nop .nop) (.seq (.callAssign "console_result" "PyObject_Call" [(.var "console"), (.var "empty_tuple"), (.var "kwargs")]) (.seq (.ifElse (.binop .eq (.var "console_result") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "console_result")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "kwargs")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "empty_tuple")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "console")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "pyrepl")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "main_module")])) (.seq (.ret (.var "exitcode")) (.callAssign "exitcode" "pymain_exit_err_print" [])))))))))))))))))))))))))))) }

def c_Modules_main_c_pymain_run_pyrepl_L293_spec : Prop :=
  ∀ (h : CHeap) (a_pythonstartup : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_pyrepl.main")] h; let s_2 := defaultCEnv "fprintf" [CVal.null, (CVal.str "Could not import _pyrepl.main\\n")] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttrString" [s_1.1, (CVal.str "interactive_console")] s_2.2; let s_4 := defaultCEnv "fprintf" [CVal.null, (CVal.str "Could not access _pyrepl.main.interactive_console\\n")] s_3.2; let s_5 := defaultCEnv "PyTuple_New" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "PyDict_New" [] s_5.2; let s_7 := defaultCEnv "PyImport_AddModuleRef" [(CVal.str "__main__")] s_6.2; let s_8 := defaultCEnv "PyDict_SetItemString" [s_6.1, (CVal.str "mainmodule"), s_7.1] (if (a_pythonstartup).truthy then ((evalUnOp .addr (CVal.bool true)), s_7.2) else ((evalUnOp .addr (CVal.bool false)), s_7.2)).2; let s_9 := defaultCEnv "PyDict_SetItemString" [s_6.1, (CVal.str "pythonstartup"), (if (a_pythonstartup).truthy then ((evalUnOp .addr (CVal.bool true)), s_7.2) else ((evalUnOp .addr (CVal.bool false)), s_7.2)).1] s_8.2; let s_10 := defaultCEnv "PyObject_Call" [s_3.1, s_5.1, s_6.1] s_9.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → ((evalBinOp .or s_8.1 s_9.1)).truthy = true → ((evalBinOp .eq s_10.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_pyrepl_L293_fn [a_pythonstartup] h = (CVal.int 0))))

theorem c_Modules_main_c_pymain_run_pyrepl_L293_thm : c_Modules_main_c_pymain_run_pyrepl_L293_spec := by unfold c_Modules_main_c_pymain_run_pyrepl_L293_spec c_Modules_main_c_pymain_run_pyrepl_L293_fn; c_wp_loop

/-- Mirror of `Modules/main.c:356-391` (`pymain_run_module`). -/
def c_Modules_main_c_pymain_run_module_L356_fn : CFunc :=
  { name := "pymain_run_module"
    pyFile := "Modules/main.c"
    lineStart := 356
    lineEnd := 391
    params := ["modname", "set_argv0"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "cpython.run_module"), (.str "u"), (.var "modname")]) (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.callAssign "runmodule" "PyImport_ImportModuleAttrString" [(.str "runpy"), (.str "_run_module_as_main")]) (.seq (.ifElse (.binop .eq (.var "runmodule") (.int 0)) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not import runpy._run_module_as_main\\n")])) (.ret (.call "pymain_exit_err_print" []))) .nop) (.seq (.callAssign "module" "PyUnicode_FromWideChar" [(.var "modname"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not convert module name to unicode\\n")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "runmodule")])) (.ret (.call "pymain_exit_err_print" [])))) .nop) (.seq (.callAssign "runargs" "_PyTuple_FromPair" [(.var "module"), (.ite (.var "set_argv0") (.unop .addr (.bool true)) (.unop .addr (.bool false)))]) (.seq (.ifElse (.binop .eq (.var "runargs") (.int 0)) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not create arguments for runpy._run_module_as_main\\n")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "runmodule")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.ret (.call "pymain_exit_err_print" []))))) .nop) (.seq (.callAssign "result" "PyObject_Call" [(.var "runmodule"), (.var "runargs"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "runmodule")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "runargs")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))))))))))))))) }

def c_Modules_main_c_pymain_run_module_L356_spec : Prop :=
  ∀ (h : CHeap) (a_modname : CVal) (a_set_argv0 : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_module"), (CVal.str "u"), a_modname] h; let s_2 := defaultCEnv "pymain_exit_err_print" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_module_L356_fn [a_modname, a_set_argv0] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_module"), (CVal.str "u"), a_modname] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "runpy"), (CVal.str "_run_module_as_main")] s_1.2; let s_3 := defaultCEnv "fprintf" [CVal.null, (CVal.str "Could not import runpy._run_module_as_main\\n")] s_2.2; let s_4 := defaultCEnv "pymain_exit_err_print" [] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_module_L356_fn [a_modname, a_set_argv0] h = s_4.1)))

theorem c_Modules_main_c_pymain_run_module_L356_thm : c_Modules_main_c_pymain_run_module_L356_spec := by unfold c_Modules_main_c_pymain_run_module_L356_spec c_Modules_main_c_pymain_run_module_L356_fn; c_wp_loop

/-- Mirror of `Modules/main.c:468-524` (`pymain_run_startup`). -/
def c_Modules_main_c_pymain_run_startup_L468_fn : CFunc :=
  { name := "pymain_run_startup"
    pyFile := "Modules/main.c"
    lineStart := 468
    lineEnd := 524
    params := ["config", "exitcode"]
    body := (.seq (.assignLocal "ret" (.int 0)) (.seq (.ifElse (.unop .not (.field (.var "config") "use_environment")) (.ret (.int 0)) .nop) (.seq (.assignLocal "startup" (.int 0)) (.seq (.callAssign "env" "_Py_GetEnv" [(.field (.var "config") "use_environment"), (.str "PYTHONSTARTUP")]) (.seq (.ifElse (.binop .eq (.var "env") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "startup" "PyUnicode_DecodeFSDefault" [(.var "env")]) (.seq (.ifElse (.binop .eq (.var "startup") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "cpython.run_startup"), (.str "O"), (.var "startup")]) (.int 0)) .nop .nop) (.seq (.callAssign "fp" "Py_fopen" [(.var "startup"), (.str "r")]) (.seq (.ifElse (.binop .eq (.var "fp") (.int 0)) (.seq (.assignLocal "save_errno" (.unop .deref (.call "__errno_location" []))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "Could not open PYTHONSTARTUP\\n")])) (.seq (.exprStmt (.var "save_errno")) (.exprStmt (.call "PyErr_SetFromErrnoWithFilenameObjects" [(.var "PyExc_OSError"), (.var "startup"), (.int 0)])))))) .nop) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.callAssign "result" "_PyRun_SimpleFile" [(.var "fp"), (.var "startup"), (.int 0), (.unop .addr (.var "cf"))]) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "startup")])) (.seq (.ret (.var "ret")) (.callAssign "ret" "pymain_err_print" [(.var "exitcode")])))))))))))))))))) }

def c_Modules_main_c_pymain_run_startup_L468_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat) (a_exitcode : CVal),
    (((evalUnOp .not (h.fields o_config "use_environment"))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_startup_L468_fn [(CVal.ptr o_config), a_exitcode] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_GetEnv" [(h.fields o_config "use_environment"), (CVal.str "PYTHONSTARTUP")] h; (((evalUnOp .not (h.fields o_config "use_environment"))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_startup_L468_fn [(CVal.ptr o_config), a_exitcode] h = (CVal.int 0))))

theorem c_Modules_main_c_pymain_run_startup_L468_thm : c_Modules_main_c_pymain_run_startup_L468_spec := by unfold c_Modules_main_c_pymain_run_startup_L468_spec c_Modules_main_c_pymain_run_startup_L468_fn; c_wp_loop

/-- Mirror of `Modules/main.c:530-557` (`pymain_run_interactive_hook`). -/
def c_Modules_main_c_pymain_run_interactive_hook_L530_fn : CFunc :=
  { name := "pymain_run_interactive_hook"
    pyFile := "Modules/main.c"
    lineStart := 530
    lineEnd := 557
    params := ["exitcode"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttrString" [(.str "__interactivehook__"), (.unop .addr (.var "hook"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "hook") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "cpython.run_interactivehook"), (.str "O"), (.var "hook")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "hook")])) .nop) (.seq (.callAssign "result" "_PyObject_CallNoArgs" [(.var "hook")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "hook")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "Failed calling sys.__interactivehook__\\n")])) (.ret (.call "pymain_err_print" [(.var "exitcode")]))))))))))) }

def c_Modules_main_c_pymain_run_interactive_hook_L530_spec : Prop :=
  ∀ (h : CHeap) (a_exitcode : CVal),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttrString" [(CVal.str "__interactivehook__"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_interactivehook"), (CVal.str "O"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyObject_CallNoArgs" [CVal.null] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_interactive_hook_L530_fn [a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttrString" [(CVal.str "__interactivehook__"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_interactivehook"), (CVal.str "O"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyObject_CallNoArgs" [CVal.null] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_run_interactive_hook_L530_fn [a_exitcode] h = (CVal.int 0))))

theorem c_Modules_main_c_pymain_run_interactive_hook_L530_thm : c_Modules_main_c_pymain_run_interactive_hook_L530_spec := by unfold c_Modules_main_c_pymain_run_interactive_hook_L530_spec c_Modules_main_c_pymain_run_interactive_hook_L530_fn; c_wp_loop

/-- Mirror of `Modules/main.c:576-613` (`_pymain_run_repl`). -/
def c_Modules_main_c__pymain_run_repl_L576_fn : CFunc :=
  { name := "_pymain_run_repl"
    pyFile := "Modules/main.c"
    lineStart := 576
    lineEnd := 613
    params := ["config", "startup"]
    body := (.seq (.ifElse (.binop .lt (.call "pymain_check_signals" []) (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "cpython.run_stdin"), (.int 0)]) (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.ifElse (.binop .and (.call "isatty" [(.call "fileno" [(.var "stdin")])]) (.unop .not (.call "_Py_GetEnv" [(.field (.var "config") "use_environment"), (.str "PYTHON_BASIC_REPL")]))) (.seq (.callAssign "pyrepl" "PyImport_ImportModule" [(.str "_pyrepl")]) (.seq (.ifElse (.binop .ne (.var "pyrepl") (.int 0)) (.seq (.callAssign "exitcode" "pymain_run_pyrepl" [(.var "startup")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pyrepl")])) (.ret (.var "exitcode")))) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_ModuleNotFoundError")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not import _pyrepl.main\\n")])) (.ret (.call "pymain_exit_err_print" []))) .nop) (.exprStmt (.call "PyErr_Clear" []))))) .nop) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "stdin_obj" "PyUnicode_FromString" [(.str "<stdin>")]) (.seq (.ifElse (.binop .ne (.var "stdin_obj") (.int 0)) (.seq (.callAssign "result" "_PyRun_AnyFile" [(.var "stdin"), (.var "stdin_obj"), (.int 0), (.unop .addr (.var "cf"))]) (.exprStmt (.call "Py_DECREF" [(.var "stdin_obj")]))) .nop) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))))))))))) }

def c_Modules_main_c__pymain_run_repl_L576_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat) (a_startup : CVal),
    (let s_1 := defaultCEnv "pymain_check_signals" [] h; let s_2 := defaultCEnv "pymain_exit_err_print" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c__pymain_run_repl_L576_fn [(CVal.ptr o_config), a_startup] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "pymain_check_signals" [] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "cpython.run_stdin"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "pymain_exit_err_print" [] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c__pymain_run_repl_L576_fn [(CVal.ptr o_config), a_startup] h = s_3.1)))

theorem c_Modules_main_c__pymain_run_repl_L576_thm : c_Modules_main_c__pymain_run_repl_L576_spec := by unfold c_Modules_main_c__pymain_run_repl_L576_spec c_Modules_main_c__pymain_run_repl_L576_fn; c_wp_loop

/-- Mirror of `Modules/main.c:637-655` (`pymain_repl`). -/
def c_Modules_main_c_pymain_repl_L637_fn : CFunc :=
  { name := "pymain_repl"
    pyFile := "Modules/main.c"
    lineStart := 637
    lineEnd := 655
    params := ["config", "exitcode"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.field (.var "config") "inspect")) (.call "_Py_GetEnv" [(.field (.var "config") "use_environment"), (.str "PYTHONINSPECT")])) (.exprStmt (.call "pymain_set_inspect" [(.var "config"), (.int 1)])) .nop) (.seq (.ifElse (.unop .not (.binop .and (.binop .and (.field (.var "config") "inspect") (.call "stdin_is_interactive" [(.var "config")])) (.call "config_run_code" [(.var "config")]))) (.ret .void) .nop) (.seq (.exprStmt (.call "pymain_set_inspect" [(.var "config"), (.int 0)])) (.seq (.ifElse (.call "pymain_run_interactive_hook" [(.var "exitcode")]) (.ret .void) .nop) (.exprStmt (.call "_pymain_run_repl" [(.var "config"), (.int 1)])))))) }

def c_Modules_main_c_pymain_repl_L637_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat) (a_exitcode : CVal),
    (let s_1 := defaultCEnv "_Py_GetEnv" [(h.fields o_config "use_environment"), (CVal.str "PYTHONINSPECT")] h; let s_2 := defaultCEnv "stdin_is_interactive" [(CVal.ptr o_config)] s_1.2; let s_3 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] s_2.2; (((evalBinOp .and (evalUnOp .not (h.fields o_config "inspect")) s_1.1)).truthy = false → ((evalUnOp .not (evalBinOp .and (evalBinOp .and (s_1.2.fields o_config "inspect") s_2.1) s_3.1))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_repl_L637_fn [(CVal.ptr o_config), a_exitcode] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_GetEnv" [(h.fields o_config "use_environment"), (CVal.str "PYTHONINSPECT")] h; let s_2 := defaultCEnv "pymain_set_inspect" [(CVal.ptr o_config), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "stdin_is_interactive" [(CVal.ptr o_config)] s_2.2; let s_4 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] s_3.2; (((evalBinOp .and (evalUnOp .not (h.fields o_config "inspect")) s_1.1)).truthy = true → ((evalUnOp .not (evalBinOp .and (evalBinOp .and (s_2.2.fields o_config "inspect") s_3.1) s_4.1))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_repl_L637_fn [(CVal.ptr o_config), a_exitcode] h = CVal.void)))

theorem c_Modules_main_c_pymain_repl_L637_thm : c_Modules_main_c_pymain_repl_L637_spec := by unfold c_Modules_main_c_pymain_repl_L637_spec c_Modules_main_c_pymain_repl_L637_fn; c_wp_loop

/-- Mirror of `Modules/main.c:659-772` (`pymain_run_python`). -/
def c_Modules_main_c_pymain_run_python_L659_fn : CFunc :=
  { name := "pymain_run_python"
    pyFile := "Modules/main.c"
    lineStart := 659
    lineEnd := 772
    params := ["exitcode"]
    body := (.seq (.assignLocal "set_running_main" (.int 0)) (.seq (.assignLocal "main_importer_path" (.int 0)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.callAssign "status" "_PyPathConfig_UpdateGlobal" [(.var "config")]) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.exprStmt (.call "_PyErr_SetFromPyStatus" [(.var "status")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.field (.var "config") "run_filename") (.int 0)) (.ifElse (.call "pymain_get_importer" [(.field (.var "config") "run_filename"), (.unop .addr (.var "main_importer_path")), (.var "exitcode")]) (.ret .void) .nop) .nop) (.seq (.ifElse (.binop .lt (.call "pymain_import_readline" [(.var "config")]) (.int 0)) .nop .nop) (.seq (.assignLocal "path0" (.int 0)) (.seq (.ifElse (.binop .ne (.var "main_importer_path") (.int 0)) (.callAssign "path0" "_Py_NewRef" [(.var "main_importer_path")]) (.ifElse (.unop .not (.field (.var "config") "safe_path")) (.seq (.callAssign "res" "_PyPathConfig_ComputeSysPath0" [(.unop .addr (.field (.var "config") "argv")), (.unop .addr (.var "path0"))]) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "path0"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop))) .nop)) (.seq (.ifElse (.binop .ne (.var "path0") (.int 0)) (.seq (.callAssign "wstr" "PyUnicode_AsWideCharString" [(.var "path0"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "wstr") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "path0")])) .nop) (.seq (.assignField (.var "config") "sys_path_0" (.call "_PyMem_RawWcsdup" [(.var "wstr")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "wstr")])) (.seq (.ifElse (.binop .eq (.field (.var "config") "sys_path_0") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "path0")])) .nop) (.seq (.callAssign "res" "pymain_sys_path_add_path0" [(.var "interp"), (.var "path0")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "path0")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop)))))))) .nop) (.seq (.exprStmt (.call "pymain_header" [(.var "config")])) (.seq (.exprStmt (.call "_PyInterpreterState_SetRunningMain" [(.var "interp")])) (.seq (.assignLocal "set_running_main" (.int 1)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "pymain_check_signals" []) (.int 0)) .nop .nop) (.seq (.ifElse (.field (.var "config") "run_command") (.exprStmt (.call "pymain_run_command" [(.field (.var "config") "run_command")])) (.ifElse (.field (.var "config") "run_module") (.exprStmt (.call "pymain_run_module" [(.field (.var "config") "run_module"), (.int 1)])) (.ifElse (.binop .ne (.var "main_importer_path") (.int 0)) (.exprStmt (.call "pymain_run_module" [(.str "L\"__main__\""), (.int 0)])) (.ifElse (.binop .ne (.field (.var "config") "run_filename") (.int 0)) (.exprStmt (.call "pymain_run_file" [(.var "config")])) (.exprStmt (.call "pymain_run_stdin" [(.var "config")])))))) (.seq (.ifElse (.binop .lt (.call "pymain_check_signals" []) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "pymain_repl" [(.var "config"), (.var "exitcode")])) (.seq (.exprStmt (.call "pymain_exit_err_print" [])) (.seq (.ifElse (.var "set_running_main") (.exprStmt (.call "_PyInterpreterState_SetNotRunningMain" [(.var "interp")])) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "main_importer_path")])))))))))))))))))))))))) }

def c_Modules_main_c_pymain_run_python_L659_spec : Prop :=
  ∀ (h : CHeap) (a_exitcode : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyPathConfig_UpdateGlobal" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_SetFromPyStatus" [s_3.1] s_3.2; let s_5 := defaultCEnv "pymain_get_importer" [(fieldVal s_4.2 s_2.1 "run_filename"), (evalUnOp .addr (CVal.int 0)), a_exitcode] s_4.2; (((evalBinOp .ne (fieldVal s_3.2 s_3.1 "_type") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_4.2 s_2.1 "run_filename") (CVal.int 0))).truthy = true → (s_5.1).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_python_L659_fn [a_exitcode] h = CVal.void)))

theorem c_Modules_main_c_pymain_run_python_L659_thm : c_Modules_main_c_pymain_run_python_L659_spec := by unfold c_Modules_main_c_pymain_run_python_L659_spec c_Modules_main_c_pymain_run_python_L659_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:382-475` (`m_tgamma`). -/
def c_Modules_mathmodule_c_m_tgamma_L382_fn : CFunc :=
  { name := "m_tgamma"
    pyFile := "Modules/mathmodule.c"
    lineStart := 382
    lineEnd := 475
    params := ["x"]
    body := (.seq (.ifElse (.unop .not (.call "__builtin_isfinite" [(.var "x")])) (.ifElse (.binop .or (.call "__builtin_isnan" [(.var "x")]) (.binop .gt (.var "x") (.opaque "float_0" []))) (.ret (.var "x")) (.seq (.exprStmt (.int 33)) (.ret (.call "__builtin_nanf" [(.str "")])))) .nop) (.seq (.ifElse (.binop .eq (.var "x") (.opaque "float_0" [])) (.seq (.exprStmt (.int 33)) (.ret (.call "copysign" [(.call "__builtin_inff" []), (.var "x")]))) .nop) (.seq (.ifElse (.binop .eq (.var "x") (.call "floor" [(.var "x")])) (.seq (.ifElse (.binop .lt (.var "x") (.opaque "float_0" [])) (.seq (.exprStmt (.int 33)) (.ret (.call "__builtin_nanf" [(.str "")]))) .nop) (.ifElse (.binop .le (.var "x") (.int 23)) (.ret (.index (.var "gamma_integral") (.binop .sub (.var "x") (.int 1)))) .nop)) .nop) (.seq (.callAssign "absx" "fabs" [(.var "x")]) (.seq (.ifElse (.binop .lt (.var "absx") (.opaque "float_9.9999999999999995E-21" [])) (.seq (.assignLocal "r" (.binop .div (.opaque "float_1" []) (.var "x"))) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "r")]) (.exprStmt (.int 34)) .nop) (.ret (.var "r")))) .nop) (.seq (.ifElse (.binop .gt (.var "absx") (.opaque "float_200" [])) (.ifElse (.binop .lt (.var "x") (.opaque "float_0" [])) (.ret (.binop .div (.opaque "float_0" []) (.call "m_sinpi" [(.var "x")]))) (.seq (.exprStmt (.int 34)) (.ret (.call "__builtin_inff" [])))) .nop) (.seq (.assignLocal "y" (.binop .add (.var "absx") (.var "lanczos_g_minus_half"))) (.seq (.ifElse (.binop .gt (.var "absx") (.var "lanczos_g_minus_half")) (.seq (.assignLocal "q" (.binop .sub (.var "y") (.var "absx"))) (.assignLocal "z" (.binop .sub (.var "q") (.var "lanczos_g_minus_half")))) (.seq (.assignLocal "q" (.binop .sub (.var "y") (.var "lanczos_g_minus_half"))) (.assignLocal "z" (.binop .sub (.var "q") (.var "absx"))))) (.seq (.assignLocal "z" (.binop .div (.binop .mul (.var "z") (.var "lanczos_g")) (.var "y"))) (.seq (.ifElse (.binop .lt (.var "x") (.opaque "float_0" [])) (.seq (.assignLocal "r" (.binop .div (.binop .mul (.binop .div (.binop .div (.unop .neg (.var "pi")) (.call "m_sinpi" [(.var "absx")])) (.var "absx")) (.call "exp" [(.var "y")])) (.call "lanczos_sum" [(.var "absx")]))) (.seq (.assignLocal "r" (.binop .sub (.var "r") (.binop .mul (.var "z") (.var "r")))) (.ifElse (.binop .lt (.var "absx") (.opaque "float_140" [])) (.assignLocal "r" (.binop .div (.var "r") (.call "pow" [(.var "y"), (.binop .sub (.var "absx") (.opaque "float_0.5" []))]))) (.seq (.callAssign "sqrtpow" "pow" [(.var "y"), (.binop .sub (.binop .div (.var "absx") (.opaque "float_2" [])) (.opaque "float_0.25" []))]) (.seq (.assignLocal "r" (.binop .div (.var "r") (.var "sqrtpow"))) (.assignLocal "r" (.binop .div (.var "r") (.var "sqrtpow")))))))) (.seq (.assignLocal "r" (.binop .div (.call "lanczos_sum" [(.var "absx")]) (.call "exp" [(.var "y")]))) (.seq (.assignLocal "r" (.binop .add (.var "r") (.binop .mul (.var "z") (.var "r")))) (.ifElse (.binop .lt (.var "absx") (.opaque "float_140" [])) (.assignLocal "r" (.binop .mul (.var "r") (.call "pow" [(.var "y"), (.binop .sub (.var "absx") (.opaque "float_0.5" []))]))) (.seq (.callAssign "sqrtpow" "pow" [(.var "y"), (.binop .sub (.binop .div (.var "absx") (.opaque "float_2" [])) (.opaque "float_0.25" []))]) (.seq (.assignLocal "r" (.binop .mul (.var "r") (.var "sqrtpow"))) (.assignLocal "r" (.binop .mul (.var "r") (.var "sqrtpow"))))))))) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "r")]) (.exprStmt (.int 34)) .nop) (.ret (.var "r"))))))))))))) }

def c_Modules_mathmodule_c_m_tgamma_L382_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isnan" [a_x] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalBinOp .or s_2.1 (evalBinOp .gt a_x (CVal.opaque "float_0" [])))).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_tgamma_L382_fn [a_x] h = a_x))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "floor" [a_x] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_x (CVal.opaque "float_0" []))).truthy = false → ((evalBinOp .eq a_x s_2.1)).truthy = true → ((evalBinOp .lt a_x (CVal.opaque "float_0" []))).truthy = false → ((evalBinOp .le a_x (CVal.int 23))).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_tgamma_L382_fn [a_x] h = (indexVal s_2.2 CVal.null (evalBinOp .sub a_x (CVal.int 1)))))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_inff" [] s_1.2; let s_3 := defaultCEnv "copysign" [s_2.1, a_x] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_x (CVal.opaque "float_0" []))).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_tgamma_L382_fn [a_x] h = s_3.1)))

theorem c_Modules_mathmodule_c_m_tgamma_L382_thm : c_Modules_mathmodule_c_m_tgamma_L382_spec := by unfold c_Modules_mathmodule_c_m_tgamma_L382_spec c_Modules_mathmodule_c_m_tgamma_L382_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:483-524` (`m_lgamma`). -/
def c_Modules_mathmodule_c_m_lgamma_L483_fn : CFunc :=
  { name := "m_lgamma"
    pyFile := "Modules/mathmodule.c"
    lineStart := 483
    lineEnd := 524
    params := ["x"]
    body := (.seq (.ifElse (.unop .not (.call "__builtin_isfinite" [(.var "x")])) (.ifElse (.call "__builtin_isnan" [(.var "x")]) (.ret (.var "x")) (.ret (.call "__builtin_inff" []))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.call "floor" [(.var "x")])) (.binop .le (.var "x") (.opaque "float_2" []))) (.ifElse (.binop .le (.var "x") (.opaque "float_0" [])) (.seq (.exprStmt (.int 33)) (.ret (.call "__builtin_inff" []))) (.ret (.opaque "float_0" []))) .nop) (.seq (.callAssign "absx" "fabs" [(.var "x")]) (.seq (.ifElse (.binop .lt (.var "absx") (.opaque "float_9.9999999999999995E-21" [])) (.ret (.unop .neg (.call "log" [(.var "absx")]))) .nop) (.seq (.assignLocal "r" (.binop .sub (.call "log" [(.call "lanczos_sum" [(.var "absx")])]) (.var "lanczos_g"))) (.seq (.assignLocal "r" (.binop .add (.var "r") (.binop .mul (.binop .sub (.var "absx") (.opaque "float_0.5" [])) (.binop .sub (.call "log" [(.binop .sub (.binop .add (.var "absx") (.var "lanczos_g")) (.opaque "float_0.5" []))]) (.int 1))))) (.seq (.ifElse (.binop .lt (.var "x") (.opaque "float_0" [])) (.assignLocal "r" (.binop .sub (.binop .sub (.binop .sub (.var "logpi") (.call "log" [(.call "fabs" [(.call "m_sinpi" [(.var "absx")])])])) (.call "log" [(.var "absx")])) (.var "r"))) .nop) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "r")]) (.exprStmt (.int 34)) .nop) (.ret (.var "r")))))))))) }

def c_Modules_mathmodule_c_m_lgamma_L483_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isnan" [a_x] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_lgamma_L483_fn [a_x] h = a_x))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "floor" [a_x] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq a_x s_2.1) (evalBinOp .le a_x (CVal.opaque "float_2" [])))).truthy = true → ((evalBinOp .le a_x (CVal.opaque "float_0" []))).truthy = false → (callCFuncRet c_Modules_mathmodule_c_m_lgamma_L483_fn [a_x] h = (CVal.opaque "float_0" [])))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isnan" [a_x] s_1.2; let s_3 := defaultCEnv "__builtin_inff" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Modules_mathmodule_c_m_lgamma_L483_fn [a_x] h = s_3.1)))

theorem c_Modules_mathmodule_c_m_lgamma_L483_thm : c_Modules_mathmodule_c_m_lgamma_L483_spec := by unfold c_Modules_mathmodule_c_m_lgamma_L483_spec c_Modules_mathmodule_c_m_lgamma_L483_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:531-618` (`m_remainder`). -/
def c_Modules_mathmodule_c_m_remainder_L531_fn : CFunc :=
  { name := "m_remainder"
    pyFile := "Modules/mathmodule.c"
    lineStart := 531
    lineEnd := 618
    params := ["x", "y"]
    body := (.seq (.ifElse (.binop .and (.call "__builtin_isfinite" [(.var "x")]) (.call "__builtin_isfinite" [(.var "y")])) (.seq (.ifElse (.binop .eq (.var "y") (.opaque "float_0" [])) (.ret (.call "__builtin_nanf" [(.str "")])) .nop) (.seq (.callAssign "absx" "fabs" [(.var "x")]) (.seq (.callAssign "absy" "fabs" [(.var "y")]) (.seq (.callAssign "m" "fmod" [(.var "absx"), (.var "absy")]) (.seq (.assignLocal "c" (.binop .sub (.var "absy") (.var "m"))) (.seq (.ifElse (.binop .lt (.var "m") (.var "c")) (.assignLocal "r" (.var "m")) (.ifElse (.binop .gt (.var "m") (.var "c")) (.assignLocal "r" (.unop .neg (.var "c"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "m") (.var "c"))])) (.assignLocal "r" (.binop .sub (.var "m") (.binop .mul (.opaque "float_2" []) (.call "fmod" [(.binop .mul (.opaque "float_0.5" []) (.binop .sub (.var "absx") (.var "m"))), (.var "absy")]))))))) (.ret (.binop .mul (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.var "r"))))))))) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "x")]) (.ret (.var "x")) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "y")]) (.ret (.var "y")) .nop) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "x")]) (.ret (.call "__builtin_nanf" [(.str "")])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__builtin_isinf_sign" [(.var "y")])])) (.ret (.var "x"))))))) }

def c_Modules_mathmodule_c_m_remainder_L531_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal),
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isfinite" [a_y] s_1.2; let s_3 := defaultCEnv "__builtin_isnan" [a_x] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_remainder_L531_fn [a_x, a_y] h = a_x))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isfinite" [a_y] s_1.2; let s_3 := defaultCEnv "__builtin_nanf" [(CVal.str "")] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = true → ((evalBinOp .eq a_y (CVal.opaque "float_0" []))).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_remainder_L531_fn [a_x, a_y] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "__builtin_isfinite" [a_y] s_1.2; let s_3 := defaultCEnv "__builtin_isnan" [a_x] s_2.2; let s_4 := defaultCEnv "__builtin_isnan" [a_y] s_3.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → (s_3.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules_mathmodule_c_m_remainder_L531_fn [a_x, a_y] h = a_y)))

theorem c_Modules_mathmodule_c_m_remainder_L531_thm : c_Modules_mathmodule_c_m_remainder_L531_spec := by unfold c_Modules_mathmodule_c_m_remainder_L531_spec c_Modules_mathmodule_c_m_remainder_L531_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:788-825` (`math_1`). -/
def c_Modules_mathmodule_c_math_1_L788_fn : CFunc :=
  { name := "math_1"
    pyFile := "Modules/mathmodule.c"
    lineStart := 788
    lineEnd := 825
    params := ["arg", "func", "can_overflow", "err_msg"]
    body := (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "r" "indirect_call" [(.var "x")]) (.seq (.ifElse (.binop .and (.call "__builtin_isnan" [(.var "r")]) (.unop .not (.call "__builtin_isnan" [(.var "x")]))) .nop .nop) (.seq (.ifElse (.binop .and (.call "__builtin_isinf_sign" [(.var "r")]) (.call "__builtin_isfinite" [(.var "x")])) (.seq (.ifElse (.var "can_overflow") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "math range error")])) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.call "__builtin_isfinite" [(.var "r")]) (.unop .deref (.call "__errno_location" []))) (.call "is_error" [(.var "r"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.ret (.call "PyFloat_FromDouble" [(.var "r")])) (.seq (.ifElse (.var "err_msg") (.seq (.callAssign "buf" "PyOS_double_to_string" [(.var "x"), (.int 114), (.int 0), (.int 2), (.int 0)]) (.ifElse (.var "buf") (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.var "err_msg"), (.var "buf")])) (.exprStmt (.call "PyMem_Free" [(.var "buf")]))) .nop)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "math domain error")]))) (.ret (.int 0))))))))))) }

def c_Modules_mathmodule_c_math_1_L788_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_func : CVal) (a_can_overflow : CVal) (a_err_msg : CVal),
    (let s_1 := defaultCEnv "PyFloat_AsDouble" [a_arg] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.opaque "float_1" []))) s_2.1)).truthy = true → (callCFuncRet c_Modules_mathmodule_c_math_1_L788_fn [a_arg, a_func, a_can_overflow, a_err_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyFloat_AsDouble" [a_arg] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "indirect_call" [s_1.1] s_2.2; let s_4 := defaultCEnv "__builtin_isnan" [s_3.1] s_3.2; let s_5 := defaultCEnv "__builtin_isnan" [s_1.1] s_4.2; let s_6 := defaultCEnv "__builtin_isinf_sign" [s_3.1] s_5.2; let s_7 := defaultCEnv "__builtin_isfinite" [s_1.1] s_6.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.opaque "float_1" []))) s_2.1)).truthy = false → ((evalBinOp .and s_4.1 (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .and s_6.1 s_7.1)).truthy = true → (a_can_overflow).truthy = false → (callCFuncRet c_Modules_mathmodule_c_math_1_L788_fn [a_arg, a_func, a_can_overflow, a_err_msg] h = (CVal.int 0))))

theorem c_Modules_mathmodule_c_math_1_L788_thm : c_Modules_mathmodule_c_math_1_L788_spec := by unfold c_Modules_mathmodule_c_math_1_L788_spec c_Modules_mathmodule_c_math_1_L788_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:1213-1237` (`_fsum_realloc`). -/
def c_Modules_mathmodule_c__fsum_realloc_L1213_fn : CFunc :=
  { name := "_fsum_realloc"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1213
    lineEnd := 1237
    params := ["p_ptr", "n", "ps", "m_ptr"]
    body := (.seq (.assignLocal "v" (.int 0)) (.seq (.assignLocal "m" (.unop .deref (.var "m_ptr"))) (.seq (.assignLocal "m" (.binop .add (.var "m") (.var "m"))) (.seq (.ifElse (.binop .and (.binop .lt (.var "n") (.var "m")) (.binop .lt (.var "m") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_double" [])))) (.seq (.assignLocal "p" (.unop .deref (.var "p_ptr"))) (.ifElse (.binop .eq (.var "p") (.var "ps")) (.seq (.callAssign "v" "PyMem_Malloc" [(.binop .mul (.opaque "sizeof_double" []) (.var "m"))]) (.ifElse (.binop .ne (.var "v") (.int 0)) (.exprStmt (.call "memcpy" [(.var "v"), (.var "ps"), (.binop .mul (.opaque "sizeof_double" []) (.var "n"))])) .nop)) (.callAssign "v" "PyMem_Realloc" [(.var "p"), (.binop .mul (.opaque "sizeof_double" []) (.var "m"))]))) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_MemoryError"), (.str "math.fsum partials")])) (.ret (.int 1))) .nop) (.seq (.exprStmt (.var "v")) (.seq (.exprStmt (.var "m")) (.ret (.int 0))))))))) }

def c_Modules_mathmodule_c__fsum_realloc_L1213_spec : Prop :=
  ∀ (h : CHeap) (a_p_ptr : CVal) (a_n : CVal) (a_ps : CVal) (a_m_ptr : CVal),
    (((evalBinOp .and (evalBinOp .lt a_n (evalBinOp .add (evalUnOp .deref a_m_ptr) (evalUnOp .deref a_m_ptr))) (evalBinOp .lt (evalBinOp .add (evalUnOp .deref a_m_ptr) (evalUnOp .deref a_m_ptr)) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_double" []))))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_mathmodule_c__fsum_realloc_L1213_fn [a_p_ptr, a_n, a_ps, a_m_ptr] h).exc.isSome = true ∧ callCFuncRet c_Modules_mathmodule_c__fsum_realloc_L1213_fn [a_p_ptr, a_n, a_ps, a_m_ptr] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(evalUnOp .deref a_p_ptr), (evalBinOp .mul (CVal.opaque "sizeof_double" []) (evalBinOp .add (evalUnOp .deref a_m_ptr) (evalUnOp .deref a_m_ptr)))] h; (((evalBinOp .and (evalBinOp .lt a_n (evalBinOp .add (evalUnOp .deref a_m_ptr) (evalUnOp .deref a_m_ptr))) (evalBinOp .lt (evalBinOp .add (evalUnOp .deref a_m_ptr) (evalUnOp .deref a_m_ptr)) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_double" []))))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_p_ptr) a_ps)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_mathmodule_c__fsum_realloc_L1213_fn [a_p_ptr, a_n, a_ps, a_m_ptr] h = (CVal.int 0))))

theorem c_Modules_mathmodule_c__fsum_realloc_L1213_thm : c_Modules_mathmodule_c__fsum_realloc_L1213_spec := by unfold c_Modules_mathmodule_c__fsum_realloc_L1213_spec c_Modules_mathmodule_c__fsum_realloc_L1213_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:1281-1396` (`math_fsum`). -/
def c_Modules_mathmodule_c_math_fsum_L1281_fn (fuel : Nat) : CFunc :=
  { name := "math_fsum"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1281
    lineEnd := 1396
    params := ["module", "seq"]
    body := (.seq (.assignLocal "sum" (.int 0)) (.seq (.seq (.assignLocal "n" (.int 0)) (.assignLocal "m" (.int 32))) (.seq (.assignLocal "p" (.var "ps")) (.seq (.seq (.assignLocal "special_sum" (.opaque "float_0" [])) (.assignLocal "inf_sum" (.opaque "float_0" []))) (.seq (.assignLocal "lo" (.opaque "float_0" [])) (.seq (.callAssign "iter" "PyObject_GetIter" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "iter") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "n")) (.binop .le (.var "n") (.var "m")))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .and (.binop .eq (.var "m") (.int 32)) (.binop .eq (.var "p") (.var "ps"))) (.binop .and (.binop .gt (.var "m") (.int 32)) (.binop .ne (.var "p") (.int 0))))])) (.seq (.callAssign "item" "PyIter_Next" [(.var "iter")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop .nop) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "item"), (.unop .addr (.var "PyFloat_Type"))]) (.callAssign "x" "PyFloat_AS_DOUBLE" [(.var "item")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "item"), (.unop .addr (.var "PyLong_Type"))]) (.seq (.callAssign "x" "PyLong_AsDouble" [(.var "item")]) (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) .nop .nop)) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "item")]) (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) .nop .nop)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.assignLocal "xsave" (.var "x")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "n")) (.seq (.seq (.assignLocal "y" (.index (.var "p") (.var "j"))) (.seq (.ifElse (.binop .lt (.call "fabs" [(.var "x")]) (.call "fabs" [(.var "y")])) (.seq (.assignLocal "t" (.var "x")) (.seq (.assignLocal "x" (.var "y")) (.assignLocal "y" (.var "t")))) .nop) (.seq (.assignLocal "hi" (.binop .add (.var "x") (.var "y"))) (.seq (.assignLocal "yr" (.binop .sub (.var "hi") (.var "x"))) (.seq (.assignLocal "lo" (.binop .sub (.var "y") (.var "yr"))) (.seq (.ifElse (.binop .ne (.var "lo") (.opaque "float_0" [])) (.assignIndex (.var "p") (.binop .add (.var "i") (.int 1)) (.var "lo")) .nop) (.assignLocal "x" (.var "hi")))))))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.seq (.assignLocal "n" (.var "i")) (.ifElse (.binop .ne (.var "x") (.opaque "float_0" [])) (.ifElse (.unop .not (.call "__builtin_isfinite" [(.var "x")])) (.seq (.ifElse (.call "__builtin_isfinite" [(.var "xsave")]) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "intermediate overflow in fsum")])) .nop) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "xsave")]) (.assignLocal "inf_sum" (.binop .add (.var "inf_sum") (.var "xsave"))) .nop) (.seq (.assignLocal "special_sum" (.binop .add (.var "special_sum") (.var "xsave"))) (.assignLocal "n" (.int 0))))) (.ifElse (.binop .and (.binop .ge (.var "n") (.var "m")) (.call "_fsum_realloc" [(.unop .addr (.var "p")), (.var "n"), (.var "ps"), (.unop .addr (.var "m"))])) .nop (.assignIndex (.var "p") (.binop .add (.var "n") (.int 1)) (.var "x")))) .nop)))))))))))) (.seq (.ifElse (.binop .ne (.var "special_sum") (.opaque "float_0" [])) (.ifElse (.call "__builtin_isnan" [(.var "inf_sum")]) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "-inf + inf in fsum")])) (.callAssign "sum" "PyFloat_FromDouble" [(.var "special_sum")])) .nop) (.seq (.assignLocal "hi" (.opaque "float_0" [])) (.seq (.ifElse (.binop .gt (.var "n") (.int 0)) (.seq (.assignLocal "hi" (.index (.var "p") (.binop .sub (.var "n") (.int 1)))) (.seq (.whileLoop fuel (.binop .gt (.var "n") (.int 0)) (.seq (.assignLocal "x" (.var "hi")) (.seq (.assignLocal "y" (.index (.var "p") (.binop .sub (.var "n") (.int 1)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "fabs" [(.var "y")]) (.call "fabs" [(.var "x")]))])) (.seq (.assignLocal "hi" (.binop .add (.var "x") (.var "y"))) (.seq (.assignLocal "yr" (.binop .sub (.var "hi") (.var "x"))) (.seq (.assignLocal "lo" (.binop .sub (.var "y") (.var "yr"))) (.ifElse (.binop .ne (.var "lo") (.opaque "float_0" [])) .nop .nop)))))))) (.ifElse (.binop .and (.binop .gt (.var "n") (.int 0)) (.binop .or (.binop .and (.binop .lt (.var "lo") (.opaque "float_0" [])) (.binop .lt (.index (.var "p") (.binop .sub (.var "n") (.int 1))) (.opaque "float_0" []))) (.binop .and (.binop .gt (.var "lo") (.opaque "float_0" [])) (.binop .gt (.index (.var "p") (.binop .sub (.var "n") (.int 1))) (.opaque "float_0" []))))) (.seq (.assignLocal "y" (.binop .mul (.var "lo") (.opaque "float_2" []))) (.seq (.assignLocal "x" (.binop .add (.var "hi") (.var "y"))) (.seq (.assignLocal "yr" (.binop .sub (.var "x") (.var "hi"))) (.ifElse (.binop .eq (.var "y") (.var "yr")) (.assignLocal "hi" (.var "x")) .nop)))) .nop))) .nop) (.seq (.callAssign "sum" "PyFloat_FromDouble" [(.var "hi")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iter")])) (.seq (.ifElse (.binop .ne (.var "p") (.var "ps")) (.exprStmt (.call "PyMem_Free" [(.var "p")])) .nop) (.seq (.ret (.var "sum")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")]))))))))))))))))) }

def c_Modules_mathmodule_c_math_fsum_L1281_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_seq : CVal),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_seq] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_math_fsum_L1281_fn (fuel + 2)) [a_module, a_seq] h = (CVal.int 0))))

theorem c_Modules_mathmodule_c_math_fsum_L1281_thm : c_Modules_mathmodule_c_math_fsum_L1281_spec := by unfold c_Modules_mathmodule_c_math_fsum_L1281_spec c_Modules_mathmodule_c_math_fsum_L1281_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:2138-2347` (`math_sumprod_impl`). -/
def c_Modules_mathmodule_c_math_sumprod_impl_L2138_fn (fuel : Nat) : CFunc :=
  { name := "math_sumprod_impl"
    pyFile := "Modules/mathmodule.c"
    lineStart := 2138
    lineEnd := 2347
    params := ["module", "p", "q"]
    body := (.seq (.seq (.assignLocal "p_i" (.int 0)) (.seq (.assignLocal "q_i" (.int 0)) (.seq (.assignLocal "term_i" (.int 0)) (.assignLocal "new_total" (.int 0))))) (.seq (.seq (.assignLocal "p_stopped" (.int 0)) (.assignLocal "q_stopped" (.int 0))) (.seq (.seq (.assignLocal "int_path_enabled" (.int 1)) (.assignLocal "int_total_in_use" (.int 0))) (.seq (.seq (.assignLocal "flt_path_enabled" (.int 1)) (.assignLocal "flt_total_in_use" (.int 0))) (.seq (.assignLocal "int_total" (.int 0)) (.seq (.assignLocal "flt_total" (.var "tl_zero")) (.seq (.callAssign "p_it" "PyObject_GetIter" [(.var "p")]) (.seq (.ifElse (.binop .eq (.var "p_it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "q_it" "PyObject_GetIter" [(.var "q")]) (.seq (.ifElse (.binop .eq (.var "q_it") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "p_it")])) (.ret (.int 0))) .nop) (.seq (.callAssign "total" "PyLong_FromLong" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "total") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "p_it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "q_it")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "p_next" (.unop .deref (.field (.call "__cwp_Py_TYPE" [(.var "p_it")]) "tp_iternext"))) (.seq (.assignLocal "q_next" (.unop .deref (.field (.call "__cwp_Py_TYPE" [(.var "q_it")]) "tp_iternext"))) (.seq (.whileLoop fuel (.int 1) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "p_i") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "q_i") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "term_i") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "new_total") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "p_it") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "q_it") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "total") (.int 0))])) (.seq (.callAssign "p_i" "p_next" [(.var "p_it")]) (.seq (.ifElse (.binop .eq (.var "p_i") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")])) .nop .nop) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.assignLocal "p_stopped" (.int 1))) .nop) (.seq (.callAssign "q_i" "q_next" [(.var "q_it")]) (.seq (.ifElse (.binop .eq (.var "q_i") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")])) .nop .nop) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.assignLocal "q_stopped" (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "p_stopped") (.var "q_stopped")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Inputs are not the same length")])) .nop) (.seq (.assignLocal "finished" (.binop .band (.var "p_stopped") (.var "q_stopped"))) (.seq (.ifElse (.var "int_path_enabled") (.seq (.ifElse (.binop .and (.unop .not (.var "finished")) (.binop .band (.call "__cwp_Py_IS_TYPE" [(.var "p_i"), (.unop .addr (.var "PyLong_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "q_i"), (.unop .addr (.var "PyLong_Type"))]))) (.seq (.callAssign "int_p" "PyLong_AsLongAndOverflow" [(.var "p_i"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.var "overflow") .nop .nop) (.seq (.callAssign "int_q" "PyLong_AsLongAndOverflow" [(.var "q_i"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.var "overflow") .nop .nop) (.seq (.ifElse (.call "_check_long_mult_overflow" [(.var "int_p"), (.var "int_q")]) .nop .nop) (.seq (.assignLocal "int_prod" (.binop .mul (.var "int_p") (.var "int_q"))) (.seq (.ifElse (.call "long_add_would_overflow" [(.var "int_total"), (.var "int_prod")]) .nop .nop) (.seq (.assignLocal "int_total" (.binop .add (.var "int_total") (.var "int_prod"))) (.seq (.assignLocal "int_total_in_use" (.int 1)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "p_i"))])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "q_i"))])))))))))))) .nop) (.seq (.assignLocal "int_path_enabled" (.int 0)) (.ifElse (.var "int_total_in_use") (.seq (.callAssign "term_i" "PyLong_FromLong" [(.var "int_total")]) (.seq (.ifElse (.binop .eq (.var "term_i") (.int 0)) .nop .nop) (.seq (.callAssign "new_total" "PyNumber_Add" [(.var "total"), (.var "term_i")]) (.seq (.ifElse (.binop .eq (.var "new_total") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "total")), (.var "new_total")])) (.seq (.assignLocal "new_total" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "term_i"))])) (.seq (.assignLocal "int_total" (.int 0)) (.assignLocal "int_total_in_use" (.int 0)))))))))) .nop))) .nop) (.seq (.ifElse (.var "flt_path_enabled") (.seq (.ifElse (.unop .not (.var "finished")) (.seq (.callAssign "p_type_float" "__cwp_Py_IS_TYPE" [(.var "p_i"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.callAssign "q_type_float" "__cwp_Py_IS_TYPE" [(.var "q_i"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.ifElse (.binop .and (.var "p_type_float") (.var "q_type_float")) (.seq (.callAssign "flt_p" "PyFloat_AS_DOUBLE" [(.var "p_i")]) (.callAssign "flt_q" "PyFloat_AS_DOUBLE" [(.var "q_i")])) (.ifElse (.binop .and (.var "p_type_float") (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "q_i"), (.unop .addr (.var "PyLong_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "q_i"), (.unop .addr (.var "PyBool_Type"))]))) (.seq (.callAssign "flt_p" "PyFloat_AS_DOUBLE" [(.var "p_i")]) (.seq (.callAssign "flt_q" "PyLong_AsDouble" [(.var "q_i")]) (.ifElse (.binop .and (.binop .eq (.var "flt_q") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Clear" [])) .nop))) (.ifElse (.binop .and (.var "q_type_float") (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "p_i"), (.unop .addr (.var "PyLong_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "p_i"), (.unop .addr (.var "PyBool_Type"))]))) (.seq (.callAssign "flt_q" "PyFloat_AS_DOUBLE" [(.var "q_i")]) (.seq (.callAssign "flt_p" "PyLong_AsDouble" [(.var "p_i")]) (.ifElse (.binop .and (.binop .eq (.var "flt_p") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Clear" [])) .nop))) .nop))) (.seq (.callAssign "new_flt_total" "tl_fma" [(.var "flt_p"), (.var "flt_q"), (.var "flt_total")]) (.ifElse (.call "__builtin_isfinite" [(.field (.var "new_flt_total") "hi")]) (.seq (.assignLocal "flt_total" (.var "new_flt_total")) (.seq (.assignLocal "flt_total_in_use" (.int 1)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "p_i"))])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "q_i"))]))))) .nop))))) .nop) (.seq (.assignLocal "flt_path_enabled" (.int 0)) (.ifElse (.var "flt_total_in_use") (.seq (.callAssign "term_i" "PyFloat_FromDouble" [(.call "tl_to_d" [(.var "flt_total")])]) (.seq (.ifElse (.binop .eq (.var "term_i") (.int 0)) .nop .nop) (.seq (.callAssign "new_total" "PyNumber_Add" [(.var "total"), (.var "term_i")]) (.seq (.ifElse (.binop .eq (.var "new_total") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "total")), (.var "new_total")])) (.seq (.assignLocal "new_total" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "term_i"))])) (.seq (.assignLocal "flt_total" (.var "tl_zero")) (.assignLocal "flt_total_in_use" (.int 0)))))))))) .nop))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.var "int_total_in_use"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.var "flt_total_in_use"))])) (.seq (.ifElse (.var "finished") .nop .nop) (.seq (.callAssign "term_i" "PyNumber_Multiply" [(.var "p_i"), (.var "q_i")]) (.seq (.ifElse (.binop .eq (.var "term_i") (.int 0)) .nop .nop) (.seq (.callAssign "new_total" "PyNumber_Add" [(.var "total"), (.var "term_i")]) (.seq (.ifElse (.binop .eq (.var "new_total") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "total")), (.var "new_total")])) (.seq (.assignLocal "new_total" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "p_i"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "q_i"))])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "term_i"))]))))))))))))))))))))))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "p_it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "q_it")])) (.seq (.ret (.var "total")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "p_it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "q_it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "total")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "p_i")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "q_i")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "term_i")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "new_total")])) (.ret (.int 0))))))))))))))))))))))))))) }

def c_Modules_mathmodule_c_math_sumprod_impl_L2138_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_p : CVal) (a_q : CVal),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_p] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_math_sumprod_impl_L2138_fn (fuel + 2)) [a_module, a_p, a_q] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_p] h; let s_2 := defaultCEnv "PyObject_GetIter" [a_q] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_math_sumprod_impl_L2138_fn (fuel + 2)) [a_module, a_p, a_q] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_p] h; let s_2 := defaultCEnv "PyObject_GetIter" [a_q] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_math_sumprod_impl_L2138_fn (fuel + 2)) [a_module, a_p, a_q] h = (CVal.int 0))))

theorem c_Modules_mathmodule_c_math_sumprod_impl_L2138_thm : c_Modules_mathmodule_c_math_sumprod_impl_L2138_spec := by unfold c_Modules_mathmodule_c_math_sumprod_impl_L2138_spec c_Modules_mathmodule_c_math_sumprod_impl_L2138_fn; c_wp_loop

/-- Mirror of `Modules/md5module.c:273-317` (`_md5_md5_impl`). -/
def c_Modules_md5module_c__md5_md5_impl_L273_fn : CFunc :=
  { name := "_md5_md5_impl"
    pyFile := "Modules/md5module.c"
    lineStart := 273
    lineEnd := 317
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.callAssign "st" "md5_get_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.call "newMD5object" [(.var "st")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_MD5_malloc" [])) (.seq (.ifElse (.binop .eq (.field (.var "new") "hash_state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update" [(.field (.var "new") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update" [(.field (.var "new") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new"))))))))) }

def c_Modules_md5module_c__md5_md5_impl_L273_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_md5module_c__md5_md5_impl_L273_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "md5_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newMD5object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_md5module_c__md5_md5_impl_L273_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_md5module_c__md5_md5_impl_L273_thm : c_Modules_md5module_c__md5_md5_impl_L273_spec := by unfold c_Modules_md5module_c__md5_md5_impl_L273_spec c_Modules_md5module_c__md5_md5_impl_L273_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-gcmodule-c-gc-set-threshold-impl-L155"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_set_threshold_impl"]
    statement := "gc_set_threshold_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/gcmodule.c:155-182"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_set_threshold_impl_L155_spec
    thm := some ``c_Modules_gcmodule_c_gc_set_threshold_impl_L155_thm },
  { id := "c-wp-Modules-getpath-c-getpath-joinpath-L256"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_joinpath"]
    statement := "getpath_joinpath satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/getpath.c:256-337"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_joinpath_L256_spec
    thm := some ``c_Modules_getpath_c_getpath_joinpath_L256_thm },
  { id := "c-wp-Modules-getpath-c-getpath-readlines-L341"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_readlines"]
    statement := "getpath_readlines satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/getpath.c:341-423"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_readlines_L341_spec
    thm := some ``c_Modules_getpath_c_getpath_readlines_L341_thm },
  { id := "c-wp-Modules-getpath-c-getpath-realpath-L427"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_realpath"]
    statement := "getpath_realpath satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/getpath.c:427-565"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_realpath_L427_spec
    thm := some ``c_Modules_getpath_c_getpath_realpath_L427_thm },
  { id := "c-wp-Modules-getpath-c-funcs-to-dict-L615"
    pyFile := "Modules/getpath.c"
    pyFns := ["funcs_to_dict"]
    statement := "funcs_to_dict satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/getpath.c:615-639"
    status := .proven
    prop := ``c_Modules_getpath_c_funcs_to_dict_L615_spec
    thm := some ``c_Modules_getpath_c_funcs_to_dict_L615_thm },
  { id := "c-wp-Modules-getpath-c-env-to-dict-L688"
    pyFile := "Modules/getpath.c"
    pyFns := ["env_to_dict"]
    statement := "env_to_dict satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/getpath.c:688-738"
    status := .proven
    prop := ``c_Modules_getpath_c_env_to_dict_L688_spec
    thm := some ``c_Modules_getpath_c_env_to_dict_L688_thm },
  { id := "c-wp-Modules-getpath-c-PyConfig-InitPathConfig-L862"
    pyFile := "Modules/getpath.c"
    pyFns := ["_PyConfig_InitPathConfig"]
    statement := "_PyConfig_InitPathConfig satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/getpath.c:862-987"
    status := .proven
    prop := ``c_Modules_getpath_c__PyConfig_InitPathConfig_L862_spec
    thm := some ``c_Modules_getpath_c__PyConfig_InitPathConfig_L862_thm },
  { id := "c-wp-Modules-hmacmodule-c-find-hash-info-by-name-L567"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["find_hash_info_by_name"]
    statement := "find_hash_info_by_name satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/hmacmodule.c:567-596"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_find_hash_info_by_name_L567_spec
    thm := some ``c_Modules_hmacmodule_c_find_hash_info_by_name_L567_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-new-impl-L747"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_new_impl"]
    statement := "_hmac_new_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/hmacmodule.c:747-800"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_new_impl_L747_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_new_impl_L747_thm },
  { id := "c-wp-Modules-hmacmodule-c-py-hmac-hinfo-ht-new-L1414"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["py_hmac_hinfo_ht_new"]
    statement := "py_hmac_hinfo_ht_new satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/hmacmodule.c:1414-1486"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_spec
    thm := some ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_new_L1414_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-init-exceptions-L1499"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_init_exceptions"]
    statement := "hmacmodule_init_exceptions satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/hmacmodule.c:1499-1514"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_init_exceptions_L1499_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-init-hmac-type-L1517"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_init_hmac_type"]
    statement := "hmacmodule_init_hmac_type satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/hmacmodule.c:1517-1529"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_init_hmac_type_L1517_thm },
  { id := "c-wp-Modules-main-c-pymain-init-L37"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_init"]
    statement := "pymain_init satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/main.c:37-78"
    status := .proven
    prop := ``c_Modules_main_c_pymain_init_L37_spec
    thm := some ``c_Modules_main_c_pymain_init_L37_thm },
  { id := "c-wp-Modules-main-c-pymain-import-readline-L211"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_import_readline"]
    statement := "pymain_import_readline satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/main.c:211-242"
    status := .proven
    prop := ``c_Modules_main_c_pymain_import_readline_L211_spec
    thm := some ``c_Modules_main_c_pymain_import_readline_L211_thm },
  { id := "c-wp-Modules-main-c-pymain-run-command-L246"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_command"]
    statement := "pymain_run_command satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/main.c:246-289"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_command_L246_spec
    thm := some ``c_Modules_main_c_pymain_run_command_L246_thm },
  { id := "c-wp-Modules-main-c-pymain-run-pyrepl-L293"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_pyrepl"]
    statement := "pymain_run_pyrepl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/main.c:293-352"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_pyrepl_L293_spec
    thm := some ``c_Modules_main_c_pymain_run_pyrepl_L293_thm },
  { id := "c-wp-Modules-main-c-pymain-run-module-L356"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_module"]
    statement := "pymain_run_module satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/main.c:356-391"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_module_L356_spec
    thm := some ``c_Modules_main_c_pymain_run_module_L356_thm },
  { id := "c-wp-Modules-main-c-pymain-run-startup-L468"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_startup"]
    statement := "pymain_run_startup satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/main.c:468-524"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_startup_L468_spec
    thm := some ``c_Modules_main_c_pymain_run_startup_L468_thm },
  { id := "c-wp-Modules-main-c-pymain-run-interactive-hook-L530"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_interactive_hook"]
    statement := "pymain_run_interactive_hook satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/main.c:530-557"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_interactive_hook_L530_spec
    thm := some ``c_Modules_main_c_pymain_run_interactive_hook_L530_thm },
  { id := "c-wp-Modules-main-c-pymain-run-repl-L576"
    pyFile := "Modules/main.c"
    pyFns := ["_pymain_run_repl"]
    statement := "_pymain_run_repl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/main.c:576-613"
    status := .proven
    prop := ``c_Modules_main_c__pymain_run_repl_L576_spec
    thm := some ``c_Modules_main_c__pymain_run_repl_L576_thm },
  { id := "c-wp-Modules-main-c-pymain-repl-L637"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_repl"]
    statement := "pymain_repl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/main.c:637-655"
    status := .proven
    prop := ``c_Modules_main_c_pymain_repl_L637_spec
    thm := some ``c_Modules_main_c_pymain_repl_L637_thm },
  { id := "c-wp-Modules-main-c-pymain-run-python-L659"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_python"]
    statement := "pymain_run_python satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/main.c:659-772"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_python_L659_spec
    thm := some ``c_Modules_main_c_pymain_run_python_L659_thm },
  { id := "c-wp-Modules-mathmodule-c-m-tgamma-L382"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["m_tgamma"]
    statement := "m_tgamma satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/mathmodule.c:382-475"
    status := .proven
    prop := ``c_Modules_mathmodule_c_m_tgamma_L382_spec
    thm := some ``c_Modules_mathmodule_c_m_tgamma_L382_thm },
  { id := "c-wp-Modules-mathmodule-c-m-lgamma-L483"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["m_lgamma"]
    statement := "m_lgamma satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/mathmodule.c:483-524"
    status := .proven
    prop := ``c_Modules_mathmodule_c_m_lgamma_L483_spec
    thm := some ``c_Modules_mathmodule_c_m_lgamma_L483_thm },
  { id := "c-wp-Modules-mathmodule-c-m-remainder-L531"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["m_remainder"]
    statement := "m_remainder satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/mathmodule.c:531-618"
    status := .proven
    prop := ``c_Modules_mathmodule_c_m_remainder_L531_spec
    thm := some ``c_Modules_mathmodule_c_m_remainder_L531_thm },
  { id := "c-wp-Modules-mathmodule-c-math-1-L788"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_1"]
    statement := "math_1 satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/mathmodule.c:788-825"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_1_L788_spec
    thm := some ``c_Modules_mathmodule_c_math_1_L788_thm },
  { id := "c-wp-Modules-mathmodule-c-fsum-realloc-L1213"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["_fsum_realloc"]
    statement := "_fsum_realloc satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/mathmodule.c:1213-1237"
    status := .proven
    prop := ``c_Modules_mathmodule_c__fsum_realloc_L1213_spec
    thm := some ``c_Modules_mathmodule_c__fsum_realloc_L1213_thm },
  { id := "c-wp-Modules-mathmodule-c-math-fsum-L1281"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_fsum"]
    statement := "math_fsum satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/mathmodule.c:1281-1396"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_fsum_L1281_spec
    thm := some ``c_Modules_mathmodule_c_math_fsum_L1281_thm },
  { id := "c-wp-Modules-mathmodule-c-math-sumprod-impl-L2138"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_sumprod_impl"]
    statement := "math_sumprod_impl satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/mathmodule.c:2138-2347"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_sumprod_impl_L2138_spec
    thm := some ``c_Modules_mathmodule_c_math_sumprod_impl_L2138_thm },
  { id := "c-wp-Modules-md5module-c-md5-md5-impl-L273"
    pyFile := "Modules/md5module.c"
    pyFns := ["_md5_md5_impl"]
    statement := "_md5_md5_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/md5module.c:273-317"
    status := .proven
    prop := ``c_Modules_md5module_c__md5_md5_impl_L273_spec
    thm := some ``c_Modules_md5module_c__md5_md5_impl_L273_thm }
]

end PyLean.CWP.CWave29o
