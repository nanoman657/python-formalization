import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/ast_unparse.c:32-35` (`append_char`). -/
def c_Python_ast_unparse_c_append_char_L32_fn : CFunc :=
  { name := "append_char"
    pyFile := "Python/ast_unparse.c"
    lineStart := 32
    lineEnd := 35
    params := ["writer", "ch"]
    body := (.ret (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.var "ch")])) }

def c_Python_ast_unparse_c_append_char_L32_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_ch : CVal),
    callCFuncRet c_Python_ast_unparse_c_append_char_L32_fn [a_writer, a_ch] h = (defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, a_ch] h).1

theorem c_Python_ast_unparse_c_append_char_L32_thm : c_Python_ast_unparse_c_append_char_L32_spec := by unfold c_Python_ast_unparse_c_append_char_L32_spec c_Python_ast_unparse_c_append_char_L32_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:38-41` (`append_charp`). -/
def c_Python_ast_unparse_c_append_charp_L38_fn : CFunc :=
  { name := "append_charp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 38
    lineEnd := 41
    params := ["writer", "charp"]
    body := (.ret (.call "PyUnicodeWriter_WriteUTF8" [(.var "writer"), (.var "charp"), (.unop .neg (.int 1))])) }

def c_Python_ast_unparse_c_append_charp_L38_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_charp : CVal),
    callCFuncRet c_Python_ast_unparse_c_append_charp_L38_fn [a_writer, a_charp] h = (defaultCEnv "PyUnicodeWriter_WriteUTF8" [a_writer, a_charp, (evalUnOp .neg (.int 1))] h).1

