import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave28d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/Python-tokenize.c:57-86` (`tokenizeriter_new_impl`). -/
def c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn : CFunc :=
  { name := "tokenizeriter_new_impl"
    pyFile := "Python/Python-tokenize.c"
    lineStart := 57
    lineEnd := 86
    params := ["type", "readline", "extra_tokens", "encoding"]
    body := (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "filename" "PyUnicode_FromString" [(.str "<string>")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "tok" (.call "_PyTokenizer_FromReadline" [(.var "readline"), (.var "encoding"), (.int 1), (.int 1)])) (.seq (.ifElse (.binop .eq (.field (.var "self") "tok") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename")])) (.ret (.int 0))) .nop) (.seq (.assignField (.field (.var "self") "tok") "filename" (.var "filename")) (.seq (.ifElse (.var "extra_tokens") (.assignField (.field (.var "self") "tok") "tok_extra_tokens" (.int 1)) .nop) (.seq (.assignField (.var "self") "done" (.int 0)) (.seq (.assignField (.var "self") "last_line" (.int 0)) (.seq (.assignField (.var "self") "byte_col_offset_diff" (.int 0)) (.seq (.assignField (.var "self") "last_lineno" (.int 0)) (.seq (.assignField (.var "self") "last_end_lineno" (.int 0)) (.ret (.var "self"))))))))))))))) }

def c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_readline : CVal) (a_extra_tokens : CVal) (a_encoding : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn [a_type, a_readline, a_extra_tokens, a_encoding] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "<string>")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn [a_type, a_readline, a_extra_tokens, a_encoding] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "<string>")] s_1.2; let s_3 := defaultCEnv "_PyTokenizer_FromReadline" [a_readline, a_encoding, (CVal.int 1), (CVal.int 1)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "tok" s_3.1) s_1.1 "tok") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn [a_type, a_readline, a_extra_tokens, a_encoding] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "<string>")] s_1.2; let s_3 := defaultCEnv "_PyTokenizer_FromReadline" [a_readline, a_encoding, (CVal.int 1), (CVal.int 1)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "tok" s_3.1) s_1.1 "tok") (CVal.int 0))).truthy = false → (a_extra_tokens).truthy = true → (callCFuncRet c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn [a_type, a_readline, a_extra_tokens, a_encoding] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "<string>")] s_1.2; let s_3 := defaultCEnv "_PyTokenizer_FromReadline" [a_readline, a_encoding, (CVal.int 1), (CVal.int 1)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "tok" s_3.1) s_1.1 "tok") (CVal.int 0))).truthy = false → (a_extra_tokens).truthy = false → (callCFuncRet c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn [a_type, a_readline, a_extra_tokens, a_encoding] h = s_1.1)))

theorem c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_thm : c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_spec := by unfold c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_spec c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_fn; c_wp_loop

/-- Mirror of `Python/dtoa.c:1088-1103` (`ratio`). -/
def c_Python_dtoa_c_ratio_L1088_fn : CFunc :=
  { name := "ratio"
    pyFile := "Python/dtoa.c"
    lineStart := 1088
    lineEnd := 1103
    params := ["a", "b"]
    body := (.seq (.assignField (.unop .addr (.var "da")) "d" (.call "b2d" [(.var "a"), (.unop .addr (.var "ka"))])) (.seq (.assignField (.unop .addr (.var "db")) "d" (.call "b2d" [(.var "b"), (.unop .addr (.var "kb"))])) (.seq (.assignLocal "k" (.binop .add (.binop .sub (.var "ka") (.var "kb")) (.binop .mul (.int 32) (.binop .sub (.field (.var "a") "wds") (.field (.var "b") "wds"))))) (.seq (.ifElse (.binop .gt (.var "k") (.int 0)) (.assignIndex (.field (.unop .addr (.var "da")) "L") (.int 1) (.binop .add (.index (.field (.unop .addr (.var "da")) "L") (.int 1)) (.binop .mul (.var "k") (.int 1048576)))) (.seq (.assignLocal "k" (.unop .neg (.var "k"))) (.assignIndex (.field (.unop .addr (.var "db")) "L") (.int 1) (.binop .add (.index (.field (.unop .addr (.var "db")) "L") (.int 1)) (.binop .mul (.var "k") (.int 1048576)))))) (.ret (.binop .div (.field (.unop .addr (.var "da")) "d") (.field (.unop .addr (.var "db")) "d"))))))) }

def c_Python_dtoa_c_ratio_L1088_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat),
    (let s_1 := defaultCEnv "b2d" [(CVal.ptr o_a), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "b2d" [(CVal.ptr o_b), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 (evalUnOp .addr CVal.null) "d" s_1.1); (((evalBinOp .gt (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds")))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_dtoa_c_ratio_L1088_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h).fields = ((setIndexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1) (evalBinOp .add (indexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1)) (evalBinOp .mul (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds")))) (CVal.int 1048576))))).fields ∧ (callCFuncHeap c_Python_dtoa_c_ratio_L1088_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h).exc = ((setIndexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1) (evalBinOp .add (indexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1)) (evalBinOp .mul (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds")))) (CVal.int 1048576))))).exc))) ∧
    (let s_1 := defaultCEnv "b2d" [(CVal.ptr o_a), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "b2d" [(CVal.ptr o_b), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 (evalUnOp .addr CVal.null) "d" s_1.1); (((evalBinOp .gt (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds")))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_dtoa_c_ratio_L1088_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h).fields = ((setIndexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1) (evalBinOp .add (indexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1)) (evalBinOp .mul (evalUnOp .neg (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds"))))) (CVal.int 1048576))))).fields ∧ (callCFuncHeap c_Python_dtoa_c_ratio_L1088_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h).exc = ((setIndexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1) (evalBinOp .add (indexVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (fieldVal (setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1) (evalUnOp .addr CVal.null) "L") (CVal.int 1)) (evalBinOp .mul (evalUnOp .neg (evalBinOp .add (evalBinOp .sub CVal.null CVal.null) (evalBinOp .mul (CVal.int 32) (evalBinOp .sub ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_a "wds") ((setFieldVal s_2.2 (evalUnOp .addr CVal.null) "d" s_2.1).fields o_b "wds"))))) (CVal.int 1048576))))).exc)))

theorem c_Python_dtoa_c_ratio_L1088_thm : c_Python_dtoa_c_ratio_L1088_spec := by unfold c_Python_dtoa_c_ratio_L1088_spec c_Python_dtoa_c_ratio_L1088_fn; c_wp_loop

/-- Mirror of `Python/frame.c:93-104` (`_PyFrame_ClearLocals`). -/
def c_Python_frame_c__PyFrame_ClearLocals_L93_fn (fuel : Nat) : CFunc :=
  { name := "_PyFrame_ClearLocals"
    pyFile := "Python/frame.c"
    lineStart := 93
    lineEnd := 104
    params := ["frame"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "frame") "stackpointer") (.int 0))])) (.seq (.assignLocal "sp" (.field (.var "frame") "stackpointer")) (.seq (.assignLocal "locals" (.field (.var "frame") "localsplus")) (.seq (.assignField (.var "frame") "stackpointer" (.var "locals")) (.seq (.whileLoop fuel (.binop .gt (.var "sp") (.var "locals")) (.seq (.assignLocal "sp" (.binop .sub (.var "sp") (.int 1))) (.exprStmt (.call "PyStackRef_XCLOSE" [(.unop .deref (.var "sp"))])))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "frame") "f_locals"))]))))))) }

def c_Python_frame_c__PyFrame_ClearLocals_L93_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_frame : Nat),
    (((evalBinOp .gt (h.fields o_frame "stackpointer") (h.fields o_frame "localsplus"))).truthy = false → ((callCFuncHeap (c_Python_frame_c__PyFrame_ClearLocals_L93_fn (fuel + 2)) [(CVal.ptr o_frame)] h).fields o_frame "stackpointer" = (h.fields o_frame "localsplus") ∧ (∀ f' : String, f' ≠ "stackpointer" → (callCFuncHeap (c_Python_frame_c__PyFrame_ClearLocals_L93_fn (fuel + 2)) [(CVal.ptr o_frame)] h).fields o_frame f' = h.fields o_frame f'))) ∧
    (let s_1 := defaultCEnv "PyStackRef_XCLOSE" [(evalUnOp .deref (evalBinOp .sub (h.fields o_frame "stackpointer") (CVal.int 1)))] (h.setField o_frame "stackpointer" (h.fields o_frame "localsplus")); (((evalBinOp .gt (h.fields o_frame "stackpointer") (h.fields o_frame "localsplus"))).truthy = true → ((evalBinOp .gt (evalBinOp .sub (h.fields o_frame "stackpointer") (CVal.int 1)) (h.fields o_frame "localsplus"))).truthy = false → ((callCFuncHeap (c_Python_frame_c__PyFrame_ClearLocals_L93_fn (fuel + 2)) [(CVal.ptr o_frame)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_frame_c__PyFrame_ClearLocals_L93_fn (fuel + 2)) [(CVal.ptr o_frame)] h).exc = (s_1.2).exc)))

theorem c_Python_frame_c__PyFrame_ClearLocals_L93_thm : c_Python_frame_c__PyFrame_ClearLocals_L93_spec := by unfold c_Python_frame_c__PyFrame_ClearLocals_L93_spec c_Python_frame_c__PyFrame_ClearLocals_L93_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find.h:7-24` (`stringlib_find`). -/
def c_Objects_stringlib_find_h_stringlib_find_L7_fn : CFunc :=
  { name := "stringlib_find"
    pyFile := "Objects/stringlib/find.h"
    lineStart := 7
    lineEnd := 24
    params := ["str", "str_len", "sub", "sub_len", "offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "str_len") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "sub_len") (.int 0)) (.ret (.var "offset")) .nop) (.seq (.ifElse (.binop .ge (.var "pos") (.int 0)) (.assignLocal "pos" (.binop .add (.var "pos") (.var "offset"))) .nop) (.ret (.var "pos"))))) }

def c_Objects_stringlib_find_h_stringlib_find_L7_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_str_len : CVal) (a_sub : CVal) (a_sub_len : CVal) (a_offset : CVal),
    (((evalBinOp .eq a_sub_len (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_find_h_stringlib_find_L7_fn [a_str, a_str_len, a_sub, a_sub_len, a_offset] h = a_offset))

theorem c_Objects_stringlib_find_h_stringlib_find_L7_thm : c_Objects_stringlib_find_h_stringlib_find_L7_spec := by unfold c_Objects_stringlib_find_h_stringlib_find_L7_spec c_Objects_stringlib_find_h_stringlib_find_L7_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find.h:26-43` (`stringlib_rfind`). -/
def c_Objects_stringlib_find_h_stringlib_rfind_L26_fn : CFunc :=
  { name := "stringlib_rfind"
    pyFile := "Objects/stringlib/find.h"
    lineStart := 26
    lineEnd := 43
    params := ["str", "str_len", "sub", "sub_len", "offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "str_len") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "sub_len") (.int 0)) (.ret (.binop .add (.var "str_len") (.var "offset"))) .nop) (.seq (.ifElse (.binop .ge (.var "pos") (.int 0)) (.assignLocal "pos" (.binop .add (.var "pos") (.var "offset"))) .nop) (.ret (.var "pos"))))) }

def c_Objects_stringlib_find_h_stringlib_rfind_L26_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_str_len : CVal) (a_sub : CVal) (a_sub_len : CVal) (a_offset : CVal),
    (((evalBinOp .eq a_sub_len (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_find_h_stringlib_rfind_L26_fn [a_str, a_str_len, a_sub, a_sub_len, a_offset] h = (evalBinOp .add a_str_len a_offset)))

theorem c_Objects_stringlib_find_h_stringlib_rfind_L26_thm : c_Objects_stringlib_find_h_stringlib_rfind_L26_spec := by unfold c_Objects_stringlib_find_h_stringlib_rfind_L26_spec c_Objects_stringlib_find_h_stringlib_rfind_L26_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find.h:45-51` (`stringlib_find_slice`). -/
def c_Objects_stringlib_find_h_stringlib_find_slice_L45_fn : CFunc :=
  { name := "stringlib_find_slice"
    pyFile := "Objects/stringlib/find.h"
    lineStart := 45
    lineEnd := 51
    params := ["str", "str_len", "sub", "sub_len", "start", "end"]
    body := (.ret (.call "asciilib_find" [(.binop .add (.var "str") (.var "start")), (.binop .sub (.var "end") (.var "start")), (.var "sub"), (.var "sub_len"), (.var "start")])) }

def c_Objects_stringlib_find_h_stringlib_find_slice_L45_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_str_len : CVal) (a_sub : CVal) (a_sub_len : CVal) (a_start : CVal) (a_end : CVal),
    (let s_1 := defaultCEnv "asciilib_find" [(evalBinOp .add a_str a_start), (evalBinOp .sub a_end a_start), a_sub, a_sub_len, a_start] h; (callCFuncRet c_Objects_stringlib_find_h_stringlib_find_slice_L45_fn [a_str, a_str_len, a_sub, a_sub_len, a_start, a_end] h = s_1.1))

theorem c_Objects_stringlib_find_h_stringlib_find_slice_L45_thm : c_Objects_stringlib_find_h_stringlib_find_slice_L45_spec := by unfold c_Objects_stringlib_find_h_stringlib_find_slice_L45_spec c_Objects_stringlib_find_h_stringlib_find_slice_L45_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find.h:53-59` (`stringlib_rfind_slice`). -/
def c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_fn : CFunc :=
  { name := "stringlib_rfind_slice"
    pyFile := "Objects/stringlib/find.h"
    lineStart := 53
    lineEnd := 59
    params := ["str", "str_len", "sub", "sub_len", "start", "end"]
    body := (.ret (.call "asciilib_rfind" [(.binop .add (.var "str") (.var "start")), (.binop .sub (.var "end") (.var "start")), (.var "sub"), (.var "sub_len"), (.var "start")])) }

def c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_str_len : CVal) (a_sub : CVal) (a_sub_len : CVal) (a_start : CVal) (a_end : CVal),
    (let s_1 := defaultCEnv "asciilib_rfind" [(evalBinOp .add a_str a_start), (evalBinOp .sub a_end a_start), a_sub, a_sub_len, a_start] h; (callCFuncRet c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_fn [a_str, a_str_len, a_sub, a_sub_len, a_start, a_end] h = s_1.1))

theorem c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_thm : c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_spec := by unfold c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_spec c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/row.c:247-266` (`pysqlite_row_richcompare`). -/
def c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn : CFunc :=
  { name := "pysqlite_row_richcompare"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 247
    lineEnd := 266
    params := ["op", "opother", "opid"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "opid") (.int 2)) (.binop .ne (.var "opid") (.int 3))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "opother"), (.field (.var "state") "RowType")]) (.seq (.assignLocal "other" (.var "opother")) (.seq (.callAssign "eq" "PyObject_RichCompareBool" [(.field (.var "self") "description"), (.field (.var "other") "description"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "eq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "eq") (.ret (.call "PyObject_RichCompare" [(.field (.var "self") "data"), (.field (.var "other") "data"), (.var "opid")])) .nop) (.ret (.call "PyBool_FromLong" [(.binop .ne (.var "opid") (.int 2))])))))) .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))))))) }

def c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_opother : Nat) (a_opid : CVal),
    (((evalBinOp .and (evalBinOp .ne a_opid (CVal.int 2)) (evalBinOp .ne a_opid (CVal.int 3)))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn [(CVal.ptr o_op), (CVal.ptr o_opother), a_opid] h = (evalUnOp .addr CVal.null))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "pysqlite_get_state_by_type" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_opother), (fieldVal s_2.2 s_2.1 "RowType")] s_2.2; let s_4 := defaultCEnv "PyObject_RichCompareBool" [(s_3.2.fields o_op "description"), (s_3.2.fields o_opother "description"), (CVal.int 2)] s_3.2; (((evalBinOp .and (evalBinOp .ne a_opid (CVal.int 2)) (evalBinOp .ne a_opid (CVal.int 3)))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn [(CVal.ptr o_op), (CVal.ptr o_opother), a_opid] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "pysqlite_get_state_by_type" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_opother), (fieldVal s_2.2 s_2.1 "RowType")] s_2.2; let s_4 := defaultCEnv "PyObject_RichCompareBool" [(s_3.2.fields o_op "description"), (s_3.2.fields o_opother "description"), (CVal.int 2)] s_3.2; let s_5 := defaultCEnv "PyObject_RichCompare" [(s_4.2.fields o_op "data"), (s_4.2.fields o_opother "data"), a_opid] s_4.2; (((evalBinOp .and (evalBinOp .ne a_opid (CVal.int 2)) (evalBinOp .ne a_opid (CVal.int 3)))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn [(CVal.ptr o_op), (CVal.ptr o_opother), a_opid] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "pysqlite_get_state_by_type" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_opother), (fieldVal s_2.2 s_2.1 "RowType")] s_2.2; let s_4 := defaultCEnv "PyObject_RichCompareBool" [(s_3.2.fields o_op "description"), (s_3.2.fields o_opother "description"), (CVal.int 2)] s_3.2; let s_5 := defaultCEnv "PyBool_FromLong" [(evalBinOp .ne a_opid (CVal.int 2))] s_4.2; (((evalBinOp .and (evalBinOp .ne a_opid (CVal.int 2)) (evalBinOp .ne a_opid (CVal.int 3)))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn [(CVal.ptr o_op), (CVal.ptr o_opother), a_opid] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "pysqlite_get_state_by_type" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_opother), (fieldVal s_2.2 s_2.1 "RowType")] s_2.2; (((evalBinOp .and (evalBinOp .ne a_opid (CVal.int 2)) (evalBinOp .ne a_opid (CVal.int 3)))).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn [(CVal.ptr o_op), (CVal.ptr o_opother), a_opid] h = (evalUnOp .addr CVal.null))))

theorem c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_thm : c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_spec c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_fn; c_wp_loop

/-- Mirror of `Modules/_stat.c:453-465` (`stat_filemode`). -/
def c_Modules__stat_c_stat_filemode_L453_fn : CFunc :=
  { name := "stat_filemode"
    pyFile := "Modules/_stat.c"
    lineStart := 453
    lineEnd := 465
    params := ["self", "omode"]
    body := (.seq (.callAssign "mode" "_PyLong_AsMode_t" [(.var "omode")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "mode") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignIndex (.var "buf") (.int 0) (.call "filetype" [(.var "mode")])) (.seq (.exprStmt (.call "fileperm" [(.var "mode"), (.unop .addr (.index (.var "buf") (.int 1)))])) (.ret (.call "PyUnicode_FromStringAndSize" [(.var "buf"), (.int 10)])))))) }

