import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29v

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/lazyimportobject.c:572-612` (`_PyLazyImport_LoadChild`). -/
def c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_fn (fuel : Nat) : CFunc :=
  { name := "_PyLazyImport_LoadChild"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 572
    lineEnd := 612
    params := ["tstate", "declaration", "name"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "source" (.var "declaration")) (.seq (.callAssign "lz" "_PyLazyImport_New" [(.int 0), (.field (.var "source") "lz_builtins"), (.var "name"), (.int 0)]) (.seq (.callAssign "end" "PyUnicode_GET_LENGTH" [(.var "name")]) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.var "end"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "lz"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.whileLoop fuel (.binop .and (.binop .ne (.var "lz") (.int 0)) (.binop .ge (.var "dot") (.int 0))) (.seq (.assignLocal "start" (.binop .add (.var "dot") (.int 1))) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.var "start"), (.var "end"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "lz"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.callAssign "attr" "PyUnicode_Substring" [(.var "name"), (.var "start"), (.ite (.binop .lt (.var "dot") (.int 0)) (.var "end") (.var "dot"))]) (.seq (.assignLocal "next" (.ite (.binop .eq (.var "attr") (.int 0)) (.int 0) (.call "_PyLazyImport_New" [(.int 0), (.int 0), (.var "lz"), (.var "attr")]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "attr")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "lz"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "next")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))))))))) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "child" (.var "lz")) (.seq (.assignField (.var "child") "lz_code" (.call "_Py_XNewRef" [(.field (.var "source") "lz_code")])) (.seq (.assignField (.var "child") "lz_instr_offset" (.field (.var "source") "lz_instr_offset")) (.seq (.callAssign "result" "_PyImport_LoadLazyImportTstate" [(.var "tstate"), (.var "lz")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "lz")])) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "result") (.int 0)) (.call "PyObject_TypeCheck" [(.var "result"), (.unop .addr (.var "PyModule_Type"))])) (.binop .ne (.call "PyUnicode_Compare" [(.field (.var "source") "lz_from"), (.var "name")]) (.int 0))) (.unop .not (.call "PyDict_Contains" [(.call "_PyModule_GetDict" [(.var "result")]), (.unop .addr (.opaque "_Py_ID:__path__" []))]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.call "_PyLazyImport_LoadChild" [(.var "tstate"), (.var "declaration"), (.field (.var "source") "lz_from")]))) .nop) (.ret (.var "result")))))))))))))))) }

def c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_declaration : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyLazyImport_New" [(CVal.int 0), (h.fields o_declaration "lz_builtins"), a_name, (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [a_name] s_1.2; let s_3 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (CVal.int 0), s_2.1, (CVal.int 1)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ge s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_fn (fuel + 2)) [a_tstate, (CVal.ptr o_declaration), a_name] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_thm : c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_spec := by unfold c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_spec c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:626-667` (`lazy_import_replace_child`). -/
def c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_fn (fuel : Nat) : CFunc :=
  { name := "lazy_import_replace_child"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 626
    lineEnd := 667
    params := ["tstate", "placeholder", "name", "namespace", "child", "value"]
    body := (.seq (.assignLocal "root" (.var "placeholder")) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.field (.var "root") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))])) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.call "_Py_IS_TYPE_impl" [(.field (.var "root") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))]) (.assignLocal "root" (.field (.var "root") "lz_from"))) (.seq (.callAssign "end" "PyUnicode_GET_LENGTH" [(.field (.var "root") "lz_from")]) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.field (.var "root") "lz_from"), (.int 46), (.int 0), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "dot") (.int 0)) (.ret (.ite (.binop .eq (.var "dot") (.unop .neg (.int 1))) (.int 0) (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.binop .sub (.binop .sub (.var "end") (.var "dot")) (.int 1)) (.call "PyUnicode_GET_LENGTH" [(.var "name")])) (.ret (.int 0)) .nop) (.seq (.callAssign "matches" "PyUnicode_Tailmatch" [(.field (.var "root") "lz_from"), (.var "name"), (.binop .add (.var "dot") (.int 1)), (.var "end"), (.int 1)]) (.seq (.ifElse (.binop .le (.var "matches") (.int 0)) (.ret (.ite (.var "matches") (.unop .neg (.int 1)) (.int 0))) .nop) (.seq (.callAssign "parent_name" "PyUnicode_Substring" [(.field (.var "root") "lz_from"), (.int 0), (.var "dot")]) (.seq (.ifElse (.binop .eq (.var "parent_name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "modules" "_Py_XNewRef" [(.call "_PyImport_GetModules" [(.field (.var "tstate") "interp")])]) (.seq (.assignLocal "parent" (.int 0)) (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .ne (.var "modules") (.int 0)) (.seq (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "modules"), (.var "parent_name"), (.unop .addr (.var "parent"))]) (.ifElse (.binop .and (.binop .and (.binop .gt (.var "rc") (.int 0)) (.call "PyObject_TypeCheck" [(.var "parent"), (.unop .addr (.var "PyModule_Type"))])) (.binop .eq (.call "_PyModule_GetDict" [(.var "parent")]) (.var "namespace"))) (.callAssign "rc" "_PyDict_ReplaceItemIf" [(.var "namespace"), (.var "name"), (.var "child"), (.var "value")]) .nop)) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "parent")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "modules")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "parent_name")])) (.ret (.var "rc")))))))))))))))))))) }

def c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (o_placeholder : Nat) (a_name : CVal) (a_namespace : CVal) (a_child : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_placeholder "lz_from"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_placeholder), a_name, a_namespace, a_child, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_placeholder "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_placeholder "lz_from"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(s_2.2.fields o_placeholder "lz_from")] s_2.2; let s_4 := defaultCEnv "PyUnicode_FindChar" [(s_3.2.fields o_placeholder "lz_from"), (CVal.int 46), (CVal.int 0), s_3.1, (evalUnOp .neg (CVal.int 1))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_placeholder), a_name, a_namespace, a_child, a_value] h = (if ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy then ((CVal.int 0), s_4.2) else ((evalUnOp .neg (CVal.int 1)), s_4.2)).1)))

theorem c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_thm : c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_spec c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:670-711` (`_PyLazyImport_Reify`). -/
def c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_fn : CFunc :=
  { name := "_PyLazyImport_Reify"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 670
    lineEnd := 711
    params := ["tstate", "placeholder", "name", "namespace"]
    body := (.seq (.assignLocal "imported_module" (.int 0)) (.seq (.callAssign "value" "lazy_import_resolve_impl" [(.var "tstate"), (.var "placeholder"), (.unop .addr (.var "imported_module"))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "imported_module")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "namespace"), (.unop .addr (.var "PyDict_Type"))]) (.seq (.callAssign "rc" "_PyDict_ReplaceItemIf" [(.var "namespace"), (.var "name"), (.var "placeholder"), (.var "value")]) (.ifElse (.binop .and (.binop .eq (.var "rc") (.int 0)) (.binop .ne (.var "imported_module") (.int 0))) (.callAssign "rc" "lazy_import_replace_child" [(.var "tstate"), (.var "placeholder"), (.var "name"), (.var "namespace"), (.var "imported_module"), (.var "value")]) .nop)) (.ifElse (.binop .or (.binop .eq (.field (.call "_Py_TYPE_impl" [(.var "namespace")]) "tp_as_mapping") (.int 0)) (.binop .eq (.field (.field (.call "_Py_TYPE_impl" [(.var "namespace")]) "tp_as_mapping") "mp_ass_subscript") (.int 0))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "imported_module")])) (.ret (.var "value"))) (.seq (.callAssign "rc" "PyMapping_GetOptionalItem" [(.var "namespace"), (.var "name"), (.unop .addr (.var "current"))]) (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.ifElse (.binop .eq (.var "current") (.var "placeholder")) (.callAssign "rc" "PyObject_SetItem" [(.var "namespace"), (.var "name"), (.var "value")]) .nop) (.exprStmt (.call "Py_DECREF" [(.var "current")]))) .nop)))) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "value"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "imported_module")])) (.ret (.var "value")))))))) }

def c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_placeholder : CVal) (a_name : CVal) (a_namespace : CVal),
    (let s_1 := defaultCEnv "lazy_import_resolve_impl" [a_tstate, a_placeholder, (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_fn [a_tstate, a_placeholder, a_name, a_namespace] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "lazy_import_resolve_impl" [a_tstate, a_placeholder, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_namespace, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyDict_ReplaceItemIf" [a_namespace, a_name, a_placeholder, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .ne (CVal.int 0) (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_fn [a_tstate, a_placeholder, a_name, a_namespace] h = s_1.1)))

theorem c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_thm : c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_spec := by unfold c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_spec c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:159-197` (`long_alloc`). -/
def c_Objects_longobject_c_long_alloc_L159_fn : CFunc :=
  { name := "long_alloc"
    pyFile := "Objects/longobject.c"
    lineStart := 159
    lineEnd := 197
    params := ["size"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .gt (.var "size") (.binop .div (.binop .sub (.int 9223372036854775807) (.int 1)) (.int 30))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "too many digits in integer")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "ndigits" (.ite (.var "size") (.var "size") (.int 1))) (.seq (.ifElse (.binop .eq (.var "ndigits") (.int 1)) (.callAssign "result" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "ints"))]) .nop) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.callAssign "result" "PyObject_Malloc" [(.binop .add (.opaque "OffsetOfExpr" []) (.binop .mul (.var "ndigits") (.opaque "sizeof_digit" [])))]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyObject_Init" [(.var "result"), (.unop .addr (.var "PyLong_Type"))])) (.exprStmt (.call "_PyLong_InitTag" [(.var "result")]))))) .nop) (.seq (.exprStmt (.call "_PyLong_SetSignAndDigitCount" [(.var "result"), (.binop .ne (.var "size") (.int 0)), (.var "size")])) (.ret (.var "result"))))))))) }

def c_Objects_longobject_c_long_alloc_L159_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    (((evalBinOp .gt a_size (evalBinOp .div (evalBinOp .sub (CVal.int 9223372036854775807) (CVal.int 1)) (CVal.int 30)))).truthy = true → ((callCFuncHeap c_Objects_longobject_c_long_alloc_L159_fn [a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_long_alloc_L159_fn [a_size] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyObject_Malloc" [(evalBinOp .add (CVal.opaque "OffsetOfExpr" []) (evalBinOp .mul (if (a_size).truthy then (a_size, h) else ((CVal.int 1), h)).1 (CVal.opaque "sizeof_digit" [])))] (if (a_size).truthy then (a_size, h) else ((CVal.int 1), h)).2; (((evalBinOp .gt a_size (evalBinOp .div (evalBinOp .sub (CVal.int 9223372036854775807) (CVal.int 1)) (CVal.int 30)))).truthy = false → ((evalBinOp .eq (if (a_size).truthy then (a_size, h) else ((CVal.int 1), h)).1 (CVal.int 1))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_longobject_c_long_alloc_L159_fn [a_size] h = s_1.1)))

theorem c_Objects_longobject_c_long_alloc_L159_thm : c_Objects_longobject_c_long_alloc_L159_spec := by unfold c_Objects_longobject_c_long_alloc_L159_spec c_Objects_longobject_c_long_alloc_L159_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:469-521` (`PyLong_FromDouble`). -/
def c_Objects_longobject_c_PyLong_FromDouble_L469_fn (fuel : Nat) : CFunc :=
  { name := "PyLong_FromDouble"
    pyFile := "Objects/longobject.c"
    lineStart := 469
    lineEnd := 521
    params := ["dval"]
    body := (.seq (.assignLocal "int_max" (.binop .add (.int 9223372036854775807) (.int 1))) (.seq (.ifElse (.binop .and (.binop .lt (.unop .neg (.var "int_max")) (.var "dval")) (.binop .lt (.var "dval") (.var "int_max"))) (.ret (.call "PyLong_FromLong" [(.var "dval")])) .nop) (.seq (.assignLocal "neg" (.int 0)) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "dval")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "cannot convert float infinity to integer")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "dval")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot convert float NaN to integer")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.var "dval") (.opaque "float_0" [])) (.seq (.assignLocal "neg" (.int 1)) (.assignLocal "dval" (.unop .neg (.var "dval")))) .nop) (.seq (.callAssign "frac" "frexp" [(.var "dval"), (.unop .addr (.var "expo"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "ndig" (.binop .add (.binop .div (.binop .sub (.var "expo") (.int 1)) (.int 30)) (.int 1))) (.seq (.callAssign "v" "long_alloc" [(.var "ndig")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "frac" "ldexp" [(.var "frac"), (.binop .add (.binop .mod (.binop .sub (.var "expo") (.int 1)) (.int 30)) (.int 1))]) (.seq (.seq (.assignLocal "i" (.var "ndig")) (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.seq (.assignLocal "bits" (.var "frac")) (.seq (.assignIndex (.field (.field (.var "v") "long_value") "ob_digit") (.var "i") (.var "bits")) (.seq (.assignLocal "frac" (.binop .sub (.var "frac") (.var "bits"))) (.callAssign "frac" "ldexp" [(.var "frac"), (.int 30)])))))) (.seq (.ifElse (.var "neg") (.exprStmt (.call "_PyLong_FlipSign" [(.var "v")])) .nop) (.ret (.var "v")))))))))))))))) }

def c_Objects_longobject_c_PyLong_FromDouble_L469_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (i_dval : Int),
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int i_dval)] h; (((evalBinOp .and (evalBinOp .lt (evalUnOp .neg (evalBinOp .add (CVal.int 9223372036854775807) (CVal.int 1))) (CVal.int i_dval)) (evalBinOp .lt (CVal.int i_dval) (evalBinOp .add (CVal.int 9223372036854775807) (CVal.int 1))))).truthy = true → (callCFuncRet (c_Objects_longobject_c_PyLong_FromDouble_L469_fn (fuel + 2)) [(CVal.int i_dval)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "__builtin_isinf_sign" [(CVal.int i_dval)] h; (((evalBinOp .and (evalBinOp .lt (evalUnOp .neg (evalBinOp .add (CVal.int 9223372036854775807) (CVal.int 1))) (CVal.int i_dval)) (evalBinOp .lt (CVal.int i_dval) (evalBinOp .add (CVal.int 9223372036854775807) (CVal.int 1))))).truthy = false → (s_1.1).truthy = true → ((callCFuncHeap (c_Objects_longobject_c_PyLong_FromDouble_L469_fn (fuel + 2)) [(CVal.int i_dval)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_longobject_c_PyLong_FromDouble_L469_fn (fuel + 2)) [(CVal.int i_dval)] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_FromDouble_L469_thm : c_Objects_longobject_c_PyLong_FromDouble_L469_spec := by unfold c_Objects_longobject_c_PyLong_FromDouble_L469_spec c_Objects_longobject_c_PyLong_FromDouble_L469_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:1109-1254` (`_PyLong_AsByteArray`). -/
def c_Objects_longobject_c__PyLong_AsByteArray_L1109_fn (fuel : Nat) : CFunc :=
  { name := "_PyLong_AsByteArray"
    pyFile := "Objects/longobject.c"
    lineStart := 1109
    lineEnd := 1254
    params := ["v", "bytes", "n", "little_endian", "is_signed", "with_exceptions"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ndigits" "_PyLong_DigitCount" [(.var "v")]) (.seq (.ifElse (.call "_PyLong_IsNegative" [(.var "v")]) (.seq (.ifElse (.unop .not (.var "is_signed")) (.seq (.ifElse (.var "with_exceptions") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "can't convert negative int to unsigned")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.assignLocal "do_twos_comp" (.int 1))) (.assignLocal "do_twos_comp" (.int 0))) (.seq (.ifElse (.var "little_endian") (.seq (.assignLocal "p" (.var "bytes")) (.assignLocal "pincr" (.int 1))) (.seq (.assignLocal "p" (.binop .sub (.binop .add (.var "bytes") (.var "n")) (.int 1))) (.assignLocal "pincr" (.unop .neg (.int 1))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "j" (.int 0)) (.seq (.assignLocal "accum" (.int 0)) (.seq (.assignLocal "accumbits" (.int 0)) (.seq (.assignLocal "carry" (.ite (.var "do_twos_comp") (.int 1) (.int 0))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "ndigits")) (.seq (.seq (.assignLocal "thisdigit" (.index (.field (.field (.var "v") "long_value") "ob_digit") (.var "i"))) (.seq (.ifElse (.var "do_twos_comp") (.seq (.assignLocal "thisdigit" (.binop .add (.binop .bxor (.var "thisdigit") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1))) (.var "carry"))) (.seq (.assignLocal "carry" (.binop .shr (.var "thisdigit") (.int 30))) (.assignLocal "thisdigit" (.binop .band (.var "thisdigit") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))))) .nop) (.seq (.assignLocal "accum" (.binop .bor (.var "accum") (.binop .shl (.var "thisdigit") (.var "accumbits")))) (.seq (.ifElse (.binop .eq (.var "i") (.binop .sub (.var "ndigits") (.int 1))) (.seq (.assignLocal "s" (.ite (.var "do_twos_comp") (.binop .bxor (.var "thisdigit") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1))) (.var "thisdigit"))) (.whileLoop fuel (.binop .ne (.var "s") (.int 0)) (.seq (.assignLocal "s" (.binop .shr (.var "s") (.int 1))) (.assignLocal "accumbits" (.binop .add (.var "accumbits") (.int 1)))))) (.assignLocal "accumbits" (.binop .add (.var "accumbits") (.int 30)))) (.whileLoop fuel (.binop .ge (.var "accumbits") (.int 8)) (.seq (.ifElse (.binop .ge (.var "j") (.var "n")) .nop .nop) (.seq (.assignLocal "j" (.binop .add (.var "j") (.int 1))) (.seq (.exprStmt (.binop .band (.var "accum") (.int 255))) (.seq (.assignLocal "p" (.binop .add (.var "p") (.var "pincr"))) (.seq (.assignLocal "accumbits" (.binop .sub (.var "accumbits") (.int 8))) (.assignLocal "accum" (.binop .shr (.var "accum") (.int 8))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.var "accumbits") (.int 0)) (.seq (.ifElse (.binop .ge (.var "j") (.var "n")) .nop .nop) (.seq (.assignLocal "j" (.binop .add (.var "j") (.int 1))) (.seq (.ifElse (.var "do_twos_comp") (.assignLocal "accum" (.binop .bor (.var "accum") (.binop .shl (.unop .bnot (.int 0)) (.var "accumbits")))) .nop) (.seq (.exprStmt (.binop .band (.var "accum") (.int 255))) (.assignLocal "p" (.binop .add (.var "p") (.var "pincr"))))))) (.ifElse (.binop .and (.binop .eq (.var "j") (.var "n")) (.var "is_signed")) (.seq (.ifElse (.binop .gt (.var "n") (.int 0)) (.seq (.assignLocal "msb" (.unop .deref (.binop .sub (.var "p") (.var "pincr")))) (.assignLocal "sign_bit_set" (.binop .ge (.var "msb") (.int 128)))) (.assignLocal "sign_bit_set" (.int 0))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.var "sign_bit_set") (.var "do_twos_comp")) (.ret (.int 0)) .nop))) .nop)) (.seq (.seq (.assignLocal "signbyte" (.ite (.var "do_twos_comp") (.int 255) (.int 0))) (.seq .nop (.whileLoop fuel (.binop .lt (.var "j") (.var "n")) (.seq (.exprStmt (.var "signbyte")) (.exprStmt (.opaque "CompoundAssignOperator" [])))))) (.seq (.ret (.int 0)) (.seq (.ifElse (.var "with_exceptions") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "int too big to convert")])) .nop) (.ret (.unop .neg (.int 1))))))))))))))))))) }

def c_Objects_longobject_c__PyLong_AsByteArray_L1109_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_v : Nat) (a_bytes : CVal) (a_n : CVal) (a_little_endian : CVal) (a_is_signed : CVal) (a_with_exceptions : CVal),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_v)] h; let s_2 := defaultCEnv "_PyLong_IsNegative" [(CVal.ptr o_v)] s_1.2; ((s_2.1).truthy = true → ((evalUnOp .not a_is_signed)).truthy = true → (a_with_exceptions).truthy = false → (callCFuncRet (c_Objects_longobject_c__PyLong_AsByteArray_L1109_fn (fuel + 2)) [(CVal.ptr o_v), a_bytes, a_n, a_little_endian, a_is_signed, a_with_exceptions] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_v)] h; let s_2 := defaultCEnv "_PyLong_IsNegative" [(CVal.ptr o_v)] s_1.2; ((s_2.1).truthy = true → ((evalUnOp .not a_is_signed)).truthy = true → (a_with_exceptions).truthy = true → ((callCFuncHeap (c_Objects_longobject_c__PyLong_AsByteArray_L1109_fn (fuel + 2)) [(CVal.ptr o_v), a_bytes, a_n, a_little_endian, a_is_signed, a_with_exceptions] h).exc.isSome = true ∧ callCFuncRet (c_Objects_longobject_c__PyLong_AsByteArray_L1109_fn (fuel + 2)) [(CVal.ptr o_v), a_bytes, a_n, a_little_endian, a_is_signed, a_with_exceptions] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_longobject_c__PyLong_AsByteArray_L1109_thm : c_Objects_longobject_c__PyLong_AsByteArray_L1109_spec := by unfold c_Objects_longobject_c__PyLong_AsByteArray_L1109_spec c_Objects_longobject_c__PyLong_AsByteArray_L1109_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:1282-1463` (`PyLong_AsNativeBytes`). -/
def c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_fn (fuel : Nat) : CFunc :=
  { name := "PyLong_AsNativeBytes"
    pyFile := "Objects/longobject.c"
    lineStart := 1282
    lineEnd := 1463
    params := ["vv", "buffer", "n", "flags"]
    body := (.seq (.assignLocal "do_decref" (.int 0)) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.var "vv") (.int 0)) (.binop .lt (.var "n") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/longobject.c"), (.int 1293)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "little_endian" (.var "flags")) (.seq (.ifElse (.binop .lt (.call "_resolve_endianness" [(.unop .addr (.var "little_endian"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "vv")]), (.binop .shl (.int 1) (.int 24))]) (.assignLocal "v" (.var "vv")) (.ifElse (.binop .and (.binop .ne (.var "flags") (.unop .neg (.int 1))) (.binop .band (.var "flags") (.int 16))) (.seq (.callAssign "v" "_PyNumber_Index" [(.var "vv")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "do_decref" (.int 1)))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect int, got %T"), (.var "vv")])) (.ret (.unop .neg (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "flags") (.unop .neg (.int 1))) (.binop .band (.var "flags") (.int 8))) (.call "_PyLong_IsNegative" [(.var "v")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cannot convert negative int")])) (.seq (.ifElse (.var "do_decref") (.exprStmt (.call "Py_DECREF" [(.var "v")])) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.call "_PyLong_IsCompact" [(.var "v")]) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignField (.var "cv") "v" (.call "_PyLong_CompactValue" [(.var "v")])) (.seq (.assignLocal "res" (.opaque "sizeof_" [])) (.ifElse (.binop .le (.var "n") (.int 0)) .nop (.ifElse (.binop .le (.var "n") (.opaque "sizeof_" [])) (.seq (.ifElse (.var "little_endian") (.exprStmt (.call "memcpy" [(.var "buffer"), (.field (.var "cv") "b"), (.var "n")])) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.assignIndex (.var "buffer") (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1)) (.index (.field (.var "cv") "b") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ifElse (.call "_fits_in_n_bits" [(.field (.var "cv") "v"), (.binop .mul (.var "n") (.int 8))]) (.assignLocal "res" (.var "n")) (.ifElse (.binop .and (.binop .gt (.field (.var "cv") "v") (.int 0)) (.call "_fits_in_n_bits" [(.field (.var "cv") "v"), (.binop .add (.binop .mul (.var "n") (.int 8)) (.int 1))])) (.ifElse (.binop .or (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.binop .band (.var "flags") (.int 4))) (.assignLocal "res" (.var "n")) (.assignLocal "res" (.binop .add (.var "n") (.int 1)))) .nop))) (.seq (.assignLocal "fill" (.ite (.binop .lt (.field (.var "cv") "v") (.int 0)) (.int 255) (.int 0))) (.ifElse (.var "little_endian") (.seq (.exprStmt (.call "memcpy" [(.var "buffer"), (.field (.var "cv") "b"), (.opaque "sizeof_" [])])) (.exprStmt (.call "memset" [(.binop .add (.var "buffer") (.opaque "sizeof_" [])), (.var "fill"), (.binop .sub (.var "n") (.opaque "sizeof_" []))]))) (.seq (.assignLocal "b" (.var "buffer")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.var "n") (.opaque "sizeof_" []))) (.seq (.exprStmt (.var "fill")) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.opaque "sizeof_" [])) (.whileLoop fuel (.binop .gt (.var "i") (.int 0)) (.seq (.exprStmt (.index (.field (.var "cv") "b") (.binop .sub (.var "i") (.int 1)))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1))))))))))))))) (.seq (.ifElse (.binop .gt (.var "n") (.int 0)) (.exprStmt (.call "_PyLong_AsByteArray" [(.var "v"), (.var "buffer"), (.var "n"), (.var "little_endian"), (.int 1), (.int 0)])) .nop) (.seq (.callAssign "nb" "_PyLong_NumBits" [(.var "v")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "res" (.binop .add (.binop .div (.var "nb") (.int 8)) (.int 1))) (.ifElse (.binop .and (.binop .and (.binop .gt (.var "n") (.int 0)) (.binop .eq (.var "res") (.binop .add (.var "n") (.int 1)))) (.binop .eq (.binop .mod (.var "nb") (.int 8)) (.int 0))) (.ifElse (.call "_PyLong_IsNegative" [(.var "v")]) (.seq (.assignLocal "is_edge_case" (.int 1)) (.seq (.assignLocal "b" (.var "buffer")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.binop .lt (.var "i") (.var "n")) (.var "is_edge_case")) (.seq (.ifElse (.binop .eq (.var "i") (.int 0)) (.assignLocal "is_edge_case" (.binop .eq (.unop .deref (.var "b")) (.ite (.var "little_endian") (.int 0) (.int 128)))) (.ifElse (.binop .lt (.var "i") (.binop .sub (.var "n") (.int 1))) (.assignLocal "is_edge_case" (.binop .eq (.unop .deref (.var "b")) (.int 0))) (.assignLocal "is_edge_case" (.binop .eq (.unop .deref (.var "b")) (.ite (.var "little_endian") (.int 128) (.int 0)))))) (.exprStmt (.binop .add (.var "b") (.int 1)))))) (.ifElse (.var "is_edge_case") (.assignLocal "res" (.var "n")) .nop)))) (.seq (.assignLocal "b" (.var "buffer")) (.ifElse (.binop .band (.index (.var "b") (.ite (.var "little_endian") (.binop .sub (.var "n") (.int 1)) (.int 0))) (.int 128)) (.ifElse (.binop .or (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.binop .band (.var "flags") (.int 4))) (.assignLocal "res" (.var "n")) (.assignLocal "res" (.binop .add (.var "n") (.int 1)))) .nop))) .nop)))))) (.seq (.ifElse (.var "do_decref") (.exprStmt (.call "Py_DECREF" [(.var "v")])) .nop) (.ret (.var "res"))))))))))) }

def c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_vv : CVal) (o_buffer : Nat) (a_n : CVal) (a_flags : CVal),
    (((evalBinOp .or (evalBinOp .eq a_vv (CVal.int 0)) (evalBinOp .lt a_n (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_fn (fuel + 2)) [a_vv, (CVal.ptr o_buffer), a_n, a_flags] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h; (((evalBinOp .or (evalBinOp .eq a_vv (CVal.int 0)) (evalBinOp .lt a_n (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_fn (fuel + 2)) [a_vv, (CVal.ptr o_buffer), a_n, a_flags] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_thm : c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_spec := by unfold c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_spec c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:3324-3453` (`x_divrem`). -/
def c_Objects_longobject_c_x_divrem_L3324_fn (fuel : Nat) : CFunc :=
  { name := "x_divrem"
    pyFile := "Objects/longobject.c"
    lineStart := 3324
    lineEnd := 3453
    params := ["v1", "w1", "prem"]
    body := (.seq (.callAssign "size_v" "_PyLong_DigitCount" [(.var "v1")]) (.seq (.callAssign "size_w" "_PyLong_DigitCount" [(.var "w1")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "v" "long_alloc" [(.binop .add (.var "size_v") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.seq (.callAssign "w" "long_alloc" [(.var "size_w")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))) .nop) (.seq (.assignLocal "d" (.binop .sub (.int 30) (.call "bit_length_digit" [(.index (.field (.field (.var "w1") "long_value") "ob_digit") (.binop .sub (.var "size_w") (.int 1)))]))) (.seq (.callAssign "carry" "v_lshift" [(.field (.field (.var "w") "long_value") "ob_digit"), (.field (.field (.var "w1") "long_value") "ob_digit"), (.var "size_w"), (.var "d")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "carry" "v_lshift" [(.field (.field (.var "v") "long_value") "ob_digit"), (.field (.field (.var "v1") "long_value") "ob_digit"), (.var "size_v"), (.var "d")]) (.seq (.ifElse (.binop .or (.binop .ne (.var "carry") (.int 0)) (.binop .ge (.index (.field (.field (.var "v") "long_value") "ob_digit") (.binop .sub (.var "size_v") (.int 1))) (.index (.field (.field (.var "w") "long_value") "ob_digit") (.binop .sub (.var "size_w") (.int 1))))) (.seq (.assignIndex (.field (.field (.var "v") "long_value") "ob_digit") (.var "size_v") (.var "carry")) (.assignLocal "size_v" (.binop .add (.var "size_v") (.int 1)))) .nop) (.seq (.assignLocal "k" (.binop .sub (.var "size_v") (.var "size_w"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "a" "long_alloc" [(.var "k")]) (.seq (.ifElse (.binop .eq (.var "a") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "w")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.exprStmt (.int 0)) (.ret (.int 0))))) .nop) (.seq (.assignIndex (.field (.field (.var "a") "long_value") "ob_digit") (.int 0) (.int 0)) (.seq (.assignLocal "v0" (.field (.field (.var "v") "long_value") "ob_digit")) (.seq (.assignLocal "w0" (.field (.field (.var "w") "long_value") "ob_digit")) (.seq (.assignLocal "wm1" (.index (.var "w0") (.binop .sub (.var "size_w") (.int 1)))) (.seq (.assignLocal "wm2" (.index (.var "w0") (.binop .sub (.var "size_w") (.int 2)))) (.seq (.seq (.exprStmt (.binop .add (.field (.field (.var "a") "long_value") "ob_digit") (.var "k"))) (.whileLoop fuel (.binop .gt (.binop .sub (.var "vk") (.int 1)) (.var "v0")) (.seq (.ifElse (.call "PyErr_CheckSignals" []) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "w")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))))) .nop) (.seq (.assignLocal "vtop" (.index (.var "vk") (.var "size_w"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "vv" (.binop .bor (.binop .shl (.var "vtop") (.int 30)) (.index (.var "vk") (.binop .sub (.var "size_w") (.int 1))))) (.seq (.assignLocal "q" (.binop .div (.var "vv") (.var "wm1"))) (.seq (.assignLocal "r" (.binop .mod (.var "vv") (.var "wm1"))) (.seq (.whileLoop fuel (.binop .gt (.binop .mul (.var "wm2") (.var "q")) (.binop .bor (.binop .shl (.var "r") (.int 30)) (.index (.var "vk") (.binop .sub (.var "size_w") (.int 2))))) (.seq (.assignLocal "q" (.binop .sub (.var "q") (.int 1))) (.seq (.assignLocal "r" (.binop .add (.var "r") (.var "wm1"))) (.ifElse (.binop .ge (.var "r") (.binop .shl (.int 1) (.int 30))) .nop .nop)))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "zhi" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size_w")) (.seq (.seq (.assignLocal "z" (.binop .sub (.binop .add (.index (.var "vk") (.var "i")) (.var "zhi")) (.binop .mul (.var "q") (.index (.var "w0") (.var "i"))))) (.seq (.assignIndex (.var "vk") (.var "i") (.binop .band (.var "z") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.assignLocal "zhi" (.binop .shr (.var "z") (.int 30))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.binop .add (.var "vtop") (.var "zhi")) (.int 0)) (.seq (.assignLocal "carry" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size_w")) (.seq (.seq (.assignLocal "carry" (.binop .add (.var "carry") (.binop .add (.index (.var "vk") (.var "i")) (.index (.var "w0") (.var "i"))))) (.seq (.assignIndex (.var "vk") (.var "i") (.binop .band (.var "carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.assignLocal "carry" (.binop .shr (.var "carry") (.int 30))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "q" (.binop .sub (.var "q") (.int 1))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.var "q"))))))))))))))))) (.seq (.callAssign "carry" "v_rshift" [(.var "w0"), (.var "v0"), (.var "size_w"), (.var "d")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.exprStmt (.call "long_normalize" [(.var "w")])) (.ret (.call "long_normalize" [(.var "a")])))))))))))))))))))))))))))) }

def c_Objects_longobject_c_x_divrem_L3324_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_v1 : Nat) (o_w1 : Nat) (a_prem : CVal),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_v1)] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_w1)] s_1.2; let s_3 := defaultCEnv "long_alloc" [(evalBinOp .add s_1.1 (CVal.int 1))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c_x_divrem_L3324_fn (fuel + 2)) [(CVal.ptr o_v1), (CVal.ptr o_w1), a_prem] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_v1)] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_w1)] s_1.2; let s_3 := defaultCEnv "long_alloc" [(evalBinOp .add s_1.1 (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "long_alloc" [s_2.1] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c_x_divrem_L3324_fn (fuel + 2)) [(CVal.ptr o_v1), (CVal.ptr o_w1), a_prem] h = (CVal.int 0))))

theorem c_Objects_longobject_c_x_divrem_L3324_thm : c_Objects_longobject_c_x_divrem_L3324_spec := by unfold c_Objects_longobject_c_x_divrem_L3324_spec c_Objects_longobject_c_x_divrem_L3324_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:3468-3561` (`_PyLong_Frexp`). -/
def c_Objects_longobject_c__PyLong_Frexp_L3468_fn (fuel : Nat) : CFunc :=
  { name := "_PyLong_Frexp"
    pyFile := "Objects/longobject.c"
    lineStart := 3468
    lineEnd := 3561
    params := ["a", "e"]
    body := (.seq (.assignLocal "x_digits" (.opaque "init_list" [])) (.seq (.assignLocal "half_even_correction" (.opaque "init_list" [(.int 0), (.unop .neg (.int 1)), (.unop .neg (.int 2)), (.int 1)])) (.seq (.callAssign "a_size" "_PyLong_DigitCount" [(.var "a")]) (.seq (.ifElse (.binop .eq (.var "a_size") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.opaque "float_0" []))) .nop) (.seq (.callAssign "a_bits" "_PyLong_NumBits" [(.var "a")]) (.seq (.ifElse (.binop .le (.var "a_bits") (.binop .add (.int 53) (.int 2))) (.seq (.assignLocal "shift_digits" (.binop .div (.binop .sub (.binop .add (.int 53) (.int 2)) (.var "a_bits")) (.int 30))) (.seq (.assignLocal "shift_bits" (.binop .mod (.binop .sub (.binop .add (.int 53) (.int 2)) (.var "a_bits")) (.int 30))) (.seq (.assignLocal "x_size" (.var "shift_digits")) (.seq (.callAssign "rem" "v_lshift" [(.binop .add (.var "x_digits") (.var "x_size")), (.field (.field (.var "a") "long_value") "ob_digit"), (.var "a_size"), (.var "shift_bits")]) (.seq (.assignLocal "x_size" (.binop .add (.var "x_size") (.var "a_size"))) (.assignIndex (.var "x_digits") (.binop .add (.var "x_size") (.int 1)) (.var "rem"))))))) (.seq (.assignLocal "shift_digits" (.binop .div (.binop .sub (.binop .sub (.var "a_bits") (.int 53)) (.int 2)) (.int 30))) (.seq (.assignLocal "shift_bits" (.binop .mod (.binop .sub (.binop .sub (.var "a_bits") (.int 53)) (.int 2)) (.int 30))) (.seq (.callAssign "rem" "v_rshift" [(.var "x_digits"), (.binop .add (.field (.field (.var "a") "long_value") "ob_digit") (.var "shift_digits")), (.binop .sub (.var "a_size") (.var "shift_digits")), (.var "shift_bits")]) (.seq (.assignLocal "x_size" (.binop .sub (.var "a_size") (.var "shift_digits"))) (.ifElse (.var "rem") (.assignIndex (.var "x_digits") (.int 0) (.binop .bor (.index (.var "x_digits") (.int 0)) (.int 1))) (.whileLoop fuel (.binop .gt (.var "shift_digits") (.int 0)) (.ifElse (.index (.field (.field (.var "a") "long_value") "ob_digit") (.binop .sub (.var "shift_digits") (.int 1))) (.assignIndex (.var "x_digits") (.int 0) (.binop .bor (.index (.var "x_digits") (.int 0)) (.int 1))) .nop)))))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignIndex (.var "x_digits") (.int 0) (.binop .add (.index (.var "x_digits") (.int 0)) (.index (.var "half_even_correction") (.binop .band (.index (.var "x_digits") (.int 0)) (.int 7))))) (.seq (.assignLocal "dx" (.index (.var "x_digits") (.binop .sub (.var "x_size") (.int 1)))) (.seq (.whileLoop fuel (.binop .gt (.var "x_size") (.int 0)) (.assignLocal "dx" (.binop .add (.binop .mul (.var "dx") (.binop .shl (.int 1) (.int 30))) (.index (.var "x_digits") (.binop .sub (.var "x_size") (.int 1)))))) (.seq (.assignLocal "dx" (.binop .div (.var "dx") (.binop .mul (.opaque "float_4" []) (.opaque "float_9007199254740992" [])))) (.seq (.ifElse (.binop .eq (.var "dx") (.opaque "float_1" [])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "dx" (.opaque "float_0.5" [])) (.assignLocal "a_bits" (.binop .add (.var "a_bits") (.int 1))))) .nop) (.seq (.exprStmt (.var "a_bits")) (.ret (.ite (.call "_PyLong_IsNegative" [(.var "a")]) (.unop .neg (.var "dx")) (.var "dx")))))))))))))))) }

def c_Objects_longobject_c__PyLong_Frexp_L3468_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (a_e : CVal),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_a)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c__PyLong_Frexp_L3468_fn (fuel + 2)) [(CVal.ptr o_a), a_e] h = (CVal.opaque "float_0" []))))

theorem c_Objects_longobject_c__PyLong_Frexp_L3468_thm : c_Objects_longobject_c__PyLong_Frexp_L3468_spec := by unfold c_Objects_longobject_c__PyLong_Frexp_L3468_spec c_Objects_longobject_c__PyLong_Frexp_L3468_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:3934-4029` (`x_mul`). -/
def c_Objects_longobject_c_x_mul_L3934_fn (fuel : Nat) : CFunc :=
  { name := "x_mul"
    pyFile := "Objects/longobject.c"
    lineStart := 3934
    lineEnd := 4029
    params := ["a", "b"]
    body := (.seq (.callAssign "size_a" "_PyLong_DigitCount" [(.var "a")]) (.seq (.callAssign "size_b" "_PyLong_DigitCount" [(.var "b")]) (.seq (.callAssign "z" "long_alloc" [(.binop .add (.var "size_a") (.var "size_b"))]) (.seq (.ifElse (.binop .eq (.var "z") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memset" [(.field (.field (.var "z") "long_value") "ob_digit"), (.int 0), (.binop .mul (.call "_PyLong_DigitCount" [(.var "z")]) (.opaque "sizeof_digit" []))])) (.seq (.ifElse (.binop .eq (.var "a") (.var "b")) (.seq (.assignLocal "paend" (.binop .add (.field (.field (.var "a") "long_value") "ob_digit") (.var "size_a"))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size_a")) (.seq (.seq (.assignLocal "f" (.index (.field (.field (.var "a") "long_value") "ob_digit") (.var "i"))) (.seq (.assignLocal "pz" (.binop .add (.field (.field (.var "z") "long_value") "ob_digit") (.binop .shl (.var "i") (.int 1)))) (.seq (.assignLocal "pa" (.binop .add (.binop .add (.field (.field (.var "a") "long_value") "ob_digit") (.var "i")) (.int 1))) (.seq (.ifElse (.call "PyErr_CheckSignals" []) (.seq (.exprStmt (.call "Py_DECREF" [(.var "z")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "carry" (.binop .add (.unop .deref (.var "pz")) (.binop .mul (.var "f") (.var "f")))) (.seq (.exprStmt (.binop .band (.var "carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "carry" (.binop .shr (.var "carry") (.int 30))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "f" (.binop .shl (.var "f") (.int 1))) (.seq (.whileLoop fuel (.binop .lt (.var "pa") (.var "paend")) (.seq (.assignLocal "carry" (.binop .add (.var "carry") (.binop .add (.unop .deref (.var "pz")) (.binop .mul (.unop .deref (.binop .add (.var "pa") (.int 1))) (.var "f"))))) (.seq (.exprStmt (.binop .band (.var "carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "carry" (.binop .shr (.var "carry") (.int 30))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))) (.ifElse (.var "carry") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "carry" (.binop .add (.var "carry") (.unop .deref (.var "pz")))) (.seq (.exprStmt (.binop .band (.var "carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "carry" (.binop .shr (.var "carry") (.int 30))) (.ifElse (.var "carry") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignIndex (.var "pz") (.int 1) (.var "carry")))) .nop))))) .nop))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size_a")) (.seq (.seq (.assignLocal "carry" (.int 0)) (.seq (.assignLocal "f" (.index (.field (.field (.var "a") "long_value") "ob_digit") (.var "i"))) (.seq (.assignLocal "pz" (.binop .add (.field (.field (.var "z") "long_value") "ob_digit") (.var "i"))) (.seq (.assignLocal "pb" (.field (.field (.var "b") "long_value") "ob_digit")) (.seq (.assignLocal "pbend" (.binop .add (.field (.field (.var "b") "long_value") "ob_digit") (.var "size_b"))) (.seq (.ifElse (.call "PyErr_CheckSignals" []) (.seq (.exprStmt (.call "Py_DECREF" [(.var "z")])) (.ret (.int 0))) .nop) (.seq (.whileLoop fuel (.binop .lt (.var "pb") (.var "pbend")) (.seq (.assignLocal "carry" (.binop .add (.var "carry") (.binop .add (.unop .deref (.var "pz")) (.binop .mul (.unop .deref (.binop .add (.var "pb") (.int 1))) (.var "f"))))) (.seq (.exprStmt (.binop .band (.var "carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "carry" (.binop .shr (.var "carry") (.int 30))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))) (.seq (.ifElse (.var "carry") .nop .nop) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ret (.call "long_normalize" [(.var "z")])))))))) }

def c_Objects_longobject_c_x_mul_L3934_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (o_b : Nat),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_a)] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_b)] s_1.2; let s_3 := defaultCEnv "long_alloc" [(evalBinOp .add s_1.1 s_2.1)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c_x_mul_L3934_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_a)] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_b)] s_1.2; let s_3 := defaultCEnv "long_alloc" [(evalBinOp .add s_1.1 s_2.1)] s_2.2; let s_4 := defaultCEnv "_PyLong_DigitCount" [s_3.1] s_3.2; let s_5 := defaultCEnv "memset" [(fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "long_value") "ob_digit"), (CVal.int 0), (evalBinOp .mul s_4.1 (CVal.opaque "sizeof_digit" []))] s_4.2; let s_6 := defaultCEnv "long_normalize" [s_3.1] s_5.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_a) (CVal.ptr o_b))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_longobject_c_x_mul_L3934_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = s_6.1)))

theorem c_Objects_longobject_c_x_mul_L3934_thm : c_Objects_longobject_c_x_mul_L3934_spec := by unfold c_Objects_longobject_c_x_mul_L3934_spec c_Objects_longobject_c_x_mul_L3934_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:5746-5951` (`_PyLong_GCD`). -/
def c_Objects_longobject_c__PyLong_GCD_L5746_fn (fuel : Nat) : CFunc :=
  { name := "_PyLong_GCD"
    pyFile := "Objects/longobject.c"
    lineStart := 5746
    lineEnd := 5951
    params := ["aarg", "barg"]
    body := (.seq (.seq (.assignLocal "c" (.int 0)) (.assignLocal "d" (.int 0))) (.seq (.assignLocal "a" (.var "aarg")) (.seq (.assignLocal "b" (.var "barg")) (.seq (.ifElse (.binop .and (.binop .le (.call "_PyLong_DigitCount" [(.var "a")]) (.int 2)) (.binop .le (.call "_PyLong_DigitCount" [(.var "b")]) (.int 2))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "a")])) (.exprStmt (.call "Py_INCREF" [(.var "b")]))) .nop) (.seq (.callAssign "a" "long_abs" [(.var "a")]) (.seq (.ifElse (.binop .eq (.var "a") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "b" "long_abs" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "b") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "long_compare" [(.var "a"), (.var "b")]) (.int 0)) (.seq (.assignLocal "r" (.var "a")) (.seq (.assignLocal "a" (.var "b")) (.assignLocal "b" (.var "r")))) .nop) (.seq (.callAssign "alloc_a" "_PyLong_DigitCount" [(.var "a")]) (.seq (.callAssign "alloc_b" "_PyLong_DigitCount" [(.var "b")]) (.seq (.whileLoop fuel (.binop .gt (.call "_PyLong_DigitCount" [(.var "a")]) (.int 2)) (.seq (.callAssign "nbits" "bit_length_digit" [(.index (.field (.field (.var "a") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 1)))]) (.seq (.callAssign "size_b" "_PyLong_DigitCount" [(.var "b")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "size_b") (.int 0)) (.seq (.ifElse (.binop .lt (.var "size_a") (.var "alloc_a")) (.seq (.callAssign "r" "_PyLong_Copy" [(.var "a")]) (.exprStmt (.call "Py_DECREF" [(.var "a")]))) (.assignLocal "r" (.var "a"))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "c")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "d")])) (.ret (.var "r")))))) .nop) (.seq (.assignLocal "x" (.binop .bor (.binop .bor (.binop .shl (.index (.field (.field (.var "a") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 1))) (.binop .sub (.binop .mul (.int 2) (.int 30)) (.var "nbits"))) (.binop .shl (.index (.field (.field (.var "a") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 2))) (.binop .sub (.int 30) (.var "nbits")))) (.binop .shr (.index (.field (.field (.var "a") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 3))) (.var "nbits")))) (.seq (.assignLocal "y" (.binop .bor (.binop .bor (.ite (.binop .ge (.var "size_b") (.binop .sub (.var "size_a") (.int 2))) (.binop .shr (.index (.field (.field (.var "b") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 3))) (.var "nbits")) (.int 0)) (.ite (.binop .ge (.var "size_b") (.binop .sub (.var "size_a") (.int 1))) (.binop .shl (.index (.field (.field (.var "b") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 2))) (.binop .sub (.int 30) (.var "nbits"))) (.int 0))) (.ite (.binop .ge (.var "size_b") (.var "size_a")) (.binop .shl (.index (.field (.field (.var "b") "long_value") "ob_digit") (.binop .sub (.var "size_a") (.int 1))) (.binop .sub (.binop .mul (.int 2) (.int 30)) (.var "nbits"))) (.int 0)))) (.seq (.assignLocal "A" (.int 1)) (.seq (.assignLocal "B" (.int 0)) (.seq (.assignLocal "C" (.int 0)) (.seq (.assignLocal "D" (.int 1)) (.seq (.seq (.assignLocal "k" (.int 0)) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.binop .sub (.var "y") (.var "C")) (.int 0)) .nop .nop) (.seq (.assignLocal "q" (.binop .div (.binop .add (.var "x") (.binop .sub (.var "A") (.int 1))) (.binop .sub (.var "y") (.var "C")))) (.seq (.assignLocal "s" (.binop .add (.var "B") (.binop .mul (.var "q") (.var "D")))) (.seq (.assignLocal "t" (.binop .sub (.var "x") (.binop .mul (.var "q") (.var "y")))) (.seq (.ifElse (.binop .gt (.var "s") (.var "t")) .nop .nop) (.seq (.assignLocal "x" (.var "y")) (.seq (.assignLocal "y" (.var "t")) (.seq (.assignLocal "t" (.binop .add (.var "A") (.binop .mul (.var "q") (.var "C")))) (.seq (.assignLocal "A" (.var "D")) (.seq (.assignLocal "B" (.var "C")) (.seq (.assignLocal "C" (.var "s")) (.assignLocal "D" (.var "t"))))))))))))) (.assignLocal "k" (.binop .add (.var "k") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.seq (.ifElse (.binop .lt (.call "l_mod" [(.var "a"), (.var "b"), (.unop .addr (.var "r"))]) (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "a"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "b")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.seq (.assignLocal "b" (.var "r")) (.seq (.assignLocal "alloc_a" (.var "alloc_b")) (.callAssign "alloc_b" "_PyLong_DigitCount" [(.var "b")]))))) .nop) (.seq (.ifElse (.binop .band (.var "k") (.int 1)) (.seq (.assignLocal "T" (.unop .neg (.var "A"))) (.seq (.assignLocal "A" (.unop .neg (.var "B"))) (.seq (.assignLocal "B" (.var "T")) (.seq (.assignLocal "T" (.unop .neg (.var "C"))) (.seq (.assignLocal "C" (.unop .neg (.var "D"))) (.assignLocal "D" (.var "T"))))))) .nop) (.seq (.ifElse (.binop .ne (.var "c") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "_PyLong_SetSignAndDigitCount" [(.var "c"), (.int 1), (.var "size_a")]))) (.ifElse (.call "_PyObject_IsUniquelyReferenced" [(.var "a")]) (.callAssign "c" "_Py_NewRef" [(.var "a")]) (.seq (.assignLocal "alloc_a" (.var "size_a")) (.seq (.callAssign "c" "long_alloc" [(.var "size_a")]) (.ifElse (.binop .eq (.var "c") (.int 0)) .nop .nop))))) (.seq (.ifElse (.binop .ne (.var "d") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "_PyLong_SetSignAndDigitCount" [(.var "d"), (.int 1), (.var "size_a")]))) (.ifElse (.binop .and (.call "_PyObject_IsUniquelyReferenced" [(.var "b")]) (.binop .le (.var "size_a") (.var "alloc_b"))) (.seq (.callAssign "d" "_Py_NewRef" [(.var "b")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "_PyLong_SetSignAndDigitCount" [(.var "d"), (.int 1), (.var "size_a")])))) (.seq (.assignLocal "alloc_b" (.var "size_a")) (.seq (.callAssign "d" "long_alloc" [(.var "size_a")]) (.ifElse (.binop .eq (.var "d") (.int 0)) .nop .nop))))) (.seq (.assignLocal "a_end" (.binop .add (.field (.field (.var "a") "long_value") "ob_digit") (.var "size_a"))) (.seq (.assignLocal "b_end" (.binop .add (.field (.field (.var "b") "long_value") "ob_digit") (.var "size_b"))) (.seq (.assignLocal "a_digit" (.field (.field (.var "a") "long_value") "ob_digit")) (.seq (.assignLocal "b_digit" (.field (.field (.var "b") "long_value") "ob_digit")) (.seq (.assignLocal "c_digit" (.field (.field (.var "c") "long_value") "ob_digit")) (.seq (.assignLocal "d_digit" (.field (.field (.var "d") "long_value") "ob_digit")) (.seq (.assignLocal "c_carry" (.int 0)) (.seq (.assignLocal "d_carry" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "b_digit") (.var "b_end")) (.seq (.assignLocal "c_carry" (.binop .add (.var "c_carry") (.binop .sub (.binop .mul (.var "A") (.unop .deref (.var "a_digit"))) (.binop .mul (.var "B") (.unop .deref (.var "b_digit")))))) (.seq (.assignLocal "d_carry" (.binop .add (.var "d_carry") (.binop .sub (.binop .mul (.var "D") (.unop .deref (.binop .add (.var "b_digit") (.int 1)))) (.binop .mul (.var "C") (.unop .deref (.binop .add (.var "a_digit") (.int 1))))))) (.seq (.exprStmt (.binop .band (.var "c_carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.exprStmt (.binop .band (.var "d_carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "c_carry" (.binop .shr (.var "c_carry") (.int 30))) (.assignLocal "d_carry" (.binop .shr (.var "d_carry") (.int 30))))))))) (.seq (.whileLoop fuel (.binop .lt (.var "a_digit") (.var "a_end")) (.seq (.assignLocal "c_carry" (.binop .add (.var "c_carry") (.binop .mul (.var "A") (.unop .deref (.var "a_digit"))))) (.seq (.assignLocal "d_carry" (.binop .sub (.var "d_carry") (.binop .mul (.var "C") (.unop .deref (.binop .add (.var "a_digit") (.int 1)))))) (.seq (.exprStmt (.binop .band (.var "c_carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.exprStmt (.binop .band (.var "d_carry") (.binop .sub (.binop .shl (.int 1) (.int 30)) (.int 1)))) (.seq (.assignLocal "c_carry" (.binop .shr (.var "c_carry") (.int 30))) (.assignLocal "d_carry" (.binop .shr (.var "d_carry") (.int 30))))))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "c")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "d")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.callAssign "a" "long_normalize" [(.var "c")]) (.callAssign "b" "long_normalize" [(.var "d")])))))))))))))))))))))))))))))))))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "c")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "d")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "x" "PyLong_AsLong" [(.var "a")]) (.seq (.callAssign "y" "PyLong_AsLong" [(.var "b")]) (.seq (.assignLocal "x" (.ite (.binop .lt (.var "x") (.int 0)) (.unop .neg (.var "x")) (.var "x"))) (.seq (.assignLocal "y" (.ite (.binop .lt (.var "y") (.int 0)) (.unop .neg (.var "y")) (.var "y"))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.whileLoop fuel (.binop .ne (.var "y") (.int 0)) (.seq (.assignLocal "t" (.var "y")) (.seq (.assignLocal "y" (.binop .mod (.var "x") (.var "y"))) (.assignLocal "x" (.var "t"))))) (.seq (.ret (.call "PyLong_FromLong" [(.var "x")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "c")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "d")])) (.ret (.int 0)))))))))))))))))))))))))))))) }

def c_Objects_longobject_c__PyLong_GCD_L5746_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_aarg : CVal) (a_barg : CVal),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [a_aarg] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [a_barg] s_1.2; let s_3 := defaultCEnv "Py_INCREF" [a_aarg] s_2.2; let s_4 := defaultCEnv "Py_INCREF" [a_barg] s_3.2; let s_5 := defaultCEnv "long_abs" [a_aarg] s_4.2; (((evalBinOp .and (evalBinOp .le s_1.1 (CVal.int 2)) (evalBinOp .le s_2.1 (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c__PyLong_GCD_L5746_fn (fuel + 2)) [a_aarg, a_barg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [a_aarg] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [a_barg] s_1.2; let s_3 := defaultCEnv "Py_INCREF" [a_aarg] s_2.2; let s_4 := defaultCEnv "Py_INCREF" [a_barg] s_3.2; let s_5 := defaultCEnv "long_abs" [a_aarg] s_4.2; let s_6 := defaultCEnv "long_abs" [a_barg] s_5.2; (((evalBinOp .and (evalBinOp .le s_1.1 (CVal.int 2)) (evalBinOp .le s_2.1 (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_longobject_c__PyLong_GCD_L5746_fn (fuel + 2)) [a_aarg, a_barg] h = (CVal.int 0))))

theorem c_Objects_longobject_c__PyLong_GCD_L5746_thm : c_Objects_longobject_c__PyLong_GCD_L5746_spec := by unfold c_Objects_longobject_c__PyLong_GCD_L5746_spec c_Objects_longobject_c__PyLong_GCD_L5746_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:47-122` (`PyCMethod_New`). -/
def c_Objects_methodobject_c_PyCMethod_New_L47_fn : CFunc :=
  { name := "PyCMethod_New"
    pyFile := "Objects/methodobject.c"
    lineStart := 47
    lineEnd := 122
    params := ["ml", "self", "module", "cls"]
    body := (.seq (.switch (.binop .band (.field (.var "ml") "ml_flags") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 128)) (.int 4)) (.int 8)) (.int 2)) (.int 512))) [(1, .nop), (128, (.assignLocal "vectorcall" (.var "cfunction_vectorcall_FASTCALL"))), (4, (.assignLocal "vectorcall" (.var "cfunction_vectorcall_NOARGS"))), (8, (.assignLocal "vectorcall" (.var "cfunction_vectorcall_O")))] (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "%s() method: bad call flags"), (.field (.var "ml") "ml_name")])) (.ret (.int 0)))) (.seq (.assignLocal "op" (.int 0)) (.seq (.ifElse (.binop .band (.field (.var "ml") "ml_flags") (.int 512)) (.seq (.ifElse (.unop .not (.var "cls")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "attempting to create PyCMethod with a METH_METHOD flag but no class")])) (.ret (.int 0))) .nop) (.seq (.callAssign "om" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "pycmethodobject"))]) (.seq (.ifElse (.binop .eq (.var "om") (.int 0)) (.seq (.callAssign "om" "_PyObject_GC_New" [(.unop .addr (.var "PyCMethod_Type"))]) (.ifElse (.binop .eq (.var "om") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.assignField (.var "om") "mm_class" (.call "_Py_NewRef" [(.var "cls")])) (.assignLocal "op" (.var "om")))))) (.seq (.ifElse (.var "cls") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "attempting to create PyCFunction with class but no METH_METHOD flag")])) (.ret (.int 0))) .nop) (.seq (.callAssign "op" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "pycfunctionobject"))]) (.ifElse (.binop .eq (.var "op") (.int 0)) (.seq (.callAssign "op" "_PyObject_GC_New" [(.unop .addr (.var "PyCFunction_Type"))]) (.ifElse (.binop .eq (.var "op") (.int 0)) (.ret (.int 0)) .nop)) .nop)))) (.seq (.assignField (.var "op") "m_weakreflist" (.int 0)) (.seq (.assignField (.var "op") "m_ml" (.var "ml")) (.seq (.assignField (.var "op") "m_self" (.call "_Py_XNewRef" [(.var "self")])) (.seq (.assignField (.var "op") "m_module" (.call "_Py_XNewRef" [(.var "module")])) (.seq (.assignField (.var "op") "vectorcall" (.var "vectorcall")) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/methodobject.c"), (.int 120), (.var "op")])) (.ret (.var "op"))))))))))) }

def c_Objects_methodobject_c_PyCMethod_New_L47_spec : Prop :=
  ∀ (h : CHeap) (o_ml : Nat) (a_self : CVal) (a_module : CVal) (a_cls : CVal),
    ((evalBinOp .band (h.fields o_ml "ml_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 128)) (CVal.int 4)) (CVal.int 8)) (CVal.int 2)) (CVal.int 512))) = CVal.int 1 → ((evalBinOp .band (h.fields o_ml "ml_flags") (CVal.int 512))).truthy = false → (a_cls).truthy = true → ((callCFuncHeap c_Objects_methodobject_c_PyCMethod_New_L47_fn [(CVal.ptr o_ml), a_self, a_module, a_cls] h).exc.isSome = true ∧ callCFuncRet c_Objects_methodobject_c_PyCMethod_New_L47_fn [(CVal.ptr o_ml), a_self, a_module, a_cls] h = (CVal.int 0))) ∧
    ((evalBinOp .band (h.fields o_ml "ml_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 128)) (CVal.int 4)) (CVal.int 8)) (CVal.int 2)) (CVal.int 512))) = CVal.int 1 → ((evalBinOp .band (h.fields o_ml "ml_flags") (CVal.int 512))).truthy = true → ((evalUnOp .not a_cls)).truthy = true → ((callCFuncHeap c_Objects_methodobject_c_PyCMethod_New_L47_fn [(CVal.ptr o_ml), a_self, a_module, a_cls] h).exc.isSome = true ∧ callCFuncRet c_Objects_methodobject_c_PyCMethod_New_L47_fn [(CVal.ptr o_ml), a_self, a_module, a_cls] h = (CVal.int 0)))

theorem c_Objects_methodobject_c_PyCMethod_New_L47_thm : c_Objects_methodobject_c_PyCMethod_New_L47_spec := by unfold c_Objects_methodobject_c_PyCMethod_New_L47_spec c_Objects_methodobject_c_PyCMethod_New_L47_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:147-169` (`module_init_dict`). -/
def c_Objects_moduleobject_c_module_init_dict_L147_fn : CFunc :=
  { name := "module_init_dict"
    pyFile := "Objects/moduleobject.c"
    lineStart := 147
    lineEnd := 169
    params := ["mod", "md_dict", "name", "doc"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "doc") (.int 0)) (.assignLocal "doc" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "md_dict"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.var "name")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "md_dict"), (.unop .addr (.opaque "_Py_ID:__doc__" [])), (.var "doc")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "md_dict"), (.unop .addr (.opaque "_Py_ID:__package__" [])), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "md_dict"), (.unop .addr (.opaque "_Py_ID:__loader__" [])), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "md_dict"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "name"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "mod") "md_name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "name")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.int 0)))))))))) }

def c_Objects_moduleobject_c_module_init_dict_L147_spec : Prop :=
  ∀ (h : CHeap) (o_mod : Nat) (a_md_dict : CVal) (a_name : CVal) (a_doc : CVal),
    (let s_1 := defaultCEnv "PyDict_SetItem" [a_md_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), a_name] h; (((evalBinOp .eq a_doc (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_init_dict_L147_fn [(CVal.ptr o_mod), a_md_dict, a_name, a_doc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_SetItem" [a_md_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), a_name] h; let s_2 := defaultCEnv "PyDict_SetItem" [a_md_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; (((evalBinOp .eq a_doc (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_init_dict_L147_fn [(CVal.ptr o_mod), a_md_dict, a_name, a_doc] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_moduleobject_c_module_init_dict_L147_thm : c_Objects_moduleobject_c_module_init_dict_L147_spec := by unfold c_Objects_moduleobject_c_module_init_dict_L147_spec c_Objects_moduleobject_c_module_init_dict_L147_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:346-398` (`_PyModule_CreateInitialized`). -/
def c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_fn : CFunc :=
  { name := "_PyModule_CreateInitialized"
    pyFile := "Objects/moduleobject.c"
    lineStart := 346
    lineEnd := 398
    params := ["module", "module_api_version"]
    body := (.seq (.ifElse (.unop .not (.call "PyModuleDef_Init" [(.var "module")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "name" (.field (.var "module") "m_name")) (.seq (.ifElse (.unop .not (.call "check_api_version" [(.var "name"), (.var "module_api_version")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "module") "m_slots") (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "module %s: PyModule_Create is incompatible with m_slots"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "name" "_PyImport_ResolveNameWithPackageContext" [(.var "name")]) (.seq (.callAssign "m" "PyModule_New" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "module") "m_size") (.int 0)) (.seq (.assignField (.var "m") "md_state" (.call "PyMem_Malloc" [(.field (.var "module") "m_size")])) (.seq (.ifElse (.unop .not (.field (.var "m") "md_state")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "memset" [(.field (.var "m") "md_state"), (.int 0), (.field (.var "module") "m_size")])))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "module") "m_methods") (.int 0)) (.ifElse (.binop .ne (.call "PyModule_AddFunctions" [(.var "m"), (.field (.var "module") "m_methods")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0))) .nop) .nop) (.seq (.ifElse (.binop .ne (.field (.var "module") "m_doc") (.int 0)) (.ifElse (.binop .ne (.call "PyModule_SetDocString" [(.var "m"), (.field (.var "module") "m_doc")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0))) .nop) .nop) (.seq (.assignField (.var "m") "md_token" (.var "module")) (.seq (.assignField (.var "m") "md_token_is_def" (.int 1)) (.seq (.exprStmt (.call "module_copy_members_from_deflike" [(.var "m"), (.var "module")])) (.ret (.var "m"))))))))))))))) }

def c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat) (a_module_api_version : CVal),
    (let s_1 := defaultCEnv "PyModuleDef_Init" [(CVal.ptr o_module)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_fn [(CVal.ptr o_module), a_module_api_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyModuleDef_Init" [(CVal.ptr o_module)] h; let s_2 := defaultCEnv "check_api_version" [(s_1.2.fields o_module "m_name"), a_module_api_version] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_fn [(CVal.ptr o_module), a_module_api_version] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_thm : c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_spec := by unfold c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_spec c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:876-902` (`PyModule_GetNameObject`). -/
def c_Objects_moduleobject_c_PyModule_GetNameObject_L876_fn : CFunc :=
  { name := "PyModule_GetNameObject"
    pyFile := "Objects/moduleobject.c"
    lineStart := 876
    lineEnd := 902
    params := ["mod"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "dict" (.field (.var "mod") "md_dict")) (.seq (.ifElse (.binop .or (.binop .eq (.var "dict") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))]))) .nop .nop) (.seq (.ifElse (.binop .le (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "name"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.exprStmt (.call "Py_DECREF" [(.var "name")])) .nop) (.seq (.ret (.var "name")) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "nameless module")])) .nop) (.ret (.int 0))))))))) }

def c_Objects_moduleobject_c_PyModule_GetNameObject_L876_spec : Prop :=
  ∀ (h : CHeap) (o_mod : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_GetNameObject_L876_fn [(CVal.ptr o_mod)] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_GetNameObject_L876_fn [(CVal.ptr o_mod)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(s_1.2.fields o_mod "md_dict")] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_mod "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_6.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetNameObject_L876_fn [(CVal.ptr o_mod)] h = CVal.null)))

theorem c_Objects_moduleobject_c_PyModule_GetNameObject_L876_thm : c_Objects_moduleobject_c_PyModule_GetNameObject_L876_spec := by unfold c_Objects_moduleobject_c_PyModule_GetNameObject_L876_spec c_Objects_moduleobject_c_PyModule_GetNameObject_L876_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1050-1111` (`_PyModule_ClearDict`). -/
def c_Objects_moduleobject_c__PyModule_ClearDict_L1050_fn (fuel : Nat) : CFunc :=
  { name := "_PyModule_ClearDict"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1050
    lineEnd := 1111
    params := ["d"]
    body := (.seq (.assignLocal "verbose" (.field (.call "_Py_GetConfig" []) "verbose")) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "d"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.ifElse (.binop .and (.binop .ne (.var "value") (.unop .addr (.opaque "Py_None" []))) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 28))])) (.ifElse (.binop .and (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "key"), (.int 0)]) (.int 95)) (.binop .ne (.call "PyUnicode_READ_CHAR" [(.var "key"), (.int 1)]) (.int 95))) (.seq (.ifElse (.binop .gt (.var "verbose") (.int 1)) (.seq (.callAssign "s" "PyUnicode_AsUTF8" [(.var "key")]) (.ifElse (.binop .ne (.var "s") (.int 0)) (.exprStmt (.call "PySys_WriteStderr" [(.str "#   clear[1] %s\\n"), (.var "s")])) (.exprStmt (.call "PyErr_Clear" [])))) .nop) (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "d"), (.var "key"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing module dict")])) .nop)) .nop) .nop)) (.seq (.assignLocal "pos" (.int 0)) (.whileLoop fuel (.call "PyDict_Next" [(.var "d"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.ifElse (.binop .and (.binop .ne (.var "value") (.unop .addr (.opaque "Py_None" []))) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 28))])) (.ifElse (.binop .or (.binop .ne (.call "PyUnicode_READ_CHAR" [(.var "key"), (.int 0)]) (.int 95)) (.unop .not (.call "_PyUnicode_EqualToASCIIString" [(.var "key"), (.str "__builtins__")]))) (.seq (.ifElse (.binop .gt (.var "verbose") (.int 1)) (.seq (.callAssign "s" "PyUnicode_AsUTF8" [(.var "key")]) (.ifElse (.binop .ne (.var "s") (.int 0)) (.exprStmt (.call "PySys_WriteStderr" [(.str "#   clear[2] %s\\n"), (.var "s")])) (.exprStmt (.call "PyErr_Clear" [])))) .nop) (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "d"), (.var "key"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing module dict")])) .nop)) .nop) .nop)))))) }

def c_Objects_moduleobject_c__PyModule_ClearDict_L1050_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_d : CVal),
    (let s_1 := defaultCEnv "_Py_GetConfig" [] h; let s_2 := defaultCEnv "PyDict_Next" [a_d, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_d, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; ((s_2.1).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap (c_Objects_moduleobject_c__PyModule_ClearDict_L1050_fn (fuel + 2)) [a_d] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_moduleobject_c__PyModule_ClearDict_L1050_fn (fuel + 2)) [a_d] h).exc = (s_3.2).exc)))

theorem c_Objects_moduleobject_c__PyModule_ClearDict_L1050_thm : c_Objects_moduleobject_c__PyModule_ClearDict_L1050_spec := by unfold c_Objects_moduleobject_c__PyModule_ClearDict_L1050_spec c_Objects_moduleobject_c__PyModule_ClearDict_L1050_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1243-1314` (`_PyModule_IsPossiblyShadowing`). -/
def c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_fn : CFunc :=
  { name := "_PyModule_IsPossiblyShadowing"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1243
    lineEnd := 1314
    params := ["origin"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "root" (.int 0)) (.seq (.assignLocal "sys_path_0_buf" (.int 0)) (.seq (.ifElse (.binop .eq (.var "origin") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "config" "_Py_GetConfig" []) (.seq (.ifElse (.field (.var "config") "safe_path") (.ret (.int 0)) .nop) (.seq (.callAssign "root" "PyUnicode_AsWideCharString" [(.var "origin"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "root") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "sep" "wcsrchr" [(.var "root"), (.int 47)]) (.seq (.ifElse (.binop .eq (.var "sep") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "wcscmp" [(.binop .add (.var "sep") (.int 1)), (.str "L\"__init__.py\"")]) (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "sep" "wcsrchr" [(.var "root"), (.int 47)]) (.ifElse (.binop .eq (.var "sep") (.int 0)) .nop .nop))) .nop) (.seq (.exprStmt (.int 0)) (.seq (.assignLocal "sys_path_0" (.field (.var "config") "sys_path_0")) (.seq (.ifElse (.unop .not (.var "sys_path_0")) .nop .nop) (.seq (.ifElse (.binop .eq (.index (.var "sys_path_0") (.int 0)) (.int 0)) (.seq (.callAssign "sys_path_0_buf" "PyMem_Malloc" [(.binop .mul (.int 4096) (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.binop .eq (.var "sys_path_0_buf") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.assignLocal "result" (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "_Py_wgetcwd" [(.var "sys_path_0_buf"), (.int 4096)])) .nop .nop) (.assignLocal "sys_path_0" (.var "sys_path_0_buf"))))) .nop) (.seq (.assignLocal "result" (.binop .eq (.call "wcscmp" [(.var "sys_path_0"), (.var "root")]) (.int 0))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "root")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "sys_path_0_buf")])) (.ret (.var "result")))))))))))))))))))) }

def c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_spec : Prop :=
  ∀ (h : CHeap) (a_origin : CVal),
    (((evalBinOp .eq a_origin (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_fn [a_origin] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_GetConfig" [] h; (((evalBinOp .eq a_origin (CVal.int 0))).truthy = false → ((fieldVal s_1.2 s_1.1 "safe_path")).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_fn [a_origin] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_GetConfig" [] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [a_origin, (CVal.int 0)] s_1.2; (((evalBinOp .eq a_origin (CVal.int 0))).truthy = false → ((fieldVal s_1.2 s_1.1 "safe_path")).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_fn [a_origin] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_thm : c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_spec := by unfold c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_spec c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1334-1520` (`_Py_module_getattro_impl`). -/
def c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_fn : CFunc :=
  { name := "_Py_module_getattro_impl"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1334
    lineEnd := 1520
    params := ["m", "name", "suppress"]
    body := (.seq (.callAssign "attr" "_PyObject_GenericGetAttrWithDict" [(.var "m"), (.var "name"), (.int 0), (.var "suppress")]) (.seq (.ifElse (.binop .eq (.var "attr") (.int 0)) (.seq (.ifElse (.binop .eq (.var "suppress") (.int 1)) (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.ret (.int 0)) .nop) (.exprStmt (.call "PyErr_Clear" [])))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "attr" "_PyImport_TryLoadLazySubmodule" [(.var "m"), (.var "name"), (.var "suppress"), (.unop .addr (.var "recheck_dict"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "attr") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.var "attr")) .nop) (.ifElse (.var "recheck_dict") (.seq (.ifElse (.binop .ne (.call "_Py_TYPE_impl" [(.var "m")]) (.unop .addr (.var "PyModule_Type"))) (.seq (.callAssign "descr" "_PyType_LookupRef" [(.call "_Py_TYPE_impl" [(.var "m")]), (.var "name")]) (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.assignLocal "recheck_dict" (.binop .eq (.field (.call "_Py_TYPE_impl" [(.var "descr")]) "tp_descr_get") (.int 0))) (.exprStmt (.call "Py_DECREF" [(.var "descr")]))) .nop)) .nop) (.ifElse (.binop .and (.var "recheck_dict") (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "m") "md_dict"), (.var "name"), (.unop .addr (.var "attr"))]) (.int 0))) (.ret (.int 0)) .nop)) .nop))))) .nop) (.seq (.ifElse (.var "attr") (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "attr"), (.unop .addr (.var "PyLazyImport_Type"))]) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.ifElse (.binop .and (.var "suppress") (.call "_PyLazyImport_IsResolving" [(.var "tstate"), (.var "attr")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attr")])) (.ret (.int 0))) .nop) (.seq (.callAssign "new_value" "_PyLazyImport_Reify" [(.var "tstate"), (.var "attr"), (.var "name"), (.field (.var "m") "md_dict")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attr")])) (.ret (.var "new_value")))))) .nop) (.ret (.var "attr"))) .nop) (.seq (.ifElse (.binop .lt (.call "module_get_resolved_dict_item" [(.field (.var "m") "md_dict"), (.unop .addr (.opaque "_Py_ID:__getattr__" [])), (.unop .addr (.var "getattr"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "getattr") (.seq (.callAssign "result" "PyObject_CallOneArg" [(.var "getattr"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.var "result") (.int 0)) (.binop .eq (.var "suppress") (.int 1))) (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "getattr")])) (.ret (.var "result"))))) .nop) (.seq (.ifElse (.binop .eq (.var "suppress") (.int 1)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "m") "md_dict"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "mod_name"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.var "mod_name")) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mod_name")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "mod_name")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module has no attribute '%U'"), (.var "name")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "m") "md_dict"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mod_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "spec") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module '%U' has no attribute '%U'"), (.var "mod_name"), (.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mod_name")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "origin" (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyModuleSpec_GetFileOrigin" [(.var "spec"), (.unop .addr (.var "origin"))]) (.int 0)) .nop .nop) (.seq (.callAssign "is_possibly_shadowing" "_PyModule_IsPossiblyShadowing" [(.var "origin")]) (.seq (.ifElse (.binop .lt (.var "is_possibly_shadowing") (.int 0)) .nop .nop) (.seq (.assignLocal "is_possibly_shadowing_stdlib" (.int 0)) (.seq (.ifElse (.var "is_possibly_shadowing") (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttrString" [(.str "stdlib_module_names"), (.unop .addr (.var "stdlib_modules"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.var "stdlib_modules") (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "stdlib_modules"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "stdlib_modules"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "stdlib_modules")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "stdlib_modules")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.callAssign "is_possibly_shadowing_stdlib" "PySet_Contains" [(.var "stdlib_modules"), (.var "mod_name")]) (.ifElse (.binop .lt (.var "is_possibly_shadowing_stdlib") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "stdlib_modules")])) .nop)) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "stdlib_modules")])))) .nop) (.seq (.ifElse (.var "is_possibly_shadowing_stdlib") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module '%U' has no attribute '%U' (consider renaming '%U' since it has the same "), (.var "mod_name"), (.var "name"), (.var "origin"), (.var "mod_name")]))) (.seq (.callAssign "rc" "_PyModuleSpec_IsInitializing" [(.var "spec")]) (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop (.ifElse (.binop .gt (.var "rc") (.int 0)) (.ifElse (.var "is_possibly_shadowing") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module '%U' has no attribute '%U' (consider renaming '%U' if it has the same nam"), (.var "mod_name"), (.var "name"), (.var "origin")]))) (.ifElse (.var "origin") (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "partially initialized module '%U' from '%U' has no attribute '%U' (most likely d"), (.var "mod_name"), (.var "origin"), (.var "name")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "partially initialized module '%U' has no attribute '%U' (most likely due to a ci"), (.var "mod_name"), (.var "name")])))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "rc" "_PyModuleSpec_IsUninitializedSubmodule" [(.var "spec"), (.var "name")]) (.ifElse (.binop .gt (.var "rc") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "cannot access submodule '%U' of module '%U' (most likely due to a circular impor"), (.var "name"), (.var "mod_name")])) (.ifElse (.binop .eq (.var "rc") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module '%U' has no attribute '%U'"), (.var "mod_name"), (.var "name")])) .nop)))))))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "origin")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "spec")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mod_name")])) (.ret (.int 0)))))))))))))))))))))) }

def c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat) (a_name : CVal) (a_suppress : CVal),
    (let s_1 := defaultCEnv "_PyObject_GenericGetAttrWithDict" [(CVal.ptr o_m), a_name, (CVal.int 0), a_suppress] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq a_suppress (CVal.int 1))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_fn [(CVal.ptr o_m), a_name, a_suppress] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GenericGetAttrWithDict" [(CVal.ptr o_m), a_name, (CVal.int 0), a_suppress] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "_PyImport_TryLoadLazySubmodule" [(CVal.ptr o_m), a_name, a_suppress, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq a_suppress (CVal.int 1))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .or (evalBinOp .ne s_3.1 (CVal.int 0)) s_4.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_fn [(CVal.ptr o_m), a_name, a_suppress] h = s_3.1)))

theorem c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_thm : c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_spec := by unfold c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_spec c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1572-1602` (`module_dir`). -/
def c_Objects_moduleobject_c_module_dir_L1572_fn : CFunc :=
  { name := "module_dir"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1572
    lineEnd := 1602
    params := ["self", "args"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]) (.callAssign "dict" "_Py_NewRef" [(.field (.var "self") "md_dict")]) (.callAssign "dict" "PyObject_GetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__dict__" []))])) (.seq (.ifElse (.binop .ne (.var "dict") (.int 0)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))]) (.seq (.callAssign "rc" "module_get_resolved_dict_item" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__dir__" [])), (.unop .addr (.var "dirfunc"))]) (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.callAssign "result" "_PyObject_CallNoArgs" [(.var "dirfunc")]) (.exprStmt (.call "Py_DECREF" [(.var "dirfunc")]))) (.ifElse (.binop .eq (.var "rc") (.int 0)) (.callAssign "result" "PyDict_Keys" [(.var "dict")]) .nop))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "<module>.__dict__ is not a dictionary")]))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dict")])) (.ret (.var "result")))))) }