theorem c_Python_ast_unparse_c_append_charp_L38_thm : c_Python_ast_unparse_c_append_charp_L38_spec := by unfold c_Python_ast_unparse_c_append_charp_L38_spec c_Python_ast_unparse_c_append_charp_L38_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:614-624` (`append_fstring_unicode`). -/
def c_Python_ast_unparse_c_append_fstring_unicode_L614_fn : CFunc :=
  { name := "append_fstring_unicode"
    pyFile := "Python/ast_unparse.c"
    lineStart := 614
    lineEnd := 624
    params := ["writer", "unicode"]
    body := (.seq (.assignLocal "result" (.unop .neg (.int 1))) (.seq (.callAssign "escaped" "escape_braces" [(.var "unicode")]) (.seq (.ifElse (.var "escaped") (.seq (.callAssign "result" "PyUnicodeWriter_WriteStr" [(.var "writer"), (.var "escaped")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "escaped")]))) .nop) (.ret (.var "result"))))) }

def c_Python_ast_unparse_c_append_fstring_unicode_L614_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_unicode : CVal),
    (((defaultCEnv "escape_braces" [a_unicode] h).1).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_fstring_unicode_L614_fn [a_writer, a_unicode] h = (defaultCEnv "PyUnicodeWriter_WriteStr" [a_writer, (defaultCEnv "escape_braces" [a_unicode] h).1] (defaultCEnv "escape_braces" [a_unicode] h).2).1)) ∧
    (((defaultCEnv "escape_braces" [a_unicode] h).1).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_fstring_unicode_L614_fn [a_writer, a_unicode] h = (evalUnOp .neg (.int 1))))

theorem c_Python_ast_unparse_c_append_fstring_unicode_L614_thm : c_Python_ast_unparse_c_append_fstring_unicode_L614_spec := by unfold c_Python_ast_unparse_c_append_fstring_unicode_L614_spec c_Python_ast_unparse_c_append_fstring_unicode_L614_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:731-742` (`append_interpolation_value`). -/
def c_Python_ast_unparse_c_append_interpolation_value_L731_fn : CFunc :=
  { name := "append_interpolation_value"
    pyFile := "Python/ast_unparse.c"
    lineStart := 731
    lineEnd := 742
    params := ["writer", "e"]
    body := (.seq (.callAssign "temp_fv_str" "expr_as_unicode" [(.var "e"), (.binop .add (.var "PR_TEST") (.int 1))]) (.seq (.ifElse (.unop .not (.var "temp_fv_str")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "result" "append_interpolation_str" [(.var "writer"), (.var "temp_fv_str")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp_fv_str")])) (.ret (.var "result")))))) }

def c_Python_ast_unparse_c_append_interpolation_value_L731_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_e : CVal),
    (((evalUnOp .not (defaultCEnv "expr_as_unicode" [a_e, (evalBinOp .add .null (.int 1))] h).1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_value_L731_fn [a_writer, a_e] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "expr_as_unicode" [a_e, (evalBinOp .add .null (.int 1))] h).1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_value_L731_fn [a_writer, a_e] h = (defaultCEnv "append_interpolation_str" [a_writer, (defaultCEnv "expr_as_unicode" [a_e, (evalBinOp .add .null (.int 1))] h).1] (defaultCEnv "expr_as_unicode" [a_e, (evalBinOp .add .null (.int 1))] h).2).1))

theorem c_Python_ast_unparse_c_append_interpolation_value_L731_thm : c_Python_ast_unparse_c_append_interpolation_value_L731_spec := by unfold c_Python_ast_unparse_c_append_interpolation_value_L731_spec c_Python_ast_unparse_c_append_interpolation_value_L731_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:772-782` (`append_interpolation_format_spec`). -/
def c_Python_ast_unparse_c_append_interpolation_format_spec_L772_fn : CFunc :=
  { name := "append_interpolation_format_spec"
    pyFile := "Python/ast_unparse.c"
    lineStart := 772
    lineEnd := 782
    params := ["writer", "e"]
    body := (.seq (.ifElse (.var "e") (.ifElse (.binop .or (.binop .eq (.unop .neg (.int 1)) (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 58)])) (.binop .eq (.unop .neg (.int 1)) (.call "append_fstring_element" [(.var "writer"), (.var "e"), (.int 1)]))) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0))) }

def c_Python_ast_unparse_c_append_interpolation_format_spec_L772_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_e : CVal),
    ((a_e).truthy = true → ((evalBinOp .or (evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (.int 58)] h).1) (evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "append_fstring_element" [a_writer, a_e, (.int 1)] (defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (.int 58)] h).2).1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_format_spec_L772_fn [a_writer, a_e] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_e).truthy = true → ((evalBinOp .or (evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (.int 58)] h).1) (evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "append_fstring_element" [a_writer, a_e, (.int 1)] (defaultCEnv "PyUnicodeWriter_WriteChar" [a_writer, (.int 58)] h).2).1))).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_format_spec_L772_fn [a_writer, a_e] h = (.int 0))) ∧
    ((a_e).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_format_spec_L772_fn [a_writer, a_e] h = (.int 0)))

theorem c_Python_ast_unparse_c_append_interpolation_format_spec_L772_thm : c_Python_ast_unparse_c_append_interpolation_format_spec_L772_spec := by unfold c_Python_ast_unparse_c_append_interpolation_format_spec_L772_spec c_Python_ast_unparse_c_append_interpolation_format_spec_L772_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:1017-1029` (`expr_as_unicode`). -/
def c_Python_ast_unparse_c_expr_as_unicode_L1017_fn : CFunc :=
  { name := "expr_as_unicode"
    pyFile := "Python/ast_unparse.c"
    lineStart := 1017
    lineEnd := 1029
    params := ["e", "level"]
    body := (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.int 256)]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.var "e"), (.var "level")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0))) .nop) (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")]))))) }

def c_Python_ast_unparse_c_expr_as_unicode_L1017_spec : Prop :=
  ∀ (h : CHeap) (a_e : CVal) (a_level : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_expr_as_unicode_L1017_fn [a_e, a_level] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "append_ast_expr" [(defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1, a_e, a_level] (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).2).1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_expr_as_unicode_L1017_fn [a_e, a_level] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (.int 1)) (defaultCEnv "append_ast_expr" [(defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1, a_e, a_level] (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).2).1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_expr_as_unicode_L1017_fn [a_e, a_level] h = (defaultCEnv "PyUnicodeWriter_Finish" [(defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1] (defaultCEnv "append_ast_expr" [(defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).1, a_e, a_level] (defaultCEnv "PyUnicodeWriter_Create" [(.int 256)] h).2).2).1))

theorem c_Python_ast_unparse_c_expr_as_unicode_L1017_thm : c_Python_ast_unparse_c_expr_as_unicode_L1017_spec := by unfold c_Python_ast_unparse_c_expr_as_unicode_L1017_spec c_Python_ast_unparse_c_expr_as_unicode_L1017_fn; c_wp

/-- Mirror of `Python/ast_unparse.c:1032-1035` (`_PyAST_ExprAsUnicode`). -/
def c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_fn : CFunc :=
  { name := "_PyAST_ExprAsUnicode"
    pyFile := "Python/ast_unparse.c"
    lineStart := 1032
    lineEnd := 1035
    params := ["e"]
    body := (.ret (.call "expr_as_unicode" [(.var "e"), (.var "PR_TEST")])) }

def c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_spec : Prop :=
  ∀ (h : CHeap) (a_e : CVal),
    callCFuncRet c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_fn [a_e] h = (defaultCEnv "expr_as_unicode" [a_e, .null] h).1

theorem c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_thm : c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_spec := by unfold c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_spec c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_fn; c_wp

/-- Mirror of `Modules/timemodule.c:527-545` (`time_gmtime`). -/
def c_Modules_timemodule_c_time_gmtime_L527_fn : CFunc :=
  { name := "time_gmtime"
    pyFile := "Modules/timemodule.c"
    lineStart := 527
    lineEnd := 545
    params := ["module", "args"]
    body := (.seq (.ifElse (.unop .not (.call "parse_time_t_args" [(.var "args"), (.str "|O:gmtime"), (.unop .addr (.var "when"))])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .ne (.call "_PyTime_gmtime" [(.var "when"), (.unop .addr (.var "buf"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.ret (.call "tmtotuple" [(.var "state"), (.unop .addr (.var "buf"))])))))) }

def c_Modules_timemodule_c_time_gmtime_L527_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_gmtime_L527_fn [a_module, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_gmtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_gmtime_L527_fn [a_module, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_gmtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_gmtime_L527_fn [a_module, a_args] h = (defaultCEnv "tmtotuple" [(defaultCEnv "get_time_state" [a_module] (defaultCEnv "_PyTime_gmtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).2).2).1, (evalUnOp .addr .null)] (defaultCEnv "get_time_state" [a_module] (defaultCEnv "_PyTime_gmtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:gmtime"), (evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Modules_timemodule_c_time_gmtime_L527_thm : c_Modules_timemodule_c_time_gmtime_L527_spec := by unfold c_Modules_timemodule_c_time_gmtime_L527_spec c_Modules_timemodule_c_time_gmtime_L527_fn; c_wp

/-- Mirror of `Modules/timemodule.c:571-594` (`time_localtime`). -/
def c_Modules_timemodule_c_time_localtime_L571_fn : CFunc :=
  { name := "time_localtime"
    pyFile := "Modules/timemodule.c"
    lineStart := 571
    lineEnd := 594
    params := ["module", "args"]
    body := (.seq (.ifElse (.unop .not (.call "parse_time_t_args" [(.var "args"), (.str "|O:localtime"), (.unop .addr (.var "when"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "_PyTime_localtime" [(.var "when"), (.unop .addr (.var "buf"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.ret (.call "tmtotuple" [(.var "state"), (.unop .addr (.var "buf"))]))))) }

def c_Modules_timemodule_c_time_localtime_L571_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_localtime_L571_fn [a_module, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_localtime_L571_fn [a_module, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_localtime_L571_fn [a_module, a_args] h = (defaultCEnv "tmtotuple" [(defaultCEnv "get_time_state" [a_module] (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).2).2).1, (evalUnOp .addr .null)] (defaultCEnv "get_time_state" [a_module] (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:localtime"), (evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Modules_timemodule_c_time_localtime_L571_thm : c_Modules_timemodule_c_time_localtime_L571_spec := by unfold c_Modules_timemodule_c_time_localtime_L571_spec c_Modules_timemodule_c_time_localtime_L571_fn; c_wp

/-- Mirror of `Modules/timemodule.c:990-1002` (`time_strptime`). -/
def c_Modules_timemodule_c_time_strptime_L990_fn : CFunc :=
  { name := "time_strptime"
    pyFile := "Modules/timemodule.c"
    lineStart := 990
    lineEnd := 1002
    params := ["self", "args"]
    body := (.seq (.callAssign "func" "PyImport_ImportModuleAttrString" [(.str "_strptime"), (.str "_strptime_time")]) (.seq (.ifElse (.unop .not (.var "func")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_Call" [(.var "func"), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.var "result")))))) }

def c_Modules_timemodule_c_time_strptime_L990_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_strptime"), (.str "_strptime_time")] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_strptime_L990_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_strptime"), (.str "_strptime_time")] h).1)).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_strptime_L990_fn [a_self, a_args] h = (defaultCEnv "PyObject_Call" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_strptime"), (.str "_strptime_time")] h).1, a_args, (.int 0)] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_strptime"), (.str "_strptime_time")] h).2).1))

theorem c_Modules_timemodule_c_time_strptime_L990_thm : c_Modules_timemodule_c_time_strptime_L990_spec := by unfold c_Modules_timemodule_c_time_strptime_L990_spec c_Modules_timemodule_c_time_strptime_L990_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1066-1075` (`time_ctime`). -/
def c_Modules_timemodule_c_time_ctime_L1066_fn : CFunc :=
  { name := "time_ctime"
    pyFile := "Modules/timemodule.c"
    lineStart := 1066
    lineEnd := 1075
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "parse_time_t_args" [(.var "args"), (.str "|O:ctime"), (.unop .addr (.var "tt"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "_PyTime_localtime" [(.var "tt"), (.unop .addr (.var "buf"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_asctime" [(.unop .addr (.var "buf"))])))) }

def c_Modules_timemodule_c_time_ctime_L1066_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_ctime_L1066_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_ctime_L1066_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_ctime_L1066_fn [a_self, a_args] h = (defaultCEnv "_asctime" [(evalUnOp .addr .null)] (defaultCEnv "_PyTime_localtime" [.null, (evalUnOp .addr .null)] (defaultCEnv "parse_time_t_args" [a_args, (.str "|O:ctime"), (evalUnOp .addr .null)] h).2).2).1))

theorem c_Modules_timemodule_c_time_ctime_L1066_thm : c_Modules_timemodule_c_time_ctime_L1066_spec := by unfold c_Modules_timemodule_c_time_ctime_L1066_spec c_Modules_timemodule_c_time_ctime_L1066_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1168-1191` (`time_tzset`). -/
def c_Modules_timemodule_c_time_tzset_L1168_fn : CFunc :=
  { name := "time_tzset"
    pyFile := "Modules/timemodule.c"
    lineStart := 1168
    lineEnd := 1191
    params := ["self", "unused"]
    body := (.seq (.callAssign "m" "PyImport_ImportModule" [(.str "time")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "tzset" [])) (.seq (.ifElse (.binop .lt (.call "init_timezone" [(.var "m")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Modules_timemodule_c_time_tzset_L1168_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_tzset_L1168_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_timezone" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "tzset" [] (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_tzset_L1168_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_timezone" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "tzset" [] (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).2).2).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "init_timezone" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "tzset" [] (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).2).2).2).2).1).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_tzset_L1168_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_timezone" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "tzset" [] (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).2).2).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "init_timezone" [(defaultCEnv "PyImport_ImportModule" [(.str "time")] h).1] (defaultCEnv "tzset" [] (defaultCEnv "PyImport_ImportModule" [(.str "time")] h).2).2).2).2).1).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_tzset_L1168_fn [a_self, a_unused] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules_timemodule_c_time_tzset_L1168_thm : c_Modules_timemodule_c_time_tzset_L1168_spec := by unfold c_Modules_timemodule_c_time_tzset_L1168_spec c_Modules_timemodule_c_time_tzset_L1168_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1209-1216` (`time_monotonic`). -/
def c_Modules_timemodule_c_time_monotonic_L1209_fn : CFunc :=
  { name := "time_monotonic"
    pyFile := "Modules/timemodule.c"
    lineStart := 1209
    lineEnd := 1216
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_Monotonic" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFloat_FromPyTime" [(.var "t")]))) }

def c_Modules_timemodule_c_time_monotonic_L1209_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_monotonic_L1209_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_monotonic_L1209_fn [a_self, a_unused] h = (defaultCEnv "_PyFloat_FromPyTime" [.null] (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_monotonic_L1209_thm : c_Modules_timemodule_c_time_monotonic_L1209_spec := by unfold c_Modules_timemodule_c_time_monotonic_L1209_spec c_Modules_timemodule_c_time_monotonic_L1209_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1224-1231` (`time_monotonic_ns`). -/
def c_Modules_timemodule_c_time_monotonic_ns_L1224_fn : CFunc :=
  { name := "time_monotonic_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 1224
    lineEnd := 1231
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_Monotonic" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")]))) }

def c_Modules_timemodule_c_time_monotonic_ns_L1224_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_monotonic_ns_L1224_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_monotonic_ns_L1224_fn [a_self, a_unused] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_monotonic_ns_L1224_thm : c_Modules_timemodule_c_time_monotonic_ns_L1224_spec := by unfold c_Modules_timemodule_c_time_monotonic_ns_L1224_spec c_Modules_timemodule_c_time_monotonic_ns_L1224_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1240-1247` (`time_perf_counter`). -/
def c_Modules_timemodule_c_time_perf_counter_L1240_fn : CFunc :=
  { name := "time_perf_counter"
    pyFile := "Modules/timemodule.c"
    lineStart := 1240
    lineEnd := 1247
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_PerfCounter" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFloat_FromPyTime" [(.var "t")]))) }

def c_Modules_timemodule_c_time_perf_counter_L1240_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_perf_counter_L1240_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_perf_counter_L1240_fn [a_self, a_unused] h = (defaultCEnv "_PyFloat_FromPyTime" [.null] (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_perf_counter_L1240_thm : c_Modules_timemodule_c_time_perf_counter_L1240_spec := by unfold c_Modules_timemodule_c_time_perf_counter_L1240_spec c_Modules_timemodule_c_time_perf_counter_L1240_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1256-1263` (`time_perf_counter_ns`). -/
def c_Modules_timemodule_c_time_perf_counter_ns_L1256_fn : CFunc :=
  { name := "time_perf_counter_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 1256
    lineEnd := 1263
    params := ["self", "unused"]
    body := (.seq (.ifElse (.binop .lt (.call "PyTime_PerfCounter" [(.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")]))) }

def c_Modules_timemodule_c_time_perf_counter_ns_L1256_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_perf_counter_ns_L1256_fn [a_self, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_perf_counter_ns_L1256_fn [a_self, a_unused] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "PyTime_PerfCounter" [(evalUnOp .addr .null)] h).2).1))

theorem c_Modules_timemodule_c_time_perf_counter_ns_L1256_thm : c_Modules_timemodule_c_time_perf_counter_ns_L1256_spec := by unfold c_Modules_timemodule_c_time_perf_counter_ns_L1256_spec c_Modules_timemodule_c_time_perf_counter_ns_L1256_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1428-1436` (`time_process_time`). -/
def c_Modules_timemodule_c_time_process_time_L1428_fn : CFunc :=
  { name := "time_process_time"
    pyFile := "Modules/timemodule.c"
    lineStart := 1428
    lineEnd := 1436
    params := ["module", "unused"]
    body := (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.seq (.ifElse (.binop .lt (.call "py_process_time" [(.var "state"), (.unop .addr (.var "t")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFloat_FromPyTime" [(.var "t")])))) }

def c_Modules_timemodule_c_time_process_time_L1428_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_process_time_L1428_fn [a_module, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_process_time_L1428_fn [a_module, a_unused] h = (defaultCEnv "_PyFloat_FromPyTime" [.null] (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).2).1))

theorem c_Modules_timemodule_c_time_process_time_L1428_thm : c_Modules_timemodule_c_time_process_time_L1428_spec := by unfold c_Modules_timemodule_c_time_process_time_L1428_spec c_Modules_timemodule_c_time_process_time_L1428_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1444-1452` (`time_process_time_ns`). -/
def c_Modules_timemodule_c_time_process_time_ns_L1444_fn : CFunc :=
  { name := "time_process_time_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 1444
    lineEnd := 1452
    params := ["module", "unused"]
    body := (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.seq (.ifElse (.binop .lt (.call "py_process_time" [(.var "state"), (.unop .addr (.var "t")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromInt64" [(.var "t")])))) }

def c_Modules_timemodule_c_time_process_time_ns_L1444_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_process_time_ns_L1444_fn [a_module, a_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_process_time_ns_L1444_fn [a_module, a_unused] h = (defaultCEnv "PyLong_FromInt64" [.null] (defaultCEnv "py_process_time" [(defaultCEnv "get_time_state" [a_module] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "get_time_state" [a_module] h).2).2).1))

theorem c_Modules_timemodule_c_time_process_time_ns_L1444_thm : c_Modules_timemodule_c_time_process_time_ns_L1444_spec := by unfold c_Modules_timemodule_c_time_process_time_ns_L1444_spec c_Modules_timemodule_c_time_process_time_ns_L1444_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:731-734` (`Comp_dealloc`). -/
def c_Modules_zlibmodule_c_Comp_dealloc_L731_fn : CFunc :=
  { name := "Comp_dealloc"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 731
    lineEnd := 734
    params := ["op"]
    body := (.exprStmt (.call "compobject_dealloc_impl" [(.var "op"), (.unop .addr (.var "deflateEnd"))])) }

def c_Modules_zlibmodule_c_Comp_dealloc_L731_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_Comp_dealloc_L731_fn [a_op] h).fields = ((defaultCEnv "compobject_dealloc_impl" [a_op, (evalUnOp .addr .null)] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_Comp_dealloc_L731_fn [a_op] h).exc = ((defaultCEnv "compobject_dealloc_impl" [a_op, (evalUnOp .addr .null)] h).2).exc

theorem c_Modules_zlibmodule_c_Comp_dealloc_L731_thm : c_Modules_zlibmodule_c_Comp_dealloc_L731_spec := by unfold c_Modules_zlibmodule_c_Comp_dealloc_L731_spec c_Modules_zlibmodule_c_Comp_dealloc_L731_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:737-740` (`Decomp_dealloc`). -/
def c_Modules_zlibmodule_c_Decomp_dealloc_L737_fn : CFunc :=
  { name := "Decomp_dealloc"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 737
    lineEnd := 740
    params := ["op"]
    body := (.exprStmt (.call "compobject_dealloc_impl" [(.var "op"), (.unop .addr (.var "inflateEnd"))])) }

def c_Modules_zlibmodule_c_Decomp_dealloc_L737_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_Decomp_dealloc_L737_fn [a_op] h).fields = ((defaultCEnv "compobject_dealloc_impl" [a_op, (evalUnOp .addr .null)] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_Decomp_dealloc_L737_fn [a_op] h).exc = ((defaultCEnv "compobject_dealloc_impl" [a_op, (evalUnOp .addr .null)] h).2).exc

theorem c_Modules_zlibmodule_c_Decomp_dealloc_L737_thm : c_Modules_zlibmodule_c_Decomp_dealloc_L737_spec := by unfold c_Modules_zlibmodule_c_Decomp_dealloc_L737_spec c_Modules_zlibmodule_c_Decomp_dealloc_L737_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1128-1132` (`zlib_Compress___copy___impl`). -/
def c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_fn : CFunc :=
  { name := "zlib_Compress___copy___impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1128
    lineEnd := 1132
    params := ["self", "cls"]
    body := (.ret (.call "zlib_Compress_copy_impl" [(.var "self"), (.var "cls")])) }

def c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_fn [a_self, a_cls] h = (defaultCEnv "zlib_Compress_copy_impl" [a_self, a_cls] h).1

theorem c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_thm : c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_spec := by unfold c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_spec c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1144-1149` (`zlib_Compress___deepcopy___impl`). -/
def c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_fn : CFunc :=
  { name := "zlib_Compress___deepcopy___impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1144
    lineEnd := 1149
    params := ["self", "cls", "memo"]
    body := (.ret (.call "zlib_Compress_copy_impl" [(.var "self"), (.var "cls")])) }

def c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_memo : CVal),
    callCFuncRet c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_fn [a_self, a_cls, a_memo] h = (defaultCEnv "zlib_Compress_copy_impl" [a_self, a_cls] h).1

theorem c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_thm : c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_spec := by unfold c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_spec c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1213-1217` (`zlib_Decompress___copy___impl`). -/
def c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_fn : CFunc :=
  { name := "zlib_Decompress___copy___impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1213
    lineEnd := 1217
    params := ["self", "cls"]
    body := (.ret (.call "zlib_Decompress_copy_impl" [(.var "self"), (.var "cls")])) }

def c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_fn [a_self, a_cls] h = (defaultCEnv "zlib_Decompress_copy_impl" [a_self, a_cls] h).1

theorem c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_thm : c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_spec := by unfold c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_spec c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1229-1234` (`zlib_Decompress___deepcopy___impl`). -/
def c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_fn : CFunc :=
  { name := "zlib_Decompress___deepcopy___impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1229
    lineEnd := 1234
    params := ["self", "cls", "memo"]
    body := (.ret (.call "zlib_Decompress_copy_impl" [(.var "self"), (.var "cls")])) }

def c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_memo : CVal),
    callCFuncRet c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_fn [a_self, a_cls, a_memo] h = (defaultCEnv "zlib_Decompress_copy_impl" [a_self, a_cls] h).1

theorem c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_thm : c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_spec := by unfold c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_spec c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1826-1834` (`Decomp_unused_data_get`). -/
def c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_fn : CFunc :=
  { name := "Decomp_unused_data_get"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1826
    lineEnd := 1834
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_Py_NewRef" [(.field (.var "self") "unused_data")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result"))))))) }

def c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2.fields o_op "unused_data")] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2).1

theorem c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_thm : c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_spec := by unfold c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_spec c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1837-1845` (`Decomp_unconsumed_tail_get`). -/
def c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_fn : CFunc :=
  { name := "Decomp_unconsumed_tail_get"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1837
    lineEnd := 1845
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_Py_NewRef" [(.field (.var "self") "unconsumed_tail")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result"))))))) }

def c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2.fields o_op "unconsumed_tail")] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2).1

theorem c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_thm : c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_spec := by unfold c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_spec c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1869-1877` (`ZlibDecompressor_unused_data_get`). -/
def c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_fn : CFunc :=
  { name := "ZlibDecompressor_unused_data_get"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1869
    lineEnd := 1877
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_Py_NewRef" [(.field (.var "self") "unused_data")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result"))))))) }

def c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2.fields o_op "unused_data")] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2).1