def c_Modules__stat_c_stat_filemode_L453_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_omode : CVal),
    (let s_1 := defaultCEnv "_PyLong_AsMode_t" [a_omode] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Modules__stat_c_stat_filemode_L453_fn [a_self, a_omode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_AsMode_t" [a_omode] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "filetype" [s_1.1] s_2.2; let s_4 := defaultCEnv "fileperm" [s_1.1, (evalUnOp .addr (indexVal (setIndexVal s_3.2 CVal.null (CVal.int 0) s_3.1) CVal.null (CVal.int 1)))] (setIndexVal s_3.2 CVal.null (CVal.int 0) s_3.1); let s_5 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, (CVal.int 10)] s_4.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (callCFuncRet c_Modules__stat_c_stat_filemode_L453_fn [a_self, a_omode] h = s_5.1)))

theorem c_Modules__stat_c_stat_filemode_L453_thm : c_Modules__stat_c_stat_filemode_L453_spec := by unfold c_Modules__stat_c_stat_filemode_L453_spec c_Modules__stat_c_stat_filemode_L453_fn; c_wp_loop

/-- Mirror of `Modules/_zoneinfo.c:434-466` (`zoneinfo_ZoneInfo_from_file_impl`). -/
def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn : CFunc :=
  { name := "zoneinfo_ZoneInfo_from_file_impl"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 434
    lineEnd := 466
    params := ["type", "cls", "file_obj", "key"]
    body := (.seq (.assignLocal "file_repr" (.int 0)) (.seq (.assignLocal "self" (.int 0)) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "file_repr" "PyObject_Repr" [(.var "file_obj")]) (.seq (.ifElse (.binop .eq (.var "file_repr") (.int 0)) .nop .nop) (.seq (.callAssign "state" "zoneinfo_get_state_by_cls" [(.var "cls")]) (.seq (.ifElse (.call "load_data" [(.var "state"), (.var "self"), (.var "file_obj")]) .nop .nop) (.seq (.assignField (.var "self") "source" (.var "SOURCE_FILE")) (.seq (.assignField (.var "self") "file_repr" (.var "file_repr")) (.seq (.assignField (.var "self") "key" (.call "__cwp_Py_NewRef" [(.var "key")])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "file_repr")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "self")])) (.ret (.int 0))))))))))))))))) }

def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_file_obj : CVal) (o_key : Nat),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn [a_type, a_cls, a_file_obj, (CVal.ptr o_key)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_Repr" [a_file_obj] s_1.2; let s_3 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "load_data" [s_3.1, s_1.1, a_file_obj] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn [a_type, a_cls, a_file_obj, (CVal.ptr o_key)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_Repr" [a_file_obj] s_1.2; let s_3 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "load_data" [s_3.1, s_1.1, a_file_obj] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn [a_type, a_cls, a_file_obj, (CVal.ptr o_key)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_Repr" [a_file_obj] s_1.2; let s_3 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "load_data" [s_3.1, s_1.1, a_file_obj] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn [a_type, a_cls, a_file_obj, (CVal.ptr o_key)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_Repr" [a_file_obj] s_1.2; let s_3 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "load_data" [s_3.1, s_1.1, a_file_obj] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn [a_type, a_cls, a_file_obj, (CVal.ptr o_key)] h = s_1.1)))

theorem c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_thm : c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_spec c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn; c_wp_loop

/-- Mirror of `Modules/rotatingtree.c:111-125` (`RotatingTree_Enum`). -/
def c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn (fuel : Nat) : CFunc :=
  { name := "RotatingTree_Enum"
    pyFile := "Modules/rotatingtree.c"
    lineStart := 111
    lineEnd := 125
    params := ["root", "enumfn", "arg"]
    body := (.seq (.whileLoop fuel (.binop .ne (.var "root") (.int 0)) (.seq (.callAssign "result" "RotatingTree_Enum" [(.field (.var "root") "left"), (.var "enumfn"), (.var "arg")]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.ret (.var "result")) .nop) (.seq (.assignLocal "node" (.field (.var "root") "right")) (.seq (.callAssign "result" "enumfn" [(.var "root"), (.var "arg")]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.ret (.var "result")) .nop) (.assignLocal "root" (.var "node")))))))) (.ret (.int 0))) }

