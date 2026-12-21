import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave16e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/unicodeobject.c:12268-12272` (`unicode_join`). -/
def c_Objects_unicodeobject_c_unicode_join_L12268_fn : CFunc :=
  { name := "unicode_join"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12268
    lineEnd := 12272
    params := ["self", "iterable"]
    body := (.ret (.call "PyUnicode_Join" [(.var "self"), (.var "iterable")])) }

def c_Objects_unicodeobject_c_unicode_join_L12268_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_iterable : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_join_L12268_fn [a_self, a_iterable] h = (defaultCEnv "PyUnicode_Join" [a_self, a_iterable] h).1

theorem c_Objects_unicodeobject_c_unicode_join_L12268_thm : c_Objects_unicodeobject_c_unicode_join_L12268_spec := by unfold c_Objects_unicodeobject_c_unicode_join_L12268_spec c_Objects_unicodeobject_c_unicode_join_L12268_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:12275-12278` (`unicode_length`). -/
def c_Objects_unicodeobject_c_unicode_length_L12275_fn : CFunc :=
  { name := "unicode_length"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12275
    lineEnd := 12278
    params := ["self"]
    body := (.ret (.call "PyUnicode_GET_LENGTH" [(.var "self")])) }

def c_Objects_unicodeobject_c_unicode_length_L12275_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_length_L12275_fn [a_self] h = (defaultCEnv "PyUnicode_GET_LENGTH" [a_self] h).1

theorem c_Objects_unicodeobject_c_unicode_length_L12275_thm : c_Objects_unicodeobject_c_unicode_length_L12275_spec := by unfold c_Objects_unicodeobject_c_unicode_length_L12275_spec c_Objects_unicodeobject_c_unicode_length_L12275_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:12643-12648` (`unicode_replace_impl`). -/
def c_Objects_unicodeobject_c_unicode_replace_impl_L12643_fn : CFunc :=
  { name := "unicode_replace_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12643
    lineEnd := 12648
    params := ["self", "old", "new", "count"]
    body := (.ret (.call "replace" [(.var "self"), (.var "old"), (.var "new"), (.var "count")])) }

def c_Objects_unicodeobject_c_unicode_replace_impl_L12643_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_old : CVal) (a_new : CVal) (a_count : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_replace_impl_L12643_fn [a_self, a_old, a_new, a_count] h = (defaultCEnv "replace" [a_self, a_old, a_new, a_count] h).1

theorem c_Objects_unicodeobject_c_unicode_replace_impl_L12643_thm : c_Objects_unicodeobject_c_unicode_replace_impl_L12643_spec := by unfold c_Objects_unicodeobject_c_unicode_replace_impl_L12643_spec c_Objects_unicodeobject_c_unicode_replace_impl_L12643_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:12808-12817` (`unicode_rfind_impl`). -/
def c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_fn : CFunc :=
  { name := "unicode_rfind_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12808
    lineEnd := 12817
    params := ["str", "substr", "start", "end"]
    body := (.seq (.callAssign "result" "any_find_slice" [(.var "str"), (.var "substr"), (.var "start"), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "result")))) }

def c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_fn [a_str, a_substr, a_start, a_end] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1))

theorem c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_thm : c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_spec := by unfold c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_spec c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:12830-12842` (`unicode_rindex_impl`). -/
def c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn : CFunc :=
  { name := "unicode_rindex_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12830
    lineEnd := 12842
    params := ["str", "substr", "start", "end"]
    body := (.seq (.callAssign "result" "any_find_slice" [(.var "str"), (.var "substr"), (.var "start"), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "substring not found")])) (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.var "result")))) }

def c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn [a_str, a_substr, a_start, a_end] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn [a_str, a_substr, a_start, a_end] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (evalUnOp .neg (CVal.int 1))] h).1))

theorem c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_thm : c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_spec := by unfold c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_spec c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:12868-12874` (`PyUnicode_Split`). -/
def c_Objects_unicodeobject_c_PyUnicode_Split_L12868_fn : CFunc :=
  { name := "PyUnicode_Split"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12868
    lineEnd := 12874
    params := ["s", "sep", "maxsplit"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "s")]) (.int 0)) (.binop .and (.binop .ne (.var "sep") (.int 0)) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "sep")]) (.int 0)))) (.ret (.int 0)) .nop) (.ret (.call "split" [(.var "s"), (.var "sep"), (.var "maxsplit")]))) }

