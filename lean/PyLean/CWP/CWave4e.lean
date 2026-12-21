import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/qsbr.c:124-127` (`_Py_qsbr_shared_next`). -/
def c_Python_qsbr_c__Py_qsbr_shared_next_L124_fn : CFunc :=
  { name := "_Py_qsbr_shared_next"
    pyFile := "Python/qsbr.c"
    lineStart := 124
    lineEnd := 127
    params := ["shared"]
    body := (.ret (.binop .add (.call "_Py_qsbr_shared_current" [(.var "shared")]) (.int 2))) }

def c_Python_qsbr_c__Py_qsbr_shared_next_L124_spec : Prop :=
  ∀ (h : CHeap) (a_shared : CVal),
    callCFuncRet c_Python_qsbr_c__Py_qsbr_shared_next_L124_fn [a_shared] h = (evalBinOp .add (defaultCEnv "_Py_qsbr_shared_current" [a_shared] h).1 (.int 2))

theorem c_Python_qsbr_c__Py_qsbr_shared_next_L124_thm : c_Python_qsbr_c__Py_qsbr_shared_next_L124_spec := by unfold c_Python_qsbr_c__Py_qsbr_shared_next_L124_spec c_Python_qsbr_c__Py_qsbr_shared_next_L124_fn; c_wp

/-- Mirror of `Python/qsbr.c:175-181` (`_Py_qsbr_attach`). -/
def c_Python_qsbr_c__Py_qsbr_attach_L175_fn : CFunc :=
  { name := "_Py_qsbr_attach"
    pyFile := "Python/qsbr.c"
    lineStart := 175
    lineEnd := 181
    params := ["qsbr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .eq (.field (.var "qsbr") "seq") (.int 0)) (.str "already attached"))])) (.seq (.callAssign "seq" "_Py_qsbr_shared_current" [(.field (.var "qsbr") "shared")]) (.exprStmt (.call "_Py_atomic_store_uint64" [(.unop .addr (.field (.var "qsbr") "seq")), (.var "seq")])))) }

def c_Python_qsbr_c__Py_qsbr_attach_L175_spec : Prop :=
  ∀ (h : CHeap) (o_qsbr : Nat),
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_attach_L175_fn [(.ptr o_qsbr)] h).fields = ((defaultCEnv "_Py_atomic_store_uint64" [(evalUnOp .addr ((defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).2.fields o_qsbr "seq")), (defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).1] (defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).2).2).fields ∧
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_attach_L175_fn [(.ptr o_qsbr)] h).exc = ((defaultCEnv "_Py_atomic_store_uint64" [(evalUnOp .addr ((defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).2.fields o_qsbr "seq")), (defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).1] (defaultCEnv "_Py_qsbr_shared_current" [(h.fields o_qsbr "shared")] h).2).2).exc

theorem c_Python_qsbr_c__Py_qsbr_attach_L175_thm : c_Python_qsbr_c__Py_qsbr_attach_L175_spec := by unfold c_Python_qsbr_c__Py_qsbr_attach_L175_spec c_Python_qsbr_c__Py_qsbr_attach_L175_fn; c_wp

/-- Mirror of `Python/qsbr.c:184-189` (`_Py_qsbr_detach`). -/
def c_Python_qsbr_c__Py_qsbr_detach_L184_fn : CFunc :=
  { name := "_Py_qsbr_detach"
    pyFile := "Python/qsbr.c"
    lineStart := 184
    lineEnd := 189
    params := ["qsbr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.field (.var "qsbr") "seq") (.int 0)) (.str "already detached"))])) (.exprStmt (.call "_Py_atomic_store_uint64_release" [(.unop .addr (.field (.var "qsbr") "seq")), (.int 0)]))) }

def c_Python_qsbr_c__Py_qsbr_detach_L184_spec : Prop :=
  ∀ (h : CHeap) (o_qsbr : Nat),
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_detach_L184_fn [(.ptr o_qsbr)] h).fields = ((defaultCEnv "_Py_atomic_store_uint64_release" [(evalUnOp .addr (h.fields o_qsbr "seq")), (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_qsbr_c__Py_qsbr_detach_L184_fn [(.ptr o_qsbr)] h).exc = ((defaultCEnv "_Py_atomic_store_uint64_release" [(evalUnOp .addr (h.fields o_qsbr "seq")), (.int 0)] h).2).exc

theorem c_Python_qsbr_c__Py_qsbr_detach_L184_thm : c_Python_qsbr_c__Py_qsbr_detach_L184_spec := by unfold c_Python_qsbr_c__Py_qsbr_detach_L184_spec c_Python_qsbr_c__Py_qsbr_detach_L184_fn; c_wp

/-- Mirror of `Parser/tokenizer/helpers.c:88-96` (`_PyTokenizer_syntaxerror`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_fn : CFunc :=
  { name := "_PyTokenizer_syntaxerror"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 88
    lineEnd := 96
    params := ["tok", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "ret" "_syntaxerror_range" [(.var "tok"), (.var "format"), (.unop .neg (.int 1)), (.unop .neg (.int 1)), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "ret"))))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_spec : Prop :=
  ∀ (h : CHeap) (a_tok : CVal) (a_format : CVal),
    callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_fn [a_tok, a_format] h = (defaultCEnv "_syntaxerror_range" [a_tok, a_format, (evalUnOp .neg (.int 1)), (evalUnOp .neg (.int 1)), .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_spec c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_fn; c_wp

/-- Mirror of `Parser/tokenizer/helpers.c:99-108` (`_PyTokenizer_syntaxerror_known_range`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_fn : CFunc :=
  { name := "_PyTokenizer_syntaxerror_known_range"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 99
    lineEnd := 108
    params := ["tok", "col_offset", "end_col_offset", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "ret" "_syntaxerror_range" [(.var "tok"), (.var "format"), (.var "col_offset"), (.var "end_col_offset"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "ret"))))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_spec : Prop :=
  ∀ (h : CHeap) (a_tok : CVal) (a_col_offset : CVal) (a_end_col_offset : CVal) (a_format : CVal),
    callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_fn [a_tok, a_col_offset, a_end_col_offset, a_format] h = (defaultCEnv "_syntaxerror_range" [a_tok, a_format, a_col_offset, a_end_col_offset, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_spec c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_fn; c_wp

/-- Mirror of `Parser/tokenizer/helpers.c:111-116` (`_PyTokenizer_indenterror`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn : CFunc :=
  { name := "_PyTokenizer_indenterror"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 111
    lineEnd := 116
    params := ["tok"]
    body := (.seq (.assignField (.var "tok") "done" (.int 18)) (.seq (.assignField (.var "tok") "cur" (.field (.var "tok") "inp")) (.ret (.int 67)))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn [(.ptr o_tok)] h).fields o_tok "done" = (.int 18) ∧
    (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn [(.ptr o_tok)] h).fields o_tok "cur" = ((h.setField o_tok "done" (.int 18)).fields o_tok "inp") ∧
    (∀ f' : String, f' ≠ "cur" → f' ≠ "done" → (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn [(.ptr o_tok)] h).fields o_tok f' = h.fields o_tok f') ∧
    callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn [(.ptr o_tok)] h = (.int 67)

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_spec c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_fn; c_wp

/-- Mirror of `Parser/tokenizer/helpers.c:274-282` (`_PyTokenizer_translate_into_utf8`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_fn : CFunc :=
  { name := "_PyTokenizer_translate_into_utf8"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 274
    lineEnd := 282
    params := ["str", "enc"]
    body := (.seq (.callAssign "buf" "PyUnicode_Decode" [(.var "str"), (.call "strlen" [(.var "str")]), (.var "enc"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "utf8" "PyUnicode_AsUTF8String" [(.var "buf")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buf")])) (.ret (.var "utf8")))))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_enc : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_Decode" [a_str, (defaultCEnv "strlen" [a_str] h).1, a_enc, (.int 0)] (defaultCEnv "strlen" [a_str] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_fn [a_str, a_enc] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_Decode" [a_str, (defaultCEnv "strlen" [a_str] h).1, a_enc, (.int 0)] (defaultCEnv "strlen" [a_str] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_fn [a_str, a_enc] h = (defaultCEnv "PyUnicode_AsUTF8String" [(defaultCEnv "PyUnicode_Decode" [a_str, (defaultCEnv "strlen" [a_str] h).1, a_enc, (.int 0)] (defaultCEnv "strlen" [a_str] h).2).1] (defaultCEnv "PyUnicode_Decode" [a_str, (defaultCEnv "strlen" [a_str] h).1, a_enc, (.int 0)] (defaultCEnv "strlen" [a_str] h).2).2).1))

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_spec c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_fn; c_wp

/-- Mirror of `Python/jit_unwind.c:233-244` (`elf_init_ehframe`). -/
def c_Python_jit_unwind_c_elf_init_ehframe_L233_fn : CFunc :=
  { name := "elf_init_ehframe"
    pyFile := "Python/jit_unwind.c"
    lineStart := 233
    lineEnd := 244
    params := ["ctx", "absolute_addr"]
    body := (.ifElse (.var "absolute_addr") (.exprStmt (.call "__builtin_unreachable" [])) (.exprStmt (.call "elf_init_ehframe_perf" [(.var "ctx")]))) }

def c_Python_jit_unwind_c_elf_init_ehframe_L233_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_absolute_addr : CVal),
    ((a_absolute_addr).truthy = true → ((callCFuncHeap c_Python_jit_unwind_c_elf_init_ehframe_L233_fn [a_ctx, a_absolute_addr] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Python_jit_unwind_c_elf_init_ehframe_L233_fn [a_ctx, a_absolute_addr] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc)) ∧
    ((a_absolute_addr).truthy = false → ((callCFuncHeap c_Python_jit_unwind_c_elf_init_ehframe_L233_fn [a_ctx, a_absolute_addr] h).fields = ((defaultCEnv "elf_init_ehframe_perf" [a_ctx] h).2).fields ∧ (callCFuncHeap c_Python_jit_unwind_c_elf_init_ehframe_L233_fn [a_ctx, a_absolute_addr] h).exc = ((defaultCEnv "elf_init_ehframe_perf" [a_ctx] h).2).exc))

theorem c_Python_jit_unwind_c_elf_init_ehframe_L233_thm : c_Python_jit_unwind_c_elf_init_ehframe_L233_spec := by unfold c_Python_jit_unwind_c_elf_init_ehframe_L233_spec c_Python_jit_unwind_c_elf_init_ehframe_L233_fn; c_wp

/-- Mirror of `Python/jit_unwind.c:934-973` (`_PyJitUnwind_GdbRegisterCode`). -/
def c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_fn : CFunc :=
  { name := "_PyJitUnwind_GdbRegisterCode"
    pyFile := "Python/jit_unwind.c"
    lineStart := 934
    lineEnd := 973
    params := ["code_addr", "code_size", "entry", "filename"]
    body := (.ret (.int 0)) }

def c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_spec : Prop :=
  ∀ (h : CHeap) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    callCFuncRet c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_fn [a_code_addr, a_code_size, a_entry, a_filename] h = (.int 0)

theorem c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_thm : c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_spec := by unfold c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_spec c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:63-66` (`placeholder_repr`). -/
def c_Modules__functoolsmodule_c_placeholder_repr_L63_fn : CFunc :=
  { name := "placeholder_repr"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 63
    lineEnd := 66
    params := ["op"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "Placeholder")])) }