def c_Modules_rotatingtree_c_RotatingTree_Enum_L111_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_root : Nat) (a_enumfn : CVal) (a_arg : CVal),
    (((evalBinOp .ne (CVal.ptr o_root) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn (fuel + 2)) [(CVal.ptr o_root), a_enumfn, a_arg] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "RotatingTree_Enum" [(h.fields o_root "left"), a_enumfn, a_arg] h; (((evalBinOp .ne (CVal.ptr o_root) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn (fuel + 2)) [(CVal.ptr o_root), a_enumfn, a_arg] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "RotatingTree_Enum" [(h.fields o_root "left"), a_enumfn, a_arg] h; let s_2 := defaultCEnv "enumfn" [(CVal.ptr o_root), a_arg] s_1.2; (((evalBinOp .ne (CVal.ptr o_root) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn (fuel + 2)) [(CVal.ptr o_root), a_enumfn, a_arg] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "RotatingTree_Enum" [(h.fields o_root "left"), a_enumfn, a_arg] h; let s_2 := defaultCEnv "enumfn" [(CVal.ptr o_root), a_arg] s_1.2; (((evalBinOp .ne (CVal.ptr o_root) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_root "right") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn (fuel + 2)) [(CVal.ptr o_root), a_enumfn, a_arg] h = (CVal.int 0))))

theorem c_Modules_rotatingtree_c_RotatingTree_Enum_L111_thm : c_Modules_rotatingtree_c_RotatingTree_Enum_L111_spec := by unfold c_Modules_rotatingtree_c_RotatingTree_Enum_L111_spec c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn; c_wp_loop

/-- Mirror of `Objects/capsule.c:60-83` (`PyCapsule_New`). -/
def c_Objects_capsule_c_PyCapsule_New_L60_fn : CFunc :=
  { name := "PyCapsule_New"
    pyFile := "Objects/capsule.c"
    lineStart := 60
    lineEnd := 83
    params := ["pointer", "name", "destructor"]
    body := (.seq (.ifElse (.unop .not (.var "pointer")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "PyCapsule_New called with null pointer")])) (.ret (.int 0))) .nop) (.seq (.callAssign "capsule" "_PyObject_GC_New" [(.unop .addr (.var "PyCapsule_Type"))]) (.seq (.ifElse (.binop .eq (.var "capsule") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "capsule") "pointer" (.var "pointer")) (.seq (.assignField (.var "capsule") "name" (.var "name")) (.seq (.assignField (.var "capsule") "context" (.int 0)) (.seq (.assignField (.var "capsule") "destructor" (.var "destructor")) (.seq (.assignField (.var "capsule") "traverse_func" (.int 0)) (.seq (.assignField (.var "capsule") "clear_func" (.int 0)) (.ret (.var "capsule"))))))))))) }

def c_Objects_capsule_c_PyCapsule_New_L60_spec : Prop :=
  ∀ (h : CHeap) (a_pointer : CVal) (a_name : CVal) (a_destructor : CVal),
    (((evalUnOp .not a_pointer)).truthy = true → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_New_L60_fn [a_pointer, a_name, a_destructor] h).exc.isSome = true ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_New_L60_fn [a_pointer, a_name, a_destructor] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalUnOp .not a_pointer)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_New_L60_fn [a_pointer, a_name, a_destructor] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalUnOp .not a_pointer)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_capsule_c_PyCapsule_New_L60_fn [a_pointer, a_name, a_destructor] h = s_1.1)))

theorem c_Objects_capsule_c_PyCapsule_New_L60_thm : c_Objects_capsule_c_PyCapsule_New_L60_spec := by unfold c_Objects_capsule_c_PyCapsule_New_L60_spec c_Objects_capsule_c_PyCapsule_New_L60_fn; c_wp_loop

/-- Mirror of `Objects/capsule.c:206-226` (`_PyCapsule_SetTraverse`). -/
def c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn : CFunc :=
  { name := "_PyCapsule_SetTraverse"
    pyFile := "Objects/capsule.c"
    lineStart := 206
    lineEnd := 226
    params := ["op", "traverse_func", "clear_func"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "_PyCapsule_SetTraverse called with invalid PyCapsule object")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.ifElse (.binop .or (.binop .eq (.var "traverse_func") (.int 0)) (.binop .eq (.var "clear_func") (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "_PyCapsule_SetTraverse() called with NULL callback")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "_PyObject_GC_IS_TRACKED" [(.var "op")])) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/capsule.c"), (.int 220), (.var "op")])) .nop) (.seq (.assignField (.var "capsule") "traverse_func" (.var "traverse_func")) (.seq (.assignField (.var "capsule") "clear_func" (.var "clear_func")) (.ret (.int 0)))))))) }

def c_Objects_capsule_c__PyCapsule_SetTraverse_L206_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_traverse_func : CVal) (a_clear_func : CVal),
    (let s_1 := defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "_PyCapsule_SetTraverse called with invalid PyCapsule object")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "_PyCapsule_SetTraverse called with invalid PyCapsule object")] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq a_traverse_func (CVal.int 0)) (evalBinOp .eq a_clear_func (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h).exc.isSome = true ∧ callCFuncRet c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "_PyCapsule_SetTraverse called with invalid PyCapsule object")] h; let s_2 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq a_traverse_func (CVal.int 0)) (evalBinOp .eq a_clear_func (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "_PyCapsule_SetTraverse called with invalid PyCapsule object")] h; let s_2 := defaultCEnv "_PyObject_GC_IS_TRACKED" [(CVal.ptr o_op)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq a_traverse_func (CVal.int 0)) (evalBinOp .eq a_clear_func (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h).fields o_op "traverse_func" = a_traverse_func ∧ (callCFuncHeap c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h).fields o_op "clear_func" = a_clear_func ∧ (∀ f' : String, f' ≠ "clear_func" → f' ≠ "traverse_func" → (callCFuncHeap c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn [(CVal.ptr o_op), a_traverse_func, a_clear_func] h = (CVal.int 0))))

theorem c_Objects_capsule_c__PyCapsule_SetTraverse_L206_thm : c_Objects_capsule_c__PyCapsule_SetTraverse_L206_spec := by unfold c_Objects_capsule_c__PyCapsule_SetTraverse_L206_spec c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn; c_wp_loop

/-- Mirror of `Objects/sentinelobject.c:32-47` (`caller`). -/
def c_Objects_sentinelobject_c_caller_L32_fn : CFunc :=
  { name := "caller"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 32
    lineEnd := 47
    params := []
    body := (.seq (.assignLocal "f" (.field (.call "_PyThreadState_GET" []) "current_frame")) (.seq (.ifElse (.binop .or (.binop .eq (.var "f") (.int 0)) (.binop .eq (.field (.field (.var "f") "f_funcobj") "bits") (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.seq (.callAssign "func" "_PyFrame_GetFunction" [(.var "f")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "r" "PyFunction_GetModule" [(.var "func")]) (.seq (.ifElse (.unop .not (.var "r")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.call "_Py_NewRef" [(.var "r")])))))))) }

def c_Objects_sentinelobject_c_caller_L32_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_caller_L32_fn [] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyFrame_GetFunction" [(fieldVal s_1.2 s_1.1 "current_frame")] s_1.2; let s_3 := defaultCEnv "PyFunction_GetModule" [s_2.1] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_caller_L32_fn [] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyFrame_GetFunction" [(fieldVal s_1.2 s_1.1 "current_frame")] s_1.2; let s_3 := defaultCEnv "PyFunction_GetModule" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [s_3.1] s_3.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_sentinelobject_c_caller_L32_fn [] h = s_4.1)))

theorem c_Objects_sentinelobject_c_caller_L32_thm : c_Objects_sentinelobject_c_caller_L32_spec := by unfold c_Objects_sentinelobject_c_caller_L32_spec c_Objects_sentinelobject_c_caller_L32_fn; c_wp_loop

/-- Mirror of `Objects/sentinelobject.c:50-63` (`sentinel_new_with_module`). -/
def c_Objects_sentinelobject_c_sentinel_new_with_module_L50_fn : CFunc :=
  { name := "sentinel_new_with_module"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 50
    lineEnd := 63
    params := ["type", "name", "module", "repr"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "name" (.call "_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "self") "module" (.call "_Py_NewRef" [(.var "module")])) (.seq (.assignField (.var "self") "repr" (.call "_Py_XNewRef" [(.var "repr")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/sentinelobject.c"), (.int 61), (.var "self")])) (.ret (.var "self"))))))))) }

def c_Objects_sentinelobject_c_sentinel_new_with_module_L50_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_module : CVal) (a_repr : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_sentinel_new_with_module_L50_fn [a_type, a_name, a_module, a_repr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sentinelobject_c_sentinel_new_with_module_L50_fn [a_type, a_name, a_module, a_repr] h = s_1.1)))

theorem c_Objects_sentinelobject_c_sentinel_new_with_module_L50_thm : c_Objects_sentinelobject_c_sentinel_new_with_module_L50_spec := by unfold c_Objects_sentinelobject_c_sentinel_new_with_module_L50_spec c_Objects_sentinelobject_c_sentinel_new_with_module_L50_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/readline_tokenizer.c:105-131` (`_PyTokenizer_FromReadline`). -/
def c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn : CFunc :=
  { name := "_PyTokenizer_FromReadline"
    pyFile := "Parser/tokenizer/readline_tokenizer.c"
    lineStart := 105
    lineEnd := 131
    params := ["readline", "enc", "exec_input", "preserve_crlf"]
    body := (.seq (.callAssign "tok" "_PyTokenizer_tok_new" []) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyMem_Malloc" [(.int 8192)]) (.int 0)) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "tok") "cur" (.field (.var "tok") "buf")) (.seq (.assignField (.var "tok") "end" (.binop .add (.field (.var "tok") "buf") (.int 8192))) (.seq (.assignField (.var "tok") "fp" (.int 0)) (.seq (.ifElse (.binop .ne (.var "enc") (.int 0)) (.seq (.assignField (.var "tok") "encoding" (.call "_PyTokenizer_new_string" [(.var "enc"), (.call "strlen" [(.var "enc")]), (.var "tok")])) (.ifElse (.unop .not (.field (.var "tok") "encoding")) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.ret (.int 0))) .nop)) .nop) (.seq (.assignField (.var "tok") "decoding_state" (.int 2)) (.seq (.assignField (.var "tok") "underflow" (.unop .addr (.var "tok_underflow_readline"))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "readline")])) (.seq (.assignField (.var "tok") "readline" (.var "readline")) (.ret (.var "tok"))))))))))))) }

def c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_spec : Prop :=
  ∀ (h : CHeap) (o_readline : Nat) (a_enc : CVal) (a_exec_input : CVal) (a_preserve_crlf : CVal),
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "PyMem_Malloc" [(CVal.int 8192)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h).exc.isSome = true ∧ callCFuncRet c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "PyMem_Malloc" [(CVal.int 8192)] s_1.2; let s_3 := defaultCEnv "strlen" [a_enc] (setFieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "cur" (fieldVal s_2.2 s_1.1 "buf")) s_1.1 "end" (evalBinOp .add (fieldVal (setFieldVal s_2.2 s_1.1 "cur" (fieldVal s_2.2 s_1.1 "buf")) s_1.1 "buf") (CVal.int 8192))) s_1.1 "fp" (CVal.int 0)); let s_4 := defaultCEnv "_PyTokenizer_new_string" [a_enc, s_3.1, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_enc (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal s_4.2 s_1.1 "encoding" s_4.1) s_1.1 "encoding"))).truthy = true → (callCFuncRet c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "PyMem_Malloc" [(CVal.int 8192)] s_1.2; let s_3 := defaultCEnv "strlen" [a_enc] (setFieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "cur" (fieldVal s_2.2 s_1.1 "buf")) s_1.1 "end" (evalBinOp .add (fieldVal (setFieldVal s_2.2 s_1.1 "cur" (fieldVal s_2.2 s_1.1 "buf")) s_1.1 "buf") (CVal.int 8192))) s_1.1 "fp" (CVal.int 0)); let s_4 := defaultCEnv "_PyTokenizer_new_string" [a_enc, s_3.1, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_enc (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal s_4.2 s_1.1 "encoding" s_4.1) s_1.1 "encoding"))).truthy = false → (callCFuncRet c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "PyMem_Malloc" [(CVal.int 8192)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_enc (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn [(CVal.ptr o_readline), a_enc, a_exec_input, a_preserve_crlf] h = s_1.1)))

theorem c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_thm : c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_spec := by unfold c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_spec c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/string_tokenizer.c:8-27` (`tok_underflow_string`). -/
def c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn : CFunc :=
  { name := "tok_underflow_string"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    lineStart := 8
    lineEnd := 27
    params := ["tok"]
    body := (.seq (.callAssign "end" "strchr" [(.field (.var "tok") "inp"), (.int 10)]) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.assignLocal "end" (.binop .add (.var "end") (.int 1))) (.seq (.callAssign "end" "strchr" [(.field (.var "tok") "inp"), (.int 0)]) (.ifElse (.binop .eq (.var "end") (.field (.var "tok") "inp")) (.seq (.assignField (.var "tok") "done" (.int 11)) (.ret (.int 0))) .nop))) (.seq (.ifElse (.binop .eq (.field (.var "tok") "start") (.int 0)) (.assignField (.var "tok") "buf" (.field (.var "tok") "cur")) .nop) (.seq (.assignField (.var "tok") "line_start" (.field (.var "tok") "cur")) (.seq (.assignField (.var "tok") "lineno" (.binop .add (.field (.var "tok") "lineno") (.int 1))) (.seq (.assignField (.var "tok") "col_offset" (.int 0)) (.seq (.assignField (.var "tok") "inp" (.var "end")) (.ret (.int 1))))))))) }