def c_Objects_moduleobject_c_module_dir_L1572_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [(s_1.2.fields o_self "md_dict")] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_dir_L1572_fn [(CVal.ptr o_self), a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [(CVal.ptr o_self), (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_dir_L1572_fn [(CVal.ptr o_self), a_args] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c_module_dir_L1572_thm : c_Objects_moduleobject_c_module_dir_L1572_spec := by unfold c_Objects_moduleobject_c_module_dir_L1572_spec c_Objects_moduleobject_c_module_dir_L1572_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1647-1678` (`module_set_annotate`). -/
def c_Objects_moduleobject_c_module_set_annotate_L1647_fn : CFunc :=
  { name := "module_set_annotate"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1647
    lineEnd := 1678
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot delete __annotate__ attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "dict" "module_load_dict" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.unop .not (.call "PyCallable_Check" [(.var "value")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__annotate__ must be callable or None")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate__" [])), (.var "value")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .eq (.call "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations__" [])), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))))))))) }

def c_Objects_moduleobject_c_module_set_annotate_L1647_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a__unused_ignored : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_module_set_annotate_L1647_fn [a_self, a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_module_set_annotate_L1647_fn [a_self, a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_set_annotate_L1647_fn [a_self, a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_moduleobject_c_module_set_annotate_L1647_thm : c_Objects_moduleobject_c_module_set_annotate_L1647_spec := by unfold c_Objects_moduleobject_c_module_set_annotate_L1647_spec c_Objects_moduleobject_c_module_set_annotate_L1647_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1681-1750` (`module_get_annotations`). -/
def c_Objects_moduleobject_c_module_get_annotations_L1681_fn : CFunc :=
  { name := "module_get_annotations"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1681
    lineEnd := 1750
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.callAssign "dict" "module_load_dict" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations__" [])), (.unop .addr (.var "annotations"))]) (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "m") "md_dict"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "is_initializing" (.int 0)) (.seq (.ifElse (.binop .ne (.var "spec") (.int 0)) (.seq (.callAssign "rc" "_PyModuleSpec_IsInitializing" [(.var "spec")]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "spec")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "spec")])) (.ifElse (.var "rc") (.assignLocal "is_initializing" (.int 1)) .nop)))) .nop) (.seq (.callAssign "annotate_result" "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate__" [])), (.unop .addr (.var "annotate"))]) (.seq (.ifElse (.binop .lt (.var "annotate_result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "annotate_result") (.int 1)) (.call "PyCallable_Check" [(.var "annotate")])) (.seq (.callAssign "one" "_PyLong_GetOne" []) (.seq (.callAssign "annotations" "PyObject_CallOneArg" [(.var "annotate"), (.var "one")]) (.seq (.ifElse (.binop .eq (.var "annotations") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "annotate")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))) .nop) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "annotations")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "__annotate__() must return a dict, not %T"), (.var "annotations")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "annotate")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "annotations")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))))) .nop)))) (.callAssign "annotations" "PyDict_New" [])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "annotate")])) (.ifElse (.binop .and (.var "annotations") (.unop .not (.var "is_initializing"))) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations__" [])), (.var "annotations")]) (.ifElse (.var "result") (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "annotations"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop)) .nop)))))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "annotations"))))))) }

def c_Objects_moduleobject_c_module_get_annotations_L1681_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "module_load_dict" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_annotations_L1681_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotations__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [(s_2.2.fields o_self "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_annotations_L1681_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c_module_get_annotations_L1681_thm : c_Objects_moduleobject_c_module_get_annotations_L1681_spec := by unfold c_Objects_moduleobject_c_module_get_annotations_L1681_spec c_Objects_moduleobject_c_module_get_annotations_L1681_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1753-1784` (`module_set_annotations`). -/
def c_Objects_moduleobject_c_module_set_annotations_L1753_fn : CFunc :=
  { name := "module_set_annotations"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1753
    lineEnd := 1784
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.callAssign "dict" "module_load_dict" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ret" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .ne (.var "value") (.int 0)) (.callAssign "ret" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations__" [])), (.var "value")]) (.seq (.callAssign "ret" "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations__" [])), (.int 0)]) (.ifElse (.binop .eq (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.unop .addr (.opaque "_Py_ID:__annotations__" []))])) (.assignLocal "ret" (.unop .neg (.int 1)))) (.ifElse (.binop .gt (.var "ret") (.int 0)) (.assignLocal "ret" (.int 0)) .nop)))) (.seq (.ifElse (.binop .and (.binop .eq (.var "ret") (.int 0)) (.binop .lt (.call "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate__" [])), (.int 0)]) (.int 0))) (.assignLocal "ret" (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "ret"))))))))) }