def c_Modules__functoolsmodule_c_placeholder_repr_L63_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_placeholder_repr_L63_fn [a_op] h = (defaultCEnv "PyUnicode_FromString" [(.str "Placeholder")] h).1

theorem c_Modules__functoolsmodule_c_placeholder_repr_L63_thm : c_Modules__functoolsmodule_c_placeholder_repr_L63_spec := by unfold c_Modules__functoolsmodule_c_placeholder_repr_L63_spec c_Modules__functoolsmodule_c_placeholder_repr_L63_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:69-72` (`placeholder_reduce`). -/
def c_Modules__functoolsmodule_c_placeholder_reduce_L69_fn : CFunc :=
  { name := "placeholder_reduce"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 69
    lineEnd := 72
    params := ["op", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "Placeholder")])) }

def c_Modules__functoolsmodule_c_placeholder_reduce_L69_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_placeholder_reduce_L69_fn [a_op, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "Placeholder")] h).1

theorem c_Modules__functoolsmodule_c_placeholder_reduce_L69_thm : c_Modules__functoolsmodule_c_placeholder_reduce_L69_spec := by unfold c_Modules__functoolsmodule_c_placeholder_reduce_L69_spec c_Modules__functoolsmodule_c_placeholder_reduce_L69_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:949-952` (`keyobject_text_signature`). -/
def c_Modules__functoolsmodule_c_keyobject_text_signature_L949_fn : CFunc :=
  { name := "keyobject_text_signature"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 949
    lineEnd := 952
    params := ["_unused_self", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "(obj)")])) }