def c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_tok "start") (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_tok "start") (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = true → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_tok "start") (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_tok "start") (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1))))

theorem c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_thm : c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_spec := by unfold c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_spec c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/string_tokenizer.c:131-148` (`_PyTokenizer_FromString`). -/
def c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_fn : CFunc :=
  { name := "_PyTokenizer_FromString"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    lineStart := 131
    lineEnd := 148
    params := ["str", "exec_input", "preserve_crlf"]
    body := (.seq (.callAssign "tok" "_PyTokenizer_tok_new" []) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "decoded" "decode_str" [(.var "str"), (.var "exec_input"), (.var "tok"), (.var "preserve_crlf")]) (.seq (.ifElse (.binop .eq (.var "decoded") (.int 0)) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "tok") "buf" (.var "decoded")) (.seq (.assignField (.var "tok") "end" (.var "decoded")) (.seq (.assignField (.var "tok") "underflow" (.unop .addr (.var "tok_underflow_string"))) (.ret (.var "tok"))))))))) }

def c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_exec_input : CVal) (a_preserve_crlf : CVal),
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_fn [a_str, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "decode_str" [a_str, a_exec_input, s_1.1, a_preserve_crlf] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_fn [a_str, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "decode_str" [a_str, a_exec_input, s_1.1, a_preserve_crlf] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_fn [a_str, a_exec_input, a_preserve_crlf] h = s_1.1)))

theorem c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_thm : c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_spec := by unfold c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_spec c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_fn; c_wp_loop

/-- Mirror of `Python/interpconfig.c:124-145` (`_config_dict_copy_str`). -/
def c_Python_interpconfig_c__config_dict_copy_str_L124_fn : CFunc :=
  { name := "_config_dict_copy_str"
    pyFile := "Python/interpconfig.c"
    lineStart := 124
    lineEnd := 145
    params := ["dict", "name", "buf", "bufsize"]
    body := (.seq (.ifElse (.binop .lt (.call "_config_dict_get" [(.var "dict"), (.var "name"), (.unop .addr (.var "item"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "item")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "config_dict_invalid_type" [(.var "name")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "str" "PyUnicode_AsUTF8" [(.var "item")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "strncpy" [(.var "buf"), (.var "str"), (.binop .sub (.var "bufsize") (.int 1))])) (.seq (.assignIndex (.var "buf") (.binop .sub (.var "bufsize") (.int 1)) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ret (.int 0))))))))) }

def c_Python_interpconfig_c__config_dict_copy_str_L124_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_name : CVal) (o_buf : Nat) (a_bufsize : CVal),
    (let s_1 := defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__config_dict_copy_str_L124_fn [a_dict, a_name, (CVal.ptr o_buf), a_bufsize] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_interpconfig_c__config_dict_copy_str_L124_fn [a_dict, a_name, (CVal.ptr o_buf), a_bufsize] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8" [CVal.null] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__config_dict_copy_str_L124_fn [a_dict, a_name, (CVal.ptr o_buf), a_bufsize] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8" [CVal.null] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_interpconfig_c__config_dict_copy_str_L124_fn [a_dict, a_name, (CVal.ptr o_buf), a_bufsize] h = (CVal.int 0))))

theorem c_Python_interpconfig_c__config_dict_copy_str_L124_thm : c_Python_interpconfig_c__config_dict_copy_str_L124_spec := by unfold c_Python_interpconfig_c__config_dict_copy_str_L124_spec c_Python_interpconfig_c__config_dict_copy_str_L124_fn; c_wp_loop

/-- Mirror of `Python/lock.c:302-306` (`PyEvent_Wait`). -/
def c_Python_lock_c_PyEvent_Wait_L302_fn (fuel : Nat) : CFunc :=
  { name := "PyEvent_Wait"
    pyFile := "Python/lock.c"
    lineStart := 302
    lineEnd := 306
    params := ["evt"]
    body := (.whileLoop fuel (.unop .not (.call "PyEvent_WaitTimed" [(.var "evt"), (.unop .neg (.int 1)), (.int 1)])) .nop) }

def c_Python_lock_c_PyEvent_Wait_L302_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_evt : CVal),
    (let s_1 := defaultCEnv "PyEvent_WaitTimed" [a_evt, (evalUnOp .neg (CVal.int 1)), (CVal.int 1)] h; (((evalUnOp .not s_1.1)).truthy = false → ((callCFuncHeap (c_Python_lock_c_PyEvent_Wait_L302_fn (fuel + 2)) [a_evt] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_lock_c_PyEvent_Wait_L302_fn (fuel + 2)) [a_evt] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "PyEvent_WaitTimed" [a_evt, (evalUnOp .neg (CVal.int 1)), (CVal.int 1)] h; let s_2 := defaultCEnv "PyEvent_WaitTimed" [a_evt, (evalUnOp .neg (CVal.int 1)), (CVal.int 1)] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap (c_Python_lock_c_PyEvent_Wait_L302_fn (fuel + 2)) [a_evt] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_lock_c_PyEvent_Wait_L302_fn (fuel + 2)) [a_evt] h).exc = (s_2.2).exc)))

theorem c_Python_lock_c_PyEvent_Wait_L302_thm : c_Python_lock_c_PyEvent_Wait_L302_spec := by unfold c_Python_lock_c_PyEvent_Wait_L302_spec c_Python_lock_c_PyEvent_Wait_L302_fn; c_wp_loop

/-- Mirror of `Python/lock.c:309-329` (`PyEvent_WaitTimed`). -/
def c_Python_lock_c_PyEvent_WaitTimed_L309_fn (fuel : Nat) : CFunc :=
  { name := "PyEvent_WaitTimed"
    pyFile := "Python/lock.c"
    lineStart := 309
    lineEnd := 329
    params := ["evt", "timeout_ns", "detach"]
    body := (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "v" "_Py_atomic_load_uint8" [(.unop .addr (.field (.var "evt") "v"))]) (.seq (.ifElse (.binop .eq (.var "v") (.int 1)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ifElse (.unop .not (.call "_Py_atomic_compare_exchange_uint8" [(.unop .addr (.field (.var "evt") "v")), (.unop .addr (.var "v")), (.int 2)])) .nop .nop) .nop) (.seq (.assignLocal "expected" (.int 2)) (.seq (.exprStmt (.call "_PyParkingLot_Park" [(.unop .addr (.field (.var "evt") "v")), (.unop .addr (.var "expected")), (.opaque "sizeof_" []), (.var "timeout_ns"), (.int 0), (.var "detach")])) (.ret (.binop .eq (.call "_Py_atomic_load_uint8" [(.unop .addr (.field (.var "evt") "v"))]) (.int 1)))))))))) }

def c_Python_lock_c_PyEvent_WaitTimed_L309_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_evt : Nat) (a_timeout_ns : CVal) (a_detach : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_evt "v"))] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Python_lock_c_PyEvent_WaitTimed_L309_fn (fuel + 2)) [(CVal.ptr o_evt), a_timeout_ns, a_detach] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_evt "v"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uint8" [(evalUnOp .addr (s_1.2.fields o_evt "v")), (evalUnOp .addr s_1.1), (CVal.int 2)] s_1.2; let s_3 := defaultCEnv "_PyParkingLot_Park" [(evalUnOp .addr (s_2.2.fields o_evt "v")), (evalUnOp .addr (CVal.int 2)), (CVal.opaque "sizeof_" []), a_timeout_ns, (CVal.int 0), a_detach] s_2.2; let s_4 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (s_3.2.fields o_evt "v"))] s_3.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_lock_c_PyEvent_WaitTimed_L309_fn (fuel + 2)) [(CVal.ptr o_evt), a_timeout_ns, a_detach] h = (evalBinOp .eq s_4.1 (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_evt "v"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uint8" [(evalUnOp .addr (s_1.2.fields o_evt "v")), (evalUnOp .addr s_1.1), (CVal.int 2)] s_1.2; let s_3 := defaultCEnv "_PyParkingLot_Park" [(evalUnOp .addr (s_2.2.fields o_evt "v")), (evalUnOp .addr (CVal.int 2)), (CVal.opaque "sizeof_" []), a_timeout_ns, (CVal.int 0), a_detach] s_2.2; let s_4 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (s_3.2.fields o_evt "v"))] s_3.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet (c_Python_lock_c_PyEvent_WaitTimed_L309_fn (fuel + 2)) [(CVal.ptr o_evt), a_timeout_ns, a_detach] h = (evalBinOp .eq s_4.1 (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_evt "v"))] h; let s_2 := defaultCEnv "_PyParkingLot_Park" [(evalUnOp .addr (s_1.2.fields o_evt "v")), (evalUnOp .addr (CVal.int 2)), (CVal.opaque "sizeof_" []), a_timeout_ns, (CVal.int 0), a_detach] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (s_2.2.fields o_evt "v"))] s_2.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_lock_c_PyEvent_WaitTimed_L309_fn (fuel + 2)) [(CVal.ptr o_evt), a_timeout_ns, a_detach] h = (evalBinOp .eq s_3.1 (CVal.int 1)))))

theorem c_Python_lock_c_PyEvent_WaitTimed_L309_thm : c_Python_lock_c_PyEvent_WaitTimed_L309_spec := by unfold c_Python_lock_c_PyEvent_WaitTimed_L309_spec c_Python_lock_c_PyEvent_WaitTimed_L309_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/malloc_closure.c:44-100` (`more_core`). -/
def c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel : Nat) : CFunc :=
  { name := "more_core"
    pyFile := "Modules/_ctypes/malloc_closure.c"
    lineStart := 44
    lineEnd := 100
    params := []
    body := (.seq (.ifElse (.unop .not (.var "_pagesize")) (.callAssign "_pagesize" "sysconf" [(.int 30)]) .nop) (.seq (.assignLocal "count" (.binop .div (.var "_pagesize") (.opaque "sizeof_ITEM" []))) (.seq (.assignLocal "mem_size" (.binop .mul (.var "count") (.opaque "sizeof_ITEM" []))) (.seq (.callAssign "item" "mmap" [(.int 0), (.var "mem_size"), (.binop .bor (.binop .bor (.int 1) (.int 2)) (.int 4)), (.binop .bor (.int 2) (.int 32)), (.unop .neg (.int 1)), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "item") (.unop .neg (.int 1))) (.ret .void) .nop) (.seq (.exprStmt (.call "_PyAnnotateMemoryMap" [(.var "item"), (.var "mem_size"), (.str "cpython:ctypes")])) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignField (.var "item") "next" (.var "free_list")) (.seq (.assignLocal "free_list" (.var "item")) (.assignLocal "item" (.binop .add (.var "item") (.int 1))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))))) }