def c_Objects_moduleobject_c_module_set_annotations_L1753_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_set_annotations_L1753_fn [a_self, a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; let s_2 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotations__" [])), a_value] s_1.2; let s_3 := defaultCEnv "PyDict_Pop" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_value (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_set_annotations_L1753_fn [a_self, a_value, a__unused_ignored] h = s_2.1)))

theorem c_Objects_moduleobject_c_module_set_annotations_L1753_thm : c_Objects_moduleobject_c_module_set_annotations_L1753_spec := by unfold c_Objects_moduleobject_c_module_set_annotations_L1753_spec c_Objects_moduleobject_c_module_set_annotations_L1753_fn; c_wp_loop

/-- Mirror of `Objects/namespaceobject.c:47-79` (`namespace_init`). -/
def c_Objects_namespaceobject_c_namespace_init_L47_fn : CFunc :=
  { name := "namespace_init"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 47
    lineEnd := 79
    params := ["op", "args", "kwds"]
    body := (.seq (.assignLocal "ns" (.var "op")) (.seq (.assignLocal "arg" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "ns")])]), (.int 0), (.int 1), (.unop .addr (.var "arg"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "arg") (.int 0)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "arg"), (.unop .addr (.var "PyDict_Type"))]) (.callAssign "dict" "_Py_NewRef" [(.var "arg")]) (.seq (.callAssign "dict" "PyObject_CallOneArg" [(.unop .addr (.var "PyDict_Type")), (.var "arg")]) (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.assignLocal "err" (.binop .or (.unop .not (.call "PyArg_ValidateKeywordArguments" [(.var "dict")])) (.binop .lt (.call "PyDict_Update" [(.field (.var "ns") "ns_dict"), (.var "dict")]) (.int 0)))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ifElse (.var "err") (.ret (.unop .neg (.int 1))) .nop)))) .nop) (.seq (.ifElse (.binop .eq (.var "kwds") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_ValidateKeywordArguments" [(.var "kwds")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyDict_Update" [(.field (.var "ns") "ns_dict"), (.var "kwds")])))))))) }

