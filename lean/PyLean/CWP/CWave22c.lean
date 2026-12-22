import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_zstd/compressor.c:63-96` (`zstd_contentsize_converter`). -/
def c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn : CFunc :=
  { name := "zstd_contentsize_converter"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 63
    lineEnd := 96
    params := ["size", "p"]
    body := (.seq (.ifElse (.binop .eq (.var "size") (.unop .addr (.opaque "Py_None" []))) .nop (.seq (.callAssign "pledged_size" "PyLong_AsUnsignedLongLong" [(.var "size")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "pledged_size") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")]) (.ret (.int 0)) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.exprStmt (.var "pledged_size")))))) (.ret (.int 1))) }

def c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal) (a_p : CVal),
    (((evalBinOp .eq a_size (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn [a_size, a_p] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_size (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).1)).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).2).1).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn [a_size, a_p] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).1)).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).2).1).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn [a_size, a_p] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn [a_size, a_p] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongLong" [a_size] h).2).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn [a_size, a_p] h = (CVal.int 1)))

theorem c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_thm : c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_spec := by unfold c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_spec c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn; c_wp_ext

/-- Mirror of `Modules/_zstd/compressor.c:101-127` (`_zstd_set_c_level`). -/
def c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn : CFunc :=
  { name := "_zstd_set_c_level"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 101
    lineEnd := 127
    params := ["self", "level"]
    body := (.seq (.callAssign "min_level" "ZSTD_minCLevel" []) (.seq (.callAssign "max_level" "ZSTD_maxCLevel" []) (.seq (.ifElse (.binop .or (.binop .lt (.var "level") (.var "min_level")) (.binop .gt (.var "level") (.var "max_level"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "illegal compression level %d; the valid range is [%d, %d]"), (.var "level"), (.var "min_level"), (.var "max_level")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "compression_level" (.var "level")) (.seq (.ifElse (.call "ZSTD_isError" [(.var "zstd_ret")]) (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.exprStmt (.call "set_zstd_error" [(.var "mod_state"), (.int 7), (.var "zstd_ret")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))))))) }

def c_Modules__zstd_compressor_c__zstd_set_c_level_L101_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_level : CVal),
    (((evalBinOp .or (evalBinOp .lt a_level (defaultCEnv "ZSTD_minCLevel" [] h).1) (evalBinOp .gt a_level (defaultCEnv "ZSTD_maxCLevel" [] (defaultCEnv "ZSTD_minCLevel" [] h).2).1))).truthy = true → ((callCFuncHeap c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn [(CVal.ptr o_self), a_level] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn [(CVal.ptr o_self), a_level] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_level (defaultCEnv "ZSTD_minCLevel" [] h).1) (evalBinOp .gt a_level (defaultCEnv "ZSTD_maxCLevel" [] (defaultCEnv "ZSTD_minCLevel" [] h).2).1))).truthy = false → ((defaultCEnv "ZSTD_isError" [CVal.null] ((defaultCEnv "ZSTD_maxCLevel" [] (defaultCEnv "ZSTD_minCLevel" [] h).2).2.setField o_self "compression_level" a_level)).1).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn [(CVal.ptr o_self), a_level] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_level (defaultCEnv "ZSTD_minCLevel" [] h).1) (evalBinOp .gt a_level (defaultCEnv "ZSTD_maxCLevel" [] (defaultCEnv "ZSTD_minCLevel" [] h).2).1))).truthy = false → ((defaultCEnv "ZSTD_isError" [CVal.null] ((defaultCEnv "ZSTD_maxCLevel" [] (defaultCEnv "ZSTD_minCLevel" [] h).2).2.setField o_self "compression_level" a_level)).1).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn [(CVal.ptr o_self), a_level] h = (CVal.int 0)))

theorem c_Modules__zstd_compressor_c__zstd_set_c_level_L101_thm : c_Modules__zstd_compressor_c__zstd_set_c_level_L101_spec := by unfold c_Modules__zstd_compressor_c__zstd_set_c_level_L101_spec c_Modules__zstd_compressor_c__zstd_set_c_level_L101_fn; c_wp_ext

/-- Mirror of `Objects/genobject.c:42-51` (`gen_try_set_frame_state`). -/
def c_Objects_genobject_c_gen_try_set_frame_state_L42_fn : CFunc :=
  { name := "gen_try_set_frame_state"
    pyFile := "Objects/genobject.c"
    lineStart := 42
    lineEnd := 51
    params := ["gen", "expected", "state"]
    body := (.seq (.ifElse (.binop .eq (.unop .deref (.var "expected")) (.int 3)) (.seq (.exprStmt (.call "_Py_yield" [])) (.seq (.exprStmt (.call "_Py_atomic_load_int8_relaxed" [(.unop .addr (.field (.var "gen") "gi_frame_state"))])) (.ret (.int 0)))) .nop) (.ret (.call "_Py_atomic_compare_exchange_int8" [(.unop .addr (.field (.var "gen") "gi_frame_state")), (.var "expected"), (.var "state")]))) }

def c_Objects_genobject_c_gen_try_set_frame_state_L42_spec : Prop :=
  ∀ (h : CHeap) (o_gen : Nat) (a_expected : CVal) (a_state : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_expected) (CVal.int 3))).truthy = true → (callCFuncRet c_Objects_genobject_c_gen_try_set_frame_state_L42_fn [(CVal.ptr o_gen), a_expected, a_state] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_expected) (CVal.int 3))).truthy = false → (callCFuncRet c_Objects_genobject_c_gen_try_set_frame_state_L42_fn [(CVal.ptr o_gen), a_expected, a_state] h = (defaultCEnv "_Py_atomic_compare_exchange_int8" [(evalUnOp .addr (h.fields o_gen "gi_frame_state")), a_expected, a_state] h).1))

theorem c_Objects_genobject_c_gen_try_set_frame_state_L42_thm : c_Objects_genobject_c_gen_try_set_frame_state_L42_spec := by unfold c_Objects_genobject_c_gen_try_set_frame_state_L42_spec c_Objects_genobject_c_gen_try_set_frame_state_L42_fn; c_wp_ext

/-- Mirror of `Objects/genobject.c:811-826` (`_PyGen_FetchStopIterationValue`). -/
def c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn : CFunc :=
  { name := "_PyGen_FetchStopIterationValue"
    pyFile := "Objects/genobject.c"
    lineStart := 811
    lineEnd := 826
    params := ["pvalue"]
    body := (.seq (.assignLocal "value" (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")]) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "value" "_Py_NewRef" [(.field (.var "exc") "value")]) (.exprStmt (.call "Py_DECREF" [(.var "exc")])))) (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "value" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0)))))) }

def c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_spec : Prop :=
  ∀ (h : CHeap) (a_pvalue : CVal),
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "_Py_NewRef" [(fieldVal (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2 (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1 "value")] (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn [a_pvalue] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "_Py_NewRef" [(fieldVal (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2 (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1 "value")] (defaultCEnv "PyErr_GetRaisedException" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn [a_pvalue] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1).truthy = true → (callCFuncRet c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn [a_pvalue] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn [a_pvalue] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn [a_pvalue] h = (CVal.int 0)))

theorem c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_thm : c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_spec := by unfold c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_spec c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn; c_wp_ext

/-- Mirror of `Objects/genobject.c:1895-1909` (`PyAsyncGen_New`). -/
def c_Objects_genobject_c_PyAsyncGen_New_L1895_fn : CFunc :=
  { name := "PyAsyncGen_New"
    pyFile := "Objects/genobject.c"
    lineStart := 1895
    lineEnd := 1909
    params := ["f", "name", "qualname"]
    body := (.seq (.callAssign "ag" "gen_new_with_qualname" [(.unop .addr (.var "PyAsyncGen_Type")), (.var "f"), (.var "name"), (.var "qualname")]) (.seq (.ifElse (.binop .eq (.var "ag") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ag") "ag_origin_or_finalizer" (.int 0)) (.seq (.assignField (.var "ag") "ag_closed" (.int 0)) (.seq (.assignField (.var "ag") "ag_hooks_inited" (.int 0)) (.seq (.assignField (.var "ag") "ag_running_async" (.int 0)) (.ret (.var "ag")))))))) }

def c_Objects_genobject_c_PyAsyncGen_New_L1895_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_name : CVal) (a_qualname : CVal),
    (((evalBinOp .eq (defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_PyAsyncGen_New_L1895_fn [a_f, a_name, a_qualname] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c_PyAsyncGen_New_L1895_fn [a_f, a_name, a_qualname] h = (defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h).1))

theorem c_Objects_genobject_c_PyAsyncGen_New_L1895_thm : c_Objects_genobject_c_PyAsyncGen_New_L1895_spec := by unfold c_Objects_genobject_c_PyAsyncGen_New_L1895_spec c_Objects_genobject_c_PyAsyncGen_New_L1895_fn; c_wp_ext

/-- Mirror of `Objects/stringlib/unicode_format.h:997-1060` (`formatteriter_next`). -/
def c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn : CFunc :=
  { name := "formatteriter_next"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 997
    lineEnd := 1060
    params := ["op"]
    body := (.seq (.assignLocal "it" (.opaque "RecoveryExpr" [])) (.seq (.exprStmt (.call "assert" [(.binop .and (.binop .le (.int 0) (.var "result")) (.binop .le (.var "result") (.int 2)))])) (.ifElse (.binop .or (.binop .eq (.var "result") (.int 0)) (.binop .eq (.var "result") (.int 1))) (.ret (.int 0)) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.ifElse (.opaque "RecoveryExpr" []) .nop .nop)))))))) }

def c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn [a_op] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn [a_op] h).fields = ((defaultCEnv "assert" [(evalBinOp .and (evalBinOp .le (CVal.int 0) CVal.null) (evalBinOp .le CVal.null (CVal.int 2)))] h).2).fields ∧ (callCFuncHeap c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn [a_op] h).exc = ((defaultCEnv "assert" [(evalBinOp .and (evalBinOp .le (CVal.int 0) CVal.null) (evalBinOp .le CVal.null (CVal.int 2)))] h).2).exc)) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn [a_op] h).fields = ((defaultCEnv "assert" [(evalBinOp .and (evalBinOp .le (CVal.int 0) CVal.null) (evalBinOp .le CVal.null (CVal.int 2)))] h).2).fields ∧ (callCFuncHeap c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn [a_op] h).exc = ((defaultCEnv "assert" [(evalBinOp .and (evalBinOp .le (CVal.int 0) CVal.null) (evalBinOp .le CVal.null (CVal.int 2)))] h).2).exc))

theorem c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_thm : c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_spec := by unfold c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_spec c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_fn; c_wp_ext

/-- Mirror of `Python/jit_unwind.c:247-263` (`_PyJitUnwind_EhFrameSize`). -/
def c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_fn : CFunc :=
  { name := "_PyJitUnwind_EhFrameSize"
    pyFile := "Python/jit_unwind.c"
    lineStart := 247
    lineEnd := 263
    params := ["absolute_addr"]
    body := (.seq (.assignField (.var "ctx") "code_size" (.int 1)) (.seq (.assignField (.var "ctx") "code_addr" (.int 0)) (.seq (.assignField (.var "ctx") "startp" (.var "scratch")) (.seq (.assignField (.var "ctx") "fde_p" (.int 0)) (.seq (.exprStmt (.call "elf_init_ehframe" [(.unop .addr (.var "ctx")), (.var "absolute_addr")])) (.seq (.assignLocal "size" (.binop .sub (.field (.var "ctx") "p") (.field (.var "ctx") "startp"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "size"))))))))) }

def c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_spec : Prop :=
  ∀ (h : CHeap) (a_absolute_addr : CVal),
    callCFuncRet c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_fn [a_absolute_addr] h = (evalBinOp .sub (fieldVal (defaultCEnv "elf_init_ehframe" [(evalUnOp .addr CVal.null), a_absolute_addr] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "code_size" (CVal.int 1)) CVal.null "code_addr" (CVal.int 0)) CVal.null "startp" CVal.null) CVal.null "fde_p" (CVal.int 0))).2 CVal.null "p") (fieldVal (defaultCEnv "elf_init_ehframe" [(evalUnOp .addr CVal.null), a_absolute_addr] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "code_size" (CVal.int 1)) CVal.null "code_addr" (CVal.int 0)) CVal.null "startp" CVal.null) CVal.null "fde_p" (CVal.int 0))).2 CVal.null "startp"))

theorem c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_thm : c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_spec := by unfold c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_spec c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_fn; c_wp_ext

/-- Mirror of `Objects/methodobject.c:471-484` (`cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD`). -/
def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_fn : CFunc :=
  { name := "cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD"
    pyFile := "Objects/methodobject.c"
    lineStart := 471
    lineEnd := 484
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "cls" "PyCFunction_GET_CLASS" [(.var "func")]) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.callAssign "meth" "cfunction_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.call "PyCFunction_GET_SELF" [(.var "func")]), (.var "cls"), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result"))))))))) }

def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (((evalBinOp .eq (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_fn [a_func, a_args, a_nargsf, a_kwnames] h = (defaultCEnv "meth" [(defaultCEnv "PyCFunction_GET_SELF" [a_func] (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).1, (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_args, (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1, a_kwnames] (defaultCEnv "PyCFunction_GET_SELF" [a_func] (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "PyCFunction_GET_CLASS" [a_func] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).2).1))

theorem c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_thm : c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_spec := by unfold c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_spec c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_fn; c_wp_ext

/-- Mirror of `Objects/unicode_writer.c:238-256` (`_PyUnicodeWriter_PrepareKindInternal`). -/
def c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn : CFunc :=
  { name := "_PyUnicodeWriter_PrepareKindInternal"
    pyFile := "Objects/unicode_writer.c"
    lineStart := 238
    lineEnd := 256
    params := ["writer", "kind"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "writer") "kind") (.var "kind"))])) (.seq (.switch (.var "kind") [(1, (.assignLocal "maxchar" (.int 255))), (2, (.assignLocal "maxchar" (.int 65535))), (4, (.assignLocal "maxchar" (.int 1114111)))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.ret (.call "_PyUnicodeWriter_PrepareInternal" [(.var "writer"), (.int 0), (.var "maxchar")])))) }

def c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_spec : Prop :=
  ∀ (h : CHeap) (o_writer : Nat) (i_kind : Int),
    (i_kind = 1 → (callCFuncRet c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn [(CVal.ptr o_writer), (CVal.int i_kind)] h = (defaultCEnv "_PyUnicodeWriter_PrepareInternal" [(CVal.ptr o_writer), (CVal.int 0), (CVal.int 255)] h).1)) ∧
    (i_kind = 2 → (callCFuncRet c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn [(CVal.ptr o_writer), (CVal.int i_kind)] h = (defaultCEnv "_PyUnicodeWriter_PrepareInternal" [(CVal.ptr o_writer), (CVal.int 0), (CVal.int 65535)] h).1)) ∧
    (i_kind = 4 → (callCFuncRet c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn [(CVal.ptr o_writer), (CVal.int i_kind)] h = (defaultCEnv "_PyUnicodeWriter_PrepareInternal" [(CVal.ptr o_writer), (CVal.int 0), (CVal.int 1114111)] h).1)) ∧
    ((i_kind == 1) = false → (i_kind == 2) = false → (i_kind == 4) = false → (callCFuncRet c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn [(CVal.ptr o_writer), (CVal.int i_kind)] h = (defaultCEnv "_PyUnicodeWriter_PrepareInternal" [(CVal.ptr o_writer), (CVal.int 0), CVal.null] h).1))

theorem c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_thm : c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_spec := by unfold c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_spec c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_fn; c_wp_ext

/-- Mirror of `Python/importdl.c:179-188` (`_Py_ext_module_loader_info_init_for_core`). -/
def c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn : CFunc :=
  { name := "_Py_ext_module_loader_info_init_for_core"
    pyFile := "Python/importdl.c"
    lineStart := 179
    lineEnd := 188
    params := ["info", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_ext_module_loader_info_init_for_builtin" [(.var "info"), (.var "name")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "info") "origin" (.int 1)) (.ret (.int 0)))) }

def c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_ext_module_loader_info_init_for_builtin" [(CVal.ptr o_info), a_name] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn [(CVal.ptr o_info), a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_ext_module_loader_info_init_for_builtin" [(CVal.ptr o_info), a_name] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn [(CVal.ptr o_info), a_name] h).fields o_info "origin" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "origin" → (callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn [(CVal.ptr o_info), a_name] h).fields o_info f' = h.fields o_info f') ∧ callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn [(CVal.ptr o_info), a_name] h = (CVal.int 0)))

theorem c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_thm : c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_spec := by unfold c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_spec c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/cursor.c:62-68` (`get_module_state_by_cursor`). -/
def c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_fn : CFunc :=
  { name := "get_module_state_by_cursor"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 62
    lineEnd := 68
    params := ["cursor"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "cursor") "connection") (.int 0)) (.binop .ne (.field (.field (.var "cursor") "connection") "state") (.int 0))) (.ret (.field (.field (.var "cursor") "connection") "state")) .nop) (.ret (.call "pysqlite_get_state_by_type" [(.call "_Py_TYPE_impl" [(.var "cursor")])]))) }