def c_Modules__ctypes_malloc_closure_c_more_core_L44_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "sysconf" [(CVal.int 30)] h; let s_2 := defaultCEnv "mmap" [(CVal.int 0), (evalBinOp .mul (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])) (CVal.opaque "sizeof_ITEM" [])), (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 2)) (CVal.int 4)), (evalBinOp .bor (CVal.int 2) (CVal.int 32)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] s_1.2; (((evalUnOp .not CVal.null)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel + 2)) [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "sysconf" [(CVal.int 30)] h; let s_2 := defaultCEnv "mmap" [(CVal.int 0), (evalBinOp .mul (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])) (CVal.opaque "sizeof_ITEM" [])), (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 2)) (CVal.int 4)), (evalBinOp .bor (CVal.int 2) (CVal.int 32)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyAnnotateMemoryMap" [s_2.1, (evalBinOp .mul (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])) (CVal.opaque "sizeof_ITEM" [])), (CVal.str "cpython:ctypes")] s_2.2; (((evalUnOp .not CVal.null)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])))).truthy = false → ((callCFuncHeap (c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel + 2)) [] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel + 2)) [] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "sysconf" [(CVal.int 30)] h; let s_2 := defaultCEnv "mmap" [(CVal.int 0), (evalBinOp .mul (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])) (CVal.opaque "sizeof_ITEM" [])), (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 2)) (CVal.int 4)), (evalBinOp .bor (CVal.int 2) (CVal.int 32)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyAnnotateMemoryMap" [s_2.1, (evalBinOp .mul (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])) (CVal.opaque "sizeof_ITEM" [])), (CVal.str "cpython:ctypes")] s_2.2; (((evalUnOp .not CVal.null)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div s_1.1 (CVal.opaque "sizeof_ITEM" [])))).truthy = false → ((callCFuncHeap (c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel + 2)) [] h).fields = ((setFieldVal s_3.2 s_2.1 "next" CVal.null)).fields ∧ (callCFuncHeap (c_Modules__ctypes_malloc_closure_c_more_core_L44_fn (fuel + 2)) [] h).exc = ((setFieldVal s_3.2 s_2.1 "next" CVal.null)).exc)))

theorem c_Modules__ctypes_malloc_closure_c_more_core_L44_thm : c_Modules__ctypes_malloc_closure_c_more_core_L44_spec := by unfold c_Modules__ctypes_malloc_closure_c_more_core_L44_spec c_Modules__ctypes_malloc_closure_c_more_core_L44_fn; c_wp_loop

/-- Mirror of `Modules/_json.c:1772-1795` (`_encoder_iterate_dict_lock_held`). -/
def c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn (fuel : Nat) : CFunc :=
  { name := "_encoder_iterate_dict_lock_held"
    pyFile := "Modules/_json.c"
    lineStart := 1772
    lineEnd := 1795
    params := ["s", "writer", "first", "dct", "indent_level", "indent_cache", "separator"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "dct"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "value")])) (.seq (.ifElse (.binop .lt (.call "encoder_encode_key_value" [(.var "s"), (.var "writer"), (.var "first"), (.var "dct"), (.var "key"), (.var "value"), (.var "indent_level")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")]))))))) (.ret (.int 0)))) }

def c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_writer : CVal) (a_first : CVal) (a_dct : CVal) (a_indent_level : CVal) (a_indent_cache : CVal) (a_separator : CVal),
    (let s_1 := defaultCEnv "PyDict_Next" [a_dct, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = false → (callCFuncRet (c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn (fuel + 2)) [a_s, a_writer, a_first, a_dct, a_indent_level, a_indent_cache, a_separator] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [a_dct, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "encoder_encode_key_value" [a_s, a_writer, a_first, a_dct, CVal.null, CVal.null, a_indent_level] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn (fuel + 2)) [a_s, a_writer, a_first, a_dct, a_indent_level, a_indent_cache, a_separator] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [a_dct, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "encoder_encode_key_value" [a_s, a_writer, a_first, a_dct, CVal.null, CVal.null, a_indent_level] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_5.2; let s_7 := defaultCEnv "PyDict_Next" [a_dct, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_6.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_7.1).truthy = false → (callCFuncRet (c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn (fuel + 2)) [a_s, a_writer, a_first, a_dct, a_indent_level, a_indent_cache, a_separator] h = (CVal.int 0))))

theorem c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_thm : c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_spec := by unfold c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_spec c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn; c_wp_loop

/-- Mirror of `Modules/_json.c:1890-1913` (`_encoder_iterate_fast_seq_lock_held`). -/
def c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn (fuel : Nat) : CFunc :=
  { name := "_encoder_iterate_fast_seq_lock_held"
    pyFile := "Modules/_json.c"
    lineStart := 1890
    lineEnd := 1913
    params := ["s", "writer", "seq", "s_fast", "indent_level", "indent_cache", "separator"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "s_fast")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_SIZE" [(.var "s_fast")]) (.call "__cwp_PyTuple_GET_SIZE" [(.var "s_fast")]))) (.seq (.seq (.assignLocal "obj" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "s_fast")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "s_fast"), (.var "i")]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "s_fast"), (.var "i")]))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "obj")])) (.seq (.ifElse (.var "i") (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.var "separator")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.ifElse (.call "encoder_listencode_obj" [(.var "s"), (.var "writer"), (.var "obj"), (.var "indent_level"), (.var "indent_cache")]) (.seq (.exprStmt (.call "_PyErr_FormatNote" [(.str "when serializing %T item %zd"), (.var "seq"), (.var "i")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.unop .neg (.int 1))))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_writer : CVal) (a_seq : CVal) (o_s_fast : Nat) (a_indent_level : CVal) (a_indent_cache : CVal) (a_separator : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] h; (((evalBinOp .lt (CVal.int 0) (if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn (fuel + 2)) [a_s, a_writer, a_seq, (CVal.ptr o_s_fast), a_indent_level, a_indent_cache, a_separator] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] h; let s_2 := defaultCEnv "PyType_HasFeature" [((if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).2.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] (if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).2; let s_3 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_s_fast), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_s_fast), (CVal.int 0)] s_2.2; let s_5 := defaultCEnv "__cwp_Py_INCREF" [(if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).1] (if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).2; let s_6 := defaultCEnv "encoder_listencode_obj" [a_s, a_writer, (if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).1, a_indent_level, a_indent_cache] s_5.2; (((evalBinOp .lt (CVal.int 0) (if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).1)).truthy = true → ((CVal.int 0)).truthy = false → (s_6.1).truthy = true → (callCFuncRet (c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn (fuel + 2)) [a_s, a_writer, a_seq, (CVal.ptr o_s_fast), a_indent_level, a_indent_cache, a_separator] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] h; let s_2 := defaultCEnv "PyType_HasFeature" [((if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).2.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] (if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).2; let s_3 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_s_fast), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_s_fast), (CVal.int 0)] s_2.2; let s_5 := defaultCEnv "__cwp_Py_INCREF" [(if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).1] (if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).2; let s_6 := defaultCEnv "encoder_listencode_obj" [a_s, a_writer, (if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).1, a_indent_level, a_indent_cache] s_5.2; let s_7 := defaultCEnv "__cwp_Py_DECREF" [(if (s_2.1).truthy then (s_3.1, s_3.2) else (s_4.1, s_4.2)).1] s_6.2; let s_8 := defaultCEnv "PyType_HasFeature" [(s_7.2.fields o_s_fast "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_7.2; (((evalBinOp .lt (CVal.int 0) (if (s_1.1).truthy then ((s_1.2.fields o_s_fast "__size__"), s_1.2) else ((s_1.2.fields o_s_fast "__size__"), s_1.2)).1)).truthy = true → ((CVal.int 0)).truthy = false → (s_6.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if (s_8.1).truthy then ((s_8.2.fields o_s_fast "__size__"), s_8.2) else ((s_8.2.fields o_s_fast "__size__"), s_8.2)).1)).truthy = false → (callCFuncRet (c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn (fuel + 2)) [a_s, a_writer, a_seq, (CVal.ptr o_s_fast), a_indent_level, a_indent_cache, a_separator] h = (CVal.int 0))))

theorem c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_thm : c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_spec := by unfold c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_spec c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn; c_wp_loop

/-- Mirror of `Modules/rotatingtree.c:35-46` (`RotatingTree_Add`). -/
def c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel : Nat) : CFunc :=
  { name := "RotatingTree_Add"
    pyFile := "Modules/rotatingtree.c"
    lineStart := 35
    lineEnd := 46
    params := ["root", "node"]
    body := (.seq (.whileLoop fuel (.binop .ne (.unop .deref (.var "root")) (.int 0)) (.ifElse (.binop .lt (.field (.var "node") "key") (.field (.unop .deref (.var "root")) "key")) (.assignLocal "root" (.unop .addr (.field (.unop .deref (.var "root")) "left"))) (.assignLocal "root" (.unop .addr (.field (.unop .deref (.var "root")) "right"))))) (.seq (.assignField (.var "node") "left" (.int 0)) (.seq (.assignField (.var "node") "right" (.int 0)) (.exprStmt (.var "node"))))) }

def c_Modules_rotatingtree_c_RotatingTree_Add_L35_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_root : CVal) (o_node : Nat),
    (((evalBinOp .ne (evalUnOp .deref a_root) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "left" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "right" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "left" → f' ≠ "right" → (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node f' = h.fields o_node f'))) ∧
    (((evalBinOp .ne (evalUnOp .deref a_root) (CVal.int 0))).truthy = true → ((evalBinOp .lt (h.fields o_node "key") (fieldVal h (evalUnOp .deref a_root) "key"))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (evalUnOp .deref a_root) "left"))) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "left" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "right" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "left" → f' ≠ "right" → (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node f' = h.fields o_node f'))) ∧
    (((evalBinOp .ne (evalUnOp .deref a_root) (CVal.int 0))).truthy = true → ((evalBinOp .lt (h.fields o_node "key") (fieldVal h (evalUnOp .deref a_root) "key"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (evalUnOp .deref a_root) "right"))) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "left" = (CVal.int 0) ∧ (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node "right" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "left" → f' ≠ "right" → (callCFuncHeap (c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn (fuel + 2)) [a_root, (CVal.ptr o_node)] h).fields o_node f' = h.fields o_node f')))

theorem c_Modules_rotatingtree_c_RotatingTree_Add_L35_thm : c_Modules_rotatingtree_c_RotatingTree_Add_L35_spec := by unfold c_Modules_rotatingtree_c_RotatingTree_Add_L35_spec c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn; c_wp_loop

/-- Mirror of `Objects/iterobject.c:86-105` (`iter_len`). -/
def c_Objects_iterobject_c_iter_len_L86_fn : CFunc :=
  { name := "iter_len"
    pyFile := "Objects/iterobject.c"
    lineStart := 86
    lineEnd := 105
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.ifElse (.field (.var "it") "it_seq") (.seq (.ifElse (.call "_PyObject_HasLen" [(.field (.var "it") "it_seq")]) (.seq (.callAssign "seqsize" "PySequence_Size" [(.field (.var "it") "it_seq")]) (.ifElse (.binop .eq (.var "seqsize") (.unop .neg (.int 1))) (.ret (.int 0)) .nop)) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))) (.seq (.assignLocal "len" (.binop .sub (.var "seqsize") (.field (.var "it") "it_index"))) (.ifElse (.binop .ge (.var "len") (.int 0)) (.ret (.call "PyLong_FromSsize_t" [(.var "len")])) .nop))) .nop) (.ret (.call "PyLong_FromLong" [(.int 0)])))) }

def c_Objects_iterobject_c_iter_len_L86_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_PyObject_HasLen" [(h.fields o_op "it_seq")] h; let s_2 := defaultCEnv "PySequence_Size" [(s_1.2.fields o_op "it_seq")] s_1.2; (((h.fields o_op "it_seq")).truthy = true → (s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_iterobject_c_iter_len_L86_fn [(CVal.ptr o_op), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_HasLen" [(h.fields o_op "it_seq")] h; let s_2 := defaultCEnv "PySequence_Size" [(s_1.2.fields o_op "it_seq")] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .sub s_2.1 (s_2.2.fields o_op "it_index"))] s_2.2; (((h.fields o_op "it_seq")).truthy = true → (s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_2.1 (s_2.2.fields o_op "it_index")) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_iterobject_c_iter_len_L86_fn [(CVal.ptr o_op), a__unused_ignored] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_HasLen" [(h.fields o_op "it_seq")] h; let s_2 := defaultCEnv "PySequence_Size" [(s_1.2.fields o_op "it_seq")] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] s_2.2; (((h.fields o_op "it_seq")).truthy = true → (s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_2.1 (s_2.2.fields o_op "it_index")) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_len_L86_fn [(CVal.ptr o_op), a__unused_ignored] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_HasLen" [(h.fields o_op "it_seq")] h; (((h.fields o_op "it_seq")).truthy = true → (s_1.1).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_len_L86_fn [(CVal.ptr o_op), a__unused_ignored] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] h; (((h.fields o_op "it_seq")).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_len_L86_fn [(CVal.ptr o_op), a__unused_ignored] h = s_1.1)))