def c_Objects_unicodeobject_c_PyUnicode_Split_L12868_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_sep : CVal) (a_maxsplit : CVal),
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).1 (CVal.int 0)) (evalBinOp .and (evalBinOp .ne a_sep (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Split_L12868_fn [a_s, a_sep, a_maxsplit] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).1 (CVal.int 0)) (evalBinOp .and (evalBinOp .ne a_sep (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Split_L12868_fn [a_s, a_sep, a_maxsplit] h = (defaultCEnv "split" [a_s, a_sep, a_maxsplit] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Split_L12868_thm : c_Objects_unicodeobject_c_PyUnicode_Split_L12868_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Split_L12868_spec c_Objects_unicodeobject_c_PyUnicode_Split_L12868_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13063-13069` (`PyUnicode_RSplit`). -/
def c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_fn : CFunc :=
  { name := "PyUnicode_RSplit"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13063
    lineEnd := 13069
    params := ["s", "sep", "maxsplit"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "s")]) (.int 0)) (.binop .and (.binop .ne (.var "sep") (.int 0)) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "sep")]) (.int 0)))) (.ret (.int 0)) .nop) (.ret (.call "rsplit" [(.var "s"), (.var "sep"), (.var "maxsplit")]))) }

def c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_sep : CVal) (a_maxsplit : CVal),
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).1 (CVal.int 0)) (evalBinOp .and (evalBinOp .ne a_sep (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_fn [a_s, a_sep, a_maxsplit] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).1 (CVal.int 0)) (evalBinOp .and (evalBinOp .ne a_sep (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_fn [a_s, a_sep, a_maxsplit] h = (defaultCEnv "rsplit" [a_s, a_sep, a_maxsplit] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_sep] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_s] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_thm : c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_spec c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13108-13112` (`unicode_splitlines_impl`). -/
def c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_fn : CFunc :=
  { name := "unicode_splitlines_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13108
    lineEnd := 13112
    params := ["self", "keepends"]
    body := (.ret (.call "PyUnicode_Splitlines" [(.var "self"), (.var "keepends")])) }

def c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_keepends : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_fn [a_self, a_keepends] h = (defaultCEnv "PyUnicode_Splitlines" [a_self, a_keepends] h).1

theorem c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_thm : c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_spec := by unfold c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_spec c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13115-13118` (`unicode_str`). -/
def c_Objects_unicodeobject_c_unicode_str_L13115_fn : CFunc :=
  { name := "unicode_str"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13115
    lineEnd := 13118
    params := ["self"]
    body := (.ret (.call "unicode_result_unchanged" [(.var "self")])) }

def c_Objects_unicodeobject_c_unicode_str_L13115_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_str_L13115_fn [a_self] h = (defaultCEnv "unicode_result_unchanged" [a_self] h).1

theorem c_Objects_unicodeobject_c_unicode_str_L13115_thm : c_Objects_unicodeobject_c_unicode_str_L13115_spec := by unfold c_Objects_unicodeobject_c_unicode_str_L13115_spec c_Objects_unicodeobject_c_unicode_str_L13115_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13557-13563` (`unicode_getnewargs`). -/
def c_Objects_unicodeobject_c_unicode_getnewargs_L13557_fn : CFunc :=
  { name := "unicode_getnewargs"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13557
    lineEnd := 13563
    params := ["v", "_unused_ignored"]
    body := (.seq (.callAssign "copy" "_PyUnicode_Copy" [(.var "v")]) (.seq (.ifElse (.unop .not (.var "copy")) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "(N)"), (.var "copy")])))) }

def c_Objects_unicodeobject_c_unicode_getnewargs_L13557_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a__unused_ignored : CVal),
    (((evalUnOp .not (defaultCEnv "_PyUnicode_Copy" [a_v] h).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_getnewargs_L13557_fn [a_v, a__unused_ignored] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyUnicode_Copy" [a_v] h).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_getnewargs_L13557_fn [a_v, a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(CVal.str "(N)"), (defaultCEnv "_PyUnicode_Copy" [a_v] h).1] (defaultCEnv "_PyUnicode_Copy" [a_v] h).2).1))

theorem c_Objects_unicodeobject_c_unicode_getnewargs_L13557_thm : c_Objects_unicodeobject_c_unicode_getnewargs_L13557_spec := by unfold c_Objects_unicodeobject_c_unicode_getnewargs_L13557_spec c_Objects_unicodeobject_c_unicode_getnewargs_L13557_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13778-13783` (`unicode_mod`). -/
def c_Objects_unicodeobject_c_unicode_mod_L13778_fn : CFunc :=
  { name := "unicode_mod"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13778
    lineEnd := 13783
    params := ["v", "w"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.ret (.call "PyUnicode_Format" [(.var "v"), (.var "w")]))) }

def c_Objects_unicodeobject_c_unicode_mod_L13778_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_mod_L13778_fn [a_v, a_w] h = (evalUnOp .addr CVal.null))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_mod_L13778_fn [a_v, a_w] h = (defaultCEnv "PyUnicode_Format" [a_v, a_w] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1))

theorem c_Objects_unicodeobject_c_unicode_mod_L13778_thm : c_Objects_unicodeobject_c_unicode_mod_L13778_spec := by unfold c_Objects_unicodeobject_c_unicode_mod_L13778_spec c_Objects_unicodeobject_c_unicode_mod_L13778_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:13916-13925` (`arg_as_utf8`). -/
def c_Objects_unicodeobject_c_arg_as_utf8_L13916_fn : CFunc :=
  { name := "arg_as_utf8"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13916
    lineEnd := 13925
    params := ["obj", "name"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "str() argument '%s' must be str, not %T"), (.var "name"), (.var "obj")])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicode_AsUTF8NoNUL" [(.var "obj")]))) }

def c_Objects_unicodeobject_c_arg_as_utf8_L13916_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_arg_as_utf8_L13916_fn [a_obj, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_arg_as_utf8_L13916_fn [a_obj, a_name] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_arg_as_utf8_L13916_fn [a_obj, a_name] h = (defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_obj] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).1))

theorem c_Objects_unicodeobject_c_arg_as_utf8_L13916_thm : c_Objects_unicodeobject_c_arg_as_utf8_L13916_spec := by unfold c_Objects_unicodeobject_c_arg_as_utf8_L13916_spec c_Objects_unicodeobject_c_arg_as_utf8_L13916_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:14478-14482` (`_PyUnicode_InternInPlace`). -/
def c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_fn : CFunc :=
  { name := "_PyUnicode_InternInPlace"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 14478
    lineEnd := 14482
    params := ["interp", "p"]
    body := (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.var "p")])) (.ret .void)) }

def c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_p : CVal),
    callCFuncRet c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_fn [a_interp, a_p] h = CVal.void

theorem c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_thm : c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_spec c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_fn; c_wp

/-- Mirror of `Python/Python-ast.c:18518-18525` (`PyAST_Check`). -/
def c_Python_Python_ast_c_PyAST_Check_L18518_fn : CFunc :=
  { name := "PyAST_Check"
    pyFile := "Python/Python-ast.c"
    lineStart := 18518
    lineEnd := 18525
    params := ["obj"]
    body := (.seq (.callAssign "state" "get_ast_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyObject_IsInstance" [(.var "obj"), (.field (.var "state") "AST_type")])))) }

def c_Python_Python_ast_c_PyAST_Check_L18518_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_Check_L18518_fn [a_obj] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_PyAST_Check_L18518_fn [a_obj] h = (defaultCEnv "PyObject_IsInstance" [a_obj, (match (defaultCEnv "get_ast_state" [] h).1 with | CVal.ptr o => ((defaultCEnv "get_ast_state" [] h).2.fields o "AST_type", (defaultCEnv "get_ast_state" [] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "AST_type") [(defaultCEnv "get_ast_state" [] h).1], (defaultCEnv "get_ast_state" [] h).2)).1] (defaultCEnv "get_ast_state" [] h).2).1))

theorem c_Python_Python_ast_c_PyAST_Check_L18518_thm : c_Python_Python_ast_c_PyAST_Check_L18518_spec := by unfold c_Python_Python_ast_c_PyAST_Check_L18518_spec c_Python_Python_ast_c_PyAST_Check_L18518_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:14807-14820` (`encode_wstr_utf8`). -/
def c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn : CFunc :=
  { name := "encode_wstr_utf8"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 14807
    lineEnd := 14820
    params := ["wstr", "str", "name"]
    body := (.seq (.callAssign "res" "_Py_EncodeUTF8Ex" [(.var "wstr"), (.var "str"), (.int 0), (.int 0), (.int 1), (.var "_Py_ERROR_STRICT")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 2))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "cannot encode %s"), (.var "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_spec : Prop :=
  ∀ (h : CHeap) (a_wstr : CVal) (a_str : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_EncodeUTF8Ex" [a_wstr, a_str, (CVal.int 0), (CVal.int 0), (CVal.int 1), CVal.null] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn [a_wstr, a_str, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn [a_wstr, a_str, a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_EncodeUTF8Ex" [a_wstr, a_str, (CVal.int 0), (CVal.int 0), (CVal.int 1), CVal.null] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_EncodeUTF8Ex" [a_wstr, a_str, (CVal.int 0), (CVal.int 0), (CVal.int 1), CVal.null] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn [a_wstr, a_str, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn [a_wstr, a_str, a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_EncodeUTF8Ex" [a_wstr, a_str, (CVal.int 0), (CVal.int 0), (CVal.int 1), CVal.null] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_EncodeUTF8Ex" [a_wstr, a_str, (CVal.int 0), (CVal.int 0), (CVal.int 1), CVal.null] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn [a_wstr, a_str, a_name] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_thm : c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_spec := by unfold c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_spec c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:15089-15096` (`PyUnicode_KIND`). -/
def c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn : CFunc :=
  { name := "PyUnicode_KIND"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 15089
    lineEnd := 15096
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect str, got %T"), (.var "op")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.field (.field (.var "op") "state") "kind"))) }

def c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).1)).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn [(CVal.ptr o_op)] h).fields = ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn [(CVal.ptr o_op)] h).exc = ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2).exc))

