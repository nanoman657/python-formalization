import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave3a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/getbuildinfo.c:64-67` (`_Py_gitversion`). -/
def c_Modules_getbuildinfo_c__Py_gitversion_L64_fn : CFunc :=
  { name := "_Py_gitversion"
    pyFile := "Modules/getbuildinfo.c"
    lineStart := 64
    lineEnd := 67
    params := []
    body := (.ret (.str "")) }

def c_Modules_getbuildinfo_c__Py_gitversion_L64_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_getbuildinfo_c__Py_gitversion_L64_fn [] h = (.str "")

theorem c_Modules_getbuildinfo_c__Py_gitversion_L64_thm : c_Modules_getbuildinfo_c__Py_gitversion_L64_spec := by unfold c_Modules_getbuildinfo_c__Py_gitversion_L64_spec c_Modules_getbuildinfo_c__Py_gitversion_L64_fn; c_wp

/-- Mirror of `Modules/getbuildinfo.c:70-79` (`_Py_gitidentifier`). -/
def c_Modules_getbuildinfo_c__Py_gitidentifier_L70_fn : CFunc :=
  { name := "_Py_gitidentifier"
    pyFile := "Modules/getbuildinfo.c"
    lineStart := 70
    lineEnd := 79
    params := []
    body := (.seq (.assignLocal "gittag" (.str "")) (.seq (.ifElse (.binop .and (.unop .deref (.var "gittag")) (.binop .ne (.call "strcmp" [(.var "gittag"), (.str "undefined")]) (.int 0))) (.assignLocal "gitid" (.var "gittag")) (.assignLocal "gitid" (.str ""))) (.ret (.var "gitid")))) }

def c_Modules_getbuildinfo_c__Py_gitidentifier_L70_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .and (evalUnOp .deref (.str "")) (evalBinOp .ne (defaultCEnv "strcmp" [(.str ""), (.str "undefined")] h).1 (.int 0)))).truthy = true → (callCFuncRet c_Modules_getbuildinfo_c__Py_gitidentifier_L70_fn [] h = (.str ""))) ∧
    (((evalBinOp .and (evalUnOp .deref (.str "")) (evalBinOp .ne (defaultCEnv "strcmp" [(.str ""), (.str "undefined")] h).1 (.int 0)))).truthy = false → (callCFuncRet c_Modules_getbuildinfo_c__Py_gitidentifier_L70_fn [] h = (.str "")))

theorem c_Modules_getbuildinfo_c__Py_gitidentifier_L70_thm : c_Modules_getbuildinfo_c__Py_gitidentifier_L70_spec := by unfold c_Modules_getbuildinfo_c__Py_gitidentifier_L70_spec c_Modules_getbuildinfo_c__Py_gitidentifier_L70_fn; c_wp

/-- Mirror of `Modules/getbuildinfo.c:87-95` (`_Py_GetBuiltWithAssert`). -/
def c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_fn : CFunc :=
  { name := "_Py_GetBuiltWithAssert"
    pyFile := "Modules/getbuildinfo.c"
    lineStart := 87
    lineEnd := 95
    params := []
    body := (.ret (.int 1)) }

def c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_fn [] h = (.int 1)

theorem c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_thm : c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_spec := by unfold c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_spec c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_fn; c_wp

/-- Mirror of `Modules/rotatingtree.c:17-29` (`randombits`). -/
def c_Modules_rotatingtree_c_randombits_L17_fn : CFunc :=
  { name := "randombits"
    pyFile := "Modules/rotatingtree.c"
    lineStart := 17
    lineEnd := 29
    params := ["bits"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.var "random_mutex"))])) (.seq (.ifElse (.binop .lt (.var "random_stream") (.binop .shl (.int 1) (.var "bits"))) (.seq (.assignLocal "random_value" (.binop .mul (.var "random_value") (.int 1082527))) (.assignLocal "random_stream" (.var "random_value"))) .nop) (.seq (.assignLocal "result" (.binop .band (.var "random_stream") (.binop .sub (.binop .shl (.int 1) (.var "bits")) (.int 1)))) (.seq (.assignLocal "random_stream" (.binop .shr (.var "random_stream") (.var "bits"))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.var "random_mutex"))])) (.ret (.var "result"))))))) }

def c_Modules_rotatingtree_c_randombits_L17_spec : Prop :=
  ∀ (h : CHeap) (a_bits : CVal),
    (((evalBinOp .lt .null (evalBinOp .shl (.int 1) a_bits))).truthy = true → (callCFuncRet c_Modules_rotatingtree_c_randombits_L17_fn [a_bits] h = (evalBinOp .band (evalBinOp .mul .null (.int 1082527)) (evalBinOp .sub (evalBinOp .shl (.int 1) a_bits) (.int 1))))) ∧
    (((evalBinOp .lt .null (evalBinOp .shl (.int 1) a_bits))).truthy = false → (callCFuncRet c_Modules_rotatingtree_c_randombits_L17_fn [a_bits] h = (evalBinOp .band .null (evalBinOp .sub (evalBinOp .shl (.int 1) a_bits) (.int 1)))))

theorem c_Modules_rotatingtree_c_randombits_L17_thm : c_Modules_rotatingtree_c_randombits_L17_spec := by unfold c_Modules_rotatingtree_c_randombits_L17_spec c_Modules_rotatingtree_c_randombits_L17_fn; c_wp

/-- Mirror of `Parser/lexer/state.c:99-101` (`_PyToken_Init`). -/
def c_Parser_lexer_state_c__PyToken_Init_L99_fn : CFunc :=
  { name := "_PyToken_Init"
    pyFile := "Parser/lexer/state.c"
    lineStart := 99
    lineEnd := 101
    params := ["token"]
    body := (.assignField (.var "token") "metadata" (.int 0)) }

def c_Parser_lexer_state_c__PyToken_Init_L99_spec : Prop :=
  ∀ (h : CHeap) (o_token : Nat),
    (callCFuncHeap c_Parser_lexer_state_c__PyToken_Init_L99_fn [(.ptr o_token)] h).fields o_token "metadata" = (.int 0) ∧
    (∀ f' : String, f' ≠ "metadata" → (callCFuncHeap c_Parser_lexer_state_c__PyToken_Init_L99_fn [(.ptr o_token)] h).fields o_token f' = h.fields o_token f')

theorem c_Parser_lexer_state_c__PyToken_Init_L99_thm : c_Parser_lexer_state_c__PyToken_Init_L99_spec := by unfold c_Parser_lexer_state_c__PyToken_Init_L99_spec c_Parser_lexer_state_c__PyToken_Init_L99_fn; c_wp

/-- Mirror of `Parser/lexer/state.c:104-114` (`_PyLexer_type_comment_token_setup`). -/
def c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn : CFunc :=
  { name := "_PyLexer_type_comment_token_setup"
    pyFile := "Parser/lexer/state.c"
    lineStart := 104
    lineEnd := 114
    params := ["tok", "token", "type", "col_offset", "end_col_offset", "start", "end"]
    body := (.seq (.assignField (.var "token") "level" (.field (.var "tok") "level")) (.seq (.assignField (.var "token") "lineno" (.field (.var "tok") "lineno")) (.seq (.assignField (.var "token") "col_offset" (.var "col_offset")) (.seq (.assignField (.var "token") "end_col_offset" (.var "end_col_offset")) (.seq (.assignField (.var "token") "start" (.var "start")) (.seq (.assignField (.var "token") "end" (.var "end")) (.ret (.var "type")))))))) }

def c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (o_token : Nat) (a_type : CVal) (a_col_offset : CVal) (a_end_col_offset : CVal) (a_start : CVal) (a_end : CVal),
    (callCFuncHeap c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn [(.ptr o_tok), (.ptr o_token), a_type, a_col_offset, a_end_col_offset, a_start, a_end] h).fields o_token "level" = (h.fields o_tok "level") ∧
    (callCFuncHeap c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn [(.ptr o_tok), (.ptr o_token), a_type, a_col_offset, a_end_col_offset, a_start, a_end] h).fields o_token "lineno" = ((h.setField o_token "level" (h.fields o_tok "level")).fields o_tok "lineno") ∧
    (callCFuncHeap c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn [(.ptr o_tok), (.ptr o_token), a_type, a_col_offset, a_end_col_offset, a_start, a_end] h).fields o_token "col_offset" = a_col_offset ∧
    (callCFuncHeap c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn [(.ptr o_tok), (.ptr o_token), a_type, a_col_offset, a_end_col_offset, a_start, a_end] h).fields o_token "end_col_offset" = a_end_col_offset ∧
    callCFuncRet c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn [(.ptr o_tok), (.ptr o_token), a_type, a_col_offset, a_end_col_offset, a_start, a_end] h = a_type

theorem c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_thm : c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_spec := by unfold c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_spec c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_fn; c_wp

/-- Mirror of `Python/object_stack.c:30-34` (`_PyObjectStackChunk_Free`). -/
def c_Python_object_stack_c__PyObjectStackChunk_Free_L30_fn : CFunc :=
  { name := "_PyObjectStackChunk_Free"
    pyFile := "Python/object_stack.c"
    lineStart := 30
    lineEnd := 34
    params := ["buf"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "buf") "n") (.int 0))])) (.exprStmt (.call "_PyFreeList_Free" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "object_stack_chunks")), (.var "buf"), (.int 4), (.var "PyMem_RawFree")]))) }

def c_Python_object_stack_c__PyObjectStackChunk_Free_L30_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    (callCFuncHeap c_Python_object_stack_c__PyObjectStackChunk_Free_L30_fn [(.ptr o_buf)] h).fields = ((defaultCEnv "_PyFreeList_Free" [(evalUnOp .addr (match (defaultCEnv "_Py_freelists_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_Py_freelists_GET" [] h).2.fields o "object_stack_chunks" | v => CVal.opaque "field:object_stack_chunks" [v])), (.ptr o_buf), (.int 4), .null] (defaultCEnv "_Py_freelists_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_object_stack_c__PyObjectStackChunk_Free_L30_fn [(.ptr o_buf)] h).exc = ((defaultCEnv "_PyFreeList_Free" [(evalUnOp .addr (match (defaultCEnv "_Py_freelists_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_Py_freelists_GET" [] h).2.fields o "object_stack_chunks" | v => CVal.opaque "field:object_stack_chunks" [v])), (.ptr o_buf), (.int 4), .null] (defaultCEnv "_Py_freelists_GET" [] h).2).2).exc

theorem c_Python_object_stack_c__PyObjectStackChunk_Free_L30_thm : c_Python_object_stack_c__PyObjectStackChunk_Free_L30_spec := by unfold c_Python_object_stack_c__PyObjectStackChunk_Free_L30_spec c_Python_object_stack_c__PyObjectStackChunk_Free_L30_fn; c_wp

/-- Mirror of `Python/parking_lot.c:253-257` (`enqueue`). -/
def c_Python_parking_lot_c_enqueue_L253_fn : CFunc :=
  { name := "enqueue"
    pyFile := "Python/parking_lot.c"
    lineStart := 253
    lineEnd := 257
    params := ["bucket", "address", "wait"]
    body := (.seq (.exprStmt (.call "llist_insert_tail" [(.unop .addr (.field (.var "bucket") "root")), (.unop .addr (.field (.var "wait") "node"))])) (.assignField (.var "bucket") "num_waiters" (.binop .add (.field (.var "bucket") "num_waiters") (.int 1)))) }

def c_Python_parking_lot_c_enqueue_L253_spec : Prop :=
  ∀ (h : CHeap) (o_bucket : Nat) (a_address : CVal) (o_wait : Nat),
    (callCFuncHeap c_Python_parking_lot_c_enqueue_L253_fn [(.ptr o_bucket), a_address, (.ptr o_wait)] h).fields = (((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_bucket "root")), (evalUnOp .addr (h.fields o_wait "node"))] h).2.setField o_bucket "num_waiters" (evalBinOp .add ((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_bucket "root")), (evalUnOp .addr (h.fields o_wait "node"))] h).2.fields o_bucket "num_waiters") (.int 1)))).fields ∧
    (callCFuncHeap c_Python_parking_lot_c_enqueue_L253_fn [(.ptr o_bucket), a_address, (.ptr o_wait)] h).exc = (((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_bucket "root")), (evalUnOp .addr (h.fields o_wait "node"))] h).2.setField o_bucket "num_waiters" (evalBinOp .add ((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_bucket "root")), (evalUnOp .addr (h.fields o_wait "node"))] h).2.fields o_bucket "num_waiters") (.int 1)))).exc

theorem c_Python_parking_lot_c_enqueue_L253_thm : c_Python_parking_lot_c_enqueue_L253_spec := by unfold c_Python_parking_lot_c_enqueue_L253_spec c_Python_parking_lot_c_enqueue_L253_fn; c_wp

/-- Mirror of `Python/structmember.c:13-22` (`member_get_object`). -/
def c_Python_structmember_c_member_get_object_L13_fn : CFunc :=
  { name := "member_get_object"
    pyFile := "Python/structmember.c"
    lineStart := 13
    lineEnd := 22
    params := ["addr", "obj_addr", "l"]
    body := (.seq (.assignLocal "v" (.unop .deref (.var "addr"))) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%T' object has no attribute '%s'"), (.var "obj_addr"), (.field (.var "l") "name")])) .nop) (.ret (.var "v")))) }

def c_Python_structmember_c_member_get_object_L13_spec : Prop :=
  ∀ (h : CHeap) (a_addr : CVal) (a_obj_addr : CVal) (o_l : Nat),
    (((evalBinOp .eq (evalUnOp .deref a_addr) (.int 0))).truthy = true → ((callCFuncHeap c_Python_structmember_c_member_get_object_L13_fn [a_addr, a_obj_addr, (.ptr o_l)] h).exc.isSome = true ∧ callCFuncRet c_Python_structmember_c_member_get_object_L13_fn [a_addr, a_obj_addr, (.ptr o_l)] h = (evalUnOp .deref a_addr))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_addr) (.int 0))).truthy = false → (callCFuncRet c_Python_structmember_c_member_get_object_L13_fn [a_addr, a_obj_addr, (.ptr o_l)] h = (evalUnOp .deref a_addr)))

theorem c_Python_structmember_c_member_get_object_L13_thm : c_Python_structmember_c_member_get_object_L13_spec := by unfold c_Python_structmember_c_member_get_object_L13_spec c_Python_structmember_c_member_get_object_L13_fn; c_wp

/-- Mirror of `Modules/_io/_iomodule.c:514-518` (`_io_open_code_impl`). -/
def c_Modules__io__iomodule_c__io_open_code_impl_L514_fn : CFunc :=
  { name := "_io_open_code_impl"
    pyFile := "Modules/_io/_iomodule.c"
    lineStart := 514
    lineEnd := 518
    params := ["module", "path"]
    body := (.ret (.call "PyFile_OpenCodeObject" [(.var "path")])) }

def c_Modules__io__iomodule_c__io_open_code_impl_L514_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_path : CVal),
    callCFuncRet c_Modules__io__iomodule_c__io_open_code_impl_L514_fn [a_module, a_path] h = (defaultCEnv "PyFile_OpenCodeObject" [a_path] h).1

theorem c_Modules__io__iomodule_c__io_open_code_impl_L514_thm : c_Modules__io__iomodule_c__io_open_code_impl_L514_spec := by unfold c_Modules__io__iomodule_c__io_open_code_impl_L514_spec c_Modules__io__iomodule_c__io_open_code_impl_L514_fn; c_wp

/-- Mirror of `Modules/_io/_iomodule.c:617-620` (`iomodule_free`). -/
def c_Modules__io__iomodule_c_iomodule_free_L617_fn : CFunc :=
  { name := "iomodule_free"
    pyFile := "Modules/_io/_iomodule.c"
    lineStart := 617
    lineEnd := 620
    params := ["mod"]
    body := (.exprStmt (.call "iomodule_clear" [(.var "mod")])) }

def c_Modules__io__iomodule_c_iomodule_free_L617_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__io__iomodule_c_iomodule_free_L617_fn [a_mod] h).fields = ((defaultCEnv "iomodule_clear" [a_mod] h).2).fields ∧
    (callCFuncHeap c_Modules__io__iomodule_c_iomodule_free_L617_fn [a_mod] h).exc = ((defaultCEnv "iomodule_clear" [a_mod] h).2).exc

theorem c_Modules__io__iomodule_c_iomodule_free_L617_thm : c_Modules__io__iomodule_c_iomodule_free_L617_spec := by unfold c_Modules__io__iomodule_c_iomodule_free_L617_spec c_Modules__io__iomodule_c_iomodule_free_L617_fn; c_wp

/-- Mirror of `Modules/_sqlite/util.c:122-133` (`set_error_from_code`). -/
def c_Modules__sqlite_util_c_set_error_from_code_L122_fn : CFunc :=
  { name := "set_error_from_code"
    pyFile := "Modules/_sqlite/util.c"
    lineStart := 122
    lineEnd := 133
    params := ["state", "code"]
    body := (.seq (.callAssign "exc_class" "get_exception_class" [(.var "state"), (.var "code")]) (.seq (.ifElse (.binop .eq (.var "exc_class") (.int 0)) (.ret .void) .nop) (.seq (.callAssign "errmsg" "sqlite3_errstr" [(.var "code")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "raise_exception" [(.var "exc_class"), (.var "code"), (.var "errmsg")])))))) }

def c_Modules__sqlite_util_c_set_error_from_code_L122_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_code : CVal),
    (((evalBinOp .eq (defaultCEnv "get_exception_class" [a_state, a_code] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_util_c_set_error_from_code_L122_fn [a_state, a_code] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "get_exception_class" [a_state, a_code] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_util_c_set_error_from_code_L122_fn [a_state, a_code] h).fields = ((defaultCEnv "raise_exception" [(defaultCEnv "get_exception_class" [a_state, a_code] h).1, a_code, (defaultCEnv "sqlite3_errstr" [a_code] (defaultCEnv "get_exception_class" [a_state, a_code] h).2).1] (defaultCEnv "sqlite3_errstr" [a_code] (defaultCEnv "get_exception_class" [a_state, a_code] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_util_c_set_error_from_code_L122_fn [a_state, a_code] h).exc = ((defaultCEnv "raise_exception" [(defaultCEnv "get_exception_class" [a_state, a_code] h).1, a_code, (defaultCEnv "sqlite3_errstr" [a_code] (defaultCEnv "get_exception_class" [a_state, a_code] h).2).1] (defaultCEnv "sqlite3_errstr" [a_code] (defaultCEnv "get_exception_class" [a_state, a_code] h).2).2).2).exc))

theorem c_Modules__sqlite_util_c_set_error_from_code_L122_thm : c_Modules__sqlite_util_c_set_error_from_code_L122_spec := by unfold c_Modules__sqlite_util_c_set_error_from_code_L122_spec c_Modules__sqlite_util_c_set_error_from_code_L122_fn; c_wp

/-- Mirror of `Modules/_sqlite/util.c:139-154` (`set_error_from_db`). -/
def c_Modules__sqlite_util_c_set_error_from_db_L139_fn : CFunc :=
  { name := "set_error_from_db"
    pyFile := "Modules/_sqlite/util.c"
    lineStart := 139
    lineEnd := 154
    params := ["state", "db"]
    body := (.seq (.callAssign "errorcode" "sqlite3_errcode" [(.var "db")]) (.seq (.callAssign "exc_class" "get_exception_class" [(.var "state"), (.var "errorcode")]) (.seq (.ifElse (.binop .eq (.var "exc_class") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "extended_errcode" "sqlite3_extended_errcode" [(.var "db")]) (.seq (.callAssign "errmsg" "sqlite3_errmsg" [(.var "db")]) (.seq (.exprStmt (.call "raise_exception" [(.var "exc_class"), (.var "extended_errcode"), (.var "errmsg")])) (.ret (.var "errorcode")))))))) }

def c_Modules__sqlite_util_c_set_error_from_db_L139_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_db : CVal),
    (((evalBinOp .eq (defaultCEnv "get_exception_class" [a_state, (defaultCEnv "sqlite3_errcode" [a_db] h).1] (defaultCEnv "sqlite3_errcode" [a_db] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_util_c_set_error_from_db_L139_fn [a_state, a_db] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_exception_class" [a_state, (defaultCEnv "sqlite3_errcode" [a_db] h).1] (defaultCEnv "sqlite3_errcode" [a_db] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_util_c_set_error_from_db_L139_fn [a_state, a_db] h = (defaultCEnv "sqlite3_errcode" [a_db] h).1))

theorem c_Modules__sqlite_util_c_set_error_from_db_L139_thm : c_Modules__sqlite_util_c_set_error_from_db_L139_spec := by unfold c_Modules__sqlite_util_c_set_error_from_db_L139_spec c_Modules__sqlite_util_c_set_error_from_db_L139_fn; c_wp

/-- Mirror of `Modules/_weakref.c:26-30` (`_weakref_getweakrefcount_impl`). -/
def c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_fn : CFunc :=
  { name := "_weakref_getweakrefcount_impl"
    pyFile := "Modules/_weakref.c"
    lineStart := 26
    lineEnd := 30
    params := ["module", "object"]
    body := (.ret (.call "_PyWeakref_GetWeakrefCount" [(.var "object")])) }

def c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_object : CVal),
    callCFuncRet c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_fn [a_module, a_object] h = (defaultCEnv "_PyWeakref_GetWeakrefCount" [a_object] h).1

theorem c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_thm : c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_spec := by unfold c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_spec c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_fn; c_wp

/-- Mirror of `Modules/_weakref.c:55-63` (`_weakref__remove_dead_weakref_impl`). -/
def c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_fn : CFunc :=
  { name := "_weakref__remove_dead_weakref_impl"
    pyFile := "Modules/_weakref.c"
    lineStart := 55
    lineEnd := 63
    params := ["module", "dct", "key"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyDict_DelItemIf" [(.var "dct"), (.var "key"), (.var "is_dead_weakref"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_dct : CVal) (a_key : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyDict_DelItemIf" [a_dct, a_key, .null, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_fn [a_module, a_dct, a_key] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyDict_DelItemIf" [a_dct, a_key, .null, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_fn [a_module, a_dct, a_key] h = (.opaque "Py_None" [])))

theorem c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_thm : c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_spec := by unfold c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_spec c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_fn; c_wp

/-- Mirror of `Modules/_weakref.c:126-130` (`_weakref_proxy_impl`). -/
def c_Modules__weakref_c__weakref_proxy_impl_L126_fn : CFunc :=
  { name := "_weakref_proxy_impl"
    pyFile := "Modules/_weakref.c"
    lineStart := 126
    lineEnd := 130
    params := ["module", "object", "callback"]
    body := (.ret (.call "PyWeakref_NewProxy" [(.var "object"), (.var "callback")])) }

def c_Modules__weakref_c__weakref_proxy_impl_L126_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_object : CVal) (a_callback : CVal),
    callCFuncRet c_Modules__weakref_c__weakref_proxy_impl_L126_fn [a_module, a_object, a_callback] h = (defaultCEnv "PyWeakref_NewProxy" [a_object, a_callback] h).1

theorem c_Modules__weakref_c__weakref_proxy_impl_L126_thm : c_Modules__weakref_c__weakref_proxy_impl_L126_spec := by unfold c_Modules__weakref_c__weakref_proxy_impl_L126_spec c_Modules__weakref_c__weakref_proxy_impl_L126_fn; c_wp

/-- Mirror of `Objects/listobject.c:2885-2896` (`unsafe_float_compare`). -/
def c_Objects_listobject_c_unsafe_float_compare_L2885_fn : CFunc :=
  { name := "unsafe_float_compare"
    pyFile := "Objects/listobject.c"
    lineStart := 2885
    lineEnd := 2896
    params := ["v", "w", "ms"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "res" (.binop .lt (.call "PyFloat_AS_DOUBLE" [(.var "v")]) (.call "PyFloat_AS_DOUBLE" [(.var "w")]))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))))) }

def c_Objects_listobject_c_unsafe_float_compare_L2885_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (a_ms : CVal),
    callCFuncRet c_Objects_listobject_c_unsafe_float_compare_L2885_fn [a_v, a_w, a_ms] h = (evalBinOp .lt (defaultCEnv "PyFloat_AS_DOUBLE" [a_v] h).1 (defaultCEnv "PyFloat_AS_DOUBLE" [a_w] (defaultCEnv "PyFloat_AS_DOUBLE" [a_v] h).2).1)

theorem c_Objects_listobject_c_unsafe_float_compare_L2885_thm : c_Objects_listobject_c_unsafe_float_compare_L2885_spec := by unfold c_Objects_listobject_c_unsafe_float_compare_L2885_spec c_Objects_listobject_c_unsafe_float_compare_L2885_fn; c_wp

/-- Mirror of `Objects/listobject.c:3919-3934` (`list_ass_subscript`). -/
def c_Objects_listobject_c_list_ass_subscript_L3919_fn : CFunc :=
  { name := "list_ass_subscript"
    pyFile := "Objects/listobject.c"
    lineStart := 3919
    lineEnd := 3934
    params := ["self", "item", "value"]
    body := (.seq (.callAssign "res" "list_ass_subscript_lock_held" [(.var "self"), (.var "item"), (.var "value")]) (.ret (.var "res"))) }

def c_Objects_listobject_c_list_ass_subscript_L3919_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_item : CVal) (a_value : CVal),
    callCFuncRet c_Objects_listobject_c_list_ass_subscript_L3919_fn [a_self, a_item, a_value] h = (defaultCEnv "list_ass_subscript_lock_held" [a_self, a_item, a_value] h).1

theorem c_Objects_listobject_c_list_ass_subscript_L3919_thm : c_Objects_listobject_c_list_ass_subscript_L3919_spec := by unfold c_Objects_listobject_c_list_ass_subscript_L3919_spec c_Objects_listobject_c_list_ass_subscript_L3919_fn; c_wp

/-- Mirror of `Parser/pegen_errors.c:84-87` (`_Pypegen_raise_decode_error`). -/
def c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_fn : CFunc :=
  { name := "_Pypegen_raise_decode_error"
    pyFile := "Parser/pegen_errors.c"
    lineStart := 84
    lineEnd := 87
    params := ["p"]
    body := (.ret (.call "_Pypegen_raise_decode_error_known_location" [(.var "p"), (.int 0)])) }

def c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    callCFuncRet c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_fn [a_p] h = (defaultCEnv "_Pypegen_raise_decode_error_known_location" [a_p, (.int 0)] h).1

theorem c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_thm : c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_spec := by unfold c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_spec c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_fn; c_wp

/-- Mirror of `Parser/pegen_errors.c:427-432` (`_Pypegen_stack_overflow`). -/
def c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn : CFunc :=
  { name := "_Pypegen_stack_overflow"
    pyFile := "Parser/pegen_errors.c"
    lineStart := 427
    lineEnd := 432
    params := ["p"]
    body := (.seq (.assignField (.var "p") "error_indicator" (.int 1)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_MemoryError"), (.str "Parser stack overflowed - Python source too complex to parse")]))) }

def c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (callCFuncHeap c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn [(.ptr o_p)] h).fields o_p "error_indicator" = (.int 1) ∧
    (∀ f' : String, f' ≠ "error_indicator" → (callCFuncHeap c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn [(.ptr o_p)] h).fields o_p f' = h.fields o_p f') ∧
    (callCFuncHeap c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn [(.ptr o_p)] h).exc.isSome = true

theorem c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_thm : c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_spec := by unfold c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_spec c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn; c_wp

/-- Mirror of `Python/codecs.c:336-341` (`_PyCodecInfo_GetIncrementalDecoder`). -/
def c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_fn : CFunc :=
  { name := "_PyCodecInfo_GetIncrementalDecoder"
    pyFile := "Python/codecs.c"
    lineStart := 336
    lineEnd := 341
    params := ["codec_info", "errors"]
    body := (.ret (.call "codec_makeincrementalcodec" [(.var "codec_info"), (.var "errors"), (.str "incrementaldecoder")])) }

def c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_spec : Prop :=
  ∀ (h : CHeap) (a_codec_info : CVal) (a_errors : CVal),
    callCFuncRet c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_fn [a_codec_info, a_errors] h = (defaultCEnv "codec_makeincrementalcodec" [a_codec_info, a_errors, (.str "incrementaldecoder")] h).1

theorem c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_thm : c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_spec := by unfold c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_spec c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_fn; c_wp

/-- Mirror of `Python/codecs.c:343-348` (`_PyCodecInfo_GetIncrementalEncoder`). -/
def c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_fn : CFunc :=
  { name := "_PyCodecInfo_GetIncrementalEncoder"
    pyFile := "Python/codecs.c"
    lineStart := 343
    lineEnd := 348
    params := ["codec_info", "errors"]
    body := (.ret (.call "codec_makeincrementalcodec" [(.var "codec_info"), (.var "errors"), (.str "incrementalencoder")])) }

def c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_spec : Prop :=
  ∀ (h : CHeap) (a_codec_info : CVal) (a_errors : CVal),
    callCFuncRet c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_fn [a_codec_info, a_errors] h = (defaultCEnv "codec_makeincrementalcodec" [a_codec_info, a_errors, (.str "incrementalencoder")] h).1

theorem c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_thm : c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_spec := by unfold c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_spec c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_fn; c_wp

/-- Mirror of `Python/codecs.c:1210-1218` (`get_standard_encoding`). -/
def c_Python_codecs_c_get_standard_encoding_L1210_fn : CFunc :=
  { name := "get_standard_encoding"
    pyFile := "Python/codecs.c"
    lineStart := 1210
    lineEnd := 1218
    params := ["encoding", "code", "bytelength"]
    body := (.seq (.callAssign "encoding_cstr" "PyUnicode_AsUTF8" [(.var "encoding")]) (.seq (.ifElse (.binop .eq (.var "encoding_cstr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "get_standard_encoding_impl" [(.var "encoding_cstr"), (.var "bytelength")])) (.ret (.int 0))))) }

def c_Python_codecs_c_get_standard_encoding_L1210_spec : Prop :=
  ∀ (h : CHeap) (a_encoding : CVal) (a_code : CVal) (a_bytelength : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsUTF8" [a_encoding] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_codecs_c_get_standard_encoding_L1210_fn [a_encoding, a_code, a_bytelength] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsUTF8" [a_encoding] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_codecs_c_get_standard_encoding_L1210_fn [a_encoding, a_code, a_bytelength] h = (.int 0)))

theorem c_Python_codecs_c_get_standard_encoding_L1210_thm : c_Python_codecs_c_get_standard_encoding_L1210_spec := by unfold c_Python_codecs_c_get_standard_encoding_L1210_spec c_Python_codecs_c_get_standard_encoding_L1210_fn; c_wp

/-- Mirror of `Modules/_stat.c:379-385` (`stat_S_IMODE`). -/
def c_Modules__stat_c_stat_S_IMODE_L379_fn : CFunc :=
  { name := "stat_S_IMODE"
    pyFile := "Modules/_stat.c"
    lineStart := 379
    lineEnd := 385
    params := ["self", "omode"]
    body := (.seq (.callAssign "mode" "_PyLong_AsMode_t" [(.var "omode")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "mode") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromUnsignedLong" [(.binop .band (.var "mode") (.int 4095))])))) }

def c_Modules__stat_c_stat_S_IMODE_L379_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_omode : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).1)).truthy = true → (callCFuncRet c_Modules__stat_c_stat_S_IMODE_L379_fn [a_self, a_omode] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).1)).truthy = false → (callCFuncRet c_Modules__stat_c_stat_S_IMODE_L379_fn [a_self, a_omode] h = (defaultCEnv "PyLong_FromUnsignedLong" [(evalBinOp .band (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (.int 4095))] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).2).1))

theorem c_Modules__stat_c_stat_S_IMODE_L379_thm : c_Modules__stat_c_stat_S_IMODE_L379_spec := by unfold c_Modules__stat_c_stat_S_IMODE_L379_spec c_Modules__stat_c_stat_S_IMODE_L379_fn; c_wp

/-- Mirror of `Modules/_stat.c:392-398` (`stat_S_IFMT`). -/
def c_Modules__stat_c_stat_S_IFMT_L392_fn : CFunc :=
  { name := "stat_S_IFMT"
    pyFile := "Modules/_stat.c"
    lineStart := 392
    lineEnd := 398
    params := ["self", "omode"]
    body := (.seq (.callAssign "mode" "_PyLong_AsMode_t" [(.var "omode")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "mode") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromUnsignedLong" [(.binop .band (.var "mode") (.int 61440))])))) }

def c_Modules__stat_c_stat_S_IFMT_L392_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_omode : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).1)).truthy = true → (callCFuncRet c_Modules__stat_c_stat_S_IFMT_L392_fn [a_self, a_omode] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).1)).truthy = false → (callCFuncRet c_Modules__stat_c_stat_S_IFMT_L392_fn [a_self, a_omode] h = (defaultCEnv "PyLong_FromUnsignedLong" [(evalBinOp .band (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).1 (.int 61440))] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsMode_t" [a_omode] h).2).2).1))

theorem c_Modules__stat_c_stat_S_IFMT_L392_thm : c_Modules__stat_c_stat_S_IFMT_L392_spec := by unfold c_Modules__stat_c_stat_S_IFMT_L392_spec c_Modules__stat_c_stat_S_IFMT_L392_fn; c_wp

/-- Mirror of `Modules/arraymodule.c:1559-1573` (`array_array_buffer_info_impl`). -/
def c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_fn : CFunc :=
  { name := "array_array_buffer_info_impl"
    pyFile := "Modules/arraymodule.c"
    lineStart := 1559
    lineEnd := 1573
    params := ["self"]
    body := (.seq (.callAssign "item1" "PyLong_FromVoidPtr" [(.field (.var "self") "ob_item")]) (.seq (.ifElse (.binop .eq (.var "item1") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "item2" "PyLong_FromSsize_t" [(.call "__cwp_Py_SIZE" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "item2") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item1")])) (.ret (.int 0))) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "item1"), (.var "item2")])))))) }

def c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyLong_FromSsize_t" [((defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2.fields o_self "__size__")] (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyLong_FromSsize_t" [((defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2.fields o_self "__size__")] (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_fn [(.ptr o_self)] h = (defaultCEnv "_PyTuple_FromPairSteal" [(defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).1, (defaultCEnv "PyLong_FromSsize_t" [((defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2.fields o_self "__size__")] (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2).1] (defaultCEnv "PyLong_FromSsize_t" [((defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2.fields o_self "__size__")] (defaultCEnv "PyLong_FromVoidPtr" [(h.fields o_self "ob_item")] h).2).2).1))

theorem c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_thm : c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_spec := by unfold c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_spec c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_fn; c_wp

/-- Mirror of `Objects/iterobject.c:128-140` (`iter_setstate`). -/
def c_Objects_iterobject_c_iter_setstate_L128_fn : CFunc :=
  { name := "iter_setstate"
    pyFile := "Objects/iterobject.c"
    lineStart := 128
    lineEnd := 140
    params := ["op", "state"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.callAssign "index" "PyLong_AsSsize_t" [(.var "state")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "index") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "it") "it_seq") (.int 0)) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.assignLocal "index" (.int 0)) .nop) (.assignField (.var "it") "it_index" (.var "index"))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_iterobject_c_iter_setstate_L128_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_state : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).1)).truthy = true → (callCFuncRet c_Objects_iterobject_c_iter_setstate_L128_fn [(.ptr o_op), a_state] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).1)).truthy = false → ((evalBinOp .ne ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).2.fields o_op "it_seq") (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_iterobject_c_iter_setstate_L128_fn [(.ptr o_op), a_state] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).1)).truthy = false → ((evalBinOp .ne ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).2.fields o_op "it_seq") (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_setstate_L128_fn [(.ptr o_op), a_state] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_state] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).1)).truthy = false → ((evalBinOp .ne ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_state] h).2).2.fields o_op "it_seq") (.int 0))).truthy = false → (callCFuncRet c_Objects_iterobject_c_iter_setstate_L128_fn [(.ptr o_op), a_state] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_iterobject_c_iter_setstate_L128_thm : c_Objects_iterobject_c_iter_setstate_L128_spec := by unfold c_Objects_iterobject_c_iter_setstate_L128_spec c_Objects_iterobject_c_iter_setstate_L128_fn; c_wp

/-- Mirror of `Objects/iterobject.c:441-445` (`anextawaitable_send`). -/
def c_Objects_iterobject_c_anextawaitable_send_L441_fn : CFunc :=
  { name := "anextawaitable_send"
    pyFile := "Objects/iterobject.c"
    lineStart := 441
    lineEnd := 445
    params := ["op", "arg"]
    body := (.seq (.assignLocal "obj" (.var "op")) (.ret (.call "anextawaitable_proxy" [(.var "obj"), (.str "send"), (.var "arg")]))) }

def c_Objects_iterobject_c_anextawaitable_send_L441_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_iterobject_c_anextawaitable_send_L441_fn [a_op, a_arg] h = (defaultCEnv "anextawaitable_proxy" [a_op, (.str "send"), a_arg] h).1

theorem c_Objects_iterobject_c_anextawaitable_send_L441_thm : c_Objects_iterobject_c_anextawaitable_send_L441_spec := by unfold c_Objects_iterobject_c_anextawaitable_send_L441_spec c_Objects_iterobject_c_anextawaitable_send_L441_fn; c_wp

/-- Mirror of `Objects/iterobject.c:449-453` (`anextawaitable_throw`). -/
def c_Objects_iterobject_c_anextawaitable_throw_L449_fn : CFunc :=
  { name := "anextawaitable_throw"
    pyFile := "Objects/iterobject.c"
    lineStart := 449
    lineEnd := 453
    params := ["op", "args"]
    body := (.seq (.assignLocal "obj" (.var "op")) (.ret (.call "anextawaitable_proxy" [(.var "obj"), (.str "throw"), (.var "args")]))) }

def c_Objects_iterobject_c_anextawaitable_throw_L449_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal),
    callCFuncRet c_Objects_iterobject_c_anextawaitable_throw_L449_fn [a_op, a_args] h = (defaultCEnv "anextawaitable_proxy" [a_op, (.str "throw"), a_args] h).1

theorem c_Objects_iterobject_c_anextawaitable_throw_L449_thm : c_Objects_iterobject_c_anextawaitable_throw_L449_spec := by unfold c_Objects_iterobject_c_anextawaitable_throw_L449_spec c_Objects_iterobject_c_anextawaitable_throw_L449_fn; c_wp

/-- Mirror of `Objects/iterobject.c:457-461` (`anextawaitable_close`). -/
def c_Objects_iterobject_c_anextawaitable_close_L457_fn : CFunc :=
  { name := "anextawaitable_close"
    pyFile := "Objects/iterobject.c"
    lineStart := 457
    lineEnd := 461
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "obj" (.var "op")) (.ret (.call "anextawaitable_proxy" [(.var "obj"), (.str "close"), (.int 0)]))) }

def c_Objects_iterobject_c_anextawaitable_close_L457_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Objects_iterobject_c_anextawaitable_close_L457_fn [a_op, a__unused_dummy] h = (defaultCEnv "anextawaitable_proxy" [a_op, (.str "close"), (.int 0)] h).1

theorem c_Objects_iterobject_c_anextawaitable_close_L457_thm : c_Objects_iterobject_c_anextawaitable_close_L457_spec := by unfold c_Objects_iterobject_c_anextawaitable_close_L457_spec c_Objects_iterobject_c_anextawaitable_close_L457_fn; c_wp

/-- Mirror of `Parser/string_parser.c:221-239` (`decode_bytes_with_escapes`). -/
def c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn : CFunc :=
  { name := "decode_bytes_with_escapes"
    pyFile := "Parser/string_parser.c"
    lineStart := 221
    lineEnd := 239
    params := ["p", "s", "len", "t"]
    body := (.seq (.callAssign "result" "_PyBytes_DecodeEscape2" [(.var "s"), (.var "len"), (.int 0), (.unop .addr (.var "first_invalid_escape_char")), (.unop .addr (.var "first_invalid_escape_ptr"))]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "first_invalid_escape_ptr") (.int 0)) (.ifElse (.binop .lt (.call "warn_invalid_escape_sequence" [(.var "p"), (.var "s"), (.var "first_invalid_escape_ptr"), (.var "t")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "result"))))) }

def c_Parser_string_parser_c_decode_bytes_with_escapes_L221_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (a_s : CVal) (a_len : CVal) (a_t : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn [a_p, a_s, a_len, a_t] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .ne .null (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "warn_invalid_escape_sequence" [a_p, a_s, .null, a_t] (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn [a_p, a_s, a_len, a_t] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .ne .null (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "warn_invalid_escape_sequence" [a_p, a_s, .null, a_t] (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn [a_p, a_s, a_len, a_t] h = (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .ne .null (.int 0))).truthy = false → (callCFuncRet c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn [a_p, a_s, a_len, a_t] h = (defaultCEnv "_PyBytes_DecodeEscape2" [a_s, a_len, (.int 0), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1))

theorem c_Parser_string_parser_c_decode_bytes_with_escapes_L221_thm : c_Parser_string_parser_c_decode_bytes_with_escapes_L221_spec := by unfold c_Parser_string_parser_c_decode_bytes_with_escapes_L221_spec c_Parser_string_parser_c_decode_bytes_with_escapes_L221_fn; c_wp

/-- Mirror of `Modules/_io/stringio.c:1008-1013` (`_io_StringIO_closed_get_impl`). -/
def c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn : CFunc :=
  { name := "_io_StringIO_closed_get_impl"
    pyFile := "Modules/_io/stringio.c"
    lineStart := 1008
    lineEnd := 1013
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "closed")]))) }

def c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "closed")] h).1))

theorem c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_thm : c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_spec := by unfold c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_spec c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn; c_wp

/-- Mirror of `Modules/_io/stringio.c:1022-1028` (`_io_StringIO_line_buffering_get_impl`). -/
def c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn : CFunc :=
  { name := "_io_StringIO_line_buffering_get_impl"
    pyFile := "Modules/_io/stringio.c"
    lineStart := 1022
    lineEnd := 1028
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "closed") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on closed file")])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_False" [])))) }

def c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "closed")).truthy = true → ((callCFuncHeap c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "closed")).truthy = false → (callCFuncRet c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn [(.ptr o_self)] h = (.bool false)))

theorem c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_thm : c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_spec := by unfold c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_spec c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn; c_wp

/-- Mirror of `Modules/_zstd/zstddict.c:129-134` (`ZstdDict_repr`). -/
def c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_fn : CFunc :=
  { name := "ZstdDict_repr"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 129
    lineEnd := 134
    params := ["ob"]
    body := (.seq (.assignLocal "dict" (.var "ob")) (.ret (.call "PyUnicode_FromFormat" [(.str "<ZstdDict dict_id=%u dict_size=%zd>"), (.field (.var "dict") "dict_id"), (.field (.var "dict") "dict_len")]))) }

def c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_spec : Prop :=
  ∀ (h : CHeap) (o_ob : Nat),
    callCFuncRet c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_fn [(.ptr o_ob)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<ZstdDict dict_id=%u dict_size=%zd>"), (h.fields o_ob "dict_id"), (h.fields o_ob "dict_len")] h).1

theorem c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_thm : c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_spec := by unfold c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_spec c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_fn; c_wp

/-- Mirror of `Modules/_zstd/zstddict.c:149-153` (`_zstd_ZstdDict_dict_content_get_impl`). -/
def c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_fn : CFunc :=
  { name := "_zstd_ZstdDict_dict_content_get_impl"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 149
    lineEnd := 153
    params := ["self"]
    body := (.ret (.call "PyBytes_FromStringAndSize" [(.field (.var "self") "dict_buffer"), (.field (.var "self") "dict_len")])) }

def c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_fn [(.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "dict_buffer"), (h.fields o_self "dict_len")] h).1

theorem c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_thm : c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_spec := by unfold c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_spec c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-getbuildinfo-c-Py-gitversion-L64"
    pyFile := "Modules/getbuildinfo.c"
    pyFns := ["_Py_gitversion"]
    statement := "_Py_gitversion satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getbuildinfo.c:64-67"
    status := .proven
    prop := ``c_Modules_getbuildinfo_c__Py_gitversion_L64_spec
    thm := some ``c_Modules_getbuildinfo_c__Py_gitversion_L64_thm },
  { id := "c-wp-Modules-getbuildinfo-c-Py-gitidentifier-L70"
    pyFile := "Modules/getbuildinfo.c"
    pyFns := ["_Py_gitidentifier"]
    statement := "_Py_gitidentifier satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/getbuildinfo.c:70-79"
    status := .proven
    prop := ``c_Modules_getbuildinfo_c__Py_gitidentifier_L70_spec
    thm := some ``c_Modules_getbuildinfo_c__Py_gitidentifier_L70_thm },
  { id := "c-wp-Modules-getbuildinfo-c-Py-GetBuiltWithAssert-L87"
    pyFile := "Modules/getbuildinfo.c"
    pyFns := ["_Py_GetBuiltWithAssert"]
    statement := "_Py_GetBuiltWithAssert satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getbuildinfo.c:87-95"
    status := .proven
    prop := ``c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_spec
    thm := some ``c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_thm },
  { id := "c-wp-Modules-rotatingtree-c-randombits-L17"
    pyFile := "Modules/rotatingtree.c"
    pyFns := ["randombits"]
    statement := "randombits satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/rotatingtree.c:17-29"
    status := .proven
    prop := ``c_Modules_rotatingtree_c_randombits_L17_spec
    thm := some ``c_Modules_rotatingtree_c_randombits_L17_thm },
  { id := "c-wp-Parser-lexer-state-c-PyToken-Init-L99"
    pyFile := "Parser/lexer/state.c"
    pyFns := ["_PyToken_Init"]
    statement := "_PyToken_Init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Parser/lexer/state.c:99-101"
    status := .proven
    prop := ``c_Parser_lexer_state_c__PyToken_Init_L99_spec
    thm := some ``c_Parser_lexer_state_c__PyToken_Init_L99_thm },
  { id := "c-wp-Parser-lexer-state-c-PyLexer-type-comment-token-setup-L104"
    pyFile := "Parser/lexer/state.c"
    pyFns := ["_PyLexer_type_comment_token_setup"]
    statement := "_PyLexer_type_comment_token_setup satisfies its exact straight-line postcondition (5 clause(s))"
    source := "Parser/lexer/state.c:104-114"
    status := .proven
    prop := ``c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_spec
    thm := some ``c_Parser_lexer_state_c__PyLexer_type_comment_token_setup_L104_thm },
  { id := "c-wp-Python-object-stack-c-PyObjectStackChunk-Free-L30"
    pyFile := "Python/object_stack.c"
    pyFns := ["_PyObjectStackChunk_Free"]
    statement := "_PyObjectStackChunk_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/object_stack.c:30-34"
    status := .proven
    prop := ``c_Python_object_stack_c__PyObjectStackChunk_Free_L30_spec
    thm := some ``c_Python_object_stack_c__PyObjectStackChunk_Free_L30_thm },
  { id := "c-wp-Python-parking-lot-c-enqueue-L253"
    pyFile := "Python/parking_lot.c"
    pyFns := ["enqueue"]
    statement := "enqueue satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/parking_lot.c:253-257"
    status := .proven
    prop := ``c_Python_parking_lot_c_enqueue_L253_spec
    thm := some ``c_Python_parking_lot_c_enqueue_L253_thm },
  { id := "c-wp-Python-structmember-c-member-get-object-L13"
    pyFile := "Python/structmember.c"
    pyFns := ["member_get_object"]
    statement := "member_get_object satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/structmember.c:13-22"
    status := .proven
    prop := ``c_Python_structmember_c_member_get_object_L13_spec
    thm := some ``c_Python_structmember_c_member_get_object_L13_thm },
  { id := "c-wp-Modules-io-iomodule-c-io-open-code-impl-L514"
    pyFile := "Modules/_io/_iomodule.c"
    pyFns := ["_io_open_code_impl"]
    statement := "_io_open_code_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/_iomodule.c:514-518"
    status := .proven
    prop := ``c_Modules__io__iomodule_c__io_open_code_impl_L514_spec
    thm := some ``c_Modules__io__iomodule_c__io_open_code_impl_L514_thm },
  { id := "c-wp-Modules-io-iomodule-c-iomodule-free-L617"
    pyFile := "Modules/_io/_iomodule.c"
    pyFns := ["iomodule_free"]
    statement := "iomodule_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/_iomodule.c:617-620"
    status := .proven
    prop := ``c_Modules__io__iomodule_c_iomodule_free_L617_spec
    thm := some ``c_Modules__io__iomodule_c_iomodule_free_L617_thm },
  { id := "c-wp-Modules-sqlite-util-c-set-error-from-code-L122"
    pyFile := "Modules/_sqlite/util.c"
    pyFns := ["set_error_from_code"]
    statement := "set_error_from_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/util.c:122-133"
    status := .proven
    prop := ``c_Modules__sqlite_util_c_set_error_from_code_L122_spec
    thm := some ``c_Modules__sqlite_util_c_set_error_from_code_L122_thm },
  { id := "c-wp-Modules-sqlite-util-c-set-error-from-db-L139"
    pyFile := "Modules/_sqlite/util.c"
    pyFns := ["set_error_from_db"]
    statement := "set_error_from_db satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/util.c:139-154"
    status := .proven
    prop := ``c_Modules__sqlite_util_c_set_error_from_db_L139_spec
    thm := some ``c_Modules__sqlite_util_c_set_error_from_db_L139_thm },
  { id := "c-wp-Modules-weakref-c-weakref-getweakrefcount-impl-L26"
    pyFile := "Modules/_weakref.c"
    pyFns := ["_weakref_getweakrefcount_impl"]
    statement := "_weakref_getweakrefcount_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_weakref.c:26-30"
    status := .proven
    prop := ``c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_spec
    thm := some ``c_Modules__weakref_c__weakref_getweakrefcount_impl_L26_thm },
  { id := "c-wp-Modules-weakref-c-weakref-remove-dead-weakref-impl-L55"
    pyFile := "Modules/_weakref.c"
    pyFns := ["_weakref__remove_dead_weakref_impl"]
    statement := "_weakref__remove_dead_weakref_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_weakref.c:55-63"
    status := .proven
    prop := ``c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_spec
    thm := some ``c_Modules__weakref_c__weakref__remove_dead_weakref_impl_L55_thm },
  { id := "c-wp-Modules-weakref-c-weakref-proxy-impl-L126"
    pyFile := "Modules/_weakref.c"
    pyFns := ["_weakref_proxy_impl"]
    statement := "_weakref_proxy_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_weakref.c:126-130"
    status := .proven
    prop := ``c_Modules__weakref_c__weakref_proxy_impl_L126_spec
    thm := some ``c_Modules__weakref_c__weakref_proxy_impl_L126_thm },
  { id := "c-wp-Objects-listobject-c-unsafe-float-compare-L2885"
    pyFile := "Objects/listobject.c"
    pyFns := ["unsafe_float_compare"]
    statement := "unsafe_float_compare satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/listobject.c:2885-2896"
    status := .proven
    prop := ``c_Objects_listobject_c_unsafe_float_compare_L2885_spec
    thm := some ``c_Objects_listobject_c_unsafe_float_compare_L2885_thm },
  { id := "c-wp-Objects-listobject-c-list-ass-subscript-L3919"
    pyFile := "Objects/listobject.c"
    pyFns := ["list_ass_subscript"]
    statement := "list_ass_subscript satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/listobject.c:3919-3934"
    status := .proven
    prop := ``c_Objects_listobject_c_list_ass_subscript_L3919_spec
    thm := some ``c_Objects_listobject_c_list_ass_subscript_L3919_thm },
  { id := "c-wp-Parser-pegen-errors-c-Pypegen-raise-decode-error-L84"
    pyFile := "Parser/pegen_errors.c"
    pyFns := ["_Pypegen_raise_decode_error"]
    statement := "_Pypegen_raise_decode_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/pegen_errors.c:84-87"
    status := .proven
    prop := ``c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_spec
    thm := some ``c_Parser_pegen_errors_c__Pypegen_raise_decode_error_L84_thm },
  { id := "c-wp-Parser-pegen-errors-c-Pypegen-stack-overflow-L427"
    pyFile := "Parser/pegen_errors.c"
    pyFns := ["_Pypegen_stack_overflow"]
    statement := "_Pypegen_stack_overflow satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Parser/pegen_errors.c:427-432"
    status := .proven
    prop := ``c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_spec
    thm := some ``c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_thm },
  { id := "c-wp-Python-codecs-c-PyCodecInfo-GetIncrementalDecoder-L336"
    pyFile := "Python/codecs.c"
    pyFns := ["_PyCodecInfo_GetIncrementalDecoder"]
    statement := "_PyCodecInfo_GetIncrementalDecoder satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codecs.c:336-341"
    status := .proven
    prop := ``c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_spec
    thm := some ``c_Python_codecs_c__PyCodecInfo_GetIncrementalDecoder_L336_thm },
  { id := "c-wp-Python-codecs-c-PyCodecInfo-GetIncrementalEncoder-L343"
    pyFile := "Python/codecs.c"
    pyFns := ["_PyCodecInfo_GetIncrementalEncoder"]
    statement := "_PyCodecInfo_GetIncrementalEncoder satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codecs.c:343-348"
    status := .proven
    prop := ``c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_spec
    thm := some ``c_Python_codecs_c__PyCodecInfo_GetIncrementalEncoder_L343_thm },
  { id := "c-wp-Python-codecs-c-get-standard-encoding-L1210"
    pyFile := "Python/codecs.c"
    pyFns := ["get_standard_encoding"]
    statement := "get_standard_encoding satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codecs.c:1210-1218"
    status := .proven
    prop := ``c_Python_codecs_c_get_standard_encoding_L1210_spec
    thm := some ``c_Python_codecs_c_get_standard_encoding_L1210_thm },
  { id := "c-wp-Modules-stat-c-stat-S-IMODE-L379"
    pyFile := "Modules/_stat.c"
    pyFns := ["stat_S_IMODE"]
    statement := "stat_S_IMODE satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_stat.c:379-385"
    status := .proven
    prop := ``c_Modules__stat_c_stat_S_IMODE_L379_spec
    thm := some ``c_Modules__stat_c_stat_S_IMODE_L379_thm },
  { id := "c-wp-Modules-stat-c-stat-S-IFMT-L392"
    pyFile := "Modules/_stat.c"
    pyFns := ["stat_S_IFMT"]
    statement := "stat_S_IFMT satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_stat.c:392-398"
    status := .proven
    prop := ``c_Modules__stat_c_stat_S_IFMT_L392_spec
    thm := some ``c_Modules__stat_c_stat_S_IFMT_L392_thm },
  { id := "c-wp-Modules-arraymodule-c-array-array-buffer-info-impl-L1559"
    pyFile := "Modules/arraymodule.c"
    pyFns := ["array_array_buffer_info_impl"]
    statement := "array_array_buffer_info_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/arraymodule.c:1559-1573"
    status := .proven
    prop := ``c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_spec
    thm := some ``c_Modules_arraymodule_c_array_array_buffer_info_impl_L1559_thm },
  { id := "c-wp-Objects-iterobject-c-iter-setstate-L128"
    pyFile := "Objects/iterobject.c"
    pyFns := ["iter_setstate"]
    statement := "iter_setstate satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/iterobject.c:128-140"
    status := .proven
    prop := ``c_Objects_iterobject_c_iter_setstate_L128_spec
    thm := some ``c_Objects_iterobject_c_iter_setstate_L128_thm },
  { id := "c-wp-Objects-iterobject-c-anextawaitable-send-L441"
    pyFile := "Objects/iterobject.c"
    pyFns := ["anextawaitable_send"]
    statement := "anextawaitable_send satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/iterobject.c:441-445"
    status := .proven
    prop := ``c_Objects_iterobject_c_anextawaitable_send_L441_spec
    thm := some ``c_Objects_iterobject_c_anextawaitable_send_L441_thm },
  { id := "c-wp-Objects-iterobject-c-anextawaitable-throw-L449"
    pyFile := "Objects/iterobject.c"
    pyFns := ["anextawaitable_throw"]
    statement := "anextawaitable_throw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/iterobject.c:449-453"
    status := .proven
    prop := ``c_Objects_iterobject_c_anextawaitable_throw_L449_spec
    thm := some ``c_Objects_iterobject_c_anextawaitable_throw_L449_thm },
  { id := "c-wp-Objects-iterobject-c-anextawaitable-close-L457"
    pyFile := "Objects/iterobject.c"
    pyFns := ["anextawaitable_close"]
    statement := "anextawaitable_close satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/iterobject.c:457-461"
    status := .proven
    prop := ``c_Objects_iterobject_c_anextawaitable_close_L457_spec
    thm := some ``c_Objects_iterobject_c_anextawaitable_close_L457_thm },
  { id := "c-wp-Parser-string-parser-c-decode-bytes-with-escapes-L221"
    pyFile := "Parser/string_parser.c"
    pyFns := ["decode_bytes_with_escapes"]
    statement := "decode_bytes_with_escapes satisfies exact postconditions on all 4 branch path(s)"
    source := "Parser/string_parser.c:221-239"
    status := .proven
    prop := ``c_Parser_string_parser_c_decode_bytes_with_escapes_L221_spec
    thm := some ``c_Parser_string_parser_c_decode_bytes_with_escapes_L221_thm },
  { id := "c-wp-Modules-io-stringio-c-io-StringIO-closed-get-impl-L1008"
    pyFile := "Modules/_io/stringio.c"
    pyFns := ["_io_StringIO_closed_get_impl"]
    statement := "_io_StringIO_closed_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/stringio.c:1008-1013"
    status := .proven
    prop := ``c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_spec
    thm := some ``c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_thm },
  { id := "c-wp-Modules-io-stringio-c-io-StringIO-line-buffering-get-impl-L1022"
    pyFile := "Modules/_io/stringio.c"
    pyFns := ["_io_StringIO_line_buffering_get_impl"]
    statement := "_io_StringIO_line_buffering_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/stringio.c:1022-1028"
    status := .proven
    prop := ``c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_spec
    thm := some ``c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_thm },
  { id := "c-wp-Modules-zstd-zstddict-c-ZstdDict-repr-L129"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["ZstdDict_repr"]
    statement := "ZstdDict_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:129-134"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_spec
    thm := some ``c_Modules__zstd_zstddict_c_ZstdDict_repr_L129_thm },
  { id := "c-wp-Modules-zstd-zstddict-c-zstd-ZstdDict-dict-content-get-impl-L149"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["_zstd_ZstdDict_dict_content_get_impl"]
    statement := "_zstd_ZstdDict_dict_content_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:149-153"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_spec
    thm := some ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_dict_content_get_impl_L149_thm }
]

end PyLean.CWP.CWave3a