def c_Objects_namespaceobject_c_namespace_init_L47_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "_PyType_Name" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyArg_UnpackTuple" [a_args, s_2.1, (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_init_L47_fn [(CVal.ptr o_op), a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "_PyType_Name" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyArg_UnpackTuple" [a_args, s_2.1, (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq a_kwds (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_init_L47_fn [(CVal.ptr o_op), a_args, a_kwds] h = (CVal.int 0))))

theorem c_Objects_namespaceobject_c_namespace_init_L47_thm : c_Objects_namespaceobject_c_namespace_init_L47_spec := by unfold c_Objects_namespaceobject_c_namespace_init_L47_spec c_Objects_namespaceobject_c_namespace_init_L47_fn; c_wp_loop

/-- Mirror of `Objects/namespaceobject.c:228-259` (`namespace_replace`). -/
def c_Objects_namespaceobject_c_namespace_replace_L228_fn : CFunc :=
  { name := "namespace_replace"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 228
    lineEnd := 259
    params := ["self", "args", "kwargs"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "args") (.int 0)) (.call "_PyArg_NoPositional" [(.str "__replace__"), (.var "args")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_CallNoArgs" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "result"), (.unop .addr (.var "_PyNamespace_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect %N type, but %T() returned '%T' object"), (.unop .addr (.var "_PyNamespace_Type")), (.var "self"), (.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.field (.var "result") "ns_dict"), (.field (.var "self") "ns_dict")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "kwargs") (.ifElse (.binop .lt (.call "PyDict_Update" [(.field (.var "result") "ns_dict"), (.var "kwargs")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "result")))))))) }

def c_Objects_namespaceobject_c_namespace_replace_L228_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoPositional" [(CVal.str "__replace__"), a_args] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_args (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_replace_L228_fn [(CVal.ptr o_self), a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoPositional" [(CVal.str "__replace__"), a_args] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [s_2.1] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_args (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_replace_L228_fn [(CVal.ptr o_self), a_args, a_kwargs] h = (CVal.int 0))))