def c_Modules__functoolsmodule_c_keyobject_text_signature_L949_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_keyobject_text_signature_L949_fn [a__unused_self, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "(obj)")] h).1

theorem c_Modules__functoolsmodule_c_keyobject_text_signature_L949_thm : c_Modules__functoolsmodule_c_keyobject_text_signature_L949_spec := by unfold c_Modules__functoolsmodule_c_keyobject_text_signature_L949_spec c_Modules__functoolsmodule_c_keyobject_text_signature_L949_fn; c_wp

/-- Mirror of `Python/_warnings.c:294-299` (`_PyWarnings_AfterFork`). -/
def c_Python__warnings_c__PyWarnings_AfterFork_L294_fn : CFunc :=
  { name := "_PyWarnings_AfterFork"
    pyFile := "Python/_warnings.c"
    lineStart := 294
    lineEnd := 299
    params := ["interp"]
    body := (.seq (.callAssign "st" "warnings_get_state" [(.var "interp")]) (.seq (.exprStmt (.call "_PyRecursiveMutex_at_fork_reinit" [(.unop .addr (.field (.var "st") "lock")), (.var "warnings_lock_held_at_fork")])) (.assignLocal "warnings_lock_held_at_fork" (.int 0)))) }

def c_Python__warnings_c__PyWarnings_AfterFork_L294_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (callCFuncHeap c_Python__warnings_c__PyWarnings_AfterFork_L294_fn [a_interp] h).fields = ((defaultCEnv "_PyRecursiveMutex_at_fork_reinit" [(evalUnOp .addr (match (defaultCEnv "warnings_get_state" [a_interp] h).1 with | CVal.ptr o => (defaultCEnv "warnings_get_state" [a_interp] h).2.fields o "lock" | v => CVal.opaque "field:lock" [v])), .null] (defaultCEnv "warnings_get_state" [a_interp] h).2).2).fields ∧
    (callCFuncHeap c_Python__warnings_c__PyWarnings_AfterFork_L294_fn [a_interp] h).exc = ((defaultCEnv "_PyRecursiveMutex_at_fork_reinit" [(evalUnOp .addr (match (defaultCEnv "warnings_get_state" [a_interp] h).1 with | CVal.ptr o => (defaultCEnv "warnings_get_state" [a_interp] h).2.fields o "lock" | v => CVal.opaque "field:lock" [v])), .null] (defaultCEnv "warnings_get_state" [a_interp] h).2).2).exc

theorem c_Python__warnings_c__PyWarnings_AfterFork_L294_thm : c_Python__warnings_c__PyWarnings_AfterFork_L294_spec := by unfold c_Python__warnings_c__PyWarnings_AfterFork_L294_spec c_Python__warnings_c__PyWarnings_AfterFork_L294_fn; c_wp

/-- Mirror of `Python/_warnings.c:1382-1396` (`warn_unicode`). -/
def c_Python__warnings_c_warn_unicode_L1382_fn : CFunc :=
  { name := "warn_unicode"
    pyFile := "Python/_warnings.c"
    lineStart := 1382
    lineEnd := 1396
    params := ["category", "message", "stack_level", "source"]
    body := (.seq (.ifElse (.binop .eq (.var "category") (.int 0)) (.assignLocal "category" (.var "PyExc_RuntimeWarning")) .nop) (.seq (.callAssign "res" "do_warn" [(.var "message"), (.var "category"), (.var "stack_level"), (.var "source"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0)))))) }