def c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_spec : Prop :=
  ∀ (h : CHeap) (o_cursor : Nat),
    (((evalBinOp .and (evalBinOp .ne (h.fields o_cursor "connection") (CVal.int 0)) (evalBinOp .ne (fieldVal h (h.fields o_cursor "connection") "state") (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_fn [(CVal.ptr o_cursor)] h = (fieldVal h (h.fields o_cursor "connection") "state"))) ∧
    (((evalBinOp .and (evalBinOp .ne (h.fields o_cursor "connection") (CVal.int 0)) (evalBinOp .ne (fieldVal h (h.fields o_cursor "connection") "state") (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_fn [(CVal.ptr o_cursor)] h = (defaultCEnv "pysqlite_get_state_by_type" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_cursor)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_cursor)] h).2).1))

theorem c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_thm : c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_spec := by unfold c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_spec c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/cursor.c:1379-1388` (`_sqlite3_Cursor_arraysize_set_impl`). -/
def c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn : CFunc :=
  { name := "_sqlite3_Cursor_arraysize_set_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1379
    lineEnd := 1388
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .lt (.call "PyLong_AsUInt32" [(.var "value"), (.unop .addr (.var "arraysize"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "arraysize" (.var "arraysize")) (.ret (.int 0)))) }

def c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "PyLong_AsUInt32" [a_value, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyLong_AsUInt32" [a_value, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn [(CVal.ptr o_self), a_value] h).fields o_self "arraysize" = CVal.null ∧ (∀ f' : String, f' ≠ "arraysize" → (callCFuncHeap c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn [(CVal.ptr o_self), a_value] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))

theorem c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_thm : c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_spec := by unfold c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_spec c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_fn; c_wp_ext

/-- Mirror of `Modules/blake2module.c:844-864` (`blake2_blake2b_compute_digest`). -/
def c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn : CFunc :=
  { name := "blake2_blake2b_compute_digest"
    pyFile := "Modules/blake2module.c"
    lineStart := 844
    lineEnd := 864
    params := ["self", "digest"]
    body := (.switch (.field (.var "self") "impl") [(3, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2b_Simd256_digest" [(.field (.field (.var "self") "") "blake2b_256_state"), (.var "digest")]))), (2, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2s_Simd128_digest" [(.field (.field (.var "self") "") "blake2s_128_state"), (.var "digest")]))), (1, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2b_digest" [(.field (.field (.var "self") "") "blake2b_state"), (.var "digest")]))), (0, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2s_digest" [(.field (.field (.var "self") "") "blake2s_state"), (.var "digest")])))] (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_digest : CVal),
    ((h.fields o_self "impl") = CVal.int 3 → (callCFuncRet c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2b_Simd256_digest" [(fieldVal h (h.fields o_self "") "blake2b_256_state"), a_digest] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 2 → (callCFuncRet c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2s_Simd128_digest" [(fieldVal h (h.fields o_self "") "blake2s_128_state"), a_digest] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 1 → (callCFuncRet c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2b_digest" [(fieldVal h (h.fields o_self "") "blake2b_state"), a_digest] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 0 → (callCFuncRet c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2s_digest" [(fieldVal h (h.fields o_self "") "blake2s_state"), a_digest] h).1)) ∧
    ((∀ k ∈ [3, 2, 1, 0], (h.fields o_self "impl") ≠ CVal.int k) → ((callCFuncHeap c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn [(CVal.ptr o_self), a_digest] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_thm : c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_spec := by unfold c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_spec c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_fn; c_wp_ext

/-- Mirror of `Modules/blake2module.c:927-945` (`hacl_get_blake2_info`). -/
def c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn : CFunc :=
  { name := "hacl_get_blake2_info"
    pyFile := "Modules/blake2module.c"
    lineStart := 927
    lineEnd := 945
    params := ["self"]
    body := (.switch (.field (.var "self") "impl") [(3, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2b_Simd256_info" [(.field (.field (.var "self") "") "blake2b_256_state")]))), (2, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2s_Simd128_info" [(.field (.field (.var "self") "") "blake2s_128_state")]))), (1, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2b_info" [(.field (.field (.var "self") "") "blake2b_state")]))), (0, (.ret (.call "_Py_LibHacl_Hacl_Hash_Blake2s_info" [(.field (.field (.var "self") "") "blake2s_state")])))] (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Modules_blake2module_c_hacl_get_blake2_info_L927_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((h.fields o_self "impl") = CVal.int 3 → (callCFuncRet c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2b_Simd256_info" [(fieldVal h (h.fields o_self "") "blake2b_256_state")] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 2 → (callCFuncRet c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2s_Simd128_info" [(fieldVal h (h.fields o_self "") "blake2s_128_state")] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 1 → (callCFuncRet c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2b_info" [(fieldVal h (h.fields o_self "") "blake2b_state")] h).1)) ∧
    ((h.fields o_self "impl") = CVal.int 0 → (callCFuncRet c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_LibHacl_Hacl_Hash_Blake2s_info" [(fieldVal h (h.fields o_self "") "blake2s_state")] h).1)) ∧
    ((∀ k ∈ [3, 2, 1, 0], (h.fields o_self "impl") ≠ CVal.int k) → ((callCFuncHeap c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn [(CVal.ptr o_self)] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Modules_blake2module_c_hacl_get_blake2_info_L927_thm : c_Modules_blake2module_c_hacl_get_blake2_info_L927_spec := by unfold c_Modules_blake2module_c_hacl_get_blake2_info_L927_spec c_Modules_blake2module_c_hacl_get_blake2_info_L927_fn; c_wp_ext

/-- Mirror of `Modules/_datetimemodule.c:3664-3679` (`datetime_date_strftime_impl`). -/
def c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_fn : CFunc :=
  { name := "datetime_date_strftime_impl"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 3664
    lineEnd := 3679
    params := ["self", "format"]
    body := (.seq (.callAssign "tuple" "PyObject_CallMethodNoArgs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_timetuple") "_ascii") "ob_base"))]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "wrap_strftime" [(.var "self"), (.var "format"), (.var "tuple"), (.var "self")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) (.ret (.var "result")))))) }

def c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_format : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_timetuple") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_fn [a_self, a_format] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_timetuple") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_fn [a_self, a_format] h = (defaultCEnv "wrap_strftime" [a_self, a_format, (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_timetuple") "_ascii") "ob_base"))] h).1, a_self] (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_timetuple") "_ascii") "ob_base"))] h).2).1))

theorem c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_thm : c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_spec := by unfold c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_spec c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_fn; c_wp_ext

/-- Mirror of `Modules/_datetimemodule.c:4976-4999` (`datetime_time_strftime_impl`). -/
def c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_fn : CFunc :=
  { name := "datetime_time_strftime_impl"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 4976
    lineEnd := 4999
    params := ["self", "format"]
    body := (.seq (.callAssign "tuple" "Py_BuildValue" [(.str "iiiiiiiii"), (.int 1900), (.int 1), (.int 1), (.index (.field (.var "self") "data") (.int 0)), (.index (.field (.var "self") "data") (.int 1)), (.index (.field (.var "self") "data") (.int 2))]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "wrap_strftime" [(.var "self"), (.var "format"), (.var "tuple"), (.unop .addr (.opaque "Py_None" []))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) (.ret (.var "result"))))))) }

def c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_format : CVal),
    (((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(CVal.str "iiiiiiiii"), (CVal.int 1900), (CVal.int 1), (CVal.int 1), (indexVal h (h.fields o_self "data") (CVal.int 0)), (indexVal h (h.fields o_self "data") (CVal.int 1)), (indexVal h (h.fields o_self "data") (CVal.int 2))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_fn [(CVal.ptr o_self), a_format] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "Py_BuildValue" [(CVal.str "iiiiiiiii"), (CVal.int 1900), (CVal.int 1), (CVal.int 1), (indexVal h (h.fields o_self "data") (CVal.int 0)), (indexVal h (h.fields o_self "data") (CVal.int 1)), (indexVal h (h.fields o_self "data") (CVal.int 2))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_fn [(CVal.ptr o_self), a_format] h = (defaultCEnv "wrap_strftime" [(CVal.ptr o_self), a_format, (defaultCEnv "Py_BuildValue" [(CVal.str "iiiiiiiii"), (CVal.int 1900), (CVal.int 1), (CVal.int 1), (indexVal h (h.fields o_self "data") (CVal.int 0)), (indexVal h (h.fields o_self "data") (CVal.int 1)), (indexVal h (h.fields o_self "data") (CVal.int 2))] h).1, (evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "Py_BuildValue" [(CVal.str "iiiiiiiii"), (CVal.int 1900), (CVal.int 1), (CVal.int 1), (indexVal h (h.fields o_self "data") (CVal.int 0)), (indexVal h (h.fields o_self "data") (CVal.int 1)), (indexVal h (h.fields o_self "data") (CVal.int 2))] h).2).1))

theorem c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_thm : c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_spec := by unfold c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_spec c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_fn; c_wp_ext

/-- Mirror of `Objects/longobject.c:1467-1485` (`PyLong_FromNativeBytes`). -/
def c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_fn : CFunc :=
  { name := "PyLong_FromNativeBytes"
    pyFile := "Objects/longobject.c"
    lineStart := 1467
    lineEnd := 1485
    params := ["buffer", "n", "flags"]
    body := (.seq (.ifElse (.unop .not (.var "buffer")) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/longobject.c"), (.int 1470)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "little_endian" (.var "flags")) (.seq (.ifElse (.binop .lt (.call "_resolve_endianness" [(.unop .addr (.var "little_endian"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyLong_FromByteArray" [(.var "buffer"), (.var "n"), (.var "little_endian"), (.ite (.binop .or (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.unop .not (.binop .band (.var "flags") (.int 4)))) (.int 1) (.int 0))]))))) }

def c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_n : CVal) (a_flags : CVal),
    (((evalUnOp .not a_buffer)).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_fn [a_buffer, a_n, a_flags] h = (CVal.int 0))) ∧
    (((evalUnOp .not a_buffer)).truthy = false → ((evalBinOp .lt (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_fn [a_buffer, a_n, a_flags] h = (CVal.int 0))) ∧
    (((evalUnOp .not a_buffer)).truthy = false → ((evalBinOp .lt (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_fn [a_buffer, a_n, a_flags] h = (defaultCEnv "_PyLong_FromByteArray" [a_buffer, a_n, a_flags, (if ((evalBinOp .or (evalBinOp .eq a_flags (evalUnOp .neg (CVal.int 1))) (evalUnOp .not (evalBinOp .band a_flags (CVal.int 4))))).truthy then ((CVal.int 1), (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).2) else ((CVal.int 0), (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).2)).1] (if ((evalBinOp .or (evalBinOp .eq a_flags (evalUnOp .neg (CVal.int 1))) (evalUnOp .not (evalBinOp .band a_flags (CVal.int 4))))).truthy then ((CVal.int 1), (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).2) else ((CVal.int 0), (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).2)).2).1))

theorem c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_thm : c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_spec := by unfold c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_spec c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_fn; c_wp_ext

/-- Mirror of `Parser/action_helpers.c:900-911` (`_PyPegen_new_type_comment`). -/
def c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_fn : CFunc :=
  { name := "_PyPegen_new_type_comment"
    pyFile := "Parser/action_helpers.c"
    lineStart := 900
    lineEnd := 911
    params := ["p", "s"]
    body := (.seq (.callAssign "res" "PyUnicode_DecodeUTF8" [(.var "s"), (.call "strlen" [(.var "s")]), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.field (.var "p") "arena"), (.var "res")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0))) .nop) (.ret (.var "res"))))) }

def c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_s : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_fn [(CVal.ptr o_p), a_s] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [((defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).2.fields o_p "arena"), (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1] (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_fn [(CVal.ptr o_p), a_s] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [((defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).2.fields o_p "arena"), (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1] (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_fn [(CVal.ptr o_p), a_s] h = (defaultCEnv "PyUnicode_DecodeUTF8" [a_s, (defaultCEnv "strlen" [a_s] h).1, (CVal.int 0)] (defaultCEnv "strlen" [a_s] h).2).1))

theorem c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_thm : c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_spec := by unfold c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_spec c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:18-34` (`jit_register_perf_code`). -/
def c_Python_jit_publish_c_jit_register_perf_code_L18_fn : CFunc :=
  { name := "jit_register_perf_code"
    pyFile := "Python/jit_publish.c"
    lineStart := 18
    lineEnd := 34
    params := ["code_addr", "code_size", "entry", "filename"]
    body := (.seq (.exprStmt (.call "_PyPerfTrampoline_GetCallbacks" [(.unop .addr (.var "callbacks"))])) (.ifElse (.binop .eq (.field (.var "callbacks") "write_state") (.field (.var "_Py_perfmap_jit_callbacks") "write_state")) (.exprStmt (.call "_PyPerfJit_WriteNamedCode" [(.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")])) .nop)) }

def c_Python_jit_publish_c_jit_register_perf_code_L18_spec : Prop :=
  ∀ (h : CHeap) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2 CVal.null "write_state") (fieldVal (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2 CVal.null "write_state"))).truthy = true → ((callCFuncHeap c_Python_jit_publish_c_jit_register_perf_code_L18_fn [a_code_addr, a_code_size, a_entry, a_filename] h).fields = ((defaultCEnv "_PyPerfJit_WriteNamedCode" [a_code_addr, a_code_size, a_entry, a_filename] (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2).2).fields ∧ (callCFuncHeap c_Python_jit_publish_c_jit_register_perf_code_L18_fn [a_code_addr, a_code_size, a_entry, a_filename] h).exc = ((defaultCEnv "_PyPerfJit_WriteNamedCode" [a_code_addr, a_code_size, a_entry, a_filename] (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2).2).exc)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2 CVal.null "write_state") (fieldVal (defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2 CVal.null "write_state"))).truthy = false → ((callCFuncHeap c_Python_jit_publish_c_jit_register_perf_code_L18_fn [a_code_addr, a_code_size, a_entry, a_filename] h).fields = ((defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2).fields ∧ (callCFuncHeap c_Python_jit_publish_c_jit_register_perf_code_L18_fn [a_code_addr, a_code_size, a_entry, a_filename] h).exc = ((defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] h).2).exc))

theorem c_Python_jit_publish_c_jit_register_perf_code_L18_thm : c_Python_jit_publish_c_jit_register_perf_code_L18_spec := by unfold c_Python_jit_publish_c_jit_register_perf_code_L18_spec c_Python_jit_publish_c_jit_register_perf_code_L18_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:38-44` (`jit_register_gdb_code`). -/
def c_Python_jit_publish_c_jit_register_gdb_code_L38_fn : CFunc :=
  { name := "jit_register_gdb_code"
    pyFile := "Python/jit_publish.c"
    lineStart := 38
    lineEnd := 44
    params := ["registration", "code_addr", "code_size", "entry", "filename"]
    body := (.assignField (.var "registration") "gdb_handle" (.call "_PyJitUnwind_GdbRegisterCode" [(.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")])) }

def c_Python_jit_publish_c_jit_register_gdb_code_L38_spec : Prop :=
  ∀ (h : CHeap) (o_registration : Nat) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    (callCFuncHeap c_Python_jit_publish_c_jit_register_gdb_code_L38_fn [(CVal.ptr o_registration), a_code_addr, a_code_size, a_entry, a_filename] h).fields o_registration "gdb_handle" = (defaultCEnv "_PyJitUnwind_GdbRegisterCode" [a_code_addr, a_code_size, a_entry, a_filename] h).1 ∧
    (∀ f' : String, f' ≠ "gdb_handle" → (callCFuncHeap c_Python_jit_publish_c_jit_register_gdb_code_L38_fn [(CVal.ptr o_registration), a_code_addr, a_code_size, a_entry, a_filename] h).fields o_registration f' = h.fields o_registration f')

theorem c_Python_jit_publish_c_jit_register_gdb_code_L38_thm : c_Python_jit_publish_c_jit_register_gdb_code_L38_spec := by unfold c_Python_jit_publish_c_jit_register_gdb_code_L38_spec c_Python_jit_publish_c_jit_register_gdb_code_L38_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:47-53` (`jit_unregister_gdb_code`). -/
def c_Python_jit_publish_c_jit_unregister_gdb_code_L47_fn : CFunc :=
  { name := "jit_unregister_gdb_code"
    pyFile := "Python/jit_publish.c"
    lineStart := 47
    lineEnd := 53
    params := ["registration"]
    body := (.ifElse (.binop .ne (.field (.var "registration") "gdb_handle") (.int 0)) (.seq (.exprStmt (.call "_PyJitUnwind_GdbUnregisterCode" [(.field (.var "registration") "gdb_handle")])) (.assignField (.var "registration") "gdb_handle" (.int 0))) .nop) }

def c_Python_jit_publish_c_jit_unregister_gdb_code_L47_spec : Prop :=
  ∀ (h : CHeap) (o_registration : Nat),
    (((evalBinOp .ne (h.fields o_registration "gdb_handle") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_jit_publish_c_jit_unregister_gdb_code_L47_fn [(CVal.ptr o_registration)] h).fields = (((defaultCEnv "_PyJitUnwind_GdbUnregisterCode" [(h.fields o_registration "gdb_handle")] h).2.setField o_registration "gdb_handle" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_jit_publish_c_jit_unregister_gdb_code_L47_fn [(CVal.ptr o_registration)] h).exc = (((defaultCEnv "_PyJitUnwind_GdbUnregisterCode" [(h.fields o_registration "gdb_handle")] h).2.setField o_registration "gdb_handle" (CVal.int 0))).exc)) ∧
    (((evalBinOp .ne (h.fields o_registration "gdb_handle") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_jit_publish_c_jit_unregister_gdb_code_L47_fn [(CVal.ptr o_registration)] h) = h))

theorem c_Python_jit_publish_c_jit_unregister_gdb_code_L47_thm : c_Python_jit_publish_c_jit_unregister_gdb_code_L47_spec := by unfold c_Python_jit_publish_c_jit_unregister_gdb_code_L47_spec c_Python_jit_publish_c_jit_unregister_gdb_code_L47_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:58-63` (`jit_register_gnu_backtrace_code`). -/
def c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_fn : CFunc :=
  { name := "jit_register_gnu_backtrace_code"
    pyFile := "Python/jit_publish.c"
    lineStart := 58
    lineEnd := 63
    params := ["registration", "code_addr", "code_size"]
    body := (.assignField (.var "registration") "gnu_backtrace_handle" (.call "_PyJitUnwind_GnuBacktraceRegisterCode" [(.var "code_addr"), (.var "code_size")])) }

def c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_spec : Prop :=
  ∀ (h : CHeap) (o_registration : Nat) (a_code_addr : CVal) (a_code_size : CVal),
    (callCFuncHeap c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_fn [(CVal.ptr o_registration), a_code_addr, a_code_size] h).fields o_registration "gnu_backtrace_handle" = (defaultCEnv "_PyJitUnwind_GnuBacktraceRegisterCode" [a_code_addr, a_code_size] h).1 ∧
    (∀ f' : String, f' ≠ "gnu_backtrace_handle" → (callCFuncHeap c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_fn [(CVal.ptr o_registration), a_code_addr, a_code_size] h).fields o_registration f' = h.fields o_registration f')

theorem c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_thm : c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_spec := by unfold c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_spec c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:66-73` (`jit_unregister_gnu_backtrace_code`). -/
def c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_fn : CFunc :=
  { name := "jit_unregister_gnu_backtrace_code"
    pyFile := "Python/jit_publish.c"
    lineStart := 66
    lineEnd := 73
    params := ["registration"]
    body := (.ifElse (.binop .ne (.field (.var "registration") "gnu_backtrace_handle") (.int 0)) (.seq (.exprStmt (.call "_PyJitUnwind_GnuBacktraceUnregisterCode" [(.field (.var "registration") "gnu_backtrace_handle")])) (.assignField (.var "registration") "gnu_backtrace_handle" (.int 0))) .nop) }

def c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_spec : Prop :=
  ∀ (h : CHeap) (o_registration : Nat),
    (((evalBinOp .ne (h.fields o_registration "gnu_backtrace_handle") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_fn [(CVal.ptr o_registration)] h).fields = (((defaultCEnv "_PyJitUnwind_GnuBacktraceUnregisterCode" [(h.fields o_registration "gnu_backtrace_handle")] h).2.setField o_registration "gnu_backtrace_handle" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_fn [(CVal.ptr o_registration)] h).exc = (((defaultCEnv "_PyJitUnwind_GnuBacktraceUnregisterCode" [(h.fields o_registration "gnu_backtrace_handle")] h).2.setField o_registration "gnu_backtrace_handle" (CVal.int 0))).exc)) ∧
    (((evalBinOp .ne (h.fields o_registration "gnu_backtrace_handle") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_fn [(CVal.ptr o_registration)] h) = h))

theorem c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_thm : c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_spec := by unfold c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_spec c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_fn; c_wp_ext

/-- Mirror of `Python/jit_publish.c:116-135` (`_PyJit_UnregisterCode`). -/
def c_Python_jit_publish_c__PyJit_UnregisterCode_L116_fn : CFunc :=
  { name := "_PyJit_UnregisterCode"
    pyFile := "Python/jit_publish.c"
    lineStart := 116
    lineEnd := 135
    params := ["registration"]
    body := (.seq (.ifElse (.binop .eq (.var "registration") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "jit_unregister_gnu_backtrace_code" [(.var "registration")])) (.seq (.exprStmt (.call "jit_unregister_gdb_code" [(.var "registration")])) (.exprStmt (.call "PyMem_RawFree" [(.var "registration")]))))) }

def c_Python_jit_publish_c__PyJit_UnregisterCode_L116_spec : Prop :=
  ∀ (h : CHeap) (a_registration : CVal),
    (((evalBinOp .eq a_registration (CVal.int 0))).truthy = true → (callCFuncRet c_Python_jit_publish_c__PyJit_UnregisterCode_L116_fn [a_registration] h = CVal.void)) ∧
    (((evalBinOp .eq a_registration (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_jit_publish_c__PyJit_UnregisterCode_L116_fn [a_registration] h).fields = ((defaultCEnv "jit_unregister_gdb_code" [a_registration] (defaultCEnv "jit_unregister_gnu_backtrace_code" [a_registration] h).2).2).fields ∧ (callCFuncHeap c_Python_jit_publish_c__PyJit_UnregisterCode_L116_fn [a_registration] h).exc = ((defaultCEnv "jit_unregister_gdb_code" [a_registration] (defaultCEnv "jit_unregister_gnu_backtrace_code" [a_registration] h).2).2).exc))

theorem c_Python_jit_publish_c__PyJit_UnregisterCode_L116_thm : c_Python_jit_publish_c__PyJit_UnregisterCode_L116_spec := by unfold c_Python_jit_publish_c__PyJit_UnregisterCode_L116_spec c_Python_jit_publish_c__PyJit_UnregisterCode_L116_fn; c_wp_ext

/-- Mirror of `Python/qsbr.c:47-58` (`qsbr_allocate`). -/
def c_Python_qsbr_c_qsbr_allocate_L47_fn : CFunc :=
  { name := "qsbr_allocate"
    pyFile := "Python/qsbr.c"
    lineStart := 47
    lineEnd := 58
    params := ["shared"]
    body := (.seq (.assignLocal "qsbr" (.field (.var "shared") "freelist")) (.seq (.ifElse (.binop .eq (.var "qsbr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "shared") "freelist" (.field (.var "qsbr") "freelist_next")) (.seq (.assignField (.var "qsbr") "freelist_next" (.int 0)) (.seq (.assignField (.var "qsbr") "shared" (.var "shared")) (.seq (.assignField (.var "qsbr") "allocated" (.int 1)) (.ret (.var "qsbr")))))))) }

def c_Python_qsbr_c_qsbr_allocate_L47_spec : Prop :=
  ∀ (h : CHeap) (o_shared : Nat),
    (((evalBinOp .eq (h.fields o_shared "freelist") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c_qsbr_allocate_L47_fn [(CVal.ptr o_shared)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_shared "freelist") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c_qsbr_allocate_L47_fn [(CVal.ptr o_shared)] h = (h.fields o_shared "freelist")))

theorem c_Python_qsbr_c_qsbr_allocate_L47_thm : c_Python_qsbr_c_qsbr_allocate_L47_spec := by unfold c_Python_qsbr_c_qsbr_allocate_L47_spec c_Python_qsbr_c_qsbr_allocate_L47_fn; c_wp_ext

/-- Mirror of `Python/qsbr.c:161-172` (`_Py_qsbr_poll`). -/
def c_Python_qsbr_c__Py_qsbr_poll_L161_fn : CFunc :=
  { name := "_Py_qsbr_poll"
    pyFile := "Python/qsbr.c"
    lineStart := 161
    lineEnd := 172
    params := ["qsbr", "goal"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.call "_PyThreadState_GET" []) "state"))]) (.int 1))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.call "_PyThreadState_GET" []) "qsbr") (.var "qsbr"))])) (.seq (.ifElse (.call "_Py_qbsr_goal_reached" [(.var "qsbr"), (.var "goal")]) (.ret (.int 1)) .nop) (.seq (.callAssign "rd_seq" "qsbr_poll_scan" [(.field (.var "qsbr") "shared")]) (.ret (.binop .le (.binop .sub (.var "goal") (.var "rd_seq")) (.int 0))))))) }

def c_Python_qsbr_c__Py_qsbr_poll_L161_spec : Prop :=
  ∀ (h : CHeap) (o_qsbr : Nat) (a_goal : CVal),
    (((defaultCEnv "_Py_qbsr_goal_reached" [(CVal.ptr o_qsbr), a_goal] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "state"))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1).truthy = true → (callCFuncRet c_Python_qsbr_c__Py_qsbr_poll_L161_fn [(CVal.ptr o_qsbr), a_goal] h = (CVal.int 1))) ∧
    (((defaultCEnv "_Py_qbsr_goal_reached" [(CVal.ptr o_qsbr), a_goal] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "state"))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1).truthy = false → (callCFuncRet c_Python_qsbr_c__Py_qsbr_poll_L161_fn [(CVal.ptr o_qsbr), a_goal] h = (evalBinOp .le (evalBinOp .sub a_goal (defaultCEnv "qsbr_poll_scan" [((defaultCEnv "_Py_qbsr_goal_reached" [(CVal.ptr o_qsbr), a_goal] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "state"))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2.fields o_qsbr "shared")] (defaultCEnv "_Py_qbsr_goal_reached" [(CVal.ptr o_qsbr), a_goal] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "state"))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).1) (CVal.int 0))))

