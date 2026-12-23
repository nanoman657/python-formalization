import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave30m

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/symtable.c:2793-2846` (`symtable_visit_pattern`). -/
def c_Python_symtable_c_symtable_visit_pattern_L2793_fn (fuel : Nat) : CFunc :=
  { name := "symtable_visit_pattern"
    pyFile := "Python/symtable.c"
    lineStart := 2793
    lineEnd := 2846
    params := ["st", "p"]
    body := (.seq (.ifElse (.call "Py_EnterRecursiveCall" [(.str " during compilation")]) (.ret (.int 0)) .nop) (.seq (.switch (.field (.var "p") "kind") [(1, (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchValue") "value")])) (.ret (.int 0)) .nop)), (2, .nop), (3, (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchSequence") "patterns")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))), (6, (.ifElse (.field (.field (.field (.var "p") "v") "MatchStar") "name") (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchStar") "name"), (.int 2), (.opaque "compound_lit" [])])) (.ret (.int 0)) .nop) .nop)), (4, (.seq (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchMapping") "keys")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.seq (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchMapping") "patterns")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ifElse (.field (.field (.field (.var "p") "v") "MatchMapping") "rest") (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchMapping") "rest"), (.int 2), (.opaque "compound_lit" [])])) (.ret (.int 0)) .nop) .nop)))), (5, (.seq (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchClass") "cls")])) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchClass") "patterns")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.seq (.ifElse (.unop .not (.call "check_kwd_patterns" [(.var "st"), (.var "p")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchClass") "kwd_patterns")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))))), (7, (.seq (.ifElse (.field (.field (.field (.var "p") "v") "MatchAs") "pattern") (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchAs") "pattern")])) (.ret (.int 0)) .nop) .nop) (.ifElse (.field (.field (.field (.var "p") "v") "MatchAs") "name") (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.field (.field (.field (.var "p") "v") "MatchAs") "name"), (.int 2), (.opaque "compound_lit" [])])) (.ret (.int 0)) .nop) .nop))), (8, (.seq (.assignLocal "seq" (.field (.field (.field (.var "p") "v") "MatchOr") "patterns")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))] .nop) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.ret (.int 1))))) }

def c_Python_symtable_c_symtable_visit_pattern_L2793_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " during compilation")] h; ((s_1.1).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_pattern_L2793_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " during compilation")] h; let s_2 := defaultCEnv "symtable_visit_expr" [a_st, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_p "v") "MatchValue") "value")] s_1.2; ((s_1.1).truthy = false → (s_1.2.fields o_p "kind") = CVal.int 1 → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_pattern_L2793_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " during compilation")] h; let s_2 := defaultCEnv "symtable_visit_expr" [a_st, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_p "v") "MatchValue") "value")] s_1.2; ((s_1.1).truthy = false → (s_1.2.fields o_p "kind") = CVal.int 1 → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet (c_Python_symtable_c_symtable_visit_pattern_L2793_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "Py_EnterRecursiveCall" [(CVal.str " during compilation")] h; ((s_1.1).truthy = false → (s_1.2.fields o_p "kind") = CVal.int 2 → (callCFuncRet (c_Python_symtable_c_symtable_visit_pattern_L2793_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_visit_pattern_L2793_thm : c_Python_symtable_c_symtable_visit_pattern_L2793_spec := by unfold c_Python_symtable_c_symtable_visit_pattern_L2793_spec c_Python_symtable_c_symtable_visit_pattern_L2793_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:3014-3023` (`symtable_visit_excepthandler`). -/
def c_Python_symtable_c_symtable_visit_excepthandler_L3014_fn (fuel : Nat) : CFunc :=
  { name := "symtable_visit_excepthandler"
    pyFile := "Python/symtable.c"
    lineStart := 3014
    lineEnd := 3023
    params := ["st", "eh"]
    body := (.seq (.ifElse (.field (.field (.field (.var "eh") "v") "ExceptHandler") "type") (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.field (.field (.var "eh") "v") "ExceptHandler") "type")])) (.ret (.int 0)) .nop) .nop) (.seq (.ifElse (.field (.field (.field (.var "eh") "v") "ExceptHandler") "name") (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.field (.field (.field (.var "eh") "v") "ExceptHandler") "name"), (.int 2), (.opaque "compound_lit" [])])) (.ret (.int 0)) .nop) .nop) (.seq (.seq (.assignLocal "seq" (.field (.field (.field (.var "eh") "v") "ExceptHandler") "body")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_stmt" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ret (.int 1))))) }

def c_Python_symtable_c_symtable_visit_excepthandler_L3014_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_eh : Nat),
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (fieldVal h (fieldVal h (h.fields o_eh "v") "ExceptHandler") "type")] h; (((fieldVal h (fieldVal h (h.fields o_eh "v") "ExceptHandler") "type")).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_excepthandler_L3014_fn (fuel + 2)) [a_st, (CVal.ptr o_eh)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_add_def" [a_st, (fieldVal h (fieldVal h (h.fields o_eh "v") "ExceptHandler") "name"), (CVal.int 2), (CVal.opaque "compound_lit" [])] h; (((fieldVal h (fieldVal h (h.fields o_eh "v") "ExceptHandler") "type")).truthy = false → ((fieldVal h (fieldVal h (h.fields o_eh "v") "ExceptHandler") "name")).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_excepthandler_L3014_fn (fuel + 2)) [a_st, (CVal.ptr o_eh)] h = (CVal.int 0))))

theorem c_Python_symtable_c_symtable_visit_excepthandler_L3014_thm : c_Python_symtable_c_symtable_visit_excepthandler_L3014_spec := by unfold c_Python_symtable_c_symtable_visit_excepthandler_L3014_spec c_Python_symtable_c_symtable_visit_excepthandler_L3014_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:3036-3044` (`symtable_visit_match_case`). -/
def c_Python_symtable_c_symtable_visit_match_case_L3036_fn (fuel : Nat) : CFunc :=
  { name := "symtable_visit_match_case"
    pyFile := "Python/symtable.c"
    lineStart := 3036
    lineEnd := 3044
    params := ["st", "m"]
    body := (.seq (.ifElse (.unop .not (.call "symtable_visit_pattern" [(.var "st"), (.field (.var "m") "pattern")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "m") "guard") (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.var "m") "guard")])) (.ret (.int 0)) .nop) .nop) (.seq (.seq (.assignLocal "seq" (.field (.var "m") "body")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_visit_stmt" [(.var "st"), (.var "elt")])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ret (.int 1))))) }

def c_Python_symtable_c_symtable_visit_match_case_L3036_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_m : Nat),
    (let s_1 := defaultCEnv "symtable_visit_pattern" [a_st, (h.fields o_m "pattern")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_match_case_L3036_fn (fuel + 2)) [a_st, (CVal.ptr o_m)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_pattern" [a_st, (h.fields o_m "pattern")] h; (((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_m "guard")).truthy = false → ((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (s_1.2.fields o_m "body") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (s_1.2.fields o_m "body") "size")))).truthy = false → (callCFuncRet (c_Python_symtable_c_symtable_visit_match_case_L3036_fn (fuel + 2)) [a_st, (CVal.ptr o_m)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_pattern" [a_st, (h.fields o_m "pattern")] h; let s_2 := defaultCEnv "symtable_visit_expr" [a_st, (s_1.2.fields o_m "guard")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_m "guard")).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_match_case_L3036_fn (fuel + 2)) [a_st, (CVal.ptr o_m)] h = (CVal.int 0))))

theorem c_Python_symtable_c_symtable_visit_match_case_L3036_thm : c_Python_symtable_c_symtable_visit_match_case_L3036_spec := by unfold c_Python_symtable_c_symtable_visit_match_case_L3036_spec c_Python_symtable_c_symtable_visit_match_case_L3036_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:3047-3080` (`symtable_visit_alias`). -/
def c_Python_symtable_c_symtable_visit_alias_L3047_fn : CFunc :=
  { name := "symtable_visit_alias"
    pyFile := "Python/symtable.c"
    lineStart := 3047
    lineEnd := 3080
    params := ["st", "a"]
    body := (.seq (.assignLocal "name" (.ite (.binop .eq (.field (.var "a") "asname") (.int 0)) (.field (.var "a") "name") (.field (.var "a") "asname"))) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "name")]), (.int 1)]) (.seq (.ifElse (.binop .ne (.var "dot") (.unop .neg (.int 1))) (.seq (.callAssign "store_name" "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "dot")]) (.ifElse (.unop .not (.var "store_name")) (.ret (.int 0)) .nop)) (.callAssign "store_name" "__cwp_Py_NewRef" [(.var "name")])) (.ifElse (.unop .not (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "*")])) (.seq (.callAssign "r" "symtable_add_def" [(.var "st"), (.var "store_name"), (.binop .shl (.int 2) (.int 6)), (.opaque "compound_lit" [])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "store_name")])) (.ret (.var "r")))) (.seq (.ifElse (.binop .ne (.field (.field (.var "st") "st_cur") "ste_type") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "import * only allowed at module level")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "store_name")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "store_name")])) (.ret (.int 1)))))))) }

def c_Python_symtable_c_symtable_visit_alias_L3047_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_a : Nat),
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname"))] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname")), (CVal.int 46), (CVal.int 0), s_1.1, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Substring" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname")), (CVal.int 0), s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_visit_alias_L3047_fn [(CVal.ptr o_st), (CVal.ptr o_a)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname"))] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname")), (CVal.int 46), (CVal.int 0), s_1.1, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname"))] s_2.2; let s_4 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(cond ((evalBinOp .eq (h.fields o_a "asname") (CVal.int 0))).truthy (h.fields o_a "name") (h.fields o_a "asname")), (CVal.str "*")] s_3.2; (((evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 (s_4.2.fields o_st "st_cur") "ste_type") (CVal.int 2))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_visit_alias_L3047_fn [(CVal.ptr o_st), (CVal.ptr o_a)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_visit_alias_L3047_thm : c_Python_symtable_c_symtable_visit_alias_L3047_spec := by unfold c_Python_symtable_c_symtable_visit_alias_L3047_spec c_Python_symtable_c_symtable_visit_alias_L3047_fn; c_wp_v3