def c_Python__warnings_c_warn_unicode_L1382_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_message : CVal) (a_stack_level : CVal) (a_source : CVal),
    (((evalBinOp .eq a_category (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "do_warn" [a_message, .null, a_stack_level, a_source, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_warn_unicode_L1382_fn [a_category, a_message, a_stack_level, a_source] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_category (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "do_warn" [a_message, .null, a_stack_level, a_source, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_warn_unicode_L1382_fn [a_category, a_message, a_stack_level, a_source] h = (.int 0))) ∧
    (((evalBinOp .eq a_category (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "do_warn" [a_message, a_category, a_stack_level, a_source, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_warn_unicode_L1382_fn [a_category, a_message, a_stack_level, a_source] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_category (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "do_warn" [a_message, a_category, a_stack_level, a_source, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_warn_unicode_L1382_fn [a_category, a_message, a_stack_level, a_source] h = (.int 0)))

theorem c_Python__warnings_c_warn_unicode_L1382_thm : c_Python__warnings_c_warn_unicode_L1382_spec := by unfold c_Python__warnings_c_warn_unicode_L1382_spec c_Python__warnings_c_warn_unicode_L1382_fn; c_wp

/-- Mirror of `Python/_warnings.c:1399-1413` (`_PyErr_WarnFormatV`). -/
def c_Python__warnings_c__PyErr_WarnFormatV_L1399_fn : CFunc :=
  { name := "_PyErr_WarnFormatV"
    pyFile := "Python/_warnings.c"
    lineStart := 1399
    lineEnd := 1413
    params := ["source", "category", "stack_level", "format", "vargs"]
    body := (.seq (.callAssign "message" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "warn_unicode" [(.var "category"), (.var "message"), (.var "stack_level"), (.var "source")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.ret (.var "res")))))) }

def c_Python__warnings_c__PyErr_WarnFormatV_L1399_spec : Prop :=
  ∀ (h : CHeap) (a_source : CVal) (a_category : CVal) (a_stack_level : CVal) (a_format : CVal) (a_vargs : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c__PyErr_WarnFormatV_L1399_fn [a_source, a_category, a_stack_level, a_format, a_vargs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c__PyErr_WarnFormatV_L1399_fn [a_source, a_category, a_stack_level, a_format, a_vargs] h = (defaultCEnv "warn_unicode" [a_category, (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] h).1, a_stack_level, a_source] (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] h).2).1))

theorem c_Python__warnings_c__PyErr_WarnFormatV_L1399_thm : c_Python__warnings_c__PyErr_WarnFormatV_L1399_spec := by unfold c_Python__warnings_c__PyErr_WarnFormatV_L1399_spec c_Python__warnings_c__PyErr_WarnFormatV_L1399_fn; c_wp

/-- Mirror of `Python/_warnings.c:1416-1426` (`PyErr_WarnFormat`). -/
def c_Python__warnings_c_PyErr_WarnFormat_L1416_fn : CFunc :=
  { name := "PyErr_WarnFormat"
    pyFile := "Python/_warnings.c"
    lineStart := 1416
    lineEnd := 1426
    params := ["category", "stack_level", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "res" "_PyErr_WarnFormatV" [(.int 0), (.var "category"), (.var "stack_level"), (.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "res"))))) }

def c_Python__warnings_c_PyErr_WarnFormat_L1416_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_stack_level : CVal) (a_format : CVal),
    callCFuncRet c_Python__warnings_c_PyErr_WarnFormat_L1416_fn [a_category, a_stack_level, a_format] h = (defaultCEnv "_PyErr_WarnFormatV" [(.int 0), a_category, a_stack_level, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python__warnings_c_PyErr_WarnFormat_L1416_thm : c_Python__warnings_c_PyErr_WarnFormat_L1416_spec := by unfold c_Python__warnings_c_PyErr_WarnFormat_L1416_spec c_Python__warnings_c_PyErr_WarnFormat_L1416_fn; c_wp

/-- Mirror of `Python/_warnings.c:1429-1439` (`_PyErr_WarnFormat`). -/
def c_Python__warnings_c__PyErr_WarnFormat_L1429_fn : CFunc :=
  { name := "_PyErr_WarnFormat"
    pyFile := "Python/_warnings.c"
    lineStart := 1429
    lineEnd := 1439
    params := ["source", "category", "stack_level", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "res" "_PyErr_WarnFormatV" [(.var "source"), (.var "category"), (.var "stack_level"), (.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "res"))))) }

def c_Python__warnings_c__PyErr_WarnFormat_L1429_spec : Prop :=
  ∀ (h : CHeap) (a_source : CVal) (a_category : CVal) (a_stack_level : CVal) (a_format : CVal),
    callCFuncRet c_Python__warnings_c__PyErr_WarnFormat_L1429_fn [a_source, a_category, a_stack_level, a_format] h = (defaultCEnv "_PyErr_WarnFormatV" [a_source, a_category, a_stack_level, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python__warnings_c__PyErr_WarnFormat_L1429_thm : c_Python__warnings_c__PyErr_WarnFormat_L1429_spec := by unfold c_Python__warnings_c__PyErr_WarnFormat_L1429_spec c_Python__warnings_c__PyErr_WarnFormat_L1429_fn; c_wp

/-- Mirror of `Python/_warnings.c:1442-1453` (`PyErr_ResourceWarning`). -/
def c_Python__warnings_c_PyErr_ResourceWarning_L1442_fn : CFunc :=
  { name := "PyErr_ResourceWarning"
    pyFile := "Python/_warnings.c"
    lineStart := 1442
    lineEnd := 1453
    params := ["source", "stack_level", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "res" "_PyErr_WarnFormatV" [(.var "source"), (.var "PyExc_ResourceWarning"), (.var "stack_level"), (.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "res"))))) }

def c_Python__warnings_c_PyErr_ResourceWarning_L1442_spec : Prop :=
  ∀ (h : CHeap) (a_source : CVal) (a_stack_level : CVal) (a_format : CVal),
    callCFuncRet c_Python__warnings_c_PyErr_ResourceWarning_L1442_fn [a_source, a_stack_level, a_format] h = (defaultCEnv "_PyErr_WarnFormatV" [a_source, .null, a_stack_level, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python__warnings_c_PyErr_ResourceWarning_L1442_thm : c_Python__warnings_c_PyErr_ResourceWarning_L1442_spec := by unfold c_Python__warnings_c_PyErr_ResourceWarning_L1442_spec c_Python__warnings_c_PyErr_ResourceWarning_L1442_fn; c_wp

/-- Mirror of `Python/_warnings.c:1457-1466` (`PyErr_WarnEx`). -/
def c_Python__warnings_c_PyErr_WarnEx_L1457_fn : CFunc :=
  { name := "PyErr_WarnEx"
    pyFile := "Python/_warnings.c"
    lineStart := 1457
    lineEnd := 1466
    params := ["category", "text", "stack_level"]
    body := (.seq (.callAssign "message" "PyUnicode_FromString" [(.var "text")]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "warn_unicode" [(.var "category"), (.var "message"), (.var "stack_level"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.ret (.var "ret")))))) }

def c_Python__warnings_c_PyErr_WarnEx_L1457_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_text : CVal) (a_stack_level : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_text] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnEx_L1457_fn [a_category, a_text, a_stack_level] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_text] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_PyErr_WarnEx_L1457_fn [a_category, a_text, a_stack_level] h = (defaultCEnv "warn_unicode" [a_category, (defaultCEnv "PyUnicode_FromString" [a_text] h).1, a_stack_level, (.int 0)] (defaultCEnv "PyUnicode_FromString" [a_text] h).2).1))

theorem c_Python__warnings_c_PyErr_WarnEx_L1457_thm : c_Python__warnings_c_PyErr_WarnEx_L1457_spec := by unfold c_Python__warnings_c_PyErr_WarnEx_L1457_spec c_Python__warnings_c_PyErr_WarnEx_L1457_fn; c_wp

/-- Mirror of `Python/_warnings.c:1474-1477` (`PyErr_Warn`). -/
def c_Python__warnings_c_PyErr_Warn_L1474_fn : CFunc :=
  { name := "PyErr_Warn"
    pyFile := "Python/_warnings.c"
    lineStart := 1474
    lineEnd := 1477
    params := ["category", "text"]
    body := (.ret (.call "PyErr_WarnEx" [(.var "category"), (.var "text"), (.int 1)])) }

def c_Python__warnings_c_PyErr_Warn_L1474_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_text : CVal),
    callCFuncRet c_Python__warnings_c_PyErr_Warn_L1474_fn [a_category, a_text] h = (defaultCEnv "PyErr_WarnEx" [a_category, a_text, (.int 1)] h).1

