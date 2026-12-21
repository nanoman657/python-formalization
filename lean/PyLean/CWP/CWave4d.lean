import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/stringlib/ctype.h:8-11` (`stringlib_isspace`). -/
def c_Objects_stringlib_ctype_h_stringlib_isspace_L8_fn : CFunc :=
  { name := "stringlib_isspace"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 8
    lineEnd := 11
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isspace_L8_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isspace_L8_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isspace_L8_thm : c_Objects_stringlib_ctype_h_stringlib_isspace_L8_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isspace_L8_spec c_Objects_stringlib_ctype_h_stringlib_isspace_L8_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:14-17` (`stringlib_isalpha`). -/
def c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_fn : CFunc :=
  { name := "stringlib_isalpha"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 14
    lineEnd := 17
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_thm : c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_spec c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:20-23` (`stringlib_isalnum`). -/
def c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_fn : CFunc :=
  { name := "stringlib_isalnum"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 20
    lineEnd := 23
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_thm : c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_spec c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:26-29` (`stringlib_isascii`). -/
def c_Objects_stringlib_ctype_h_stringlib_isascii_L26_fn : CFunc :=
  { name := "stringlib_isascii"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 26
    lineEnd := 29
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isascii_L26_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isascii_L26_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isascii_L26_thm : c_Objects_stringlib_ctype_h_stringlib_isascii_L26_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isascii_L26_spec c_Objects_stringlib_ctype_h_stringlib_isascii_L26_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:32-35` (`stringlib_isdigit`). -/
def c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_fn : CFunc :=
  { name := "stringlib_isdigit"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 32
    lineEnd := 35
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_thm : c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_spec c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:38-41` (`stringlib_islower`). -/
def c_Objects_stringlib_ctype_h_stringlib_islower_L38_fn : CFunc :=
  { name := "stringlib_islower"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 38
    lineEnd := 41
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_islower_L38_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_islower_L38_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_islower_L38_thm : c_Objects_stringlib_ctype_h_stringlib_islower_L38_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_islower_L38_spec c_Objects_stringlib_ctype_h_stringlib_islower_L38_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:44-47` (`stringlib_isupper`). -/
def c_Objects_stringlib_ctype_h_stringlib_isupper_L44_fn : CFunc :=
  { name := "stringlib_isupper"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 44
    lineEnd := 47
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_isupper_L44_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_isupper_L44_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_isupper_L44_thm : c_Objects_stringlib_ctype_h_stringlib_isupper_L44_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_isupper_L44_spec c_Objects_stringlib_ctype_h_stringlib_isupper_L44_fn; c_wp

/-- Mirror of `Objects/stringlib/ctype.h:50-53` (`stringlib_istitle`). -/
def c_Objects_stringlib_ctype_h_stringlib_istitle_L50_fn : CFunc :=
  { name := "stringlib_istitle"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 50
    lineEnd := 53
    params := ["self", "Py_UNUSED"]
    body := (.ret (.call "indirect_call" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])])) }

def c_Objects_stringlib_ctype_h_stringlib_istitle_L50_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_Py_UNUSED : CVal),
    callCFuncRet c_Objects_stringlib_ctype_h_stringlib_istitle_L50_fn [a_self, a_Py_UNUSED] h = (defaultCEnv "indirect_call" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] h).2).2).1

theorem c_Objects_stringlib_ctype_h_stringlib_istitle_L50_thm : c_Objects_stringlib_ctype_h_stringlib_istitle_L50_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_istitle_L50_spec c_Objects_stringlib_ctype_h_stringlib_istitle_L50_fn; c_wp

/-- Mirror of `Parser/lexer/lexer.c:53-56` (`contains_null_bytes`). -/
def c_Parser_lexer_lexer_c_contains_null_bytes_L53_fn : CFunc :=
  { name := "contains_null_bytes"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 53
    lineEnd := 56
    params := ["str", "size"]
    body := (.ret (.binop .ne (.call "memchr" [(.var "str"), (.int 0), (.var "size")]) (.int 0))) }

def c_Parser_lexer_lexer_c_contains_null_bytes_L53_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_size : CVal),
    callCFuncRet c_Parser_lexer_lexer_c_contains_null_bytes_L53_fn [a_str, a_size] h = (evalBinOp .ne (defaultCEnv "memchr" [a_str, (.int 0), a_size] h).1 (.int 0))

theorem c_Parser_lexer_lexer_c_contains_null_bytes_L53_thm : c_Parser_lexer_lexer_c_contains_null_bytes_L53_spec := by unfold c_Parser_lexer_lexer_c_contains_null_bytes_L53_spec c_Parser_lexer_lexer_c_contains_null_bytes_L53_fn; c_wp

/-- Mirror of `Parser/lexer/lexer.c:1591-1599` (`_PyTokenizer_Get`). -/
def c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_fn : CFunc :=
  { name := "_PyTokenizer_Get"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 1591
    lineEnd := 1599
    params := ["tok", "token"]
    body := (.seq (.callAssign "result" "tok_get" [(.var "tok"), (.var "token")]) (.seq (.ifElse (.field (.var "tok") "decoding_erred") (.seq (.assignLocal "result" (.int 67)) (.assignField (.var "tok") "done" (.int 22))) .nop) (.ret (.var "result")))) }

def c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_token : CVal),
    ((((defaultCEnv "tok_get" [(.ptr o_tok), a_token] h).2.fields o_tok "decoding_erred")).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_fn [(.ptr o_tok), a_token] h = (.int 67))) ∧
    ((((defaultCEnv "tok_get" [(.ptr o_tok), a_token] h).2.fields o_tok "decoding_erred")).truthy = false → (callCFuncRet c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_fn [(.ptr o_tok), a_token] h = (defaultCEnv "tok_get" [(.ptr o_tok), a_token] h).1))

theorem c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_thm : c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_spec := by unfold c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_spec c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_fn; c_wp

/-- Mirror of `Parser/tokenizer/file_tokenizer.c:125-127` (`fp_getc`). -/
def c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_fn : CFunc :=
  { name := "fp_getc"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    lineStart := 125
    lineEnd := 127
    params := ["tok"]
    body := (.ret (.call "getc" [(.field (.var "tok") "fp")])) }

def c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    callCFuncRet c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_fn [(.ptr o_tok)] h = (defaultCEnv "getc" [(h.fields o_tok "fp")] h).1

theorem c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_thm : c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_spec := by unfold c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_spec c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_fn; c_wp

/-- Mirror of `Parser/tokenizer/file_tokenizer.c:130-132` (`fp_ungetc`). -/
def c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_fn : CFunc :=
  { name := "fp_ungetc"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    lineStart := 130
    lineEnd := 132
    params := ["c", "tok"]
    body := (.exprStmt (.call "ungetc" [(.var "c"), (.field (.var "tok") "fp")])) }

def c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_tok : Nat),
    (callCFuncHeap c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_fn [a_c, (.ptr o_tok)] h).fields = ((defaultCEnv "ungetc" [a_c, (h.fields o_tok "fp")] h).2).fields ∧
    (callCFuncHeap c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_fn [a_c, (.ptr o_tok)] h).exc = ((defaultCEnv "ungetc" [a_c, (h.fields o_tok "fp")] h).2).exc

theorem c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_thm : c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_spec := by unfold c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_spec c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_fn; c_wp

/-- Mirror of `Parser/tokenizer/file_tokenizer.c:416-421` (`fdopen_borrow`). -/
def c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_fn : CFunc :=
  { name := "fdopen_borrow"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    lineStart := 416
    lineEnd := 421
    params := ["fd"]
    body := (.seq (.callAssign "fd" "_Py_dup" [(.var "fd")]) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "fdopen" [(.var "fd"), (.str "r")])))) }

def c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_dup" [a_fd] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_fn [a_fd] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_dup" [a_fd] h).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_fn [a_fd] h = (defaultCEnv "fdopen" [(defaultCEnv "_Py_dup" [a_fd] h).1, (.str "r")] (defaultCEnv "_Py_dup" [a_fd] h).2).1))

theorem c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_thm : c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_spec := by unfold c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_spec c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_fn; c_wp

/-- Mirror of `Parser/tokenizer/file_tokenizer.c:424-430` (`fdopen_borrow`). -/
def c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_fn : CFunc :=
  { name := "fdopen_borrow"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    lineStart := 424
    lineEnd := 430
    params := ["fd"]
    body := (.seq (.callAssign "fd" "_Py_dup" [(.var "fd")]) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "fdopen" [(.var "fd"), (.str "r")])))) }

def c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_dup" [a_fd] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_fn [a_fd] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_dup" [a_fd] h).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_fn [a_fd] h = (defaultCEnv "fdopen" [(defaultCEnv "_Py_dup" [a_fd] h).1, (.str "r")] (defaultCEnv "_Py_dup" [a_fd] h).2).1))

theorem c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_thm : c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_spec := by unfold c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_spec c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_fn; c_wp

/-- Mirror of `Modules/_sqlite/module.c:92-100` (`pysqlite_complete_statement_impl`). -/
def c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_fn : CFunc :=
  { name := "pysqlite_complete_statement_impl"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 92
    lineEnd := 100
    params := ["module", "statement"]
    body := (.ifElse (.call "sqlite3_complete" [(.var "statement")]) (.ret (.call "_Py_NewRef" [(.unop .addr (.bool true))])) (.ret (.call "_Py_NewRef" [(.unop .addr (.bool false))]))) }

def c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_statement : CVal),
    (((defaultCEnv "sqlite3_complete" [a_statement] h).1).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_fn [a_module, a_statement] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.bool true))] (defaultCEnv "sqlite3_complete" [a_statement] h).2).1)) ∧
    (((defaultCEnv "sqlite3_complete" [a_statement] h).1).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_fn [a_module, a_statement] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.bool false))] (defaultCEnv "sqlite3_complete" [a_statement] h).2).1))

theorem c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_thm : c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_spec := by unfold c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_spec c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_fn; c_wp

/-- Mirror of `Modules/_sqlite/module.c:182-189` (`pysqlite_enable_callback_trace_impl`). -/
def c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_fn : CFunc :=
  { name := "pysqlite_enable_callback_trace_impl"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 182
    lineEnd := 189
    params := ["module", "enable"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "enable_callback_tracebacks" (.var "enable")) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_enable : CVal),
    callCFuncRet c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_fn [a_module, a_enable] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_thm : c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_spec := by unfold c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_spec c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_fn; c_wp

/-- Mirror of `Modules/_sqlite/module.c:203-209` (`pysqlite_adapt_impl`). -/
def c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_fn : CFunc :=
  { name := "pysqlite_adapt_impl"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 203
    lineEnd := 209
    params := ["module", "obj", "proto", "alt"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.ret (.call "pysqlite_microprotocols_adapt" [(.var "state"), (.var "obj"), (.var "proto"), (.var "alt")]))) }

def c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_proto : CVal) (a_alt : CVal),
    callCFuncRet c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_fn [a_module, a_obj, a_proto, a_alt] h = (defaultCEnv "pysqlite_microprotocols_adapt" [(defaultCEnv "pysqlite_get_state" [a_module] h).1, a_obj, a_proto, a_alt] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1

theorem c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_thm : c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_spec := by unfold c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_spec c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_fn; c_wp

/-- Mirror of `Modules/_opcode.c:83-87` (`_opcode_is_valid_impl`). -/
def c_Modules__opcode_c__opcode_is_valid_impl_L83_fn : CFunc :=
  { name := "_opcode_is_valid_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 83
    lineEnd := 87
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry"))) }

def c_Modules__opcode_c__opcode_is_valid_impl_L83_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_is_valid_impl_L83_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v]))

theorem c_Modules__opcode_c__opcode_is_valid_impl_L83_thm : c_Modules__opcode_c__opcode_is_valid_impl_L83_spec := by unfold c_Modules__opcode_c__opcode_is_valid_impl_L83_spec c_Modules__opcode_c__opcode_is_valid_impl_L83_fn; c_wp

/-- Mirror of `Modules/_opcode.c:99-103` (`_opcode_has_arg_impl`). -/
def c_Modules__opcode_c__opcode_has_arg_impl_L99_fn : CFunc :=
  { name := "_opcode_has_arg_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 99
    lineEnd := 103
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 1)))) }

def c_Modules__opcode_c__opcode_has_arg_impl_L99_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_arg_impl_L99_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 1)))

theorem c_Modules__opcode_c__opcode_has_arg_impl_L99_thm : c_Modules__opcode_c__opcode_has_arg_impl_L99_spec := by unfold c_Modules__opcode_c__opcode_has_arg_impl_L99_spec c_Modules__opcode_c__opcode_has_arg_impl_L99_fn; c_wp

/-- Mirror of `Modules/_opcode.c:115-119` (`_opcode_has_const_impl`). -/
def c_Modules__opcode_c__opcode_has_const_impl_L115_fn : CFunc :=
  { name := "_opcode_has_const_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 115
    lineEnd := 119
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 2)))) }

def c_Modules__opcode_c__opcode_has_const_impl_L115_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_const_impl_L115_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 2)))

theorem c_Modules__opcode_c__opcode_has_const_impl_L115_thm : c_Modules__opcode_c__opcode_has_const_impl_L115_spec := by unfold c_Modules__opcode_c__opcode_has_const_impl_L115_spec c_Modules__opcode_c__opcode_has_const_impl_L115_fn; c_wp

/-- Mirror of `Modules/_opcode.c:131-135` (`_opcode_has_name_impl`). -/
def c_Modules__opcode_c__opcode_has_name_impl_L131_fn : CFunc :=
  { name := "_opcode_has_name_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 131
    lineEnd := 135
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 4)))) }

def c_Modules__opcode_c__opcode_has_name_impl_L131_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_name_impl_L131_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 4)))

theorem c_Modules__opcode_c__opcode_has_name_impl_L131_thm : c_Modules__opcode_c__opcode_has_name_impl_L131_spec := by unfold c_Modules__opcode_c__opcode_has_name_impl_L131_spec c_Modules__opcode_c__opcode_has_name_impl_L131_fn; c_wp

/-- Mirror of `Modules/_opcode.c:147-151` (`_opcode_has_jump_impl`). -/
def c_Modules__opcode_c__opcode_has_jump_impl_L147_fn : CFunc :=
  { name := "_opcode_has_jump_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 147
    lineEnd := 151
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 8)))) }

def c_Modules__opcode_c__opcode_has_jump_impl_L147_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_jump_impl_L147_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 8)))

theorem c_Modules__opcode_c__opcode_has_jump_impl_L147_thm : c_Modules__opcode_c__opcode_has_jump_impl_L147_spec := by unfold c_Modules__opcode_c__opcode_has_jump_impl_L147_spec c_Modules__opcode_c__opcode_has_jump_impl_L147_fn; c_wp

/-- Mirror of `Modules/_opcode.c:168-172` (`_opcode_has_free_impl`). -/
def c_Modules__opcode_c__opcode_has_free_impl_L168_fn : CFunc :=
  { name := "_opcode_has_free_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 168
    lineEnd := 172
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 16)))) }

def c_Modules__opcode_c__opcode_has_free_impl_L168_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_free_impl_L168_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 16)))

theorem c_Modules__opcode_c__opcode_has_free_impl_L168_thm : c_Modules__opcode_c__opcode_has_free_impl_L168_spec := by unfold c_Modules__opcode_c__opcode_has_free_impl_L168_spec c_Modules__opcode_c__opcode_has_free_impl_L168_fn; c_wp

/-- Mirror of `Modules/_opcode.c:184-188` (`_opcode_has_local_impl`). -/
def c_Modules__opcode_c__opcode_has_local_impl_L184_fn : CFunc :=
  { name := "_opcode_has_local_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 184
    lineEnd := 188
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 32)))) }

def c_Modules__opcode_c__opcode_has_local_impl_L184_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_local_impl_L184_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 32)))

theorem c_Modules__opcode_c__opcode_has_local_impl_L184_thm : c_Modules__opcode_c__opcode_has_local_impl_L184_spec := by unfold c_Modules__opcode_c__opcode_has_local_impl_L184_spec c_Modules__opcode_c__opcode_has_local_impl_L184_fn; c_wp

/-- Mirror of `Modules/_opcode.c:200-204` (`_opcode_has_exc_impl`). -/
def c_Modules__opcode_c__opcode_has_exc_impl_L200_fn : CFunc :=
  { name := "_opcode_has_exc_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 200
    lineEnd := 204
    params := ["module", "opcode"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .lt (.var "opcode") (.int 267))) (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "valid_entry")) (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 264)) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 263))))) }

def c_Modules__opcode_c__opcode_has_exc_impl_L200_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_opcode : Int),
    callCFuncRet c_Modules__opcode_c__opcode_has_exc_impl_L200_fn [a_module, (.int i_opcode)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ge (.int i_opcode) (.int 0)) (evalBinOp .lt (.int i_opcode) (.int 267))) (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "valid_entry" | v => CVal.opaque "field:valid_entry" [v])) (evalBinOp .or (evalBinOp .or (evalBinOp .eq (.int i_opcode) (.int 264)) (evalBinOp .eq (.int i_opcode) (.int 265))) (evalBinOp .eq (.int i_opcode) (.int 263))))

theorem c_Modules__opcode_c__opcode_has_exc_impl_L200_thm : c_Modules__opcode_c__opcode_has_exc_impl_L200_spec := by unfold c_Modules__opcode_c__opcode_has_exc_impl_L200_spec c_Modules__opcode_c__opcode_has_exc_impl_L200_fn; c_wp

/-- Mirror of `Modules/_opcode.c:214-222` (`_opcode_get_specialization_stats_impl`). -/
def c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_fn : CFunc :=
  { name := "_opcode_get_specialization_stats_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 214
    lineEnd := 222
    params := ["module"]
    body := (.ret (.call "__cwp_Py_None" [])) }

def c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_thm : c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_spec := by unfold c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_spec c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_fn; c_wp

/-- Mirror of `Modules/_opcode.c:383-399` (`_opcode_get_executor_impl`). -/
def c_Modules__opcode_c__opcode_get_executor_impl_L383_fn : CFunc :=
  { name := "_opcode_get_executor_impl"
    pyFile := "Modules/_opcode.c"
    lineStart := 383
    lineEnd := 399
    params := ["module", "code", "offset"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "code"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected a code object, not '%.100s'"), (.field (.call "__cwp_Py_TYPE" [(.var "code")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "Executors are not available in this build")])) (.ret (.int 0)))) }

def c_Modules__opcode_c__opcode_get_executor_impl_L383_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_code : Nat) (a_offset : CVal),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_code), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Modules__opcode_c__opcode_get_executor_impl_L383_fn [a_module, (.ptr o_code), a_offset] h).exc.isSome = true ∧ callCFuncRet c_Modules__opcode_c__opcode_get_executor_impl_L383_fn [a_module, (.ptr o_code), a_offset] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_code), (evalUnOp .addr .null)] h).1)).truthy = false → ((callCFuncHeap c_Modules__opcode_c__opcode_get_executor_impl_L383_fn [a_module, (.ptr o_code), a_offset] h).exc.isSome = true ∧ callCFuncRet c_Modules__opcode_c__opcode_get_executor_impl_L383_fn [a_module, (.ptr o_code), a_offset] h = (.int 0)))

theorem c_Modules__opcode_c__opcode_get_executor_impl_L383_thm : c_Modules__opcode_c__opcode_get_executor_impl_L383_spec := by unfold c_Modules__opcode_c__opcode_get_executor_impl_L383_spec c_Modules__opcode_c__opcode_get_executor_impl_L383_fn; c_wp

/-- Mirror of `Objects/stringlib/unicode_format.h:959-962` (`do_string_format_map`). -/
def c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_fn : CFunc :=
  { name := "do_string_format_map"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 959
    lineEnd := 962
    params := ["self", "obj"]
    body := (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" []), (.int 0), (.opaque "RecoveryExpr" [])])) }

def c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_obj : CVal),
    callCFuncRet c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_fn [a_self, a_obj] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" []), (.int 0), (.opaque "RecoveryExpr" [])] h).1

theorem c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_thm : c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_spec := by unfold c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_spec c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_fn; c_wp

/-- Mirror of `Objects/stringlib/unicode_format.h:1104-1123` (`formatter_parser`). -/
def c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn : CFunc :=
  { name := "formatter_parser"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 1104
    lineEnd := 1123
    params := ["Py_UNUSED", "self"]
    body := (.seq (.ifElse (.unop .not (.call "PyUnicode_Check" [(.opaque "RecoveryExpr" [])])) (.ret (.int 0)) .nop) (.seq (.callAssign "it" "PyObject_New" [(.opaque "RecoveryExpr" []), (.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_NewRef" [(.opaque "RecoveryExpr" [])]))))) }

def c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_spec : Prop :=
  ∀ (h : CHeap) (a_Py_UNUSED : CVal) (a_self : CVal),
    (((evalUnOp .not (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).1)).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn [a_Py_UNUSED, a_self] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_New" [(.opaque "RecoveryExpr" []), (evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn [a_Py_UNUSED, a_self] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_New" [(.opaque "RecoveryExpr" []), (evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn [a_Py_UNUSED, a_self] h).fields = ((defaultCEnv "Py_NewRef" [(.opaque "RecoveryExpr" [])] (defaultCEnv "PyObject_New" [(.opaque "RecoveryExpr" []), (evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn [a_Py_UNUSED, a_self] h).exc = ((defaultCEnv "Py_NewRef" [(.opaque "RecoveryExpr" [])] (defaultCEnv "PyObject_New" [(.opaque "RecoveryExpr" []), (evalUnOp .addr (.opaque "RecoveryExpr" []))] (defaultCEnv "PyUnicode_Check" [(.opaque "RecoveryExpr" [])] h).2).2).2).exc))

theorem c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_thm : c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_spec := by unfold c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_spec c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_fn; c_wp

/-- Mirror of `Modules/_sqlite/module.c:643-646` (`module_free`). -/
def c_Modules__sqlite_module_c_module_free_L643_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 643
    lineEnd := 646
    params := ["module"]
    body := (.exprStmt (.call "module_clear" [(.var "module")])) }

def c_Modules__sqlite_module_c_module_free_L643_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__sqlite_module_c_module_free_L643_fn [a_module] h).fields = ((defaultCEnv "module_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_module_c_module_free_L643_fn [a_module] h).exc = ((defaultCEnv "module_clear" [a_module] h).2).exc

theorem c_Modules__sqlite_module_c_module_free_L643_thm : c_Modules__sqlite_module_c_module_free_L643_spec := by unfold c_Modules__sqlite_module_c_module_free_L643_spec c_Modules__sqlite_module_c_module_free_L643_fn; c_wp

/-- Mirror of `Modules/_threadmodule.c:422-429` (`force_done`). -/
def c_Modules__threadmodule_c_force_done_L422_fn : CFunc :=
  { name := "force_done"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 422
    lineEnd := 429
    params := ["arg"]
    body := (.seq (.assignLocal "handle" (.var "arg")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyEvent_Notify" [(.unop .addr (.field (.var "handle") "thread_is_exiting"))])) (.seq (.exprStmt (.call "set_thread_handle_state" [(.var "handle"), (.var "THREAD_HANDLE_DONE")])) (.ret (.int 0)))))) }

def c_Modules__threadmodule_c_force_done_L422_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat),
    callCFuncRet c_Modules__threadmodule_c_force_done_L422_fn [(.ptr o_arg)] h = (.int 0)

theorem c_Modules__threadmodule_c_force_done_L422_thm : c_Modules__threadmodule_c_force_done_L422_spec := by unfold c_Modules__threadmodule_c_force_done_L422_spec c_Modules__threadmodule_c_force_done_L422_fn; c_wp

/-- Mirror of `Modules/_threadmodule.c:523-531` (`check_started`). -/
def c_Modules__threadmodule_c_check_started_L523_fn : CFunc :=
  { name := "check_started"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 523
    lineEnd := 531
    params := ["self"]
    body := (.seq (.callAssign "state" "get_thread_handle_state" [(.var "self")]) (.seq (.ifElse (.binop .lt (.var "state") (.var "THREAD_HANDLE_RUNNING")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "thread not started")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Modules__threadmodule_c_check_started_L523_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .lt (defaultCEnv "get_thread_handle_state" [a_self] h).1 .null)).truthy = true → ((callCFuncHeap c_Modules__threadmodule_c_check_started_L523_fn [a_self] h).exc.isSome = true ∧ callCFuncRet c_Modules__threadmodule_c_check_started_L523_fn [a_self] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "get_thread_handle_state" [a_self] h).1 .null)).truthy = false → (callCFuncRet c_Modules__threadmodule_c_check_started_L523_fn [a_self] h = (.int 0)))

theorem c_Modules__threadmodule_c_check_started_L523_thm : c_Modules__threadmodule_c_check_started_L523_spec := by unfold c_Modules__threadmodule_c_check_started_L523_spec c_Modules__threadmodule_c_check_started_L523_fn; c_wp

/-- Mirror of `Modules/_threadmodule.c:597-608` (`set_done`). -/
def c_Modules__threadmodule_c_set_done_L597_fn : CFunc :=
  { name := "set_done"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 597
    lineEnd := 608
    params := ["arg"]
    body := (.seq (.assignLocal "handle" (.var "arg")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "detach_thread" [(.var "handle")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "failed detaching handle")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_PyEvent_Notify" [(.unop .addr (.field (.var "handle") "thread_is_exiting"))])) (.seq (.exprStmt (.call "set_thread_handle_state" [(.var "handle"), (.var "THREAD_HANDLE_DONE")])) (.ret (.int 0))))))) }

def c_Modules__threadmodule_c_set_done_L597_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat),
    (((evalBinOp .lt (defaultCEnv "detach_thread" [(.ptr o_arg)] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__threadmodule_c_set_done_L597_fn [(.ptr o_arg)] h).exc.isSome = true ∧ callCFuncRet c_Modules__threadmodule_c_set_done_L597_fn [(.ptr o_arg)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "detach_thread" [(.ptr o_arg)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_set_done_L597_fn [(.ptr o_arg)] h = (.int 0)))

theorem c_Modules__threadmodule_c_set_done_L597_thm : c_Modules__threadmodule_c_set_done_L597_spec := by unfold c_Modules__threadmodule_c_set_done_L597_spec c_Modules__threadmodule_c_set_done_L597_fn; c_wp

/-- Mirror of `Modules/_zstd/compressor.c:536-539` (`mt_continue_should_break`). -/
def c_Modules__zstd_compressor_c_mt_continue_should_break_L536_fn : CFunc :=
  { name := "mt_continue_should_break"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 536
    lineEnd := 539
    params := ["in", "out"]
    body := (.ret (.binop .and (.binop .eq (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])) (.binop .ne (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])))) }

def c_Modules__zstd_compressor_c_mt_continue_should_break_L536_spec : Prop :=
  ∀ (h : CHeap) (a_in : CVal) (a_out : CVal),
    callCFuncRet c_Modules__zstd_compressor_c_mt_continue_should_break_L536_fn [a_in, a_out] h = (evalBinOp .and (evalBinOp .eq (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])) (evalBinOp .ne (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])))

theorem c_Modules__zstd_compressor_c_mt_continue_should_break_L536_thm : c_Modules__zstd_compressor_c_mt_continue_should_break_L536_spec := by unfold c_Modules__zstd_compressor_c_mt_continue_should_break_L536_spec c_Modules__zstd_compressor_c_mt_continue_should_break_L536_fn; c_wp

/-- Mirror of `Python/qsbr.c:115-121` (`_Py_qsbr_advance`). -/
def c_Python_qsbr_c__Py_qsbr_advance_L115_fn : CFunc :=
  { name := "_Py_qsbr_advance"
    pyFile := "Python/qsbr.c"
    lineStart := 115
    lineEnd := 121
    params := ["shared"]
    body := (.ret (.binop .add (.call "_Py_atomic_add_uint64" [(.unop .addr (.field (.var "shared") "wr_seq")), (.int 2)]) (.int 2))) }

def c_Python_qsbr_c__Py_qsbr_advance_L115_spec : Prop :=
  ∀ (h : CHeap) (o_shared : Nat),
    callCFuncRet c_Python_qsbr_c__Py_qsbr_advance_L115_fn [(.ptr o_shared)] h = (evalBinOp .add (defaultCEnv "_Py_atomic_add_uint64" [(evalUnOp .addr (h.fields o_shared "wr_seq")), (.int 2)] h).1 (.int 2))

theorem c_Python_qsbr_c__Py_qsbr_advance_L115_thm : c_Python_qsbr_c__Py_qsbr_advance_L115_spec := by unfold c_Python_qsbr_c__Py_qsbr_advance_L115_spec c_Python_qsbr_c__Py_qsbr_advance_L115_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isspace-L8"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isspace"]
    statement := "stringlib_isspace satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:8-11"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isspace_L8_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isspace_L8_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isalpha-L14"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isalpha"]
    statement := "stringlib_isalpha satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:14-17"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isalpha_L14_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isalnum-L20"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isalnum"]
    statement := "stringlib_isalnum satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:20-23"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isalnum_L20_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isascii-L26"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isascii"]
    statement := "stringlib_isascii satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:26-29"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isascii_L26_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isascii_L26_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isdigit-L32"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isdigit"]
    statement := "stringlib_isdigit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:32-35"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isdigit_L32_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-islower-L38"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_islower"]
    statement := "stringlib_islower satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:38-41"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_islower_L38_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_islower_L38_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-isupper-L44"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_isupper"]
    statement := "stringlib_isupper satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:44-47"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_isupper_L44_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_isupper_L44_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-istitle-L50"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_istitle"]
    statement := "stringlib_istitle satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/ctype.h:50-53"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_istitle_L50_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_istitle_L50_thm },
  { id := "c-wp-Parser-lexer-lexer-c-contains-null-bytes-L53"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["contains_null_bytes"]
    statement := "contains_null_bytes satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/lexer/lexer.c:53-56"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_contains_null_bytes_L53_spec
    thm := some ``c_Parser_lexer_lexer_c_contains_null_bytes_L53_thm },
  { id := "c-wp-Parser-lexer-lexer-c-PyTokenizer-Get-L1591"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["_PyTokenizer_Get"]
    statement := "_PyTokenizer_Get satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/lexer/lexer.c:1591-1599"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_spec
    thm := some ``c_Parser_lexer_lexer_c__PyTokenizer_Get_L1591_thm },
  { id := "c-wp-Parser-tokenizer-file-tokenizer-c-fp-getc-L125"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    pyFns := ["fp_getc"]
    statement := "fp_getc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/tokenizer/file_tokenizer.c:125-127"
    status := .proven
    prop := ``c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_spec
    thm := some ``c_Parser_tokenizer_file_tokenizer_c_fp_getc_L125_thm },
  { id := "c-wp-Parser-tokenizer-file-tokenizer-c-fp-ungetc-L130"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    pyFns := ["fp_ungetc"]
    statement := "fp_ungetc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Parser/tokenizer/file_tokenizer.c:130-132"
    status := .proven
    prop := ``c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_spec
    thm := some ``c_Parser_tokenizer_file_tokenizer_c_fp_ungetc_L130_thm },
  { id := "c-wp-Parser-tokenizer-file-tokenizer-c-fdopen-borrow-L416"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    pyFns := ["fdopen_borrow"]
    statement := "fdopen_borrow satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/tokenizer/file_tokenizer.c:416-421"
    status := .proven
    prop := ``c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_spec
    thm := some ``c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_thm },
  { id := "c-wp-Parser-tokenizer-file-tokenizer-c-fdopen-borrow-L424"
    pyFile := "Parser/tokenizer/file_tokenizer.c"
    pyFns := ["fdopen_borrow"]
    statement := "fdopen_borrow satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/tokenizer/file_tokenizer.c:424-430"
    status := .proven
    prop := ``c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_spec
    thm := some ``c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L424_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-complete-statement-impl-L92"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_complete_statement_impl"]
    statement := "pysqlite_complete_statement_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/module.c:92-100"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_complete_statement_impl_L92_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-enable-callback-trace-impl-L182"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_enable_callback_trace_impl"]
    statement := "pysqlite_enable_callback_trace_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/module.c:182-189"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_enable_callback_trace_impl_L182_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-adapt-impl-L203"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_adapt_impl"]
    statement := "pysqlite_adapt_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/module.c:203-209"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_adapt_impl_L203_thm },
  { id := "c-wp-Modules-opcode-c-opcode-is-valid-impl-L83"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_is_valid_impl"]
    statement := "_opcode_is_valid_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:83-87"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_is_valid_impl_L83_spec
    thm := some ``c_Modules__opcode_c__opcode_is_valid_impl_L83_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-arg-impl-L99"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_arg_impl"]
    statement := "_opcode_has_arg_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:99-103"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_arg_impl_L99_spec
    thm := some ``c_Modules__opcode_c__opcode_has_arg_impl_L99_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-const-impl-L115"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_const_impl"]
    statement := "_opcode_has_const_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:115-119"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_const_impl_L115_spec
    thm := some ``c_Modules__opcode_c__opcode_has_const_impl_L115_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-name-impl-L131"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_name_impl"]
    statement := "_opcode_has_name_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:131-135"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_name_impl_L131_spec
    thm := some ``c_Modules__opcode_c__opcode_has_name_impl_L131_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-jump-impl-L147"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_jump_impl"]
    statement := "_opcode_has_jump_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:147-151"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_jump_impl_L147_spec
    thm := some ``c_Modules__opcode_c__opcode_has_jump_impl_L147_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-free-impl-L168"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_free_impl"]
    statement := "_opcode_has_free_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:168-172"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_free_impl_L168_spec
    thm := some ``c_Modules__opcode_c__opcode_has_free_impl_L168_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-local-impl-L184"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_local_impl"]
    statement := "_opcode_has_local_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:184-188"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_local_impl_L184_spec
    thm := some ``c_Modules__opcode_c__opcode_has_local_impl_L184_thm },
  { id := "c-wp-Modules-opcode-c-opcode-has-exc-impl-L200"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_has_exc_impl"]
    statement := "_opcode_has_exc_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:200-204"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_has_exc_impl_L200_spec
    thm := some ``c_Modules__opcode_c__opcode_has_exc_impl_L200_thm },
  { id := "c-wp-Modules-opcode-c-opcode-get-specialization-stats-impl-L214"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_get_specialization_stats_impl"]
    statement := "_opcode_get_specialization_stats_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_opcode.c:214-222"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_spec
    thm := some ``c_Modules__opcode_c__opcode_get_specialization_stats_impl_L214_thm },
  { id := "c-wp-Modules-opcode-c-opcode-get-executor-impl-L383"
    pyFile := "Modules/_opcode.c"
    pyFns := ["_opcode_get_executor_impl"]
    statement := "_opcode_get_executor_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_opcode.c:383-399"
    status := .proven
    prop := ``c_Modules__opcode_c__opcode_get_executor_impl_L383_spec
    thm := some ``c_Modules__opcode_c__opcode_get_executor_impl_L383_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-do-string-format-map-L959"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["do_string_format_map"]
    statement := "do_string_format_map satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/unicode_format.h:959-962"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_do_string_format_map_L959_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-formatter-parser-L1104"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["formatter_parser"]
    statement := "formatter_parser satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:1104-1123"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_formatter_parser_L1104_thm },
  { id := "c-wp-Modules-sqlite-module-c-module-free-L643"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/module.c:643-646"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_module_free_L643_spec
    thm := some ``c_Modules__sqlite_module_c_module_free_L643_thm },
  { id := "c-wp-Modules-threadmodule-c-force-done-L422"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["force_done"]
    statement := "force_done satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_threadmodule.c:422-429"
    status := .proven
    prop := ``c_Modules__threadmodule_c_force_done_L422_spec
    thm := some ``c_Modules__threadmodule_c_force_done_L422_thm },
  { id := "c-wp-Modules-threadmodule-c-check-started-L523"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["check_started"]
    statement := "check_started satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_threadmodule.c:523-531"
    status := .proven
    prop := ``c_Modules__threadmodule_c_check_started_L523_spec
    thm := some ``c_Modules__threadmodule_c_check_started_L523_thm },
  { id := "c-wp-Modules-threadmodule-c-set-done-L597"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["set_done"]
    statement := "set_done satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_threadmodule.c:597-608"
    status := .proven
    prop := ``c_Modules__threadmodule_c_set_done_L597_spec
    thm := some ``c_Modules__threadmodule_c_set_done_L597_thm },
  { id := "c-wp-Modules-zstd-compressor-c-mt-continue-should-break-L536"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["mt_continue_should_break"]
    statement := "mt_continue_should_break satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/compressor.c:536-539"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c_mt_continue_should_break_L536_spec
    thm := some ``c_Modules__zstd_compressor_c_mt_continue_should_break_L536_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-advance-L115"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_advance"]
    statement := "_Py_qsbr_advance satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/qsbr.c:115-121"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_advance_L115_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_advance_L115_thm }
]

end PyLean.CWP.CWave4d