theorem c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_thm : c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_spec c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:15099-15106` (`PyUnicode_DATA`). -/
def c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_fn : CFunc :=
  { name := "PyUnicode_DATA"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 15099
    lineEnd := 15106
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect str, got %T"), (.var "op")])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicode_DATA" [(.var "op")]))) }

def c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_fn [a_op] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_fn [a_op] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_fn [a_op] h = (defaultCEnv "_PyUnicode_DATA" [a_op] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_thm : c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_spec c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_fn; c_wp

/-- Mirror of `Python/Python-ast.c:5912-5915` (`ast_repr`). -/
def c_Python_Python_ast_c_ast_repr_L5912_fn : CFunc :=
  { name := "ast_repr"
    pyFile := "Python/Python-ast.c"
    lineStart := 5912
    lineEnd := 5915
    params := ["self"]
    body := (.ret (.call "ast_repr_max_depth" [(.var "self"), (.int 3)])) }

def c_Python_Python_ast_c_ast_repr_L5912_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_Python_ast_c_ast_repr_L5912_fn [a_self] h = (defaultCEnv "ast_repr_max_depth" [a_self, (CVal.int 3)] h).1

theorem c_Python_Python_ast_c_ast_repr_L5912_thm : c_Python_Python_ast_c_ast_repr_L5912_spec := by unfold c_Python_Python_ast_c_ast_repr_L5912_spec c_Python_Python_ast_c_ast_repr_L5912_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6010-6017` (`ast2obj_object`). -/
def c_Python_Python_ast_c_ast2obj_object_L6010_fn : CFunc :=
  { name := "ast2obj_object"
    pyFile := "Python/Python-ast.c"
    lineStart := 6010
    lineEnd := 6017
    params := ["_unused_state", "o"]
    body := (.seq (.assignLocal "op" (.var "o")) (.seq (.ifElse (.unop .not (.var "op")) (.assignLocal "op" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "op")])))) }