theorem c_Objects_iterobject_c_iter_len_L86_thm : c_Objects_iterobject_c_iter_len_L86_spec := by unfold c_Objects_iterobject_c_iter_len_L86_spec c_Objects_iterobject_c_iter_len_L86_fn; c_wp_loop

/-- Mirror of `Objects/iterobject.c:110-123` (`iter_reduce`). -/
def c_Objects_iterobject_c_iter_reduce_L110_fn : CFunc :=
  { name := "iter_reduce"
    pyFile := "Objects/iterobject.c"
    lineStart := 110
    lineEnd := 123
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.callAssign "iter" "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]) (.ifElse (.binop .ne (.field (.var "it") "it_seq") (.int 0)) (.ret (.call "Py_BuildValue" [(.str "N(O)n"), (.var "iter"), (.field (.var "it") "it_seq"), (.field (.var "it") "it_index")])) (.ret (.call "Py_BuildValue" [(.str "N(())"), (.var "iter")]))))) }

def c_Objects_iterobject_c_iter_reduce_L110_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "N(O)n"), s_1.1, (s_1.2.fields o_op "it_seq"), (s_1.2.fields o_op "it_index")] s_1.2; (((evalBinOp .ne (s_1.2.fields o_op "it_seq") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_iterobject_c_iter_reduce_L110_fn [(CVal.ptr o_op), a__unused_ignored] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "N(())"), s_1.1] s_1.2; (((evalBinOp .ne (s_1.2.fields o_op "it_seq") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_reduce_L110_fn [(CVal.ptr o_op), a__unused_ignored] h = s_2.1)))

theorem c_Objects_iterobject_c_iter_reduce_L110_thm : c_Objects_iterobject_c_iter_reduce_L110_spec := by unfold c_Objects_iterobject_c_iter_reduce_L110_spec c_Objects_iterobject_c_iter_reduce_L110_fn; c_wp_loop

/-- Mirror of `Objects/listobject.c:741-762` (`_PyList_BinarySlice`). -/
def c_Objects_listobject_c__PyList_BinarySlice_L741_fn : CFunc :=
  { name := "_PyList_BinarySlice"
    pyFile := "Objects/listobject.c"
    lineStart := 741
    lineEnd := 762
    params := ["container", "start", "stop"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "istart" (.int 0)) (.seq (.assignLocal "istop" (.int 9223372036854775807)) (.seq (.ifElse (.unop .not (.call "_PyEval_SliceIndex" [(.var "start"), (.unop .addr (.var "istart"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "_PyEval_SliceIndex" [(.var "stop"), (.unop .addr (.var "istop"))])) (.ret (.int 0)) .nop) (.seq (.seq (.callAssign "len" "_Py_SIZE_impl" [(.var "container")]) (.seq (.exprStmt (.call "PySlice_AdjustIndices" [(.var "len"), (.unop .addr (.var "istart")), (.unop .addr (.var "istop")), (.int 1)])) (.callAssign "ret" "list_slice_lock_held" [(.var "container"), (.var "istart"), (.var "istop")]))) (.ret (.var "ret")))))))) }

def c_Objects_listobject_c__PyList_BinarySlice_L741_spec : Prop :=
  ∀ (h : CHeap) (a_container : CVal) (a_start : CVal) (a_stop : CVal),
    (let s_1 := defaultCEnv "_PyEval_SliceIndex" [a_start, (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_listobject_c__PyList_BinarySlice_L741_fn [a_container, a_start, a_stop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyEval_SliceIndex" [a_start, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_SliceIndex" [a_stop, (evalUnOp .addr (CVal.int 9223372036854775807))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_listobject_c__PyList_BinarySlice_L741_fn [a_container, a_start, a_stop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyEval_SliceIndex" [a_start, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_SliceIndex" [a_stop, (evalUnOp .addr (CVal.int 9223372036854775807))] s_1.2; let s_3 := defaultCEnv "_Py_SIZE_impl" [a_container] s_2.2; let s_4 := defaultCEnv "PySlice_AdjustIndices" [s_3.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 9223372036854775807)), (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "list_slice_lock_held" [a_container, (CVal.int 0), (CVal.int 9223372036854775807)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_listobject_c__PyList_BinarySlice_L741_fn [a_container, a_start, a_stop] h = s_5.1)))

theorem c_Objects_listobject_c__PyList_BinarySlice_L741_thm : c_Objects_listobject_c__PyList_BinarySlice_L741_spec := by unfold c_Objects_listobject_c__PyList_BinarySlice_L741_spec c_Objects_listobject_c__PyList_BinarySlice_L741_fn; c_wp_loop

/-- Mirror of `Objects/listobject.c:2751-2764` (`merge_force_collapse`). -/
def c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel : Nat) : CFunc :=
  { name := "merge_force_collapse"
    pyFile := "Objects/listobject.c"
    lineStart := 2751
    lineEnd := 2764
    params := ["ms"]
    body := (.seq (.assignLocal "p" (.field (.var "ms") "pending")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.whileLoop fuel (.binop .gt (.field (.var "ms") "n") (.int 1)) (.seq (.assignLocal "n" (.binop .sub (.field (.var "ms") "n") (.int 2))) (.seq (.ifElse (.binop .and (.binop .gt (.var "n") (.int 0)) (.binop .lt (.field (.index (.var "p") (.binop .sub (.var "n") (.int 1))) "len") (.field (.index (.var "p") (.binop .add (.var "n") (.int 1))) "len"))) (.assignLocal "n" (.binop .sub (.var "n") (.int 1))) .nop) (.ifElse (.binop .lt (.call "merge_at" [(.var "ms"), (.var "n")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))) (.ret (.int 0))))) }

def c_Objects_listobject_c_merge_force_collapse_L2751_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ms : Nat),
    (((evalBinOp .gt (h.fields o_ms "n") (CVal.int 1))).truthy = false → (callCFuncRet (c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel + 2)) [(CVal.ptr o_ms)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "merge_at" [(CVal.ptr o_ms), (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))] h; (((evalBinOp .gt (h.fields o_ms "n") (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 0)) (evalBinOp .lt (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len") (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .add (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len")))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel + 2)) [(CVal.ptr o_ms)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "merge_at" [(CVal.ptr o_ms), (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))] h; (((evalBinOp .gt (h.fields o_ms "n") (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 0)) (evalBinOp .lt (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len") (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .add (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len")))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (s_1.2.fields o_ms "n") (CVal.int 1))).truthy = false → (callCFuncRet (c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel + 2)) [(CVal.ptr o_ms)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "merge_at" [(CVal.ptr o_ms), (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2))] h; (((evalBinOp .gt (h.fields o_ms "n") (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 0)) (evalBinOp .lt (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len") (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .add (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len")))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel + 2)) [(CVal.ptr o_ms)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "merge_at" [(CVal.ptr o_ms), (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2))] h; (((evalBinOp .gt (h.fields o_ms "n") (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 0)) (evalBinOp .lt (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .sub (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len") (fieldVal h (indexVal h (h.fields o_ms "pending") (evalBinOp .add (evalBinOp .sub (h.fields o_ms "n") (CVal.int 2)) (CVal.int 1))) "len")))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (s_1.2.fields o_ms "n") (CVal.int 1))).truthy = false → (callCFuncRet (c_Objects_listobject_c_merge_force_collapse_L2751_fn (fuel + 2)) [(CVal.ptr o_ms)] h = (CVal.int 0))))

theorem c_Objects_listobject_c_merge_force_collapse_L2751_thm : c_Objects_listobject_c_merge_force_collapse_L2751_spec := by unfold c_Objects_listobject_c_merge_force_collapse_L2751_spec c_Objects_listobject_c_merge_force_collapse_L2751_fn; c_wp_loop

/-- Mirror of `Objects/sliceobject.c:121-142` (`_PyBuildSlice_Consume2`). -/
def c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_fn : CFunc :=
  { name := "_PyBuildSlice_Consume2"
    pyFile := "Objects/sliceobject.c"
    lineStart := 121
    lineEnd := 142
    params := ["start", "stop", "step"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "slices"))]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.callAssign "obj" "_PyObject_GC_New" [(.unop .addr (.var "PySlice_Type"))]) (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop)) .nop) (.seq (.assignField (.var "obj") "start" (.var "start")) (.seq (.assignField (.var "obj") "stop" (.var "stop")) (.seq (.assignField (.var "obj") "step" (.call "_Py_NewRef" [(.var "step")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/sliceobject.c"), (.int 136), (.var "obj")])) (.seq (.ret (.var "obj")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "start")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "stop")])) (.ret (.int 0)))))))))))) }

def c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_spec : Prop :=
  ∀ (h : CHeap) (a_start : CVal) (a_stop : CVal) (a_step : CVal),
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "slices"))] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "slices"))] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "slices"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_fn [a_start, a_stop, a_step] h = s_2.1)))

theorem c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_thm : c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_spec := by unfold c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_spec c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_fn; c_wp_loop

/-- Mirror of `Objects/sliceobject.c:145-158` (`PySlice_New`). -/
def c_Objects_sliceobject_c_PySlice_New_L145_fn : CFunc :=
  { name := "PySlice_New"
    pyFile := "Objects/sliceobject.c"
    lineStart := 145
    lineEnd := 158
    params := ["start", "stop", "step"]
    body := (.seq (.ifElse (.binop .eq (.var "step") (.int 0)) (.assignLocal "step" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .eq (.var "start") (.int 0)) (.assignLocal "start" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .eq (.var "stop") (.int 0)) (.assignLocal "stop" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_PyBuildSlice_Consume2" [(.call "_Py_NewRef" [(.var "start")]), (.call "_Py_NewRef" [(.var "stop")]), (.var "step")]))))) }

def c_Objects_sliceobject_c_PySlice_New_L145_spec : Prop :=
  ∀ (h : CHeap) (a_start : CVal) (a_stop : CVal) (a_step : CVal),
    (let s_1 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = true → ((evalBinOp .eq a_start (CVal.int 0))).truthy = true → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_Py_NewRef" [a_stop] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = true → ((evalBinOp .eq a_start (CVal.int 0))).truthy = true → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_start] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = true → ((evalBinOp .eq a_start (CVal.int 0))).truthy = false → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_start] h; let s_2 := defaultCEnv "_Py_NewRef" [a_stop] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = true → ((evalBinOp .eq a_start (CVal.int 0))).truthy = false → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, a_step] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = false → ((evalBinOp .eq a_start (CVal.int 0))).truthy = true → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_Py_NewRef" [a_stop] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, a_step] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = false → ((evalBinOp .eq a_start (CVal.int 0))).truthy = true → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_start] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, a_step] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = false → ((evalBinOp .eq a_start (CVal.int 0))).truthy = false → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_start] h; let s_2 := defaultCEnv "_Py_NewRef" [a_stop] s_1.2; let s_3 := defaultCEnv "_PyBuildSlice_Consume2" [s_1.1, s_2.1, a_step] s_2.2; (((evalBinOp .eq a_step (CVal.int 0))).truthy = false → ((evalBinOp .eq a_start (CVal.int 0))).truthy = false → ((evalBinOp .eq a_stop (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_PySlice_New_L145_fn [a_start, a_stop, a_step] h = s_3.1)))

theorem c_Objects_sliceobject_c_PySlice_New_L145_thm : c_Objects_sliceobject_c_PySlice_New_L145_spec := by unfold c_Objects_sliceobject_c_PySlice_New_L145_spec c_Objects_sliceobject_c_PySlice_New_L145_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find_max_char.h:20-44` (`stringlib_find_max_char`). -/
def c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_find_max_char"
    pyFile := "Objects/stringlib/find_max_char.h"
    lineStart := 20
    lineEnd := 44
    params := ["begin", "end"]
    body := (.seq (.assignLocal "p" (.var "begin")) (.seq (.assignLocal "_end" (.var "end")) (.seq (.whileLoop fuel (.binop .lt (.var "p") (.var "_end")) (.seq (.ifElse (.unop .not (.binop .band (.var "p") (.binop .sub (.int 8) (.int 1)))) (.seq (.assignLocal "_p" (.var "p")) (.seq (.whileLoop fuel (.binop .le (.binop .add (.var "_p") (.int 8)) (.var "_end")) (.seq (.assignLocal "value" (.unop .deref (.var "_p"))) (.seq (.ifElse (.binop .band (.var "value") (.int 9259542123273814144)) (.ret (.int 255)) .nop) (.assignLocal "_p" (.binop .add (.var "_p") (.int 8)))))) (.seq (.assignLocal "p" (.var "_p")) (.ifElse (.binop .eq (.var "p") (.var "_end")) .nop .nop)))) .nop) (.ifElse (.binop .band (.unop .deref (.binop .add (.var "p") (.int 1))) (.int 128)) (.ret (.int 255)) .nop))) (.ret (.int 127))))) }

def c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_begin : CVal) (a_end : CVal),
    (((evalBinOp .lt a_begin a_end)).truthy = false → (callCFuncRet (c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_fn (fuel + 2)) [a_begin, a_end] h = (CVal.int 127)))

theorem c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_thm : c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_spec := by unfold c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_spec c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/find_max_char.h:59-123` (`stringlib_find_max_char`). -/
def c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_find_max_char"
    pyFile := "Objects/stringlib/find_max_char.h"
    lineStart := 59
    lineEnd := 123
    params := ["begin", "end"]
    body := (.seq (.assignLocal "p" (.var "begin")) (.seq (.assignLocal "_end" (.var "end")) (.seq (.whileLoop fuel (.binop .lt (.var "p") (.var "_end")) (.seq (.ifElse (.unop .not (.binop .band (.var "p") (.binop .sub (.int 8) (.int 1)))) (.seq (.assignLocal "_p" (.var "p")) (.seq (.whileLoop fuel (.binop .le (.binop .add (.var "_p") (.int 8)) (.var "_end")) (.seq (.assignLocal "value" (.unop .deref (.var "_p"))) (.seq (.ifElse (.binop .band (.var "value") (.int 9259542123273814144)) (.ret (.int 255)) .nop) (.assignLocal "_p" (.binop .add (.var "_p") (.int 8)))))) (.seq (.assignLocal "p" (.var "_p")) (.ifElse (.binop .eq (.var "p") (.var "_end")) .nop .nop)))) .nop) (.ifElse (.binop .band (.unop .deref (.binop .add (.var "p") (.int 1))) (.int 128)) (.ret (.int 255)) .nop))) (.ret (.int 127))))) }

def c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_begin : CVal) (a_end : CVal),
    (((evalBinOp .lt a_begin a_end)).truthy = false → (callCFuncRet (c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_fn (fuel + 2)) [a_begin, a_end] h = (CVal.int 127)))

theorem c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_thm : c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_spec := by unfold c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_spec c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/join.h:156-172` (`stringlib_bytes_join`). -/
def c_Objects_stringlib_join_h_stringlib_bytes_join_L156_fn : CFunc :=
  { name := "stringlib_bytes_join"
    pyFile := "Objects/stringlib/join.h"
    lineStart := 156
    lineEnd := 172
    params := ["sep", "iterable"]
    body := (.seq (.callAssign "seq" "PySequence_Fast" [(.var "iterable"), (.str "can only join an iterable")]) (.seq (.ifElse (.binop .eq (.var "seq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_BEGIN_CRITICAL_SECTION_SEQUENCE_FAST" [(.var "iterable")])) (.seq (.callAssign "res" "asciilib_bytes_join_lock_held" [(.var "sep"), (.var "seq")]) (.seq (.exprStmt (.call "Py_END_CRITICAL_SECTION_SEQUENCE_FAST" [])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.ret (.var "res")))))))) }

def c_Objects_stringlib_join_h_stringlib_bytes_join_L156_spec : Prop :=
  ∀ (h : CHeap) (a_sep : CVal) (a_iterable : CVal),
    (let s_1 := defaultCEnv "PySequence_Fast" [a_iterable, (CVal.str "can only join an iterable")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_join_h_stringlib_bytes_join_L156_fn [a_sep, a_iterable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySequence_Fast" [a_iterable, (CVal.str "can only join an iterable")] h; let s_2 := defaultCEnv "Py_BEGIN_CRITICAL_SECTION_SEQUENCE_FAST" [a_iterable] s_1.2; let s_3 := defaultCEnv "asciilib_bytes_join_lock_held" [a_sep, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_stringlib_join_h_stringlib_bytes_join_L156_fn [a_sep, a_iterable] h = s_3.1)))

theorem c_Objects_stringlib_join_h_stringlib_bytes_join_L156_thm : c_Objects_stringlib_join_h_stringlib_bytes_join_L156_spec := by unfold c_Objects_stringlib_join_h_stringlib_bytes_join_L156_spec c_Objects_stringlib_join_h_stringlib_bytes_join_L156_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/partition.h:12-67` (`stringlib_partition`). -/
def c_Objects_stringlib_partition_h_stringlib_partition_L12_fn : CFunc :=
  { name := "stringlib_partition"
    pyFile := "Objects/stringlib/partition.h"
    lineStart := 12
    lineEnd := 67
    params := ["str_obj", "str", "str_len", "sep_obj", "sep", "sep_len"]
    body := (.seq (.ifElse (.binop .eq (.var "sep_len") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "empty separator")])) (.ret (.int 0))) .nop) (.seq (.callAssign "out" "PyTuple_New" [(.int 3)]) (.seq (.ifElse (.unop .not (.var "out")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "str_obj")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 0), (.var "str_obj")])) (.seq (.callAssign "empty" "STRINGLIB_GET_EMPTY" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "empty") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "empty")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 1), (.var "empty")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "empty")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 2), (.var "empty")])) (.ret (.var "out")))))))))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 0), (.call "_PyUnicode_FromASCII" [(.var "str"), (.var "pos")])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "sep_obj")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 1), (.var "sep_obj")])) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.var "sep_len"))) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 2), (.call "_PyUnicode_FromASCII" [(.binop .add (.var "str") (.var "pos")), (.binop .sub (.var "str_len") (.var "pos"))])])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "out")])) (.ret (.int 0))) .nop) (.ret (.var "out")))))))))))) }