theorem c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_thm : c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_spec := by unfold c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_spec c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:1954-1970` (`zlib_adler32_combine_impl`). -/
def c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn : CFunc :=
  { name := "zlib_adler32_combine_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1954
    lineEnd := 1970
    params := ["module", "adler1", "adler2", "len2"]
    body := (.seq (.callAssign "len" "PyLong_AsSsize_t" [(.var "len2")]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "len2 must be non-negative")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "adler32_combine64" [(.var "adler1"), (.var "adler2"), (.var "len")])))) }

def c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_adler1 : CVal) (a_adler2 : CVal) (a_len2 : CVal),
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1)).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn [a_module, a_adler1, a_adler2, a_len2] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn [a_module, a_adler1, a_adler2, a_len2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1)).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn [a_module, a_adler1, a_adler2, a_len2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn [a_module, a_adler1, a_adler2, a_len2] h = (defaultCEnv "adler32_combine64" [a_adler1, a_adler2, (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1))

theorem c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_thm : c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_spec := by unfold c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_spec c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:2042-2058` (`zlib_crc32_combine_impl`). -/
def c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn : CFunc :=
  { name := "zlib_crc32_combine_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 2042
    lineEnd := 2058
    params := ["module", "crc1", "crc2", "len2"]
    body := (.seq (.callAssign "len" "PyLong_AsSsize_t" [(.var "len2")]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "len2 must be non-negative")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "crc32_combine64" [(.var "crc1"), (.var "crc2"), (.var "len")])))) }