theorem c_Objects_namespaceobject_c_namespace_replace_L228_thm : c_Objects_namespaceobject_c_namespace_replace_L228_spec := by unfold c_Objects_namespaceobject_c_namespace_replace_L228_spec c_Objects_namespaceobject_c_namespace_replace_L228_fn; c_wp_loop

/-- Mirror of `Objects/object.c:634-695` (`PyObject_Print`). -/
def c_Objects_object_c_PyObject_Print_L634_fn : CFunc :=
  { name := "PyObject_Print"
    pyFile := "Objects/object.c"
    lineStart := 634
    lineEnd := 695
    params := ["op", "fp", "flags"]
    body := (.seq (.assignLocal "ret" (.int 0)) (.seq (.assignLocal "write_error" (.int 0)) (.seq (.ifElse (.call "PyErr_CheckSignals" []) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "_Py_EnterRecursiveCall" [(.str " printing an object")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "clearerr" [(.var "fp")])) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "fprintf" [(.var "fp"), (.str "<nil>")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ifElse (.binop .le (.call "_Py_REFCNT" [(.var "op")]) (.int 0)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "fprintf" [(.var "fp"), (.str "<refcnt %zd at %p>"), (.call "_Py_REFCNT" [(.var "op")]), (.var "op")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .band (.var "flags") (.int 1)) (.callAssign "s" "PyObject_Str" [(.var "op")]) (.callAssign "s" "PyObject_Repr" [(.var "op")])) (.ifElse (.binop .eq (.var "s") (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "t" "PyUnicode_AsUTF8AndSize" [(.var "s"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.binop .eq (.var "t") (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) (.ifElse (.binop .ne (.call "fwrite" [(.var "t"), (.int 1), (.var "len"), (.var "fp")]) (.var "len")) (.assignLocal "write_error" (.int 1)) .nop)) (.exprStmt (.call "Py_DECREF" [(.var "s")]))))))))) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ifElse (.binop .or (.var "write_error") (.call "ferror" [(.var "fp")])) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "clearerr" [(.var "fp")])) (.assignLocal "ret" (.unop .neg (.int 1))))) .nop) .nop) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.ret (.var "ret")))))))))) }