/-- Mirror of `Python/traceback.c:486-634` (`display_source_line`). -/
def c_Python_traceback_c_display_source_line_L486_fn (fuel : Nat) : CFunc :=
  { name := "display_source_line"
    pyFile := "Python/traceback.c"
    lineStart := 486
    lineEnd := 634
    params := ["f", "filename", "lineno", "indent", "truncation", "line"]
    body := (.seq (.assignLocal "fob" (.int 0)) (.seq (.assignLocal "lineobj" (.int 0)) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "filename")]), (.binop .shl (.int 1) (.int 28))])])) (.seq (.ifElse (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "filename"), (.int 0)]) (.int 60)) (.seq (.callAssign "len" "__cwp_PyUnicode_GET_LENGTH" [(.var "filename")]) (.ifElse (.binop .and (.binop .gt (.var "len") (.int 0)) (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "filename"), (.binop .sub (.var "len") (.int 1))]) (.int 62))) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "io" "PyImport_ImportModule" [(.str "io")]) (.seq (.ifElse (.binop .eq (.var "io") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "binary" "_PyObject_CallMethod" [(.var "io"), (.unop .addr (.opaque "_Py_ID:open" [])), (.str "Os"), (.var "filename"), (.str "rb")]) (.seq (.ifElse (.binop .eq (.var "binary") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "binary" "_Py_FindSourceFile" [(.var "filename"), (.var "buf"), (.opaque "sizeof_" []), (.var "io")]) (.ifElse (.binop .eq (.var "binary") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "io")])) (.ret (.unop .neg (.int 1)))) .nop))) .nop) (.seq (.callAssign "fd" "PyObject_AsFileDescriptor" [(.var "binary")]) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "io")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "binary")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "found_encoding" "_PyTokenizer_FindEncodingFilename" [(.var "fd"), (.var "filename")]) (.seq (.ifElse (.binop .eq (.var "found_encoding") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.assignLocal "encoding" (.ite (.binop .ne (.var "found_encoding") (.int 0)) (.var "found_encoding") (.str "utf-8"))) (.seq (.ifElse (.binop .eq (.call "lseek" [(.var "fd"), (.int 0), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "io")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "binary")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "found_encoding")])) (.ret (.int 0))))) .nop) (.seq (.callAssign "fob" "_PyObject_CallMethod" [(.var "io"), (.unop .addr (.opaque "_Py_ID:TextIOWrapper" [])), (.str "Os"), (.var "binary"), (.var "encoding")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "io")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "found_encoding")])) (.seq (.ifElse (.binop .eq (.var "fob") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.var "binary"), (.unop .addr (.opaque "_Py_ID:close" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "binary")])) (.seq (.ifElse (.var "res") (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.exprStmt (.call "PyErr_Clear" []))) (.ret (.int 0)))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "binary")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "lineno")) (.seq (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "lineobj")])) (.seq (.callAssign "lineobj" "PyFile_GetLine" [(.var "fob"), (.unop .neg (.int 1))]) (.ifElse (.unop .not (.var "lineobj")) (.exprStmt (.call "PyErr_Clear" [])) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.var "fob"), (.unop .addr (.opaque "_Py_ID:close" []))]) (.seq (.ifElse (.var "res") (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.exprStmt (.call "PyErr_Clear" []))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fob")])) (.seq (.ifElse (.binop .or (.unop .not (.var "lineobj")) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "lineobj")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "lineobj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "line") (.exprStmt (.call "__cwp_Py_NewRef" [(.var "lineobj")])) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "lineobj") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "lineobj")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "lineobj")])) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "ch") (.int 32)) (.binop .ne (.var "ch") (.int 9))) (.binop .ne (.var "ch") (.int 12))) .nop .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.var "i") (.seq (.callAssign "truncated" "PyUnicode_Substring" [(.var "lineobj"), (.var "i"), (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "lineobj")])]) (.ifElse (.var "truncated") (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "lineobj")), (.var "truncated")])) (.exprStmt (.call "PyErr_Clear" [])))) .nop) (.seq (.ifElse (.binop .ne (.var "truncation") (.int 0)) (.exprStmt (.binop .sub (.var "i") (.var "indent"))) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_WriteIndent" [(.var "indent"), (.var "f")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "lineobj"), (.var "f"), (.int 1)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "\\n"), (.var "f")]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "lineobj")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "lineobj")])) (.ret (.unop .neg (.int 1)))))))))))))))))))))))))))))))))))))))) }

def c_Python_traceback_c_display_source_line_L486_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_f : CVal) (o_filename : Nat) (a_lineno : CVal) (a_indent : CVal) (a_truncation : CVal) (a_line : CVal),
    (((evalBinOp .eq (CVal.ptr o_filename) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_traceback_c_display_source_line_L486_fn (fuel + 2)) [a_f, (CVal.ptr o_filename), a_lineno, a_indent, a_truncation, a_line] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_filename "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_filename), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_filename), (evalBinOp .sub (s_2.2.fields o_filename "__size__") (CVal.int 1))] s_2.2; (((evalBinOp .eq (CVal.ptr o_filename) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 60))).truthy = true → ((evalBinOp .and (evalBinOp .gt (s_2.2.fields o_filename "__size__") (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 62)))).truthy = true → (callCFuncRet (c_Python_traceback_c_display_source_line_L486_fn (fuel + 2)) [a_f, (CVal.ptr o_filename), a_lineno, a_indent, a_truncation, a_line] h = (CVal.int 0))))

theorem c_Python_traceback_c_display_source_line_L486_thm : c_Python_traceback_c_display_source_line_L486_spec := by unfold c_Python_traceback_c_display_source_line_L486_spec c_Python_traceback_c_display_source_line_L486_fn; c_wp_v3

/-- Mirror of `Python/traceback.c:1353-1423` (`_Py_backtrace_symbols_fd`). -/
def c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_fn (fuel : Nat) : CFunc :=
  { name := "_Py_backtrace_symbols_fd"
    pyFile := "Python/traceback.c"
    lineStart := 1353
    lineEnd := 1423
    params := ["fd", "array", "size"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.assignIndex (.var "status") (.var "i") (.call "dladdr1" [(.index (.var "array") (.var "i")), (.unop .addr (.index (.var "info") (.var "i"))), (.unop .addr (.var "map")), (.int 2)])) (.ifElse (.binop .and (.binop .and (.binop .ne (.index (.var "status") (.var "i")) (.int 0)) (.binop .ne (.field (.index (.var "info") (.var "i")) "dli_fname") (.int 0))) (.binop .ne (.index (.field (.index (.var "info") (.var "i")) "dli_fname") (.int 0)) (.int 0))) (.assignField (.index (.var "info") (.var "i")) "dli_fbase" (.field (.var "map") "l_addr")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.index (.var "status") (.var "i")) (.int 0)) (.binop .eq (.field (.index (.var "info") (.var "i")) "dli_fname") (.int 0))) (.binop .eq (.index (.field (.index (.var "info") (.var "i")) "dli_fname") (.int 0)) (.int 0))) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  Binary file '<unknown>' ["), (.call "strlen" [(.str "  Binary file '<unknown>' [")])])) (.seq (.exprStmt (.call "dump_pointer" [(.var "fd"), (.index (.var "array") (.var "i"))])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "]\\n"), (.call "strlen" [(.str "]\\n")])])))) .nop) (.seq (.ifElse (.binop .eq (.field (.index (.var "info") (.var "i")) "dli_sname") (.int 0)) (.assignField (.index (.var "info") (.var "i")) "dli_saddr" (.field (.index (.var "info") (.var "i")) "dli_fbase")) .nop) (.ifElse (.binop .and (.binop .eq (.field (.index (.var "info") (.var "i")) "dli_sname") (.int 0)) (.binop .eq (.field (.index (.var "info") (.var "i")) "dli_saddr") (.int 0))) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  Binary file \\\""), (.call "strlen" [(.str "  Binary file \\\"")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.field (.index (.var "info") (.var "i")) "dli_fname"), (.call "strlen" [(.field (.index (.var "info") (.var "i")) "dli_fname")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\\" ["), (.call "strlen" [(.str "\\\" [")])])) (.seq (.exprStmt (.call "dump_pointer" [(.var "fd"), (.index (.var "array") (.var "i"))])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "]\\n"), (.call "strlen" [(.str "]\\n")])])))))) (.seq (.ifElse (.binop .ge (.index (.var "array") (.var "i")) (.field (.index (.var "info") (.var "i")) "dli_saddr")) (.seq (.assignLocal "sign" (.int 43)) (.assignLocal "offset" (.binop .sub (.index (.var "array") (.var "i")) (.field (.index (.var "info") (.var "i")) "dli_saddr")))) (.seq (.assignLocal "sign" (.int 45)) (.assignLocal "offset" (.binop .sub (.field (.index (.var "info") (.var "i")) "dli_saddr") (.index (.var "array") (.var "i")))))) (.seq (.assignLocal "symbol_name" (.ite (.binop .ne (.field (.index (.var "info") (.var "i")) "dli_sname") (.int 0)) (.field (.index (.var "info") (.var "i")) "dli_sname") (.str ""))) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  Binary file \\\""), (.call "strlen" [(.str "  Binary file \\\"")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.field (.index (.var "info") (.var "i")) "dli_fname"), (.call "strlen" [(.field (.index (.var "info") (.var "i")) "dli_fname")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\\", at "), (.call "strlen" [(.str "\\\", at ")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.var "symbol_name"), (.call "strlen" [(.var "symbol_name")])])) (.seq (.exprStmt (.call "dump_char" [(.var "fd"), (.var "sign")])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "0x"), (.call "strlen" [(.str "0x")])])) (.seq (.exprStmt (.call "dump_hexadecimal" [(.var "fd"), (.var "offset"), (.opaque "sizeof_" []), (.int 1)])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str " ["), (.call "strlen" [(.str " [")])])) (.seq (.exprStmt (.call "dump_pointer" [(.var "fd"), (.index (.var "array") (.var "i"))])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "]\\n"), (.call "strlen" [(.str "]\\n")])])))))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) }