theorem c_Python__warnings_c_PyErr_Warn_L1474_thm : c_Python__warnings_c_PyErr_Warn_L1474_spec := by unfold c_Python__warnings_c_PyErr_Warn_L1474_spec c_Python__warnings_c_PyErr_Warn_L1474_fn; c_wp

/-- Mirror of `Python/pathconfig.c:48-51` (`_PyPathConfig_GetGlobalModuleSearchPath`). -/
def c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_fn : CFunc :=
  { name := "_PyPathConfig_GetGlobalModuleSearchPath"
    pyFile := "Python/pathconfig.c"
    lineStart := 48
    lineEnd := 51
    params := []
    body := (.ret (.field (.var "_Py_path_config") "module_search_path")) }

def c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_fn [] h = (match .null with | CVal.ptr o => h.fields o "module_search_path" | v => CVal.opaque "field:module_search_path" [v])

theorem c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_thm : c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_spec := by unfold c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_spec c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_fn; c_wp

/-- Mirror of `Python/pathconfig.c:197-200` (`path_out_of_memory`). -/
def c_Python_pathconfig_c_path_out_of_memory_L197_fn : CFunc :=
  { name := "path_out_of_memory"
    pyFile := "Python/pathconfig.c"
    lineStart := 197
    lineEnd := 200
    params := ["func"]
    body := (.exprStmt (.call "_Py_FatalErrorFunc" [(.var "func"), (.str "out of memory")])) }

def c_Python_pathconfig_c_path_out_of_memory_L197_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal),
    (callCFuncHeap c_Python_pathconfig_c_path_out_of_memory_L197_fn [a_func] h).fields = ((defaultCEnv "_Py_FatalErrorFunc" [a_func, (.str "out of memory")] h).2).fields ∧
    (callCFuncHeap c_Python_pathconfig_c_path_out_of_memory_L197_fn [a_func] h).exc = ((defaultCEnv "_Py_FatalErrorFunc" [a_func, (.str "out of memory")] h).2).exc

theorem c_Python_pathconfig_c_path_out_of_memory_L197_thm : c_Python_pathconfig_c_path_out_of_memory_L197_spec := by unfold c_Python_pathconfig_c_path_out_of_memory_L197_spec c_Python_pathconfig_c_path_out_of_memory_L197_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1745-1751` (`lru_cache_call`). -/
def c_Modules__functoolsmodule_c_lru_cache_call_L1745_fn : CFunc :=
  { name := "lru_cache_call"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1745
    lineEnd := 1751
    params := ["op", "args", "kwds"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "result" "wrapper" [(.var "self"), (.var "args"), (.var "kwds")]) (.ret (.var "result")))) }

def c_Modules__functoolsmodule_c_lru_cache_call_L1745_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_lru_cache_call_L1745_fn [a_op, a_args, a_kwds] h = (defaultCEnv "wrapper" [a_op, a_args, a_kwds] h).1

theorem c_Modules__functoolsmodule_c_lru_cache_call_L1745_thm : c_Modules__functoolsmodule_c_lru_cache_call_L1745_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_call_L1745_spec c_Modules__functoolsmodule_c_lru_cache_call_L1745_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1770-1786` (`_functools__lru_cache_wrapper_cache_info_impl`). -/
def c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_fn : CFunc :=
  { name := "_functools__lru_cache_wrapper_cache_info_impl"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1770
    lineEnd := 1786
    params := ["self"]
    body := (.seq (.assignLocal "_self" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "_self") "maxsize") (.unop .neg (.int 1))) (.ret (.call "PyObject_CallFunction" [(.field (.var "_self") "cache_info_type"), (.str "nnOn"), (.field (.var "_self") "hits"), (.field (.var "_self") "misses"), (.unop .addr (.opaque "Py_None" [])), (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "_self") "cache")])])) .nop) (.ret (.call "PyObject_CallFunction" [(.field (.var "_self") "cache_info_type"), (.str "nnnn"), (.field (.var "_self") "hits"), (.field (.var "_self") "misses"), (.field (.var "_self") "maxsize"), (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "_self") "cache")])])))) }