def c_Objects_object_c_PyObject_Print_L634_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_fp : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyErr_CheckSignals" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Print_L634_fn [a_op, a_fp, a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyErr_CheckSignals" [] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " printing an object")] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Print_L634_fn [a_op, a_fp, a_flags] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_object_c_PyObject_Print_L634_thm : c_Objects_object_c_PyObject_Print_L634_spec := by unfold c_Objects_object_c_PyObject_Print_L634_spec c_Objects_object_c_PyObject_Print_L634_fn; c_wp_loop

/-- Mirror of `Objects/object.c:871-900` (`PyObject_Bytes`). -/
def c_Objects_object_c_PyObject_Bytes_L871_fn : CFunc :=
  { name := "PyObject_Bytes"
    pyFile := "Objects/object.c"
    lineStart := 871
    lineEnd := 900
    params := ["v"]
    body := (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "PyBytes_FromString" [(.str "<NULL>")])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyBytes_Type"))]) (.ret (.call "_Py_NewRef" [(.var "v")])) .nop) (.seq (.callAssign "func" "_PyObject_LookupSpecial" [(.var "v"), (.unop .addr (.opaque "_Py_ID:__bytes__" []))]) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.callAssign "result" "_PyObject_CallNoArgs" [(.var "func")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 27))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__bytes__() must return a bytes, not %T"), (.var "v"), (.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.ret (.var "result")))))) (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop)) (.ret (.call "PyBytes_FromObject" [(.var "v")])))))) }