def c_Python_Python_ast_c_ast2obj_object_L6010_spec : Prop :=
  ∀ (h : CHeap) (a__unused_state : CVal) (o_o : Nat),
    (((evalUnOp .not (CVal.ptr o_o))).truthy = true → (callCFuncRet c_Python_Python_ast_c_ast2obj_object_L6010_fn [a__unused_state, (CVal.ptr o_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).1)) ∧
    (((evalUnOp .not (CVal.ptr o_o))).truthy = false → (callCFuncRet c_Python_Python_ast_c_ast2obj_object_L6010_fn [a__unused_state, (CVal.ptr o_o)] h = (CVal.ptr o_o)))

theorem c_Python_Python_ast_c_ast2obj_object_L6010_thm : c_Python_Python_ast_c_ast2obj_object_L6010_spec := by unfold c_Python_Python_ast_c_ast2obj_object_L6010_spec c_Python_Python_ast_c_ast2obj_object_L6010_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6022-6025` (`ast2obj_int`). -/
def c_Python_Python_ast_c_ast2obj_int_L6022_fn : CFunc :=
  { name := "ast2obj_int"
    pyFile := "Python/Python-ast.c"
    lineStart := 6022
    lineEnd := 6025
    params := ["_unused_state", "b"]
    body := (.ret (.call "PyLong_FromLong" [(.var "b")])) }

def c_Python_Python_ast_c_ast2obj_int_L6022_spec : Prop :=
  ∀ (h : CHeap) (a__unused_state : CVal) (i_b : Int),
    callCFuncRet c_Python_Python_ast_c_ast2obj_int_L6022_fn [a__unused_state, (CVal.int i_b)] h = (defaultCEnv "PyLong_FromLong" [(CVal.int i_b)] h).1

theorem c_Python_Python_ast_c_ast2obj_int_L6022_thm : c_Python_Python_ast_c_ast2obj_int_L6022_spec := by unfold c_Python_Python_ast_c_ast2obj_int_L6022_spec c_Python_Python_ast_c_ast2obj_int_L6022_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6029-6044` (`obj2ast_object`). -/
def c_Python_Python_ast_c_obj2ast_object_L6029_fn : CFunc :=
  { name := "obj2ast_object"
    pyFile := "Python/Python-ast.c"
    lineStart := 6029
    lineEnd := 6044
    params := ["_unused_state", "obj", "out", "arena"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "obj" (.int 0)) .nop) (.seq (.ifElse (.var "obj") (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.var "arena"), (.var "obj")]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_Py_NewRef" [(.var "obj")]))) (.exprStmt (.int 0))) (.ret (.int 0)))) }

def c_Python_Python_ast_c_obj2ast_object_L6029_spec : Prop :=
  ∀ (h : CHeap) (a__unused_state : CVal) (o_obj : Nat) (a_out : CVal) (a_arena : CVal),
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((CVal.int 0)).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((CVal.int 0)).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((CVal.ptr o_obj)).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.ptr o_obj)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((CVal.ptr o_obj)).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.ptr o_obj)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((CVal.ptr o_obj)).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_object_L6029_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0)))