def c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "maxsize") (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_CallFunction" [(h.fields o_self "cache_info_type"), (.str "nnOn"), (h.fields o_self "hits"), (h.fields o_self "misses"), (evalUnOp .addr (.opaque "Py_None" [])), (defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_self "cache")] h).1] (defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_self "cache")] h).2).1)) ∧
    (((evalBinOp .eq (h.fields o_self "maxsize") (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_CallFunction" [(h.fields o_self "cache_info_type"), (.str "nnnn"), (h.fields o_self "hits"), (h.fields o_self "misses"), (h.fields o_self "maxsize"), (defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_self "cache")] h).1] (defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_self "cache")] h).2).1))

theorem c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_thm : c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_spec := by unfold c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_spec c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1815-1818` (`lru_cache_reduce`). -/
def c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_fn : CFunc :=
  { name := "lru_cache_reduce"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1815
    lineEnd := 1818
    params := ["self", "_unused_dummy"]
    body := (.ret (.call "PyObject_GetAttrString" [(.var "self"), (.str "__qualname__")])) }

def c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_fn [a_self, a__unused_dummy] h = (defaultCEnv "PyObject_GetAttrString" [a_self, (.str "__qualname__")] h).1

theorem c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_thm : c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_spec c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1821-1824` (`lru_cache_copy`). -/
def c_Modules__functoolsmodule_c_lru_cache_copy_L1821_fn : CFunc :=
  { name := "lru_cache_copy"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1821
    lineEnd := 1824
    params := ["self", "_unused_args"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "self")])) }

def c_Modules__functoolsmodule_c_lru_cache_copy_L1821_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_args : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_lru_cache_copy_L1821_fn [(.ptr o_self), a__unused_args] h = (.ptr o_self)

theorem c_Modules__functoolsmodule_c_lru_cache_copy_L1821_thm : c_Modules__functoolsmodule_c_lru_cache_copy_L1821_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_copy_L1821_spec c_Modules__functoolsmodule_c_lru_cache_copy_L1821_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1827-1830` (`lru_cache_deepcopy`). -/
def c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_fn : CFunc :=
  { name := "lru_cache_deepcopy"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1827
    lineEnd := 1830
    params := ["self", "_unused_args"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "self")])) }

def c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_args : CVal),
    callCFuncRet c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_fn [(.ptr o_self), a__unused_args] h = (.ptr o_self)

theorem c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_thm : c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_spec c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_fn; c_wp

/-- Mirror of `Objects/stringlib/transmogrify.h:16-24` (`return_self`). -/
def c_Objects_stringlib_transmogrify_h_return_self_L16_fn : CFunc :=
  { name := "return_self"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 16
    lineEnd := 24
    params := ["self"]
    body := (.seq (.ifElse (.call "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])]) (.ret (.call "Py_NewRef" [(.opaque "RecoveryExpr" [])])) .nop) (.ret (.call "STRINGLIB_NEW" [(.call "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]), (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])]))) }

def c_Objects_stringlib_transmogrify_h_return_self_L16_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).1).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_return_self_L16_fn [a_self] h = (defaultCEnv "Py_NewRef" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).2).1)) ∧
    (((defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).1).truthy = false → (callCFuncRet c_Objects_stringlib_transmogrify_h_return_self_L16_fn [a_self] h = (defaultCEnv "STRINGLIB_NEW" [(defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).2).1, (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).2).2).1] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_CHECK_EXACT" [(.opaque "RecoveryExpr" [])] h).2).2).2).1))

theorem c_Objects_stringlib_transmogrify_h_return_self_L16_thm : c_Objects_stringlib_transmogrify_h_return_self_L16_spec := by unfold c_Objects_stringlib_transmogrify_h_return_self_L16_spec c_Objects_stringlib_transmogrify_h_return_self_L16_fn; c_wp

/-- Mirror of `Objects/stringlib/transmogrify.h:146-154` (`stringlib_ljust_impl`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_fn : CFunc :=
  { name := "stringlib_ljust_impl"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 146
    lineEnd := 154
    params := ["self", "width", "fillchar"]
    body := (.seq (.ifElse (.binop .ge (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])]) (.opaque "RecoveryExpr" [])) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" []), (.int 0), (.binop .sub (.opaque "RecoveryExpr" []) (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])), (.var "fillchar")]))) }

def c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_width : CVal) (a_fillchar : CVal),
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_fn [a_self, a_width, a_fillchar] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).1)) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = false → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_fn [a_self, a_width, a_fillchar] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" []), (.int 0), (evalBinOp .sub (.opaque "RecoveryExpr" []) (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).1), a_fillchar] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).2).1))

theorem c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_thm : c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_spec c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_fn; c_wp

/-- Mirror of `Objects/stringlib/transmogrify.h:170-178` (`stringlib_rjust_impl`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_fn : CFunc :=
  { name := "stringlib_rjust_impl"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 170
    lineEnd := 178
    params := ["self", "width", "fillchar"]
    body := (.seq (.ifElse (.binop .ge (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])]) (.opaque "RecoveryExpr" [])) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" []), (.binop .sub (.opaque "RecoveryExpr" []) (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])])), (.int 0), (.var "fillchar")]))) }

def c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_width : CVal) (a_fillchar : CVal),
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_fn [a_self, a_width, a_fillchar] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).1)) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = false → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_fn [a_self, a_width, a_fillchar] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" []), (evalBinOp .sub (.opaque "RecoveryExpr" []) (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).1), (.int 0), a_fillchar] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).2).1))

theorem c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_thm : c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_spec c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_fn; c_wp

/-- Mirror of `Objects/stringlib/transmogrify.h:194-207` (`stringlib_center_impl`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_fn : CFunc :=
  { name := "stringlib_center_impl"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 194
    lineEnd := 207
    params := ["self", "width", "fillchar"]
    body := (.ifElse (.binop .ge (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])]) (.opaque "RecoveryExpr" [])) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) }

def c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_width : CVal) (a_fillchar : CVal),
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_fn [a_self, a_width, a_fillchar] h = (defaultCEnv "indirect_call" [(.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).1)) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).1 (.opaque "RecoveryExpr" []))).truthy = false → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_fn [a_self, a_width, a_fillchar] h).fields = ((defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).fields ∧ (callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_fn [a_self, a_width, a_fillchar] h).exc = ((defaultCEnv "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])] h).2).exc))

theorem c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_thm : c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_spec c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_fn; c_wp

/-- Mirror of `Python/_warnings.c:287-291` (`_PyWarnings_BeforeFork`). -/
def c_Python__warnings_c__PyWarnings_BeforeFork_L287_fn : CFunc :=
  { name := "_PyWarnings_BeforeFork"
    pyFile := "Python/_warnings.c"
    lineStart := 287
    lineEnd := 291
    params := ["interp"]
    body := (.seq (.callAssign "st" "warnings_get_state" [(.var "interp")]) (.callAssign "warnings_lock_held_at_fork" "_PyRecursiveMutex_IsLockedByCurrentThread" [(.unop .addr (.field (.var "st") "lock"))])) }

def c_Python__warnings_c__PyWarnings_BeforeFork_L287_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (callCFuncHeap c_Python__warnings_c__PyWarnings_BeforeFork_L287_fn [a_interp] h).fields = ((defaultCEnv "_PyRecursiveMutex_IsLockedByCurrentThread" [(evalUnOp .addr (match (defaultCEnv "warnings_get_state" [a_interp] h).1 with | CVal.ptr o => (defaultCEnv "warnings_get_state" [a_interp] h).2.fields o "lock" | v => CVal.opaque "field:lock" [v]))] (defaultCEnv "warnings_get_state" [a_interp] h).2).2).fields ∧
    (callCFuncHeap c_Python__warnings_c__PyWarnings_BeforeFork_L287_fn [a_interp] h).exc = ((defaultCEnv "_PyRecursiveMutex_IsLockedByCurrentThread" [(evalUnOp .addr (match (defaultCEnv "warnings_get_state" [a_interp] h).1 with | CVal.ptr o => (defaultCEnv "warnings_get_state" [a_interp] h).2.fields o "lock" | v => CVal.opaque "field:lock" [v]))] (defaultCEnv "warnings_get_state" [a_interp] h).2).2).exc

theorem c_Python__warnings_c__PyWarnings_BeforeFork_L287_thm : c_Python__warnings_c__PyWarnings_BeforeFork_L287_spec := by unfold c_Python__warnings_c__PyWarnings_BeforeFork_L287_spec c_Python__warnings_c__PyWarnings_BeforeFork_L287_fn; c_wp

/-- Mirror of `Python/pathconfig.c:300-304` (`Py_GetPrefix`). -/
def c_Python_pathconfig_c_Py_GetPrefix_L300_fn : CFunc :=
  { name := "Py_GetPrefix"
    pyFile := "Python/pathconfig.c"
    lineStart := 300
    lineEnd := 304
    params := []
    body := (.ret (.field (.var "_Py_path_config") "prefix")) }

def c_Python_pathconfig_c_Py_GetPrefix_L300_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c_Py_GetPrefix_L300_fn [] h = (match .null with | CVal.ptr o => h.fields o "prefix" | v => CVal.opaque "field:prefix" [v])

theorem c_Python_pathconfig_c_Py_GetPrefix_L300_thm : c_Python_pathconfig_c_Py_GetPrefix_L300_spec := by unfold c_Python_pathconfig_c_Py_GetPrefix_L300_spec c_Python_pathconfig_c_Py_GetPrefix_L300_fn; c_wp

/-- Mirror of `Python/pathconfig.c:308-312` (`Py_GetExecPrefix`). -/
def c_Python_pathconfig_c_Py_GetExecPrefix_L308_fn : CFunc :=
  { name := "Py_GetExecPrefix"
    pyFile := "Python/pathconfig.c"
    lineStart := 308
    lineEnd := 312
    params := []
    body := (.ret (.field (.var "_Py_path_config") "exec_prefix")) }

def c_Python_pathconfig_c_Py_GetExecPrefix_L308_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c_Py_GetExecPrefix_L308_fn [] h = (match .null with | CVal.ptr o => h.fields o "exec_prefix" | v => CVal.opaque "field:exec_prefix" [v])

theorem c_Python_pathconfig_c_Py_GetExecPrefix_L308_thm : c_Python_pathconfig_c_Py_GetExecPrefix_L308_spec := by unfold c_Python_pathconfig_c_Py_GetExecPrefix_L308_spec c_Python_pathconfig_c_Py_GetExecPrefix_L308_fn; c_wp

/-- Mirror of `Python/pathconfig.c:316-320` (`Py_GetProgramFullPath`). -/
def c_Python_pathconfig_c_Py_GetProgramFullPath_L316_fn : CFunc :=
  { name := "Py_GetProgramFullPath"
    pyFile := "Python/pathconfig.c"
    lineStart := 316
    lineEnd := 320
    params := []
    body := (.ret (.field (.var "_Py_path_config") "program_full_path")) }

def c_Python_pathconfig_c_Py_GetProgramFullPath_L316_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c_Py_GetProgramFullPath_L316_fn [] h = (match .null with | CVal.ptr o => h.fields o "program_full_path" | v => CVal.opaque "field:program_full_path" [v])

theorem c_Python_pathconfig_c_Py_GetProgramFullPath_L316_thm : c_Python_pathconfig_c_Py_GetProgramFullPath_L316_spec := by unfold c_Python_pathconfig_c_Py_GetProgramFullPath_L316_spec c_Python_pathconfig_c_Py_GetProgramFullPath_L316_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-qsbr-c-Py-qsbr-shared-next-L124"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_shared_next"]
    statement := "_Py_qsbr_shared_next satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/qsbr.c:124-127"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_shared_next_L124_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_shared_next_L124_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-attach-L175"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_attach"]
    statement := "_Py_qsbr_attach satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/qsbr.c:175-181"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_attach_L175_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_attach_L175_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-detach-L184"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_detach"]
    statement := "_Py_qsbr_detach satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/qsbr.c:184-189"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_detach_L184_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_detach_L184_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-syntaxerror-L88"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_syntaxerror"]
    statement := "_PyTokenizer_syntaxerror satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/tokenizer/helpers.c:88-96"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_L88_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-syntaxerror-known-range-L99"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_syntaxerror_known_range"]
    statement := "_PyTokenizer_syntaxerror_known_range satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/tokenizer/helpers.c:99-108"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_syntaxerror_known_range_L99_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-indenterror-L111"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_indenterror"]
    statement := "_PyTokenizer_indenterror satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Parser/tokenizer/helpers.c:111-116"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_indenterror_L111_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-translate-into-utf8-L274"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_translate_into_utf8"]
    statement := "_PyTokenizer_translate_into_utf8 satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/tokenizer/helpers.c:274-282"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_translate_into_utf8_L274_thm },
  { id := "c-wp-Python-jit-unwind-c-elf-init-ehframe-L233"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["elf_init_ehframe"]
    statement := "elf_init_ehframe satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit_unwind.c:233-244"
    status := .proven
    prop := ``c_Python_jit_unwind_c_elf_init_ehframe_L233_spec
    thm := some ``c_Python_jit_unwind_c_elf_init_ehframe_L233_thm },
  { id := "c-wp-Python-jit-unwind-c-PyJitUnwind-GdbRegisterCode-L934"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["_PyJitUnwind_GdbRegisterCode"]
    statement := "_PyJitUnwind_GdbRegisterCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit_unwind.c:934-973"
    status := .proven
    prop := ``c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_spec
    thm := some ``c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_thm },
  { id := "c-wp-Modules-functoolsmodule-c-placeholder-repr-L63"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["placeholder_repr"]
    statement := "placeholder_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:63-66"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_placeholder_repr_L63_spec
    thm := some ``c_Modules__functoolsmodule_c_placeholder_repr_L63_thm },
  { id := "c-wp-Modules-functoolsmodule-c-placeholder-reduce-L69"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["placeholder_reduce"]
    statement := "placeholder_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:69-72"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_placeholder_reduce_L69_spec
    thm := some ``c_Modules__functoolsmodule_c_placeholder_reduce_L69_thm },
  { id := "c-wp-Modules-functoolsmodule-c-keyobject-text-signature-L949"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["keyobject_text_signature"]
    statement := "keyobject_text_signature satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:949-952"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_keyobject_text_signature_L949_spec
    thm := some ``c_Modules__functoolsmodule_c_keyobject_text_signature_L949_thm },
  { id := "c-wp-Python-warnings-c-PyWarnings-AfterFork-L294"
    pyFile := "Python/_warnings.c"
    pyFns := ["_PyWarnings_AfterFork"]
    statement := "_PyWarnings_AfterFork satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/_warnings.c:294-299"
    status := .proven
    prop := ``c_Python__warnings_c__PyWarnings_AfterFork_L294_spec
    thm := some ``c_Python__warnings_c__PyWarnings_AfterFork_L294_thm },
  { id := "c-wp-Python-warnings-c-warn-unicode-L1382"
    pyFile := "Python/_warnings.c"
    pyFns := ["warn_unicode"]
    statement := "warn_unicode satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/_warnings.c:1382-1396"
    status := .proven
    prop := ``c_Python__warnings_c_warn_unicode_L1382_spec
    thm := some ``c_Python__warnings_c_warn_unicode_L1382_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnFormatV-L1399"
    pyFile := "Python/_warnings.c"
    pyFns := ["_PyErr_WarnFormatV"]
    statement := "_PyErr_WarnFormatV satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/_warnings.c:1399-1413"
    status := .proven
    prop := ``c_Python__warnings_c__PyErr_WarnFormatV_L1399_spec
    thm := some ``c_Python__warnings_c__PyErr_WarnFormatV_L1399_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnFormat-L1416"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_WarnFormat"]
    statement := "PyErr_WarnFormat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/_warnings.c:1416-1426"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_WarnFormat_L1416_spec
    thm := some ``c_Python__warnings_c_PyErr_WarnFormat_L1416_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnFormat-L1429"
    pyFile := "Python/_warnings.c"
    pyFns := ["_PyErr_WarnFormat"]
    statement := "_PyErr_WarnFormat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/_warnings.c:1429-1439"
    status := .proven
    prop := ``c_Python__warnings_c__PyErr_WarnFormat_L1429_spec
    thm := some ``c_Python__warnings_c__PyErr_WarnFormat_L1429_thm },
  { id := "c-wp-Python-warnings-c-PyErr-ResourceWarning-L1442"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_ResourceWarning"]
    statement := "PyErr_ResourceWarning satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/_warnings.c:1442-1453"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_ResourceWarning_L1442_spec
    thm := some ``c_Python__warnings_c_PyErr_ResourceWarning_L1442_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnEx-L1457"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_WarnEx"]
    statement := "PyErr_WarnEx satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/_warnings.c:1457-1466"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_WarnEx_L1457_spec
    thm := some ``c_Python__warnings_c_PyErr_WarnEx_L1457_thm },
  { id := "c-wp-Python-warnings-c-PyErr-Warn-L1474"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_Warn"]
    statement := "PyErr_Warn satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/_warnings.c:1474-1477"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_Warn_L1474_spec
    thm := some ``c_Python__warnings_c_PyErr_Warn_L1474_thm },
  { id := "c-wp-Python-pathconfig-c-PyPathConfig-GetGlobalModuleSearchPath-L48"
    pyFile := "Python/pathconfig.c"
    pyFns := ["_PyPathConfig_GetGlobalModuleSearchPath"]
    statement := "_PyPathConfig_GetGlobalModuleSearchPath satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:48-51"
    status := .proven
    prop := ``c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_spec
    thm := some ``c_Python_pathconfig_c__PyPathConfig_GetGlobalModuleSearchPath_L48_thm },
  { id := "c-wp-Python-pathconfig-c-path-out-of-memory-L197"
    pyFile := "Python/pathconfig.c"
    pyFns := ["path_out_of_memory"]
    statement := "path_out_of_memory satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pathconfig.c:197-200"
    status := .proven
    prop := ``c_Python_pathconfig_c_path_out_of_memory_L197_spec
    thm := some ``c_Python_pathconfig_c_path_out_of_memory_L197_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-call-L1745"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_call"]
    statement := "lru_cache_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:1745-1751"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_call_L1745_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_call_L1745_thm },
  { id := "c-wp-Modules-functoolsmodule-c-functools-lru-cache-wrapper-cache-info-impl-L1770"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["_functools__lru_cache_wrapper_cache_info_impl"]
    statement := "_functools__lru_cache_wrapper_cache_info_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_functoolsmodule.c:1770-1786"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_spec
    thm := some ``c_Modules__functoolsmodule_c__functools__lru_cache_wrapper_cache_info_impl_L1770_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-reduce-L1815"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_reduce"]
    statement := "lru_cache_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:1815-1818"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_reduce_L1815_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-copy-L1821"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_copy"]
    statement := "lru_cache_copy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:1821-1824"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_copy_L1821_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_copy_L1821_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-deepcopy-L1827"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_deepcopy"]
    statement := "lru_cache_deepcopy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_functoolsmodule.c:1827-1830"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_deepcopy_L1827_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-return-self-L16"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["return_self"]
    statement := "return_self satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:16-24"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_return_self_L16_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_return_self_L16_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-ljust-impl-L146"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_ljust_impl"]
    statement := "stringlib_ljust_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:146-154"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_ljust_impl_L146_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-rjust-impl-L170"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_rjust_impl"]
    statement := "stringlib_rjust_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:170-178"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_rjust_impl_L170_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-center-impl-L194"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_center_impl"]
    statement := "stringlib_center_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:194-207"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_center_impl_L194_thm },
  { id := "c-wp-Python-warnings-c-PyWarnings-BeforeFork-L287"
    pyFile := "Python/_warnings.c"
    pyFns := ["_PyWarnings_BeforeFork"]
    statement := "_PyWarnings_BeforeFork satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/_warnings.c:287-291"
    status := .proven
    prop := ``c_Python__warnings_c__PyWarnings_BeforeFork_L287_spec
    thm := some ``c_Python__warnings_c__PyWarnings_BeforeFork_L287_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetPrefix-L300"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetPrefix"]
    statement := "Py_GetPrefix satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:300-304"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetPrefix_L300_spec
    thm := some ``c_Python_pathconfig_c_Py_GetPrefix_L300_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetExecPrefix-L308"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetExecPrefix"]
    statement := "Py_GetExecPrefix satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:308-312"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetExecPrefix_L308_spec
    thm := some ``c_Python_pathconfig_c_Py_GetExecPrefix_L308_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetProgramFullPath-L316"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetProgramFullPath"]
    statement := "Py_GetProgramFullPath satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:316-320"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetProgramFullPath_L316_spec
    thm := some ``c_Python_pathconfig_c_Py_GetProgramFullPath_L316_thm }
]

end PyLean.CWP.CWave4e