def c_Objects_object_c_PyObject_Bytes_L871_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromString" [(CVal.str "<NULL>")] h; (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Bytes_L871_fn [a_v] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [a_v] s_1.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Bytes_L871_fn [a_v] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_LookupSpecial" [a_v, (evalUnOp .addr (CVal.opaque "_Py_ID:__bytes__" []))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Bytes_L871_fn [a_v] h = (CVal.int 0))))

theorem c_Objects_object_c_PyObject_Bytes_L871_thm : c_Objects_object_c_PyObject_Bytes_L871_spec := by unfold c_Objects_object_c_PyObject_Bytes_L871_spec c_Objects_object_c_PyObject_Bytes_L871_fn; c_wp_loop

/-- Mirror of `Objects/object.c:962-1009` (`_PyObject_FunctionStr`). -/
def c_Objects_object_c__PyObject_FunctionStr_L962_fn : CFunc :=
  { name := "_PyObject_FunctionStr"
    pyFile := "Objects/object.c"
    lineStart := 962
    lineEnd := 1009
    params := ["x"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ret" "PyObject_GetOptionalAttr" [(.var "x"), (.unop .addr (.opaque "_Py_ID:__qualname__" [])), (.unop .addr (.var "qualname"))]) (.seq (.ifElse (.binop .eq (.var "qualname") (.int 0)) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyObject_Str" [(.var "x")]))) .nop) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "ret" "PyObject_GetOptionalAttr" [(.var "x"), (.unop .addr (.opaque "_Py_ID:__module__" [])), (.unop .addr (.var "module"))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "module") (.int 0)) (.binop .ne (.var "module") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "ret" "PyObject_RichCompareBool" [(.var "module"), (.unop .addr (.opaque "_Py_ID:builtins" [])), (.int 3)]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) .nop .nop) (.ifElse (.binop .gt (.var "ret") (.int 0)) (.callAssign "result" "PyUnicode_FromFormat" [(.str "%S.%S()"), (.var "module"), (.var "qualname")]) .nop))) (.ifElse (.binop .lt (.var "ret") (.int 0)) .nop .nop)) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "%S()"), (.var "qualname")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "qualname")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "module")])) (.ret (.var "result"))))))))))) }