def c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_crc1 : CVal) (a_crc2 : CVal) (a_len2 : CVal),
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1)).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn [a_module, a_crc1, a_crc2, a_len2] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn [a_module, a_crc1, a_crc2, a_len2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1)).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn [a_module, a_crc1, a_crc2, a_len2] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn [a_module, a_crc1, a_crc2, a_len2] h = (defaultCEnv "crc32_combine64" [a_crc1, a_crc2, (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).1] (defaultCEnv "PyLong_AsSsize_t" [a_len2] h).2).1))

theorem c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_thm : c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_spec := by unfold c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_spec c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:41-50` (`OutputBuffer_InitAndGrow`). -/
def c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_fn : CFunc :=
  { name := "OutputBuffer_InitAndGrow"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 41
    lineEnd := 50
    params := ["buffer", "max_length", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_InitAndGrow" [(.var "buffer"), (.var "max_length"), (.var "next_out")]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_max_length : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_fn [a_buffer, a_max_length, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_InitAndGrow" [a_buffer, a_max_length, a_next_out] h).1

theorem c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_thm : c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_spec c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:55-64` (`OutputBuffer_Grow`). -/
def c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_fn : CFunc :=
  { name := "OutputBuffer_Grow"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 55
    lineEnd := 64
    params := ["buffer", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_Grow" [(.var "buffer"), (.var "next_out"), (.unop .deref (.var "avail_out"))]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_fn [a_buffer, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Grow" [a_buffer, a_next_out, (evalUnOp .deref a_avail_out)] h).1

theorem c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_thm : c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_spec c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:67-70` (`OutputBuffer_GetDataSize`). -/
def c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_fn : CFunc :=
  { name := "OutputBuffer_GetDataSize"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 67
    lineEnd := 70
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_GetDataSize" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_GetDataSize" [a_buffer, a_avail_out] h).1

theorem c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_thm : c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_spec c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:73-76` (`OutputBuffer_Finish`). -/
def c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_fn : CFunc :=
  { name := "OutputBuffer_Finish"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 73
    lineEnd := 76
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_Finish" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Finish" [a_buffer, a_avail_out] h).1

theorem c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_thm : c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_spec c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:79-82` (`OutputBuffer_OnError`). -/
def c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_fn : CFunc :=
  { name := "OutputBuffer_OnError"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 79
    lineEnd := 82
    params := ["buffer"]
    body := (.exprStmt (.call "_BlocksOutputBuffer_OnError" [(.var "buffer")])) }

def c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_fn [a_buffer] h).fields = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_fn [a_buffer] h).exc = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).exc

theorem c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_thm : c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_spec c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:109-125` (`OutputBuffer_WindowInitWithSize`). -/
def c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_fn : CFunc :=
  { name := "OutputBuffer_WindowInitWithSize"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 109
    lineEnd := 125
    params := ["buffer", "window", "init_size", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_InitWithSize" [(.var "buffer"), (.var "init_size"), (.var "next_out")]) (.seq (.ifElse (.binop .ge (.var "allocated") (.int 0)) (.seq (.assignLocal "window_size" (.ite (.binop .gt (.var "allocated") (.int 4294967295)) (.int 4294967295) (.var "allocated"))) (.seq (.exprStmt (.var "window_size")) (.seq (.assignField (.var "window") "left_bytes" (.binop .sub (.var "allocated") (.var "window_size"))) (.assignField (.var "window") "next_posi" (.binop .add (.unop .deref (.var "next_out")) (.var "window_size")))))) .nop) (.ret (.var "allocated")))) }

def c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (o_window : Nat) (a_init_size : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    (((evalBinOp .ge (defaultCEnv "_BlocksOutputBuffer_InitWithSize" [a_buffer, a_init_size, a_next_out] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_fn [a_buffer, (.ptr o_window), a_init_size, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_InitWithSize" [a_buffer, a_init_size, a_next_out] h).1)) ∧
    (((evalBinOp .ge (defaultCEnv "_BlocksOutputBuffer_InitWithSize" [a_buffer, a_init_size, a_next_out] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_fn [a_buffer, (.ptr o_window), a_init_size, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_InitWithSize" [a_buffer, a_init_size, a_next_out] h).1))

theorem c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_thm : c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_spec c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-ast-unparse-c-append-char-L32"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_char"]
    statement := "append_char satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ast_unparse.c:32-35"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_char_L32_spec
    thm := some ``c_Python_ast_unparse_c_append_char_L32_thm },
  { id := "c-wp-Python-ast-unparse-c-append-charp-L38"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_charp"]
    statement := "append_charp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ast_unparse.c:38-41"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_charp_L38_spec
    thm := some ``c_Python_ast_unparse_c_append_charp_L38_thm },
  { id := "c-wp-Python-ast-unparse-c-append-fstring-unicode-L614"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_fstring_unicode"]
    statement := "append_fstring_unicode satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_unparse.c:614-624"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_fstring_unicode_L614_spec
    thm := some ``c_Python_ast_unparse_c_append_fstring_unicode_L614_thm },
  { id := "c-wp-Python-ast-unparse-c-append-interpolation-value-L731"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_interpolation_value"]
    statement := "append_interpolation_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_unparse.c:731-742"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_interpolation_value_L731_spec
    thm := some ``c_Python_ast_unparse_c_append_interpolation_value_L731_thm },
  { id := "c-wp-Python-ast-unparse-c-append-interpolation-format-spec-L772"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_interpolation_format_spec"]
    statement := "append_interpolation_format_spec satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ast_unparse.c:772-782"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_interpolation_format_spec_L772_spec
    thm := some ``c_Python_ast_unparse_c_append_interpolation_format_spec_L772_thm },
  { id := "c-wp-Python-ast-unparse-c-expr-as-unicode-L1017"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["expr_as_unicode"]
    statement := "expr_as_unicode satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ast_unparse.c:1017-1029"
    status := .proven
    prop := ``c_Python_ast_unparse_c_expr_as_unicode_L1017_spec
    thm := some ``c_Python_ast_unparse_c_expr_as_unicode_L1017_thm },
  { id := "c-wp-Python-ast-unparse-c-PyAST-ExprAsUnicode-L1032"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["_PyAST_ExprAsUnicode"]
    statement := "_PyAST_ExprAsUnicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ast_unparse.c:1032-1035"
    status := .proven
    prop := ``c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_spec
    thm := some ``c_Python_ast_unparse_c__PyAST_ExprAsUnicode_L1032_thm },
  { id := "c-wp-Modules-timemodule-c-time-gmtime-L527"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_gmtime"]
    statement := "time_gmtime satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:527-545"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_gmtime_L527_spec
    thm := some ``c_Modules_timemodule_c_time_gmtime_L527_thm },
  { id := "c-wp-Modules-timemodule-c-time-localtime-L571"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_localtime"]
    statement := "time_localtime satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:571-594"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_localtime_L571_spec
    thm := some ``c_Modules_timemodule_c_time_localtime_L571_thm },
  { id := "c-wp-Modules-timemodule-c-time-strptime-L990"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_strptime"]
    statement := "time_strptime satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:990-1002"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_strptime_L990_spec
    thm := some ``c_Modules_timemodule_c_time_strptime_L990_thm },
  { id := "c-wp-Modules-timemodule-c-time-ctime-L1066"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_ctime"]
    statement := "time_ctime satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:1066-1075"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_ctime_L1066_spec
    thm := some ``c_Modules_timemodule_c_time_ctime_L1066_thm },
  { id := "c-wp-Modules-timemodule-c-time-tzset-L1168"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_tzset"]
    statement := "time_tzset satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/timemodule.c:1168-1191"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_tzset_L1168_spec
    thm := some ``c_Modules_timemodule_c_time_tzset_L1168_thm },
  { id := "c-wp-Modules-timemodule-c-time-monotonic-L1209"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_monotonic"]
    statement := "time_monotonic satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1209-1216"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_monotonic_L1209_spec
    thm := some ``c_Modules_timemodule_c_time_monotonic_L1209_thm },
  { id := "c-wp-Modules-timemodule-c-time-monotonic-ns-L1224"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_monotonic_ns"]
    statement := "time_monotonic_ns satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1224-1231"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_monotonic_ns_L1224_spec
    thm := some ``c_Modules_timemodule_c_time_monotonic_ns_L1224_thm },
  { id := "c-wp-Modules-timemodule-c-time-perf-counter-L1240"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_perf_counter"]
    statement := "time_perf_counter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1240-1247"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_perf_counter_L1240_spec
    thm := some ``c_Modules_timemodule_c_time_perf_counter_L1240_thm },
  { id := "c-wp-Modules-timemodule-c-time-perf-counter-ns-L1256"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_perf_counter_ns"]
    statement := "time_perf_counter_ns satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1256-1263"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_perf_counter_ns_L1256_spec
    thm := some ``c_Modules_timemodule_c_time_perf_counter_ns_L1256_thm },
  { id := "c-wp-Modules-timemodule-c-time-process-time-L1428"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_process_time"]
    statement := "time_process_time satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1428-1436"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_process_time_L1428_spec
    thm := some ``c_Modules_timemodule_c_time_process_time_L1428_thm },
  { id := "c-wp-Modules-timemodule-c-time-process-time-ns-L1444"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_process_time_ns"]
    statement := "time_process_time_ns satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:1444-1452"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_process_time_ns_L1444_spec
    thm := some ``c_Modules_timemodule_c_time_process_time_ns_L1444_thm },
  { id := "c-wp-Modules-zlibmodule-c-Comp-dealloc-L731"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["Comp_dealloc"]
    statement := "Comp_dealloc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:731-734"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_Comp_dealloc_L731_spec
    thm := some ``c_Modules_zlibmodule_c_Comp_dealloc_L731_thm },
  { id := "c-wp-Modules-zlibmodule-c-Decomp-dealloc-L737"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["Decomp_dealloc"]
    statement := "Decomp_dealloc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:737-740"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_Decomp_dealloc_L737_spec
    thm := some ``c_Modules_zlibmodule_c_Decomp_dealloc_L737_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Compress-copy-impl-L1128"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Compress___copy___impl"]
    statement := "zlib_Compress___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1128-1132"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Compress___copy___impl_L1128_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Compress-deepcopy-impl-L1144"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Compress___deepcopy___impl"]
    statement := "zlib_Compress___deepcopy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1144-1149"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Compress___deepcopy___impl_L1144_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Decompress-copy-impl-L1213"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Decompress___copy___impl"]
    statement := "zlib_Decompress___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1213-1217"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Decompress___copy___impl_L1213_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Decompress-deepcopy-impl-L1229"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Decompress___deepcopy___impl"]
    statement := "zlib_Decompress___deepcopy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1229-1234"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Decompress___deepcopy___impl_L1229_thm },
  { id := "c-wp-Modules-zlibmodule-c-Decomp-unused-data-get-L1826"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["Decomp_unused_data_get"]
    statement := "Decomp_unused_data_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1826-1834"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_spec
    thm := some ``c_Modules_zlibmodule_c_Decomp_unused_data_get_L1826_thm },
  { id := "c-wp-Modules-zlibmodule-c-Decomp-unconsumed-tail-get-L1837"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["Decomp_unconsumed_tail_get"]
    statement := "Decomp_unconsumed_tail_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1837-1845"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_spec
    thm := some ``c_Modules_zlibmodule_c_Decomp_unconsumed_tail_get_L1837_thm },
  { id := "c-wp-Modules-zlibmodule-c-ZlibDecompressor-unused-data-get-L1869"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["ZlibDecompressor_unused_data_get"]
    statement := "ZlibDecompressor_unused_data_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:1869-1877"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_spec
    thm := some ``c_Modules_zlibmodule_c_ZlibDecompressor_unused_data_get_L1869_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-adler32-combine-impl-L1954"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_adler32_combine_impl"]
    statement := "zlib_adler32_combine_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/zlibmodule.c:1954-1970"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-crc32-combine-impl-L2042"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_crc32_combine_impl"]
    statement := "zlib_crc32_combine_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/zlibmodule.c:2042-2058"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-InitAndGrow-L41"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_InitAndGrow"]
    statement := "OutputBuffer_InitAndGrow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:41-50"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_InitAndGrow_L41_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-Grow-L55"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_Grow"]
    statement := "OutputBuffer_Grow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:55-64"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_Grow_L55_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-GetDataSize-L67"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_GetDataSize"]
    statement := "OutputBuffer_GetDataSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:67-70"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_GetDataSize_L67_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-Finish-L73"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_Finish"]
    statement := "OutputBuffer_Finish satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:73-76"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_Finish_L73_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-OnError-L79"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_OnError"]
    statement := "OutputBuffer_OnError satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:79-82"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_OnError_L79_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-WindowInitWithSize-L109"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_WindowInitWithSize"]
    statement := "OutputBuffer_WindowInitWithSize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/zlibmodule.c:109-125"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_WindowInitWithSize_L109_thm }
]

end PyLean.CWP.CWave7c