theorem c_Python_qsbr_c__Py_qsbr_poll_L161_thm : c_Python_qsbr_c__Py_qsbr_poll_L161_spec := by unfold c_Python_qsbr_c__Py_qsbr_poll_L161_spec c_Python_qsbr_c__Py_qsbr_poll_L161_fn; c_wp_ext

/-- Mirror of `Python/qsbr.c:264-272` (`_Py_qsbr_fini`). -/
def c_Python_qsbr_c__Py_qsbr_fini_L264_fn : CFunc :=
  { name := "_Py_qsbr_fini"
    pyFile := "Python/qsbr.c"
    lineStart := 264
    lineEnd := 272
    params := ["interp"]
    body := (.seq (.assignLocal "shared" (.unop .addr (.field (.var "interp") "qsbr"))) (.seq (.exprStmt (.call "PyMem_RawFree" [(.field (.var "shared") "array_raw")])) (.seq (.assignField (.var "shared") "array" (.int 0)) (.seq (.assignField (.var "shared") "array_raw" (.int 0)) (.seq (.assignField (.var "shared") "size" (.int 0)) (.assignField (.var "shared") "freelist" (.int 0))))))) }

def c_Python_qsbr_c__Py_qsbr_fini_L264_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_fini_L264_fn [(CVal.ptr o_interp)] h).fields = ((setFieldVal (setFieldVal (setFieldVal (setFieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "array" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "array_raw" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "size" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "freelist" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_fini_L264_fn [(CVal.ptr o_interp)] h).exc = ((setFieldVal (setFieldVal (setFieldVal (setFieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "array" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "array_raw" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "size" (CVal.int 0)) (evalUnOp .addr (h.fields o_interp "qsbr")) "freelist" (CVal.int 0))).exc

theorem c_Python_qsbr_c__Py_qsbr_fini_L264_thm : c_Python_qsbr_c__Py_qsbr_fini_L264_spec := by unfold c_Python_qsbr_c__Py_qsbr_fini_L264_spec c_Python_qsbr_c__Py_qsbr_fini_L264_fn; c_wp_ext

/-- Mirror of `Modules/_bz2module.c:131-177` (`catch_bz2_error`). -/
def c_Modules__bz2module_c_catch_bz2_error_L131_fn : CFunc :=
  { name := "catch_bz2_error"
    pyFile := "Modules/_bz2module.c"
    lineStart := 131
    lineEnd := 177
    params := ["bzerror"]
    body := (.switch (.var "bzerror") [(0, .nop)] (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OSError"), (.str "Unrecognized error from libbzip2: %d"), (.var "bzerror")])) (.ret (.int 1)))) }

def c_Modules__bz2module_c_catch_bz2_error_L131_spec : Prop :=
  ∀ (h : CHeap) (i_bzerror : Int),
    (i_bzerror = 0 → ((callCFuncHeap c_Modules__bz2module_c_catch_bz2_error_L131_fn [(CVal.int i_bzerror)] h) = h)) ∧
    ((i_bzerror == 0) = false → ((callCFuncHeap c_Modules__bz2module_c_catch_bz2_error_L131_fn [(CVal.int i_bzerror)] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c_catch_bz2_error_L131_fn [(CVal.int i_bzerror)] h = (CVal.int 1)))

theorem c_Modules__bz2module_c_catch_bz2_error_L131_thm : c_Modules__bz2module_c_catch_bz2_error_L131_spec := by unfold c_Modules__bz2module_c_catch_bz2_error_L131_spec c_Modules__bz2module_c_catch_bz2_error_L131_fn; c_wp_ext

/-- Mirror of `Modules/_bz2module.c:262-274` (`_bz2_BZ2Compressor_compress_impl`). -/
def c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn : CFunc :=
  { name := "_bz2_BZ2Compressor_compress_impl"
    pyFile := "Modules/_bz2module.c"
    lineStart := 262
    lineEnd := 274
    params := ["self", "data"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "flushed") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Compressor has been flushed")])) (.callAssign "result" "compress" [(.var "self"), (.field (.var "data") "buf"), (.field (.var "data") "len"), (.int 0)])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = true → ((callCFuncHeap c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = false → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (defaultCEnv "compress" [(CVal.ptr o_self), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "buf"), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "len"), (CVal.int 0)] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1))

theorem c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_thm : c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_spec := by unfold c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_spec c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn; c_wp_ext

/-- Mirror of `Modules/_bz2module.c:287-301` (`_bz2_BZ2Compressor_flush_impl`). -/
def c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn : CFunc :=
  { name := "_bz2_BZ2Compressor_flush_impl"
    pyFile := "Modules/_bz2module.c"
    lineStart := 287
    lineEnd := 301
    params := ["self"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "flushed") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Repeated call to flush()")])) (.seq (.assignField (.var "self") "flushed" (.int 1)) (.callAssign "result" "compress" [(.var "self"), (.int 0), (.int 0), (.int 2)]))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = true → ((callCFuncHeap c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = false → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn [(CVal.ptr o_self)] h = (defaultCEnv "compress" [(CVal.ptr o_self), (CVal.int 0), (CVal.int 0), (CVal.int 2)] ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.setField o_self "flushed" (CVal.int 1))).1))

theorem c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_thm : c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_spec := by unfold c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_spec c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn; c_wp_ext

/-- Mirror of `Modules/_bz2module.c:607-627` (`_bz2_BZ2Decompressor_decompress_impl`). -/
def c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn : CFunc :=
  { name := "_bz2_BZ2Decompressor_decompress_impl"
    pyFile := "Modules/_bz2module.c"
    lineStart := 607
    lineEnd := 627
    params := ["self", "data", "max_length"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "eof") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_EOFError"), (.str "End of stream already reached")])) (.ifElse (.field (.var "self") "bzerror") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Decompressor is unusable after a previous error")])) (.callAssign "result" "decompress" [(.var "self"), (.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "max_length")]))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat) (a_max_length : CVal),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "eof")).truthy = true → ((callCFuncHeap c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "eof")).truthy = false → (((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "bzerror")).truthy = true → ((callCFuncHeap c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "eof")).truthy = false → (((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "bzerror")).truthy = false → (callCFuncRet c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h = (defaultCEnv "decompress" [(CVal.ptr o_self), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "buf"), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "len"), a_max_length] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1))

theorem c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_thm : c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_spec := by unfold c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_spec c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/blob.c:22-32` (`close_blob`). -/
def c_Modules__sqlite_blob_c_close_blob_L22_fn : CFunc :=
  { name := "close_blob"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 22
    lineEnd := 32
    params := ["self"]
    body := (.ifElse (.field (.var "self") "blob") (.seq (.assignLocal "blob" (.field (.var "self") "blob")) (.seq (.assignField (.var "self") "blob" (.int 0)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_blob_close" [(.var "blob")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) .nop) }

def c_Modules__sqlite_blob_c_close_blob_L22_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "blob")).truthy = true → ((callCFuncHeap c_Modules__sqlite_blob_c_close_blob_L22_fn [(CVal.ptr o_self)] h).fields = ((defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] (h.setField o_self "blob" (CVal.int 0))).1] (defaultCEnv "sqlite3_blob_close" [(h.fields o_self "blob")] (defaultCEnv "PyEval_SaveThread" [] (h.setField o_self "blob" (CVal.int 0))).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_blob_c_close_blob_L22_fn [(CVal.ptr o_self)] h).exc = ((defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] (h.setField o_self "blob" (CVal.int 0))).1] (defaultCEnv "sqlite3_blob_close" [(h.fields o_self "blob")] (defaultCEnv "PyEval_SaveThread" [] (h.setField o_self "blob" (CVal.int 0))).2).2).2).exc)) ∧
    (((h.fields o_self "blob")).truthy = false → ((callCFuncHeap c_Modules__sqlite_blob_c_close_blob_L22_fn [(CVal.ptr o_self)] h) = h))

theorem c_Modules__sqlite_blob_c_close_blob_L22_thm : c_Modules__sqlite_blob_c_close_blob_L22_spec := by unfold c_Modules__sqlite_blob_c_close_blob_L22_spec c_Modules__sqlite_blob_c_close_blob_L22_fn; c_wp_ext

/-- Mirror of `Objects/fileobject.c:137-157` (`PyFile_WriteString`). -/
def c_Objects_fileobject_c_PyFile_WriteString_L137_fn : CFunc :=
  { name := "PyFile_WriteString"
    pyFile := "Objects/fileobject.c"
    lineStart := 137
    lineEnd := 157
    params := ["s", "f"]
    body := (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "null file for PyFile_WriteString")])) .nop) (.ret (.unop .neg (.int 1)))) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.seq (.callAssign "v" "PyUnicode_FromString" [(.var "s")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "err" "PyFile_WriteObject" [(.var "v"), (.var "f"), (.int 1)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.ret (.var "err")))))) (.ret (.unop .neg (.int 1))))) }

def c_Objects_fileobject_c_PyFile_WriteString_L137_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_f : CVal),
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] h).1)).truthy = true → ((callCFuncHeap c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h).exc.isSome = true ∧ callCFuncRet c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] h).1)).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] h).1)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_s] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] h).1)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_s] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h = (defaultCEnv "PyFile_WriteObject" [(defaultCEnv "PyUnicode_FromString" [a_s] (defaultCEnv "PyErr_Occurred" [] h).2).1, a_f, (CVal.int 1)] (defaultCEnv "PyUnicode_FromString" [a_s] (defaultCEnv "PyErr_Occurred" [] h).2).2).1)) ∧
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] h).1)).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteString_L137_fn [a_s, a_f] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_fileobject_c_PyFile_WriteString_L137_thm : c_Objects_fileobject_c_PyFile_WriteString_L137_spec := by unfold c_Objects_fileobject_c_PyFile_WriteString_L137_spec c_Objects_fileobject_c_PyFile_WriteString_L137_fn; c_wp_ext

/-- Mirror of `Objects/fileobject.c:481-498` (`PyFile_SetOpenCodeHook`). -/
def c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn : CFunc :=
  { name := "PyFile_SetOpenCodeHook"
    pyFile := "Objects/fileobject.c"
    lineStart := 481
    lineEnd := 498
    params := ["hook", "userData"]
    body := (.seq (.ifElse (.binop .and (.call "Py_IsInitialized" []) (.binop .lt (.call "PySys_Audit" [(.str "setopencodehook"), (.int 0)]) (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.var "_PyRuntime") "open_code_hook") (.seq (.ifElse (.call "Py_IsInitialized" []) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "failed to change existing open_code hook")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "_PyRuntime") "open_code_hook" (.var "hook")) (.seq (.assignField (.var "_PyRuntime") "open_code_userdata" (.var "userData")) (.ret (.int 0)))))) }

def c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_spec : Prop :=
  ∀ (h : CHeap) (a_hook : CVal) (a_userData : CVal),
    (((evalBinOp .and (defaultCEnv "Py_IsInitialized" [] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn [a_hook, a_userData] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (defaultCEnv "Py_IsInitialized" [] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).1 (CVal.int 0)))).truthy = false → ((fieldVal (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).2 CVal.null "open_code_hook")).truthy = true → ((defaultCEnv "Py_IsInitialized" [] (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).2).1).truthy = true → ((callCFuncHeap c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn [a_hook, a_userData] h).exc.isSome = true ∧ callCFuncRet c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn [a_hook, a_userData] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (defaultCEnv "Py_IsInitialized" [] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).1 (CVal.int 0)))).truthy = false → ((fieldVal (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).2 CVal.null "open_code_hook")).truthy = true → ((defaultCEnv "Py_IsInitialized" [] (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).2).1).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn [a_hook, a_userData] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (defaultCEnv "Py_IsInitialized" [] h).1 (evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).1 (CVal.int 0)))).truthy = false → ((fieldVal (defaultCEnv "PySys_Audit" [(CVal.str "setopencodehook"), (CVal.int 0)] (defaultCEnv "Py_IsInitialized" [] h).2).2 CVal.null "open_code_hook")).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn [a_hook, a_userData] h = (CVal.int 0)))

theorem c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_thm : c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_spec := by unfold c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_spec c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn; c_wp_ext

/-- Mirror of `Objects/fileobject.c:540-548` (`_PyFile_Flush`). -/
def c_Objects_fileobject_c__PyFile_Flush_L540_fn : CFunc :=
  { name := "_PyFile_Flush"
    pyFile := "Objects/fileobject.c"
    lineStart := 540
    lineEnd := 548
    params := ["file"]
    body := (.seq (.callAssign "tmp" "PyObject_CallMethodNoArgs" [(.var "file"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base"))]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.int 0))))) }

def c_Objects_fileobject_c__PyFile_Flush_L540_spec : Prop :=
  ∀ (h : CHeap) (a_file : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c__PyFile_Flush_L540_fn [a_file] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_fileobject_c__PyFile_Flush_L540_fn [a_file] h = (CVal.int 0)))

theorem c_Objects_fileobject_c__PyFile_Flush_L540_thm : c_Objects_fileobject_c__PyFile_Flush_L540_spec := by unfold c_Objects_fileobject_c__PyFile_Flush_L540_spec c_Objects_fileobject_c__PyFile_Flush_L540_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-zstd-compressor-c-zstd-contentsize-converter-L63"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["zstd_contentsize_converter"]
    statement := "zstd_contentsize_converter satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_zstd/compressor.c:63-96"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_spec
    thm := some ``c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-set-c-level-L101"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_set_c_level"]
    statement := "_zstd_set_c_level satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_zstd/compressor.c:101-127"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_set_c_level_L101_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_set_c_level_L101_thm },
  { id := "c-wp-Objects-genobject-c-gen-try-set-frame-state-L42"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_try_set_frame_state"]
    statement := "gen_try_set_frame_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genobject.c:42-51"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_try_set_frame_state_L42_spec
    thm := some ``c_Objects_genobject_c_gen_try_set_frame_state_L42_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-FetchStopIterationValue-L811"
    pyFile := "Objects/genobject.c"
    pyFns := ["_PyGen_FetchStopIterationValue"]
    statement := "_PyGen_FetchStopIterationValue satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/genobject.c:811-826"
    status := .proven
    prop := ``c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_spec
    thm := some ``c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_thm },
  { id := "c-wp-Objects-genobject-c-PyAsyncGen-New-L1895"
    pyFile := "Objects/genobject.c"
    pyFns := ["PyAsyncGen_New"]
    statement := "PyAsyncGen_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genobject.c:1895-1909"
    status := .proven
    prop := ``c_Objects_genobject_c_PyAsyncGen_New_L1895_spec
    thm := some ``c_Objects_genobject_c_PyAsyncGen_New_L1895_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-formatteriter-next-L997"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["formatteriter_next"]
    statement := "formatteriter_next satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:997-1060"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_formatteriter_next_L997_thm },
  { id := "c-wp-Python-jit-unwind-c-PyJitUnwind-EhFrameSize-L247"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["_PyJitUnwind_EhFrameSize"]
    statement := "_PyJitUnwind_EhFrameSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit_unwind.c:247-263"
    status := .proven
    prop := ``c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_spec
    thm := some ``c_Python_jit_unwind_c__PyJitUnwind_EhFrameSize_L247_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-vectorcall-FASTCALL-KEYWORDS-METHOD-L471"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD"]
    statement := "cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:471-484"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_spec
    thm := some ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_METHOD_L471_thm },
  { id := "c-wp-Objects-unicode-writer-c-PyUnicodeWriter-PrepareKindInternal-L238"
    pyFile := "Objects/unicode_writer.c"
    pyFns := ["_PyUnicodeWriter_PrepareKindInternal"]
    statement := "_PyUnicodeWriter_PrepareKindInternal satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unicode_writer.c:238-256"
    status := .proven
    prop := ``c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_spec
    thm := some ``c_Objects_unicode_writer_c__PyUnicodeWriter_PrepareKindInternal_L238_thm },
  { id := "c-wp-Python-importdl-c-Py-ext-module-loader-info-init-for-core-L179"
    pyFile := "Python/importdl.c"
    pyFns := ["_Py_ext_module_loader_info_init_for_core"]
    statement := "_Py_ext_module_loader_info_init_for_core satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/importdl.c:179-188"
    status := .proven
    prop := ``c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_spec
    thm := some ``c_Python_importdl_c__Py_ext_module_loader_info_init_for_core_L179_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-get-module-state-by-cursor-L62"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["get_module_state_by_cursor"]
    statement := "get_module_state_by_cursor satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:62-68"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_spec
    thm := some ``c_Modules__sqlite_cursor_c_get_module_state_by_cursor_L62_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-sqlite3-Cursor-arraysize-set-impl-L1379"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["_sqlite3_Cursor_arraysize_set_impl"]
    statement := "_sqlite3_Cursor_arraysize_set_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:1379-1388"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_spec
    thm := some ``c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_set_impl_L1379_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-blake2b-compute-digest-L844"
    pyFile := "Modules/blake2module.c"
    pyFns := ["blake2_blake2b_compute_digest"]
    statement := "blake2_blake2b_compute_digest satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/blake2module.c:844-864"
    status := .proven
    prop := ``c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_spec
    thm := some ``c_Modules_blake2module_c_blake2_blake2b_compute_digest_L844_thm },
  { id := "c-wp-Modules-blake2module-c-hacl-get-blake2-info-L927"
    pyFile := "Modules/blake2module.c"
    pyFns := ["hacl_get_blake2_info"]
    statement := "hacl_get_blake2_info satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/blake2module.c:927-945"
    status := .proven
    prop := ``c_Modules_blake2module_c_hacl_get_blake2_info_L927_spec
    thm := some ``c_Modules_blake2module_c_hacl_get_blake2_info_L927_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-date-strftime-impl-L3664"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_date_strftime_impl"]
    statement := "datetime_date_strftime_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_datetimemodule.c:3664-3679"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_date_strftime_impl_L3664_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-time-strftime-impl-L4976"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_time_strftime_impl"]
    statement := "datetime_time_strftime_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_datetimemodule.c:4976-4999"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_time_strftime_impl_L4976_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-FromNativeBytes-L1467"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_FromNativeBytes"]
    statement := "PyLong_FromNativeBytes satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:1467-1485"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_spec
    thm := some ``c_Objects_longobject_c_PyLong_FromNativeBytes_L1467_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-new-type-comment-L900"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_new_type_comment"]
    statement := "_PyPegen_new_type_comment satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/action_helpers.c:900-911"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_new_type_comment_L900_thm },
  { id := "c-wp-Python-jit-publish-c-jit-register-perf-code-L18"
    pyFile := "Python/jit_publish.c"
    pyFns := ["jit_register_perf_code"]
    statement := "jit_register_perf_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit_publish.c:18-34"
    status := .proven
    prop := ``c_Python_jit_publish_c_jit_register_perf_code_L18_spec
    thm := some ``c_Python_jit_publish_c_jit_register_perf_code_L18_thm },
  { id := "c-wp-Python-jit-publish-c-jit-register-gdb-code-L38"
    pyFile := "Python/jit_publish.c"
    pyFns := ["jit_register_gdb_code"]
    statement := "jit_register_gdb_code satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit_publish.c:38-44"
    status := .proven
    prop := ``c_Python_jit_publish_c_jit_register_gdb_code_L38_spec
    thm := some ``c_Python_jit_publish_c_jit_register_gdb_code_L38_thm },
  { id := "c-wp-Python-jit-publish-c-jit-unregister-gdb-code-L47"
    pyFile := "Python/jit_publish.c"
    pyFns := ["jit_unregister_gdb_code"]
    statement := "jit_unregister_gdb_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit_publish.c:47-53"
    status := .proven
    prop := ``c_Python_jit_publish_c_jit_unregister_gdb_code_L47_spec
    thm := some ``c_Python_jit_publish_c_jit_unregister_gdb_code_L47_thm },
  { id := "c-wp-Python-jit-publish-c-jit-register-gnu-backtrace-code-L58"
    pyFile := "Python/jit_publish.c"
    pyFns := ["jit_register_gnu_backtrace_code"]
    statement := "jit_register_gnu_backtrace_code satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit_publish.c:58-63"
    status := .proven
    prop := ``c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_spec
    thm := some ``c_Python_jit_publish_c_jit_register_gnu_backtrace_code_L58_thm },
  { id := "c-wp-Python-jit-publish-c-jit-unregister-gnu-backtrace-code-L66"
    pyFile := "Python/jit_publish.c"
    pyFns := ["jit_unregister_gnu_backtrace_code"]
    statement := "jit_unregister_gnu_backtrace_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit_publish.c:66-73"
    status := .proven
    prop := ``c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_spec
    thm := some ``c_Python_jit_publish_c_jit_unregister_gnu_backtrace_code_L66_thm },
  { id := "c-wp-Python-jit-publish-c-PyJit-UnregisterCode-L116"
    pyFile := "Python/jit_publish.c"
    pyFns := ["_PyJit_UnregisterCode"]
    statement := "_PyJit_UnregisterCode satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit_publish.c:116-135"
    status := .proven
    prop := ``c_Python_jit_publish_c__PyJit_UnregisterCode_L116_spec
    thm := some ``c_Python_jit_publish_c__PyJit_UnregisterCode_L116_thm },
  { id := "c-wp-Python-qsbr-c-qsbr-allocate-L47"
    pyFile := "Python/qsbr.c"
    pyFns := ["qsbr_allocate"]
    statement := "qsbr_allocate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/qsbr.c:47-58"
    status := .proven
    prop := ``c_Python_qsbr_c_qsbr_allocate_L47_spec
    thm := some ``c_Python_qsbr_c_qsbr_allocate_L47_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-poll-L161"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_poll"]
    statement := "_Py_qsbr_poll satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/qsbr.c:161-172"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_poll_L161_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_poll_L161_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-fini-L264"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_fini"]
    statement := "_Py_qsbr_fini satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/qsbr.c:264-272"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_fini_L264_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_fini_L264_thm },
  { id := "c-wp-Modules-bz2module-c-catch-bz2-error-L131"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["catch_bz2_error"]
    statement := "catch_bz2_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_bz2module.c:131-177"
    status := .proven
    prop := ``c_Modules__bz2module_c_catch_bz2_error_L131_spec
    thm := some ``c_Modules__bz2module_c_catch_bz2_error_L131_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-BZ2Compressor-compress-impl-L262"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_BZ2Compressor_compress_impl"]
    statement := "_bz2_BZ2Compressor_compress_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_bz2module.c:262-274"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_spec
    thm := some ``c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-BZ2Compressor-flush-impl-L287"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_BZ2Compressor_flush_impl"]
    statement := "_bz2_BZ2Compressor_flush_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_bz2module.c:287-301"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_spec
    thm := some ``c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-BZ2Decompressor-decompress-impl-L607"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_BZ2Decompressor_decompress_impl"]
    statement := "_bz2_BZ2Decompressor_decompress_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_bz2module.c:607-627"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_spec
    thm := some ``c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_thm },
  { id := "c-wp-Modules-sqlite-blob-c-close-blob-L22"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["close_blob"]
    statement := "close_blob satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:22-32"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_close_blob_L22_spec
    thm := some ``c_Modules__sqlite_blob_c_close_blob_L22_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-WriteString-L137"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_WriteString"]
    statement := "PyFile_WriteString satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/fileobject.c:137-157"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_WriteString_L137_spec
    thm := some ``c_Objects_fileobject_c_PyFile_WriteString_L137_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-SetOpenCodeHook-L481"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_SetOpenCodeHook"]
    statement := "PyFile_SetOpenCodeHook satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/fileobject.c:481-498"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_spec
    thm := some ``c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-Flush-L540"
    pyFile := "Objects/fileobject.c"
    pyFns := ["_PyFile_Flush"]
    statement := "_PyFile_Flush satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/fileobject.c:540-548"
    status := .proven
    prop := ``c_Objects_fileobject_c__PyFile_Flush_L540_spec
    thm := some ``c_Objects_fileobject_c__PyFile_Flush_L540_thm }
]

end PyLean.CWP.CWave22c