theorem c_Python_Python_ast_c_obj2ast_object_L6029_thm : c_Python_Python_ast_c_obj2ast_object_L6029_spec := by unfold c_Python_Python_ast_c_obj2ast_object_L6029_spec c_Python_Python_ast_c_obj2ast_object_L6029_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6046-6054` (`obj2ast_constant`). -/
def c_Python_Python_ast_c_obj2ast_constant_L6046_fn : CFunc :=
  { name := "obj2ast_constant"
    pyFile := "Python/Python-ast.c"
    lineStart := 6046
    lineEnd := 6054
    params := ["_unused_state", "obj", "out", "arena"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.var "arena"), (.var "obj")]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_NewRef" [(.var "obj")])) (.ret (.int 0)))) }

def c_Python_Python_ast_c_obj2ast_constant_L6046_spec : Prop :=
  ∀ (h : CHeap) (a__unused_state : CVal) (o_obj : Nat) (a_out : CVal) (a_arena : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.ptr o_obj)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_constant_L6046_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyArena_AddPyObject" [a_arena, (CVal.ptr o_obj)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_constant_L6046_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0)))

theorem c_Python_Python_ast_c_obj2ast_constant_L6046_thm : c_Python_Python_ast_c_obj2ast_constant_L6046_spec := by unfold c_Python_Python_ast_c_obj2ast_constant_L6046_spec c_Python_Python_ast_c_obj2ast_constant_L6046_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6056-6063` (`obj2ast_identifier`). -/
def c_Python_Python_ast_c_obj2ast_identifier_L6056_fn : CFunc :=
  { name := "obj2ast_identifier"
    pyFile := "Python/Python-ast.c"
    lineStart := 6056
    lineEnd := 6063
    params := ["state", "obj", "out", "arena"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyUnicode_Type"))])) (.binop .ne (.var "obj") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "AST identifier must be of type str")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "obj2ast_object" [(.var "state"), (.var "obj"), (.var "out"), (.var "arena")]))) }

def c_Python_Python_ast_c_obj2ast_identifier_L6056_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_obj : Nat) (a_out : CVal) (a_arena : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1) (evalBinOp .ne (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((callCFuncHeap c_Python_Python_ast_c_obj2ast_identifier_L6056_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h).exc.isSome = true ∧ callCFuncRet c_Python_Python_ast_c_obj2ast_identifier_L6056_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1) (evalBinOp .ne (CVal.ptr o_obj) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_identifier_L6056_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h = (defaultCEnv "obj2ast_object" [a_state, (CVal.ptr o_obj), a_out, a_arena] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2).1))

theorem c_Python_Python_ast_c_obj2ast_identifier_L6056_thm : c_Python_Python_ast_c_obj2ast_identifier_L6056_spec := by unfold c_Python_Python_ast_c_obj2ast_identifier_L6056_spec c_Python_Python_ast_c_obj2ast_identifier_L6056_fn; c_wp

/-- Mirror of `Python/Python-ast.c:6065-6072` (`obj2ast_string`). -/
def c_Python_Python_ast_c_obj2ast_string_L6065_fn : CFunc :=
  { name := "obj2ast_string"
    pyFile := "Python/Python-ast.c"
    lineStart := 6065
    lineEnd := 6072
    params := ["state", "obj", "out", "arena"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyUnicode_Type"))])) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyBytes_Type"))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "AST string must be of type str")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "obj2ast_object" [(.var "state"), (.var "obj"), (.var "out"), (.var "arena")]))) }