def c_Objects_object_c__PyObject_FunctionStr_L962_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_x, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_x, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%S()"), CVal.null] s_2.2; (((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalBinOp .ne CVal.null (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_FunctionStr_L962_fn [a_x] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_x, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_x, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%S()"), CVal.null] s_2.2; (((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalBinOp .ne CVal.null (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_FunctionStr_L962_fn [a_x] h = s_3.1)))

theorem c_Objects_object_c__PyObject_FunctionStr_L962_thm : c_Objects_object_c__PyObject_FunctionStr_L962_spec := by unfold c_Objects_object_c__PyObject_FunctionStr_L962_spec c_Objects_object_c__PyObject_FunctionStr_L962_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1283-1308` (`_PyObject_SetAttributeErrorContext`). -/
def c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_fn : CFunc :=
  { name := "_PyObject_SetAttributeErrorContext"
    pyFile := "Objects/object.c"
    lineStart := 1283
    lineEnd := 1308
    params := ["v", "name"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.ret (.int 0)) .nop) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.unop .not (.call "PyErr_GivenExceptionMatches" [(.var "exc"), (.var "PyExc_AttributeError")])) .nop .nop) (.seq (.assignLocal "the_exc" (.var "exc")) (.seq (.ifElse (.binop .or (.field (.var "the_exc") "name") (.field (.var "the_exc") "obj")) .nop .nop) (.seq (.ifElse (.binop .or (.call "PyObject_SetAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:name" [])), (.var "name")]) (.call "PyObject_SetAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:obj" [])), (.var "v")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "exc")])) (.ret (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.int 0)))))))))) }

def c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_fn [a_v, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "PyErr_GivenExceptionMatches" [s_2.1, CVal.null] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:name" [])), a_name] s_3.2; let s_5 := defaultCEnv "PyObject_SetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:obj" [])), a_v] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .or (fieldVal s_3.2 s_2.1 "name") (fieldVal s_3.2 s_2.1 "obj"))).truthy = true → ((evalBinOp .or s_4.1 s_5.1)).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_fn [a_v, a_name] h = (CVal.int 1))))

theorem c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_thm : c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_spec := by unfold c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_spec c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1348-1390` (`_PyObject_GetAttrStackRef`). -/
def c_Objects_object_c__PyObject_GetAttrStackRef_L1348_fn : CFunc :=
  { name := "_PyObject_GetAttrStackRef"
    pyFile := "Objects/object.c"
    lineStart := 1348
    lineEnd := 1390
    params := ["v", "name"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "v")]) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attribute name must be string, not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "name")]) "tp_name")])) (.ret (.var "PyStackRef_NULL"))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_getattro") (.var "_Py_type_getattro")) (.seq (.callAssign "result" "_Py_type_getattro_stackref" [(.var "v"), (.var "name"), (.int 0)]) (.seq (.ifElse (.binop .eq (.field (.var "result") "bits") (.int 1)) (.exprStmt (.call "_PyObject_SetAttributeErrorContext" [(.var "v"), (.var "name")])) .nop) (.ret (.var "result")))) .nop) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "tp") "tp_getattro") (.int 0)) (.callAssign "result" "indirect_call" [(.var "v"), (.var "name")]) (.ifElse (.binop .ne (.field (.var "tp") "tp_getattr") (.int 0)) (.seq (.callAssign "name_str" "PyUnicode_AsUTF8" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_str") (.int 0)) (.ret (.var "PyStackRef_NULL")) .nop) (.callAssign "result" "indirect_call" [(.var "v"), (.var "name_str")]))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object has no attribute '%U'"), (.field (.var "tp") "tp_name"), (.var "name")])))) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "_PyObject_SetAttributeErrorContext" [(.var "v"), (.var "name")])) (.ret (.var "PyStackRef_NULL"))) .nop) (.ret (.call "PyStackRef_FromPyObjectSteal" [(.var "result")])))))))) }

def c_Objects_object_c__PyObject_GetAttrStackRef_L1348_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_name] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_object_c__PyObject_GetAttrStackRef_L1348_fn [a_v, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c__PyObject_GetAttrStackRef_L1348_fn [a_v, a_name] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_name] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "_Py_type_getattro_stackref" [a_v, a_name, (CVal.int 0)] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 s_1.1 "tp_getattro") CVal.null)).truthy = true → ((evalBinOp .eq (fieldVal s_4.2 s_4.1 "bits") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_GetAttrStackRef_L1348_fn [a_v, a_name] h = s_4.1)))

theorem c_Objects_object_c__PyObject_GetAttrStackRef_L1348_thm : c_Objects_object_c__PyObject_GetAttrStackRef_L1348_spec := by unfold c_Objects_object_c__PyObject_GetAttrStackRef_L1348_spec c_Objects_object_c__PyObject_GetAttrStackRef_L1348_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1509-1565` (`PyObject_SetAttr`). -/
def c_Objects_object_c_PyObject_SetAttr_L1509_fn : CFunc :=
  { name := "PyObject_SetAttr"
    pyFile := "Objects/object.c"
    lineStart := 1509
    lineEnd := 1565
    params := ["v", "name", "value"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.int 0)) (.call "_PyErr_Occurred" [(.var "tstate")])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyObject_SetAttr() must not be called with NULL value and an exception set")])) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1Tstate" [(.var "tstate"), (.var "exc")])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "v")]) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attribute name must be string, not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "name")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "name")])) (.seq (.exprStmt (.call "_PyUnicode_InternMortal" [(.field (.var "tstate") "interp"), (.unop .addr (.var "name"))])) (.seq (.ifElse (.binop .ne (.field (.var "tp") "tp_setattro") (.int 0)) (.seq (.callAssign "err" "indirect_call" [(.var "v"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.var "err")))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "tp") "tp_setattr") (.int 0)) (.seq (.callAssign "name_str" "PyUnicode_AsUTF8" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_str") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "err" "indirect_call" [(.var "v"), (.var "name_str"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.var "err")))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "tp") "tp_getattr") (.int 0)) (.binop .eq (.field (.var "tp") "tp_getattro") (.int 0))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.100s' object has no attributes (%s .%U)"), (.field (.var "tp") "tp_name"), (.ite (.binop .eq (.var "value") (.int 0)) (.str "del") (.str "assign to")), (.var "name")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.100s' object has only read-only attributes (%s .%U)"), (.field (.var "tp") "tp_name"), (.ite (.binop .eq (.var "value") (.int 0)) (.str "del") (.str "assign to")), (.var "name")]))) (.ret (.unop .neg (.int 1))))))))))))) }

def c_Objects_object_c_PyObject_SetAttr_L1509_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; (((evalBinOp .and (evalBinOp .eq a_value (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_SetAttr_L1509_fn [a_v, a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_name] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; (((evalBinOp .and (evalBinOp .eq a_value (CVal.int 0)) s_2.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → ((callCFuncHeap c_Objects_object_c_PyObject_SetAttr_L1509_fn [a_v, a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c_PyObject_SetAttr_L1509_fn [a_v, a_name, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_object_c_PyObject_SetAttr_L1509_thm : c_Objects_object_c_PyObject_SetAttr_L1509_spec := by unfold c_Objects_object_c_PyObject_SetAttr_L1509_spec c_Objects_object_c_PyObject_SetAttr_L1509_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-lazyimportobject-c-PyLazyImport-LoadChild-L572"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyLazyImport_LoadChild"]
    statement := "_PyLazyImport_LoadChild satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/lazyimportobject.c:572-612"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_spec
    thm := some ``c_Objects_lazyimportobject_c__PyLazyImport_LoadChild_L572_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-replace-child-L626"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_replace_child"]
    statement := "lazy_import_replace_child satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/lazyimportobject.c:626-667"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_replace_child_L626_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyLazyImport-Reify-L670"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyLazyImport_Reify"]
    statement := "_PyLazyImport_Reify satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/lazyimportobject.c:670-711"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_spec
    thm := some ``c_Objects_lazyimportobject_c__PyLazyImport_Reify_L670_thm },
  { id := "c-wp-Objects-longobject-c-long-alloc-L159"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_alloc"]
    statement := "long_alloc satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/longobject.c:159-197"
    status := .proven
    prop := ``c_Objects_longobject_c_long_alloc_L159_spec
    thm := some ``c_Objects_longobject_c_long_alloc_L159_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-FromDouble-L469"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_FromDouble"]
    statement := "PyLong_FromDouble satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:469-521"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_FromDouble_L469_spec
    thm := some ``c_Objects_longobject_c_PyLong_FromDouble_L469_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsByteArray-L1109"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_AsByteArray"]
    statement := "_PyLong_AsByteArray satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:1109-1254"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_AsByteArray_L1109_spec
    thm := some ``c_Objects_longobject_c__PyLong_AsByteArray_L1109_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsNativeBytes-L1282"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsNativeBytes"]
    statement := "PyLong_AsNativeBytes satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:1282-1463"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsNativeBytes_L1282_thm },
  { id := "c-wp-Objects-longobject-c-x-divrem-L3324"
    pyFile := "Objects/longobject.c"
    pyFns := ["x_divrem"]
    statement := "x_divrem satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:3324-3453"
    status := .proven
    prop := ``c_Objects_longobject_c_x_divrem_L3324_spec
    thm := some ``c_Objects_longobject_c_x_divrem_L3324_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-Frexp-L3468"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_Frexp"]
    statement := "_PyLong_Frexp satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/longobject.c:3468-3561"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_Frexp_L3468_spec
    thm := some ``c_Objects_longobject_c__PyLong_Frexp_L3468_thm },
  { id := "c-wp-Objects-longobject-c-x-mul-L3934"
    pyFile := "Objects/longobject.c"
    pyFns := ["x_mul"]
    statement := "x_mul satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:3934-4029"
    status := .proven
    prop := ``c_Objects_longobject_c_x_mul_L3934_spec
    thm := some ``c_Objects_longobject_c_x_mul_L3934_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-GCD-L5746"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_GCD"]
    statement := "_PyLong_GCD satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/longobject.c:5746-5951"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_GCD_L5746_spec
    thm := some ``c_Objects_longobject_c__PyLong_GCD_L5746_thm },
  { id := "c-wp-Objects-methodobject-c-PyCMethod-New-L47"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCMethod_New"]
    statement := "PyCMethod_New satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/methodobject.c:47-122"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCMethod_New_L47_spec
    thm := some ``c_Objects_methodobject_c_PyCMethod_New_L47_thm },
  { id := "c-wp-Objects-moduleobject-c-module-init-dict-L147"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_init_dict"]
    statement := "module_init_dict satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/moduleobject.c:147-169"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_init_dict_L147_spec
    thm := some ``c_Objects_moduleobject_c_module_init_dict_L147_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-CreateInitialized-L346"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_CreateInitialized"]
    statement := "_PyModule_CreateInitialized satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/moduleobject.c:346-398"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_CreateInitialized_L346_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetNameObject-L876"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetNameObject"]
    statement := "PyModule_GetNameObject satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/moduleobject.c:876-902"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetNameObject_L876_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetNameObject_L876_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-ClearDict-L1050"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_ClearDict"]
    statement := "_PyModule_ClearDict satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/moduleobject.c:1050-1111"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_ClearDict_L1050_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_ClearDict_L1050_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-IsPossiblyShadowing-L1243"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_IsPossiblyShadowing"]
    statement := "_PyModule_IsPossiblyShadowing satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/moduleobject.c:1243-1314"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_IsPossiblyShadowing_L1243_thm },
  { id := "c-wp-Objects-moduleobject-c-Py-module-getattro-impl-L1334"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_Py_module_getattro_impl"]
    statement := "_Py_module_getattro_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/moduleobject.c:1334-1520"
    status := .proven
    prop := ``c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_spec
    thm := some ``c_Objects_moduleobject_c__Py_module_getattro_impl_L1334_thm },
  { id := "c-wp-Objects-moduleobject-c-module-dir-L1572"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_dir"]
    statement := "module_dir satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/moduleobject.c:1572-1602"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_dir_L1572_spec
    thm := some ``c_Objects_moduleobject_c_module_dir_L1572_thm },
  { id := "c-wp-Objects-moduleobject-c-module-set-annotate-L1647"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_set_annotate"]
    statement := "module_set_annotate satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/moduleobject.c:1647-1678"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_set_annotate_L1647_spec
    thm := some ``c_Objects_moduleobject_c_module_set_annotate_L1647_thm },
  { id := "c-wp-Objects-moduleobject-c-module-get-annotations-L1681"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_get_annotations"]
    statement := "module_get_annotations satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/moduleobject.c:1681-1750"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_get_annotations_L1681_spec
    thm := some ``c_Objects_moduleobject_c_module_get_annotations_L1681_thm },
  { id := "c-wp-Objects-moduleobject-c-module-set-annotations-L1753"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_set_annotations"]
    statement := "module_set_annotations satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/moduleobject.c:1753-1784"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_set_annotations_L1753_spec
    thm := some ``c_Objects_moduleobject_c_module_set_annotations_L1753_thm },
  { id := "c-wp-Objects-namespaceobject-c-namespace-init-L47"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "namespace_init satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/namespaceobject.c:47-79"
    status := .proven
    prop := ``c_Objects_namespaceobject_c_namespace_init_L47_spec
    thm := some ``c_Objects_namespaceobject_c_namespace_init_L47_thm },
  { id := "c-wp-Objects-namespaceobject-c-namespace-replace-L228"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "namespace_replace satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/namespaceobject.c:228-259"
    status := .proven
    prop := ``c_Objects_namespaceobject_c_namespace_replace_L228_spec
    thm := some ``c_Objects_namespaceobject_c_namespace_replace_L228_thm },
  { id := "c-wp-Objects-object-c-PyObject-Print-L634"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Print"]
    statement := "PyObject_Print satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/object.c:634-695"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Print_L634_spec
    thm := some ``c_Objects_object_c_PyObject_Print_L634_thm },
  { id := "c-wp-Objects-object-c-PyObject-Bytes-L871"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Bytes"]
    statement := "PyObject_Bytes satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/object.c:871-900"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Bytes_L871_spec
    thm := some ``c_Objects_object_c_PyObject_Bytes_L871_thm },
  { id := "c-wp-Objects-object-c-PyObject-FunctionStr-L962"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_FunctionStr"]
    statement := "_PyObject_FunctionStr satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/object.c:962-1009"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_FunctionStr_L962_spec
    thm := some ``c_Objects_object_c__PyObject_FunctionStr_L962_thm },
  { id := "c-wp-Objects-object-c-PyObject-SetAttributeErrorContext-L1283"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_SetAttributeErrorContext"]
    statement := "_PyObject_SetAttributeErrorContext satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/object.c:1283-1308"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_spec
    thm := some ``c_Objects_object_c__PyObject_SetAttributeErrorContext_L1283_thm },
  { id := "c-wp-Objects-object-c-PyObject-GetAttrStackRef-L1348"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_GetAttrStackRef"]
    statement := "_PyObject_GetAttrStackRef satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/object.c:1348-1390"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_GetAttrStackRef_L1348_spec
    thm := some ``c_Objects_object_c__PyObject_GetAttrStackRef_L1348_thm },
  { id := "c-wp-Objects-object-c-PyObject-SetAttr-L1509"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_SetAttr"]
    statement := "PyObject_SetAttr satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/object.c:1509-1565"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_SetAttr_L1509_spec
    thm := some ``c_Objects_object_c_PyObject_SetAttr_L1509_thm }
]

end PyLean.CWP.CWave29v