def c_Objects_stringlib_partition_h_stringlib_partition_L12_spec : Prop :=
  ∀ (h : CHeap) (o_str_obj : Nat) (a_str : CVal) (a_str_len : CVal) (o_sep_obj : Nat) (a_sep : CVal) (a_sep_len : CVal),
    (((evalBinOp .eq a_sep_len (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_stringlib_partition_h_stringlib_partition_L12_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h).exc.isSome = true ∧ callCFuncRet c_Objects_stringlib_partition_h_stringlib_partition_L12_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 3)] h; (((evalBinOp .eq a_sep_len (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_partition_h_stringlib_partition_L12_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h = (CVal.int 0))))

theorem c_Objects_stringlib_partition_h_stringlib_partition_L12_thm : c_Objects_stringlib_partition_h_stringlib_partition_L12_spec := by unfold c_Objects_stringlib_partition_h_stringlib_partition_L12_spec c_Objects_stringlib_partition_h_stringlib_partition_L12_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-Python-tokenize-c-tokenizeriter-new-impl-L57"
    pyFile := "Python/Python-tokenize.c"
    pyFns := ["tokenizeriter_new_impl"]
    statement := "tokenizeriter_new_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/Python-tokenize.c:57-86"
    status := .proven
    prop := ``c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_spec
    thm := some ``c_Python_Python_tokenize_c_tokenizeriter_new_impl_L57_thm },
  { id := "c-wp-Python-dtoa-c-ratio-L1088"
    pyFile := "Python/dtoa.c"
    pyFns := ["ratio"]
    statement := "ratio satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/dtoa.c:1088-1103"
    status := .proven
    prop := ``c_Python_dtoa_c_ratio_L1088_spec
    thm := some ``c_Python_dtoa_c_ratio_L1088_thm },
  { id := "c-wp-Python-frame-c-PyFrame-ClearLocals-L93"
    pyFile := "Python/frame.c"
    pyFns := ["_PyFrame_ClearLocals"]
    statement := "_PyFrame_ClearLocals satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/frame.c:93-104"
    status := .proven
    prop := ``c_Python_frame_c__PyFrame_ClearLocals_L93_spec
    thm := some ``c_Python_frame_c__PyFrame_ClearLocals_L93_thm },
  { id := "c-wp-Objects-stringlib-find-h-stringlib-find-L7"
    pyFile := "Objects/stringlib/find.h"
    pyFns := ["stringlib_find"]
    statement := "stringlib_find satisfies exact postconditions on all 1 branch path(s)"
    source := "Objects/stringlib/find.h:7-24"
    status := .proven
    prop := ``c_Objects_stringlib_find_h_stringlib_find_L7_spec
    thm := some ``c_Objects_stringlib_find_h_stringlib_find_L7_thm },
  { id := "c-wp-Objects-stringlib-find-h-stringlib-rfind-L26"
    pyFile := "Objects/stringlib/find.h"
    pyFns := ["stringlib_rfind"]
    statement := "stringlib_rfind satisfies exact postconditions on all 1 branch path(s)"
    source := "Objects/stringlib/find.h:26-43"
    status := .proven
    prop := ``c_Objects_stringlib_find_h_stringlib_rfind_L26_spec
    thm := some ``c_Objects_stringlib_find_h_stringlib_rfind_L26_thm },
  { id := "c-wp-Objects-stringlib-find-h-stringlib-find-slice-L45"
    pyFile := "Objects/stringlib/find.h"
    pyFns := ["stringlib_find_slice"]
    statement := "stringlib_find_slice satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/find.h:45-51"
    status := .proven
    prop := ``c_Objects_stringlib_find_h_stringlib_find_slice_L45_spec
    thm := some ``c_Objects_stringlib_find_h_stringlib_find_slice_L45_thm },
  { id := "c-wp-Objects-stringlib-find-h-stringlib-rfind-slice-L53"
    pyFile := "Objects/stringlib/find.h"
    pyFns := ["stringlib_rfind_slice"]
    statement := "stringlib_rfind_slice satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/find.h:53-59"
    status := .proven
    prop := ``c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_spec
    thm := some ``c_Objects_stringlib_find_h_stringlib_rfind_slice_L53_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-richcompare-L247"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_richcompare"]
    statement := "pysqlite_row_richcompare satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/row.c:247-266"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_richcompare_L247_thm },
  { id := "c-wp-Modules-stat-c-stat-filemode-L453"
    pyFile := "Modules/_stat.c"
    pyFns := ["stat_filemode"]
    statement := "stat_filemode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_stat.c:453-465"
    status := .proven
    prop := ``c_Modules__stat_c_stat_filemode_L453_spec
    thm := some ``c_Modules__stat_c_stat_filemode_L453_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-ZoneInfo-from-file-impl-L434"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_ZoneInfo_from_file_impl"]
    statement := "zoneinfo_ZoneInfo_from_file_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_zoneinfo.c:434-466"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_thm },
  { id := "c-wp-Modules-rotatingtree-c-RotatingTree-Enum-L111"
    pyFile := "Modules/rotatingtree.c"
    pyFns := ["RotatingTree_Enum"]
    statement := "RotatingTree_Enum satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/rotatingtree.c:111-125"
    status := .proven
    prop := ``c_Modules_rotatingtree_c_RotatingTree_Enum_L111_spec
    thm := some ``c_Modules_rotatingtree_c_RotatingTree_Enum_L111_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-New-L60"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_New"]
    statement := "PyCapsule_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/capsule.c:60-83"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_New_L60_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_New_L60_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-SetTraverse-L206"
    pyFile := "Objects/capsule.c"
    pyFns := ["_PyCapsule_SetTraverse"]
    statement := "_PyCapsule_SetTraverse satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/capsule.c:206-226"
    status := .proven
    prop := ``c_Objects_capsule_c__PyCapsule_SetTraverse_L206_spec
    thm := some ``c_Objects_capsule_c__PyCapsule_SetTraverse_L206_thm },
  { id := "c-wp-Objects-sentinelobject-c-caller-L32"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["caller"]
    statement := "caller satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/sentinelobject.c:32-47"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_caller_L32_spec
    thm := some ``c_Objects_sentinelobject_c_caller_L32_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-new-with-module-L50"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_new_with_module"]
    statement := "sentinel_new_with_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/sentinelobject.c:50-63"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_new_with_module_L50_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_new_with_module_L50_thm },
  { id := "c-wp-Parser-tokenizer-readline-tokenizer-c-PyTokenizer-FromReadline-L105"
    pyFile := "Parser/tokenizer/readline_tokenizer.c"
    pyFns := ["_PyTokenizer_FromReadline"]
    statement := "_PyTokenizer_FromReadline satisfies exact postconditions on all 5 branch path(s)"
    source := "Parser/tokenizer/readline_tokenizer.c:105-131"
    status := .proven
    prop := ``c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_spec
    thm := some ``c_Parser_tokenizer_readline_tokenizer_c__PyTokenizer_FromReadline_L105_thm },
  { id := "c-wp-Parser-tokenizer-string-tokenizer-c-tok-underflow-string-L8"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    pyFns := ["tok_underflow_string"]
    statement := "tok_underflow_string satisfies exact postconditions on all 5 branch path(s)"
    source := "Parser/tokenizer/string_tokenizer.c:8-27"
    status := .proven
    prop := ``c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_spec
    thm := some ``c_Parser_tokenizer_string_tokenizer_c_tok_underflow_string_L8_thm },
  { id := "c-wp-Parser-tokenizer-string-tokenizer-c-PyTokenizer-FromString-L131"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    pyFns := ["_PyTokenizer_FromString"]
    statement := "_PyTokenizer_FromString satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/tokenizer/string_tokenizer.c:131-148"
    status := .proven
    prop := ``c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_spec
    thm := some ``c_Parser_tokenizer_string_tokenizer_c__PyTokenizer_FromString_L131_thm },
  { id := "c-wp-Python-interpconfig-c-config-dict-copy-str-L124"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_config_dict_copy_str"]
    statement := "_config_dict_copy_str satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/interpconfig.c:124-145"
    status := .proven
    prop := ``c_Python_interpconfig_c__config_dict_copy_str_L124_spec
    thm := some ``c_Python_interpconfig_c__config_dict_copy_str_L124_thm },
  { id := "c-wp-Python-lock-c-PyEvent-Wait-L302"
    pyFile := "Python/lock.c"
    pyFns := ["PyEvent_Wait"]
    statement := "PyEvent_Wait satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/lock.c:302-306"
    status := .proven
    prop := ``c_Python_lock_c_PyEvent_Wait_L302_spec
    thm := some ``c_Python_lock_c_PyEvent_Wait_L302_thm },
  { id := "c-wp-Python-lock-c-PyEvent-WaitTimed-L309"
    pyFile := "Python/lock.c"
    pyFns := ["PyEvent_WaitTimed"]
    statement := "PyEvent_WaitTimed satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/lock.c:309-329"
    status := .proven
    prop := ``c_Python_lock_c_PyEvent_WaitTimed_L309_spec
    thm := some ``c_Python_lock_c_PyEvent_WaitTimed_L309_thm },
  { id := "c-wp-Modules-ctypes-malloc-closure-c-more-core-L44"
    pyFile := "Modules/_ctypes/malloc_closure.c"
    pyFns := ["more_core"]
    statement := "more_core satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/malloc_closure.c:44-100"
    status := .proven
    prop := ``c_Modules__ctypes_malloc_closure_c_more_core_L44_spec
    thm := some ``c_Modules__ctypes_malloc_closure_c_more_core_L44_thm },
  { id := "c-wp-Modules-json-c-encoder-iterate-dict-lock-held-L1772"
    pyFile := "Modules/_json.c"
    pyFns := ["_encoder_iterate_dict_lock_held"]
    statement := "_encoder_iterate_dict_lock_held satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_json.c:1772-1795"
    status := .proven
    prop := ``c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_spec
    thm := some ``c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_thm },
  { id := "c-wp-Modules-json-c-encoder-iterate-fast-seq-lock-held-L1890"
    pyFile := "Modules/_json.c"
    pyFns := ["_encoder_iterate_fast_seq_lock_held"]
    statement := "_encoder_iterate_fast_seq_lock_held satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_json.c:1890-1913"
    status := .proven
    prop := ``c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_spec
    thm := some ``c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_thm },
  { id := "c-wp-Modules-rotatingtree-c-RotatingTree-Add-L35"
    pyFile := "Modules/rotatingtree.c"
    pyFns := ["RotatingTree_Add"]
    statement := "RotatingTree_Add satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/rotatingtree.c:35-46"
    status := .proven
    prop := ``c_Modules_rotatingtree_c_RotatingTree_Add_L35_spec
    thm := some ``c_Modules_rotatingtree_c_RotatingTree_Add_L35_thm },
  { id := "c-wp-Objects-iterobject-c-iter-len-L86"
    pyFile := "Objects/iterobject.c"
    pyFns := ["iter_len"]
    statement := "iter_len satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/iterobject.c:86-105"
    status := .proven
    prop := ``c_Objects_iterobject_c_iter_len_L86_spec
    thm := some ``c_Objects_iterobject_c_iter_len_L86_thm },
  { id := "c-wp-Objects-iterobject-c-iter-reduce-L110"
    pyFile := "Objects/iterobject.c"
    pyFns := ["iter_reduce"]
    statement := "iter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/iterobject.c:110-123"
    status := .proven
    prop := ``c_Objects_iterobject_c_iter_reduce_L110_spec
    thm := some ``c_Objects_iterobject_c_iter_reduce_L110_thm },
  { id := "c-wp-Objects-listobject-c-PyList-BinarySlice-L741"
    pyFile := "Objects/listobject.c"
    pyFns := ["_PyList_BinarySlice"]
    statement := "_PyList_BinarySlice satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/listobject.c:741-762"
    status := .proven
    prop := ``c_Objects_listobject_c__PyList_BinarySlice_L741_spec
    thm := some ``c_Objects_listobject_c__PyList_BinarySlice_L741_thm },
  { id := "c-wp-Objects-listobject-c-merge-force-collapse-L2751"
    pyFile := "Objects/listobject.c"
    pyFns := ["merge_force_collapse"]
    statement := "merge_force_collapse satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/listobject.c:2751-2764"
    status := .proven
    prop := ``c_Objects_listobject_c_merge_force_collapse_L2751_spec
    thm := some ``c_Objects_listobject_c_merge_force_collapse_L2751_thm },
  { id := "c-wp-Objects-sliceobject-c-PyBuildSlice-Consume2-L121"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["_PyBuildSlice_Consume2"]
    statement := "_PyBuildSlice_Consume2 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/sliceobject.c:121-142"
    status := .proven
    prop := ``c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_spec
    thm := some ``c_Objects_sliceobject_c__PyBuildSlice_Consume2_L121_thm },
  { id := "c-wp-Objects-sliceobject-c-PySlice-New-L145"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["PySlice_New"]
    statement := "PySlice_New satisfies exact postconditions on all 8 branch path(s)"
    source := "Objects/sliceobject.c:145-158"
    status := .proven
    prop := ``c_Objects_sliceobject_c_PySlice_New_L145_spec
    thm := some ``c_Objects_sliceobject_c_PySlice_New_L145_thm },
  { id := "c-wp-Objects-stringlib-find-max-char-h-stringlib-find-max-char-L20"
    pyFile := "Objects/stringlib/find_max_char.h"
    pyFns := ["stringlib_find_max_char"]
    statement := "stringlib_find_max_char satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/stringlib/find_max_char.h:20-44"
    status := .proven
    prop := ``c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_spec
    thm := some ``c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_thm },
  { id := "c-wp-Objects-stringlib-find-max-char-h-stringlib-find-max-char-L59"
    pyFile := "Objects/stringlib/find_max_char.h"
    pyFns := ["stringlib_find_max_char"]
    statement := "stringlib_find_max_char satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/stringlib/find_max_char.h:59-123"
    status := .proven
    prop := ``c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_spec
    thm := some ``c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_thm },
  { id := "c-wp-Objects-stringlib-join-h-stringlib-bytes-join-L156"
    pyFile := "Objects/stringlib/join.h"
    pyFns := ["stringlib_bytes_join"]
    statement := "stringlib_bytes_join satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/join.h:156-172"
    status := .proven
    prop := ``c_Objects_stringlib_join_h_stringlib_bytes_join_L156_spec
    thm := some ``c_Objects_stringlib_join_h_stringlib_bytes_join_L156_thm },
  { id := "c-wp-Objects-stringlib-partition-h-stringlib-partition-L12"
    pyFile := "Objects/stringlib/partition.h"
    pyFns := ["stringlib_partition"]
    statement := "stringlib_partition satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/partition.h:12-67"
    status := .proven
    prop := ``c_Objects_stringlib_partition_h_stringlib_partition_L12_spec
    thm := some ``c_Objects_stringlib_partition_h_stringlib_partition_L12_thm }
]

end PyLean.CWP.CWave28d