def c_Python_Python_ast_c_obj2ast_string_L6065_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_obj : Nat) (a_out : CVal) (a_arena : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1) (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2).1))).truthy = true → ((callCFuncHeap c_Python_Python_ast_c_obj2ast_string_L6065_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h).exc.isSome = true ∧ callCFuncRet c_Python_Python_ast_c_obj2ast_string_L6065_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1) (evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2).1))).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_string_L6065_fn [a_state, (CVal.ptr o_obj), a_out, a_arena] h = (defaultCEnv "obj2ast_object" [a_state, (CVal.ptr o_obj), a_out, a_arena] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Python_Python_ast_c_obj2ast_string_L6065_thm : c_Python_Python_ast_c_obj2ast_string_L6065_spec := by unfold c_Python_Python_ast_c_obj2ast_string_L6065_spec c_Python_Python_ast_c_obj2ast_string_L6065_fn; c_wp

/-- Mirror of `Python/Python-ast.c:18454-18463` (`PyAST_mod2obj`). -/
def c_Python_Python_ast_c_PyAST_mod2obj_L18454_fn : CFunc :=
  { name := "PyAST_mod2obj"
    pyFile := "Python/Python-ast.c"
    lineStart := 18454
    lineEnd := 18463
    params := ["t"]
    body := (.seq (.callAssign "state" "get_ast_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "ast2obj_mod" [(.var "state"), (.var "t")]) (.ret (.var "result"))))) }

def c_Python_Python_ast_c_PyAST_mod2obj_L18454_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal),
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_mod2obj_L18454_fn [a_t] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_PyAST_mod2obj_L18454_fn [a_t] h = (defaultCEnv "ast2obj_mod" [(defaultCEnv "get_ast_state" [] h).1, a_t] (defaultCEnv "get_ast_state" [] h).2).1))

theorem c_Python_Python_ast_c_PyAST_mod2obj_L18454_thm : c_Python_Python_ast_c_PyAST_mod2obj_L18454_spec := by unfold c_Python_Python_ast_c_PyAST_mod2obj_L18454_spec c_Python_Python_ast_c_PyAST_mod2obj_L18454_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-unicodeobject-c-unicode-join-L12268"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_join"]
    statement := "unicode_join satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:12268-12272"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_join_L12268_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_join_L12268_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-length-L12275"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_length"]
    statement := "unicode_length satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:12275-12278"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_length_L12275_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_length_L12275_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-replace-impl-L12643"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_replace_impl"]
    statement := "unicode_replace_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:12643-12648"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_replace_impl_L12643_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_replace_impl_L12643_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-rfind-impl-L12808"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_rfind_impl"]
    statement := "unicode_rfind_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:12808-12817"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_rfind_impl_L12808_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-rindex-impl-L12830"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_rindex_impl"]
    statement := "unicode_rindex_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:12830-12842"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Split-L12868"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Split"]
    statement := "PyUnicode_Split satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:12868-12874"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Split_L12868_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Split_L12868_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-RSplit-L13063"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_RSplit"]
    statement := "PyUnicode_RSplit satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:13063-13069"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_RSplit_L13063_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-splitlines-impl-L13108"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_splitlines_impl"]
    statement := "unicode_splitlines_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:13108-13112"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_splitlines_impl_L13108_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-str-L13115"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_str"]
    statement := "unicode_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:13115-13118"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_str_L13115_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_str_L13115_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-getnewargs-L13557"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_getnewargs"]
    statement := "unicode_getnewargs satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:13557-13563"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_getnewargs_L13557_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_getnewargs_L13557_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-mod-L13778"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_mod"]
    statement := "unicode_mod satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:13778-13783"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_mod_L13778_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_mod_L13778_thm },
  { id := "c-wp-Objects-unicodeobject-c-arg-as-utf8-L13916"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["arg_as_utf8"]
    statement := "arg_as_utf8 satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:13916-13925"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_arg_as_utf8_L13916_spec
    thm := some ``c_Objects_unicodeobject_c_arg_as_utf8_L13916_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-InternInPlace-L14478"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_InternInPlace"]
    statement := "_PyUnicode_InternInPlace satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:14478-14482"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_InternInPlace_L14478_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-Check-L18518"
    pyFile := "Python/Python-ast.c"
    pyFns := ["PyAST_Check"]
    statement := "PyAST_Check satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:18518-18525"
    status := .proven
    prop := ``c_Python_Python_ast_c_PyAST_Check_L18518_spec
    thm := some ``c_Python_Python_ast_c_PyAST_Check_L18518_thm },
  { id := "c-wp-Objects-unicodeobject-c-encode-wstr-utf8-L14807"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["encode_wstr_utf8"]
    statement := "encode_wstr_utf8 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:14807-14820"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_spec
    thm := some ``c_Objects_unicodeobject_c_encode_wstr_utf8_L14807_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-KIND-L15089"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_KIND"]
    statement := "PyUnicode_KIND satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:15089-15096"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_KIND_L15089_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DATA-L15099"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DATA"]
    statement := "PyUnicode_DATA satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:15099-15106"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DATA_L15099_thm },
  { id := "c-wp-Python-Python-ast-c-ast-repr-L5912"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast_repr"]
    statement := "ast_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/Python-ast.c:5912-5915"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast_repr_L5912_spec
    thm := some ``c_Python_Python_ast_c_ast_repr_L5912_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-object-L6010"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_object"]
    statement := "ast2obj_object satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:6010-6017"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_object_L6010_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_object_L6010_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-int-L6022"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_int"]
    statement := "ast2obj_int satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/Python-ast.c:6022-6025"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_int_L6022_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_int_L6022_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-object-L6029"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_object"]
    statement := "obj2ast_object satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/Python-ast.c:6029-6044"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_object_L6029_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_object_L6029_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-constant-L6046"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_constant"]
    statement := "obj2ast_constant satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:6046-6054"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_constant_L6046_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_constant_L6046_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-identifier-L6056"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_identifier"]
    statement := "obj2ast_identifier satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:6056-6063"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_identifier_L6056_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_identifier_L6056_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-string-L6065"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_string"]
    statement := "obj2ast_string satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:6065-6072"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_string_L6065_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_string_L6065_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-mod2obj-L18454"
    pyFile := "Python/Python-ast.c"
    pyFns := ["PyAST_mod2obj"]
    statement := "PyAST_mod2obj satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:18454-18463"
    status := .proven
    prop := ``c_Python_Python_ast_c_PyAST_mod2obj_L18454_spec
    thm := some ``c_Python_Python_ast_c_PyAST_mod2obj_L18454_thm }
]

end PyLean.CWP.CWave16e