def c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fd : CVal) (o_array : Nat) (a_size : CVal),
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → ((callCFuncHeap (c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_fn (fuel + 2)) [a_fd, (CVal.ptr o_array), a_size] h) = h))

theorem c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_thm : c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_spec := by unfold c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_spec c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Python-symtable-c-symtable-visit-pattern-L2793"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_pattern"]
    statement := "symtable_visit_pattern satisfies universal fuel bounded-unroll postconditions on 4 bounded loop path(s)"
    source := "Python/symtable.c:2793-2846"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_pattern_L2793_spec
    thm := some ``c_Python_symtable_c_symtable_visit_pattern_L2793_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-excepthandler-L3014"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_excepthandler"]
    statement := "symtable_visit_excepthandler satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/symtable.c:3014-3023"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_excepthandler_L3014_spec
    thm := some ``c_Python_symtable_c_symtable_visit_excepthandler_L3014_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-match-case-L3036"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_match_case"]
    statement := "symtable_visit_match_case satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:3036-3044"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_match_case_L3036_spec
    thm := some ``c_Python_symtable_c_symtable_visit_match_case_L3036_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-alias-L3047"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_alias"]
    statement := "symtable_visit_alias satisfies exact postconditions on 2 branch path(s)"
    source := "Python/symtable.c:3047-3080"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_alias_L3047_spec
    thm := some ``c_Python_symtable_c_symtable_visit_alias_L3047_thm },
  { id := "c-wp-Python-traceback-c-display-source-line-L486"
    pyFile := "Python/traceback.c"
    pyFns := ["display_source_line"]
    statement := "display_source_line satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/traceback.c:486-634"
    status := .proven
    prop := ``c_Python_traceback_c_display_source_line_L486_spec
    thm := some ``c_Python_traceback_c_display_source_line_L486_thm },
  { id := "c-wp-Python-traceback-c-Py-backtrace-symbols-fd-L1353"
    pyFile := "Python/traceback.c"
    pyFns := ["_Py_backtrace_symbols_fd"]
    statement := "_Py_backtrace_symbols_fd satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/traceback.c:1353-1423"
    status := .proven
    prop := ``c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_spec
    thm := some ``c_Python_traceback_c__Py_backtrace_symbols_fd_L1353_thm }
]

end PyLean.CWP.CWave30m
