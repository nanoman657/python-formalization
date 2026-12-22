import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29al

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/errors.c:1470-1608` (`write_unraisable_exc_file`). -/
def c_Python_errors_c_write_unraisable_exc_file_L1470_fn : CFunc :=
  { name := "write_unraisable_exc_file"
    pyFile := "Python/errors.c"
    lineStart := 1470
    lineEnd := 1608
    params := ["tstate", "exc_type", "exc_value", "exc_tb", "err_msg", "obj", "file"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .ne (.var "obj") (.int 0)) (.binop .ne (.var "obj") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .and (.binop .ne (.var "err_msg") (.int 0)) (.binop .ne (.var "err_msg") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "err_msg"), (.var "file"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str ": "), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "Exception ignored in: "), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "obj"), (.var "file"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "<object repr() failed>"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "\\n"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.ifElse (.binop .and (.binop .ne (.var "err_msg") (.int 0)) (.binop .ne (.var "err_msg") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "err_msg"), (.var "file"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str ":\\n"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop)) (.seq (.callAssign "print_exception_fn" "PyImport_ImportModuleAttrString" [(.str "traceback"), (.str "_print_exception_bltin")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "print_exception_fn") (.int 0)) (.call "PyCallable_Check" [(.var "print_exception_fn")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "exc_value"), (.var "file")])) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "print_exception_fn"), (.var "args"), (.int 2), (.int 0)]) (.seq (.assignLocal "ok" (.binop .ne (.var "result") (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "print_exception_fn")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ifElse (.var "ok") (.ret (.int 0)) .nop)))))) (.exprStmt (.call "Py_XDECREF" [(.var "print_exception_fn")]))) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.seq (.ifElse (.binop .and (.binop .ne (.var "exc_tb") (.int 0)) (.binop .ne (.var "exc_tb") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .lt (.call "PyTraceBack_Print" [(.var "exc_tb"), (.var "file")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "exc_type") (.int 0)) (.binop .eq (.var "exc_type") (.unop .addr (.opaque "Py_None" [])))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "modulename" "PyObject_GetAttr" [(.var "exc_type"), (.unop .addr (.opaque "_Py_ID:__module__" []))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "modulename") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "modulename")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "modulename")])) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "<unknown>"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.ifElse (.binop .and (.unop .not (.call "_PyUnicode_Equal" [(.var "modulename"), (.unop .addr (.opaque "_Py_ID:builtins" []))])) (.unop .not (.call "_PyUnicode_Equal" [(.var "modulename"), (.unop .addr (.opaque "_Py_ID:__main__" []))]))) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "modulename"), (.var "file"), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "modulename")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "modulename")])) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "."), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.exprStmt (.call "Py_DECREF" [(.var "modulename")])))) (.seq (.callAssign "qualname" "PyType_GetQualName" [(.var "exc_type")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "qualname") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "qualname")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "qualname")])) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "<unknown>"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "qualname"), (.var "file"), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "qualname")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "qualname")])))) (.seq (.ifElse (.binop .and (.var "exc_value") (.binop .ne (.var "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str ": "), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "exc_value"), (.var "file"), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "<exception str() failed>"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.str "\\n"), (.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "file")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))))) }

def c_Python_errors_c_write_unraisable_exc_file_L1470_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exc_type : CVal) (a_exc_value : CVal) (a_exc_tb : CVal) (a_err_msg : CVal) (a_obj : CVal) (a_file : CVal),
    (let s_1 := defaultCEnv "PyFile_WriteObject" [a_err_msg, a_file, (CVal.int 1)] h; (((evalBinOp .and (evalBinOp .ne a_obj (CVal.int 0)) (evalBinOp .ne a_obj (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_err_msg (CVal.int 0)) (evalBinOp .ne a_err_msg (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_write_unraisable_exc_file_L1470_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj, a_file] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyFile_WriteObject" [a_err_msg, a_file, (CVal.int 1)] h; let s_2 := defaultCEnv "PyFile_WriteString" [(CVal.str ": "), a_file] s_1.2; (((evalBinOp .and (evalBinOp .ne a_obj (CVal.int 0)) (evalBinOp .ne a_obj (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_err_msg (CVal.int 0)) (evalBinOp .ne a_err_msg (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_write_unraisable_exc_file_L1470_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj, a_file] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_errors_c_write_unraisable_exc_file_L1470_thm : c_Python_errors_c_write_unraisable_exc_file_L1470_spec := by unfold c_Python_errors_c_write_unraisable_exc_file_L1470_spec c_Python_errors_c_write_unraisable_exc_file_L1470_fn; c_wp_loop

/-- Mirror of `Python/errors.c:2006-2044` (`err_programtext`). -/
def c_Python_errors_c_err_programtext_L2006_fn (fuel : Nat) : CFunc :=
  { name := "err_programtext"
    pyFile := "Python/errors.c"
    lineStart := 2006
    lineEnd := 2044
    params := ["fp", "lineno", "encoding"]
    body := (.seq (.assignLocal "line_size" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "lineno")) (.seq (.assignLocal "line_size" (.int 0)) (.seq (.ifElse (.binop .eq (.call "_Py_UniversalNewlineFgetsWithSize" [(.var "linebuf"), (.opaque "sizeof_" []), (.var "fp"), (.int 0), (.unop .addr (.var "line_size"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .lt (.binop .add (.var "i") (.int 1)) (.var "lineno")) (.binop .eq (.var "line_size") (.binop .sub (.opaque "sizeof_" []) (.int 1)))) (.binop .ne (.index (.var "linebuf") (.binop .sub (.opaque "sizeof_" []) (.int 2))) (.int 10))) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) (.seq (.assignLocal "line" (.var "linebuf")) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.var "lineno") (.int 1)) (.binop .ge (.var "line_size") (.int 3))) (.binop .eq (.call "memcmp" [(.var "line"), (.str "\\357\\273\\277"), (.int 3)]) (.int 0))) (.seq (.assignLocal "line" (.binop .add (.var "line") (.int 3))) (.assignLocal "line_size" (.binop .sub (.var "line_size") (.int 3)))) .nop) (.seq (.callAssign "res" "PyUnicode_Decode" [(.var "line"), (.var "line_size"), (.var "encoding"), (.str "replace")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ret (.var "res")))))))) }

def c_Python_errors_c_err_programtext_L2006_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fp : CVal) (a_lineno : CVal) (a_encoding : CVal),
    (let s_1 := defaultCEnv "_Py_UniversalNewlineFgetsWithSize" [CVal.null, (CVal.opaque "sizeof_" []), a_fp, (CVal.int 0), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .lt (CVal.int 0) a_lineno)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_errors_c_err_programtext_L2006_fn (fuel + 2)) [a_fp, a_lineno, a_encoding] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "memcmp" [CVal.null, (CVal.str "\\357\\273\\277"), (CVal.int 3)] h; let s_2 := defaultCEnv "PyUnicode_Decode" [CVal.null, (CVal.int 0), a_encoding, (CVal.str "replace")] s_1.2; (((evalBinOp .lt (CVal.int 0) a_lineno)).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_lineno (CVal.int 1)) (evalBinOp .ge (CVal.int 0) (CVal.int 3))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_errors_c_err_programtext_L2006_fn (fuel + 2)) [a_fp, a_lineno, a_encoding] h = s_2.1)))

theorem c_Python_errors_c_err_programtext_L2006_thm : c_Python_errors_c_err_programtext_L2006_spec := by unfold c_Python_errors_c_err_programtext_L2006_spec c_Python_errors_c_err_programtext_L2006_fn; c_wp_loop

/-- Mirror of `Python/errors.c:2067-2098` (`_PyErr_ProgramDecodedTextObject`). -/
def c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_fn : CFunc :=
  { name := "_PyErr_ProgramDecodedTextObject"
    pyFile := "Python/errors.c"
    lineStart := 2067
    lineEnd := 2098
    params := ["filename", "lineno", "encoding"]
    body := (.seq (.assignLocal "found_encoding" (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.var "filename") (.int 0)) (.binop .le (.var "lineno") (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "fp" "Py_fopen" [(.var "filename"), (.str "rb")]) (.seq (.ifElse (.binop .eq (.var "fp") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.seq (.callAssign "fd" "fileno" [(.var "fp")]) (.seq (.callAssign "found_encoding" "_PyTokenizer_FindEncodingFilename" [(.var "fd"), (.var "filename")]) (.seq (.assignLocal "encoding" (.var "found_encoding")) (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "encoding" (.str "utf-8"))) .nop) (.ifElse (.binop .eq (.call "lseek" [(.var "fd"), (.int 0), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "found_encoding")])) (.ret (.int 0)))) .nop))))) .nop) (.seq (.callAssign "res" "err_programtext" [(.var "fp"), (.var "lineno"), (.var "encoding")]) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "found_encoding")])) (.ret (.var "res")))))))))) }

def c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal) (a_encoding : CVal),
    (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .le a_lineno (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_fn [a_filename, a_lineno, a_encoding] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "Py_fopen" [a_filename, (CVal.str "rb")] h; (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .le a_lineno (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_fn [a_filename, a_lineno, a_encoding] h).exc = none ∧ callCFuncRet c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_fn [a_filename, a_lineno, a_encoding] h = (CVal.int 0))))

theorem c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_thm : c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_spec := by unfold c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_spec c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:239-336` (`check_force_ascii`). -/
def c_Python_fileutils_c_check_force_ascii_L239_fn (fuel : Nat) : CFunc :=
  { name := "check_force_ascii"
    pyFile := "Python/fileutils.c"
    lineStart := 239
    lineEnd := 336
    params := []
    body := (.seq (.callAssign "loc" "setlocale" [(.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "loc") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ne (.call "strcmp" [(.var "loc"), (.str "C")]) (.int 0)) (.binop .ne (.call "strcmp" [(.var "loc"), (.str "POSIX")]) (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "codeset" "nl_langinfo" [(.int 14)]) (.seq (.ifElse (.binop .or (.unop .not (.var "codeset")) (.binop .eq (.index (.var "codeset") (.int 0)) (.int 0))) .nop .nop) (.seq (.ifElse (.unop .not (.call "_Py_normalize_encoding" [(.var "codeset"), (.var "encoding"), (.opaque "sizeof_" []), (.int 1)])) .nop .nop) (.seq (.assignLocal "ascii_aliases" (.opaque "init_list" [(.str "ascii"), (.str "646"), (.str "ansi_x3.4_1968"), (.str "ansi_x3.4_1986")])) (.seq (.assignLocal "is_ascii" (.int 0)) (.seq (.seq (.assignLocal "alias" (.var "ascii_aliases")) (.whileLoop fuel (.binop .ne (.unop .deref (.var "alias")) (.int 0)) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "encoding"), (.unop .deref (.var "alias"))]) (.int 0)) (.assignLocal "is_ascii" (.int 1)) .nop) (.assignLocal "alias" (.binop .add (.var "alias") (.int 1)))))) (.seq (.ifElse (.unop .not (.var "is_ascii")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 128)) (.whileLoop fuel (.binop .le (.var "i") (.int 255)) (.seq (.seq (.assignLocal "uch" (.var "i")) (.seq (.assignIndex (.var "ch") (.int 0) (.var "uch")) (.seq (.callAssign "res" "_Py_mbstowcs" [(.var "wch"), (.var "ch"), (.int 1)]) (.ifElse (.binop .ne (.var "res") (.var "DECODE_ERROR")) (.ret (.int 1)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.int 0)) (.ret (.int 1)))))))))))))) }

def c_Python_fileutils_c_check_force_ascii_L239_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "setlocale" [(CVal.int 0), (CVal.int 0)] h; let s_2 := defaultCEnv "strcmp" [s_1.1, (CVal.str "C")] s_1.2; let s_3 := defaultCEnv "strcmp" [s_1.1, (CVal.str "POSIX")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet (c_Python_fileutils_c_check_force_ascii_L239_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "setlocale" [(CVal.int 0), (CVal.int 0)] h; let s_2 := defaultCEnv "strcmp" [s_1.1, (CVal.str "C")] s_1.2; let s_3 := defaultCEnv "strcmp" [s_1.1, (CVal.str "POSIX")] s_2.2; let s_4 := defaultCEnv "nl_langinfo" [(CVal.int 14)] s_3.2; let s_5 := defaultCEnv "_Py_normalize_encoding" [s_4.1, CVal.null, (CVal.opaque "sizeof_" []), (CVal.int 1)] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalUnOp .not s_4.1) (evalBinOp .eq (indexVal s_4.2 s_4.1 (CVal.int 0)) (CVal.int 0)))).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (CVal.opaque "init_list" [(CVal.str "ascii"), (CVal.str "646"), (CVal.str "ansi_x3.4_1968"), (CVal.str "ansi_x3.4_1986")])) (CVal.int 0))).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_check_force_ascii_L239_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_fileutils_c_check_force_ascii_L239_thm : c_Python_fileutils_c_check_force_ascii_L239_spec := by unfold c_Python_fileutils_c_check_force_ascii_L239_spec c_Python_fileutils_c_check_force_ascii_L239_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:357-414` (`encode_ascii`). -/
def c_Python_fileutils_c_encode_ascii_L357_fn (fuel : Nat) : CFunc :=
  { name := "encode_ascii"
    pyFile := "Python/fileutils.c"
    lineStart := 357
    lineEnd := 414
    params := ["text", "str", "error_pos", "reason", "raw_malloc", "errors"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .lt (.call "get_surrogateescape" [(.var "errors"), (.unop .addr (.var "surrogateescape"))]) (.int 0)) (.ret (.unop .neg (.int 3))) .nop) (.seq (.callAssign "len" "wcslen" [(.var "text")]) (.seq (.ifElse (.var "raw_malloc") (.callAssign "result" "PyMem_RawMalloc" [(.binop .add (.var "len") (.int 1))]) (.callAssign "result" "PyMem_Malloc" [(.binop .add (.var "len") (.int 1))])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "out" (.var "result")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "ch" (.index (.var "text") (.var "i"))) (.ifElse (.binop .le (.var "ch") (.int 127)) (.exprStmt (.var "ch")) (.ifElse (.binop .and (.binop .and (.var "surrogateescape") (.binop .le (.int 56448) (.var "ch"))) (.binop .le (.var "ch") (.int 56575))) (.exprStmt (.binop .sub (.var "ch") (.int 56320))) (.seq (.ifElse (.var "raw_malloc") (.exprStmt (.call "PyMem_RawFree" [(.var "result")])) (.exprStmt (.call "PyMem_Free" [(.var "result")]))) (.seq (.ifElse (.binop .ne (.var "error_pos") (.int 0)) (.exprStmt (.var "i")) .nop) (.seq (.ifElse (.var "reason") (.exprStmt (.str "encoding error")) .nop) (.ret (.unop .neg (.int 2))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.var "result")) (.ret (.int 0))))))))))) }

def c_Python_fileutils_c_encode_ascii_L357_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_text : Nat) (a_str : CVal) (a_error_pos : CVal) (a_reason : CVal) (a_raw_malloc : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_encode_ascii_L357_fn (fuel + 2)) [(CVal.ptr o_text), a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h = (evalUnOp .neg (CVal.int 3))))) ∧
    (let s_1 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "wcslen" [(CVal.ptr o_text)] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (a_raw_malloc).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_encode_ascii_L357_fn (fuel + 2)) [(CVal.ptr o_text), a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c_encode_ascii_L357_thm : c_Python_fileutils_c_encode_ascii_L357_spec := by unfold c_Python_fileutils_c_encode_ascii_L357_spec c_Python_fileutils_c_encode_ascii_L357_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:432-480` (`decode_ascii`). -/
def c_Python_fileutils_c_decode_ascii_L432_fn (fuel : Nat) : CFunc :=
  { name := "decode_ascii"
    pyFile := "Python/fileutils.c"
    lineStart := 432
    lineEnd := 480
    params := ["arg", "wstr", "wlen", "reason", "errors"]
    body := (.seq (.assignLocal "argsize" (.binop .add (.call "strlen" [(.var "arg")]) (.int 1))) (.seq (.ifElse (.binop .lt (.call "get_surrogateescape" [(.var "errors"), (.unop .addr (.var "surrogateescape"))]) (.int 0)) (.ret (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .gt (.var "argsize") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" []))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyMem_RawMalloc" [(.binop .mul (.var "argsize") (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "out" (.var "res")) (.seq (.seq (.assignLocal "in" (.var "arg")) (.whileLoop fuel (.unop .deref (.var "in")) (.seq (.seq (.assignLocal "ch" (.unop .deref (.var "in"))) (.ifElse (.binop .lt (.var "ch") (.int 128)) (.exprStmt (.var "ch")) (.seq (.ifElse (.unop .not (.var "surrogateescape")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "res")])) (.seq (.ifElse (.var "wlen") (.exprStmt (.binop .sub (.var "in") (.var "arg"))) .nop) (.seq (.ifElse (.var "reason") (.exprStmt (.str "decoding error")) .nop) (.ret (.unop .neg (.int 2)))))) .nop) (.exprStmt (.binop .add (.int 56320) (.var "ch")))))) (.assignLocal "in" (.binop .add (.var "in") (.int 1)))))) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .ne (.var "wlen") (.int 0)) (.exprStmt (.binop .sub (.var "out") (.var "res"))) .nop) (.seq (.exprStmt (.var "res")) (.ret (.int 0)))))))))))) }

def c_Python_fileutils_c_decode_ascii_L432_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_arg : CVal) (a_wstr : CVal) (a_wlen : CVal) (a_reason : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "strlen" [a_arg] h; let s_2 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_decode_ascii_L432_fn (fuel + 2)) [a_arg, a_wstr, a_wlen, a_reason, a_errors] h = (evalUnOp .neg (CVal.int 3))))) ∧
    (let s_1 := defaultCEnv "strlen" [a_arg] h; let s_2 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_1.1 (CVal.int 1)) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → (callCFuncRet (c_Python_fileutils_c_decode_ascii_L432_fn (fuel + 2)) [a_arg, a_wstr, a_wlen, a_reason, a_errors] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c_decode_ascii_L432_thm : c_Python_fileutils_c_decode_ascii_L432_spec := by unfold c_Python_fileutils_c_decode_ascii_L432_spec c_Python_fileutils_c_decode_ascii_L432_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:484-597` (`decode_current_locale`). -/
def c_Python_fileutils_c_decode_current_locale_L484_fn (fuel : Nat) : CFunc :=
  { name := "decode_current_locale"
    pyFile := "Python/fileutils.c"
    lineStart := 484
    lineEnd := 597
    params := ["arg", "wstr", "wlen", "reason", "errors"]
    body := (.seq (.ifElse (.binop .lt (.call "get_surrogateescape" [(.var "errors"), (.unop .addr (.var "surrogateescape"))]) (.int 0)) (.ret (.unop .neg (.int 3))) .nop) (.seq (.callAssign "argsize" "_Py_mbstowcs" [(.int 0), (.var "arg"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "argsize") (.var "DECODE_ERROR")) (.seq (.ifElse (.binop .gt (.var "argsize") (.binop .sub (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" [])) (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyMem_RawMalloc" [(.binop .mul (.binop .add (.var "argsize") (.int 1)) (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "count" "_Py_mbstowcs" [(.var "res"), (.var "arg"), (.binop .add (.var "argsize") (.int 1))]) (.seq (.ifElse (.binop .ne (.var "count") (.var "DECODE_ERROR")) (.seq (.exprStmt (.var "res")) (.seq (.ifElse (.binop .ne (.var "wlen") (.int 0)) (.exprStmt (.var "count")) .nop) (.ret (.int 0)))) .nop) (.exprStmt (.call "PyMem_RawFree" [(.var "res")]))))))) .nop) (.seq (.assignLocal "argsize" (.binop .add (.call "strlen" [(.var "arg")]) (.int 1))) (.seq (.ifElse (.binop .gt (.var "argsize") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" []))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyMem_RawMalloc" [(.binop .mul (.var "argsize") (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "in" (.var "arg")) (.seq (.assignLocal "out" (.var "res")) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "mbs")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.whileLoop fuel (.var "argsize") (.seq (.callAssign "converted" "_Py_mbrtowc" [(.var "out"), (.var "in"), (.var "argsize"), (.unop .addr (.var "mbs"))]) (.seq (.ifElse (.binop .eq (.var "converted") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "converted") (.var "DECODE_ERROR")) (.binop .eq (.var "converted") (.var "INCOMPLETE_CHARACTER"))) (.seq (.ifElse (.unop .not (.var "surrogateescape")) .nop .nop) (.seq (.exprStmt (.binop .add (.int 56320) (.unop .deref (.binop .add (.var "in") (.int 1))))) (.seq (.assignLocal "argsize" (.binop .sub (.var "argsize") (.int 1))) (.exprStmt (.call "memset" [(.unop .addr (.var "mbs")), (.int 0), (.opaque "sizeof_" [])]))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "in" (.binop .add (.var "in") (.var "converted"))) (.seq (.assignLocal "argsize" (.binop .sub (.var "argsize") (.var "converted"))) (.assignLocal "out" (.binop .add (.var "out") (.int 1)))))))))) (.seq (.ifElse (.binop .ne (.var "wlen") (.int 0)) (.exprStmt (.binop .sub (.var "out") (.var "res"))) .nop) (.seq (.exprStmt (.var "res")) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "res")])) (.seq (.ifElse (.var "wlen") (.exprStmt (.binop .sub (.var "in") (.var "arg"))) .nop) (.seq (.ifElse (.var "reason") (.exprStmt (.str "decoding error")) .nop) (.ret (.unop .neg (.int 2)))))))))))))))))))) }

def c_Python_fileutils_c_decode_current_locale_L484_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_arg : CVal) (a_wstr : CVal) (a_wlen : CVal) (a_reason : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_decode_current_locale_L484_fn (fuel + 2)) [a_arg, a_wstr, a_wlen, a_reason, a_errors] h = (evalUnOp .neg (CVal.int 3))))) ∧
    (let s_1 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_mbstowcs" [(CVal.int 0), a_arg, (CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 CVal.null)).truthy = true → ((evalBinOp .gt s_2.1 (evalBinOp .sub (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])) (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_fileutils_c_decode_current_locale_L484_fn (fuel + 2)) [a_arg, a_wstr, a_wlen, a_reason, a_errors] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c_decode_current_locale_L484_thm : c_Python_fileutils_c_decode_current_locale_L484_spec := by unfold c_Python_fileutils_c_decode_current_locale_L484_spec c_Python_fileutils_c_decode_current_locale_L484_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:703-793` (`encode_current_locale`). -/
def c_Python_fileutils_c_encode_current_locale_L703_fn (fuel : Nat) : CFunc :=
  { name := "encode_current_locale"
    pyFile := "Python/fileutils.c"
    lineStart := 703
    lineEnd := 793
    params := ["text", "str", "error_pos", "reason", "raw_malloc", "errors"]
    body := (.seq (.callAssign "len" "wcslen" [(.var "text")]) (.seq (.seq (.assignLocal "result" (.int 0)) (.assignLocal "bytes" (.int 0))) (.seq (.ifElse (.binop .lt (.call "get_surrogateescape" [(.var "errors"), (.unop .addr (.var "surrogateescape"))]) (.int 0)) (.ret (.unop .neg (.int 3))) .nop) (.seq (.assignLocal "size" (.int 0)) (.seq (.assignIndex (.var "buf") (.int 1) (.int 0)) (.seq (.whileLoop fuel (.int 1) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "c" (.index (.var "text") (.var "i"))) (.ifElse (.binop .and (.binop .ge (.var "c") (.int 56448)) (.binop .le (.var "c") (.int 56575))) (.seq (.ifElse (.unop .not (.var "surrogateescape")) .nop .nop) (.ifElse (.binop .ne (.var "bytes") (.int 0)) (.seq (.exprStmt (.binop .sub (.var "c") (.int 56320))) (.assignLocal "size" (.binop .sub (.var "size") (.int 1)))) (.assignLocal "size" (.binop .add (.var "size") (.int 1))))) (.seq (.assignIndex (.var "buf") (.int 0) (.var "c")) (.seq (.ifElse (.binop .ne (.var "bytes") (.int 0)) (.callAssign "converted" "wcstombs" [(.var "bytes"), (.var "buf"), (.var "size")]) (.callAssign "converted" "wcstombs" [(.int 0), (.var "buf"), (.int 0)])) (.seq (.ifElse (.binop .eq (.var "converted") (.var "DECODE_ERROR")) .nop .nop) (.ifElse (.binop .ne (.var "bytes") (.int 0)) (.seq (.assignLocal "bytes" (.binop .add (.var "bytes") (.var "converted"))) (.assignLocal "size" (.binop .sub (.var "size") (.var "converted")))) (.assignLocal "size" (.binop .add (.var "size") (.var "converted"))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.assignLocal "size" (.binop .add (.var "size") (.int 1))) (.seq (.ifElse (.var "raw_malloc") (.callAssign "result" "PyMem_RawMalloc" [(.var "size")]) (.callAssign "result" "PyMem_Malloc" [(.var "size")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "bytes" (.var "result")))))))) (.seq (.exprStmt (.var "result")) (.seq (.ret (.int 0)) (.seq (.ifElse (.var "raw_malloc") (.exprStmt (.call "PyMem_RawFree" [(.var "result")])) (.exprStmt (.call "PyMem_Free" [(.var "result")]))) (.seq (.ifElse (.binop .ne (.var "error_pos") (.int 0)) (.exprStmt (.var "i")) .nop) (.seq (.ifElse (.var "reason") (.exprStmt (.str "encoding error")) .nop) (.ret (.unop .neg (.int 2)))))))))))))) }

def c_Python_fileutils_c_encode_current_locale_L703_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_text : Nat) (a_str : CVal) (a_error_pos : CVal) (a_reason : CVal) (a_raw_malloc : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_text)] h; let s_2 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_encode_current_locale_L703_fn (fuel + 2)) [(CVal.ptr o_text), a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h = (evalUnOp .neg (CVal.int 3))))) ∧
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_text)] h; let s_2 := defaultCEnv "get_surrogateescape" [a_errors, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (CVal.int 0) (CVal.int 1))] (setIndexVal s_2.2 CVal.null (CVal.int 1) (CVal.int 0)); (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((CVal.int 1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → (a_raw_malloc).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_encode_current_locale_L703_fn (fuel + 2)) [(CVal.ptr o_text), a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c_encode_current_locale_L703_thm : c_Python_fileutils_c_encode_current_locale_L703_spec := by unfold c_Python_fileutils_c_encode_current_locale_L703_spec c_Python_fileutils_c_encode_current_locale_L703_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:814-855` (`encode_locale_ex`). -/
def c_Python_fileutils_c_encode_locale_ex_L814_fn : CFunc :=
  { name := "encode_locale_ex"
    pyFile := "Python/fileutils.c"
    lineStart := 814
    lineEnd := 855
    params := ["text", "str", "error_pos", "reason", "raw_malloc", "current_locale", "errors"]
    body := (.seq (.ifElse (.var "current_locale") (.ret (.call "encode_current_locale" [(.var "text"), (.var "str"), (.var "error_pos"), (.var "reason"), (.var "raw_malloc"), (.var "errors")])) .nop) (.seq (.assignLocal "use_utf8" (.binop .ge (.field (.field (.var "_PyRuntime") "preconfig") "utf8_mode") (.int 1))) (.seq (.ifElse (.var "use_utf8") (.ret (.call "_Py_EncodeUTF8Ex" [(.var "text"), (.var "str"), (.var "error_pos"), (.var "reason"), (.var "raw_malloc"), (.var "errors")])) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.unop .neg (.int 1))) (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.call "check_force_ascii" [])) .nop) (.seq (.ifElse (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.ret (.call "encode_ascii" [(.var "text"), (.var "str"), (.var "error_pos"), (.var "reason"), (.var "raw_malloc"), (.var "errors")])) .nop) (.ret (.call "encode_current_locale" [(.var "text"), (.var "str"), (.var "error_pos"), (.var "reason"), (.var "raw_malloc"), (.var "errors")]))))))) }

def c_Python_fileutils_c_encode_locale_ex_L814_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_str : CVal) (a_error_pos : CVal) (a_reason : CVal) (a_raw_malloc : CVal) (a_current_locale : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "encode_current_locale" [a_text, a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h; ((a_current_locale).truthy = true → (callCFuncRet c_Python_fileutils_c_encode_locale_ex_L814_fn [a_text, a_str, a_error_pos, a_reason, a_raw_malloc, a_current_locale, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeUTF8Ex" [a_text, a_str, a_error_pos, a_reason, a_raw_malloc, a_errors] h; ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_fileutils_c_encode_locale_ex_L814_fn [a_text, a_str, a_error_pos, a_reason, a_raw_malloc, a_current_locale, a_errors] h = s_1.1)))

theorem c_Python_fileutils_c_encode_locale_ex_L814_thm : c_Python_fileutils_c_encode_locale_ex_L814_spec := by unfold c_Python_fileutils_c_encode_locale_ex_L814_spec c_Python_fileutils_c_encode_locale_ex_L814_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:1472-1599` (`set_inheritable`). -/
def c_Python_fileutils_c_set_inheritable_L1472_fn : CFunc :=
  { name := "set_inheritable"
    pyFile := "Python/fileutils.c"
    lineStart := 1472
    lineEnd := 1599
    params := ["fd", "inheritable", "raise", "atomic_flag_works"]
    body := (.seq (.assignLocal "ioctl_works" (.unop .neg (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .ne (.var "atomic_flag_works") (.int 0)) (.unop .not (.var "inheritable"))) (.seq (.ifElse (.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.var "atomic_flag_works")]) (.unop .neg (.int 1))) (.seq (.callAssign "isInheritable" "get_inheritable" [(.var "fd"), (.var "raise")]) (.seq (.ifElse (.binop .eq (.var "isInheritable") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.var "atomic_flag_works"), (.unop .not (.var "isInheritable"))])))) .nop) (.ifElse (.call "_Py_atomic_load_int_relaxed" [(.var "atomic_flag_works")]) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "raise") (.int 0)) (.binop .ne (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.var "ioctl_works"))]) (.int 0))) (.seq (.ifElse (.var "inheritable") (.assignLocal "request" (.int 21584)) (.assignLocal "request" (.int 21585))) (.seq (.callAssign "err" "ioctl" [(.var "fd"), (.var "request"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "err")) (.seq (.ifElse (.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.var "ioctl_works"))]) (.unop .neg (.int 1))) (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.var "ioctl_works")), (.int 1)])) .nop) (.ret (.int 0))) .nop) (.ifElse (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 9)) .nop (.ifElse (.binop .and (.binop .ne (.unop .deref (.call "__errno_location" [])) (.int 25)) (.binop .ne (.unop .deref (.call "__errno_location" [])) (.int 13))) (.seq (.ifElse (.var "raise") (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) .nop) (.ret (.unop .neg (.int 1)))) (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.var "ioctl_works")), (.int 0)]))))))) .nop) (.seq (.callAssign "flags" "fcntl" [(.var "fd"), (.int 1)]) (.seq (.ifElse (.binop .lt (.var "flags") (.int 0)) (.seq (.ifElse (.var "raise") (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "inheritable") (.assignLocal "new_flags" (.binop .band (.var "flags") (.unop .bnot (.int 1)))) (.assignLocal "new_flags" (.binop .bor (.var "flags") (.int 1)))) (.seq (.ifElse (.binop .eq (.var "new_flags") (.var "flags")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "fcntl" [(.var "fd"), (.int 2), (.var "new_flags")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.ifElse (.var "raise") (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))))))) }

def c_Python_fileutils_c_set_inheritable_L1472_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_inheritable : CVal) (a_raise : CVal) (a_atomic_flag_works : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [a_atomic_flag_works] h; let s_2 := defaultCEnv "get_inheritable" [a_fd, a_raise] s_1.2; (((evalBinOp .and (evalBinOp .ne a_atomic_flag_works (CVal.int 0)) (evalUnOp .not a_inheritable))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_fileutils_c_set_inheritable_L1472_fn [a_fd, a_inheritable, a_raise, a_atomic_flag_works] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [a_atomic_flag_works] h; let s_2 := defaultCEnv "get_inheritable" [a_fd, a_raise] s_1.2; let s_3 := defaultCEnv "_Py_atomic_store_int_relaxed" [a_atomic_flag_works, (evalUnOp .not s_2.1)] s_2.2; let s_4 := defaultCEnv "_Py_atomic_load_int_relaxed" [a_atomic_flag_works] s_3.2; (((evalBinOp .and (evalBinOp .ne a_atomic_flag_works (CVal.int 0)) (evalUnOp .not a_inheritable))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Python_fileutils_c_set_inheritable_L1472_fn [a_fd, a_inheritable, a_raise, a_atomic_flag_works] h = (CVal.int 0))))

theorem c_Python_fileutils_c_set_inheritable_L1472_thm : c_Python_fileutils_c_set_inheritable_L1472_spec := by unfold c_Python_fileutils_c_set_inheritable_L1472_spec c_Python_fileutils_c_set_inheritable_L1472_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:1641-1699` (`_Py_open_impl`). -/
def c_Python_fileutils_c__Py_open_impl_L1641_fn (fuel : Nat) : CFunc :=
  { name := "_Py_open_impl"
    pyFile := "Python/fileutils.c"
    lineStart := 1641
    lineEnd := 1699
    params := ["pathname", "flags", "gil_held"]
    body := (.seq (.assignLocal "async_err" (.int 0)) (.seq (.assignLocal "atomic_flag_works" (.unop .addr (.var "_Py_open_cloexec_works"))) (.seq (.assignLocal "flags" (.binop .bor (.var "flags") (.int 524288))) (.seq (.ifElse (.var "gil_held") (.seq (.callAssign "pathname_obj" "PyUnicode_DecodeFSDefault" [(.var "pathname")]) (.seq (.ifElse (.binop .eq (.var "pathname_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "open"), (.str "OOi"), (.var "pathname_obj"), (.unop .addr (.opaque "Py_None" [])), (.var "flags")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pathname_obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "fd" "open" [(.var "pathname"), (.var "flags")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.whileLoop fuel (.binop .and (.binop .and (.binop .lt (.var "fd") (.int 0)) (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 4))) (.unop .not (.call "PyErr_CheckSignals" []))) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "fd" "open" [(.var "pathname"), (.var "flags")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.ifElse (.var "async_err") (.seq (.exprStmt (.call "Py_DECREF" [(.var "pathname_obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrnoWithFilenameObjects" [(.var "PyExc_OSError"), (.var "pathname_obj"), (.int 0)])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pathname_obj")])) (.ret (.unop .neg (.int 1))))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "pathname_obj")])))))))) (.seq (.callAssign "fd" "open" [(.var "pathname"), (.var "flags")]) (.ifElse (.binop .lt (.var "fd") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .lt (.call "set_inheritable" [(.var "fd"), (.int 0), (.var "gil_held"), (.var "atomic_flag_works")]) (.int 0)) (.seq (.exprStmt (.call "close" [(.var "fd")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "fd"))))))) }

def c_Python_fileutils_c__Py_open_impl_L1641_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_pathname : CVal) (a_flags : CVal) (a_gil_held : CVal),
    (let s_1 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_pathname] h; ((a_gil_held).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c__Py_open_impl_L1641_fn (fuel + 2)) [a_pathname, a_flags, a_gil_held] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_pathname] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "open"), (CVal.str "OOi"), s_1.1, (evalUnOp .addr (CVal.opaque "Py_None" [])), (evalBinOp .bor a_flags (CVal.int 524288))] s_1.2; ((a_gil_held).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c__Py_open_impl_L1641_fn (fuel + 2)) [a_pathname, a_flags, a_gil_held] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c__Py_open_impl_L1641_thm : c_Python_fileutils_c__Py_open_impl_L1641_spec := by unfold c_Python_fileutils_c__Py_open_impl_L1641_spec c_Python_fileutils_c__Py_open_impl_L1641_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:1738-1769` (`_Py_wfopen`). -/
def c_Python_fileutils_c__Py_wfopen_L1738_fn : CFunc :=
  { name := "_Py_wfopen"
    pyFile := "Python/fileutils.c"
    lineStart := 1738
    lineEnd := 1769
    params := ["path", "mode"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "open"), (.str "uui"), (.var "path"), (.var "mode"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "r" "wcstombs" [(.var "cmode"), (.var "mode"), (.int 10)]) (.seq (.ifElse (.binop .or (.binop .eq (.var "r") (.var "DECODE_ERROR")) (.binop .ge (.var "r") (.int 10))) (.seq (.exprStmt (.int 22)) (.ret (.int 0))) .nop) (.seq (.callAssign "cpath" "_Py_EncodeLocaleRaw" [(.var "path"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cpath") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "f" "fopen" [(.var "cpath"), (.var "cmode")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "cpath")])) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "make_non_inheritable" [(.call "fileno" [(.var "f")])]) (.int 0)) (.seq (.exprStmt (.call "fclose" [(.var "f")])) (.ret (.int 0))) .nop) (.ret (.var "f"))))))))))) }

def c_Python_fileutils_c__Py_wfopen_L1738_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_mode : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "open"), (CVal.str "uui"), a_path, a_mode, (CVal.int 0)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wfopen_L1738_fn [a_path, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "open"), (CVal.str "uui"), a_path, a_mode, (CVal.int 0)] h; let s_2 := defaultCEnv "wcstombs" [CVal.null, a_mode, (CVal.int 10)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 CVal.null) (evalBinOp .ge s_2.1 (CVal.int 10)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wfopen_L1738_fn [a_path, a_mode] h = (CVal.int 0))))

theorem c_Python_fileutils_c__Py_wfopen_L1738_thm : c_Python_fileutils_c__Py_wfopen_L1738_spec := by unfold c_Python_fileutils_c__Py_wfopen_L1738_spec c_Python_fileutils_c__Py_wfopen_L1738_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:1788-1862` (`Py_fopen`). -/
def c_Python_fileutils_c_Py_fopen_L1788_fn (fuel : Nat) : CFunc :=
  { name := "Py_fopen"
    pyFile := "Python/fileutils.c"
    lineStart := 1788
    lineEnd := 1862
    params := ["path", "mode"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "open"), (.str "Osi"), (.var "path"), (.var "mode"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "async_err" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyUnicode_FSConverter" [(.var "path"), (.unop .addr (.var "bytes"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path_bytes" "PyBytes_AS_STRING" [(.var "bytes")]) (.seq (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "f" "fopen" [(.var "path_bytes"), (.var "mode")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.whileLoop fuel (.binop .and (.binop .and (.binop .eq (.var "f") (.int 0)) (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 4))) (.unop .not (.call "PyErr_CheckSignals" []))) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "f" "fopen" [(.var "path_bytes"), (.var "mode")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.assignLocal "saved_errno" (.unop .deref (.call "__errno_location" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.seq (.ifElse (.var "async_err") (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.exprStmt (.var "saved_errno")) (.seq (.exprStmt (.call "PyErr_SetFromErrnoWithFilenameObject" [(.var "PyExc_OSError"), (.var "path")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.call "set_inheritable" [(.call "fileno" [(.var "f")]), (.int 0), (.int 1), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "fclose" [(.var "f")])) (.ret (.int 0))) .nop) (.ret (.var "f"))))))))))))) }

def c_Python_fileutils_c_Py_fopen_L1788_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_path : CVal) (a_mode : CVal),
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "open"), (CVal.str "Osi"), a_path, a_mode, (CVal.int 0)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_fileutils_c_Py_fopen_L1788_fn (fuel + 2)) [a_path, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "open"), (CVal.str "Osi"), a_path, a_mode, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FSConverter" [a_path, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Python_fileutils_c_Py_fopen_L1788_fn (fuel + 2)) [a_path, a_mode] h = (CVal.int 0))))

theorem c_Python_fileutils_c_Py_fopen_L1788_thm : c_Python_fileutils_c_Py_fopen_L1788_spec := by unfold c_Python_fileutils_c_Py_fopen_L1788_spec c_Python_fileutils_c_Py_fopen_L1788_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:1891-1947` (`_Py_read`). -/
def c_Python_fileutils_c__Py_read_L1891_fn (fuel : Nat) : CFunc :=
  { name := "_Py_read"
    pyFile := "Python/fileutils.c"
    lineStart := 1891
    lineEnd := 1947
    params := ["fd", "buf", "count"]
    body := (.seq (.assignLocal "async_err" (.int 0)) (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.var "count") (.int 9223372036854775807)) (.assignLocal "count" (.int 9223372036854775807)) .nop) (.seq (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "n" "read" [(.var "fd"), (.var "buf"), (.var "count")]) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.whileLoop fuel (.binop .and (.binop .and (.binop .lt (.var "n") (.int 0)) (.binop .eq (.var "err") (.int 4))) (.unop .not (.call "PyErr_CheckSignals" []))) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "n" "read" [(.var "fd"), (.var "buf"), (.var "count")]) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))))) (.seq (.ifElse (.var "async_err") (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.var "err")) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.var "n"))))))))) }

def c_Python_fileutils_c__Py_read_L1891_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fd : CVal) (a_buf : CVal) (a_count : CVal),
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "PyEval_SaveThread" [] s_1.2; let s_3 := defaultCEnv "read" [a_fd, a_buf, a_count] s_2.2; let s_4 := defaultCEnv "__errno_location" [] s_3.2; let s_5 := defaultCEnv "PyEval_RestoreThread" [s_2.1] s_4.2; let s_6 := defaultCEnv "PyErr_CheckSignals" [] s_5.2; (((evalBinOp .gt a_count (CVal.int 9223372036854775807))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .lt s_3.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref s_4.1) (CVal.int 4))) (evalUnOp .not s_6.1))).truthy = false → ((CVal.int 0)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_read_L1891_fn (fuel + 2)) [a_fd, a_buf, a_count] h = s_3.1)))

theorem c_Python_fileutils_c__Py_read_L1891_thm : c_Python_fileutils_c__Py_read_L1891_spec := by unfold c_Python_fileutils_c__Py_read_L1891_spec c_Python_fileutils_c__Py_read_L1891_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2094-2132` (`_Py_wreadlink`). -/
def c_Python_fileutils_c__Py_wreadlink_L2094_fn : CFunc :=
  { name := "_Py_wreadlink"
    pyFile := "Python/fileutils.c"
    lineStart := 2094
    lineEnd := 2132
    params := ["path", "buf", "buflen"]
    body := (.seq (.assignLocal "cbuf_len" (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.callAssign "cpath" "_Py_EncodeLocaleRaw" [(.var "path"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cpath") (.int 0)) (.seq (.exprStmt (.int 22)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "readlink" [(.var "cpath"), (.var "cbuf"), (.var "cbuf_len")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "cpath")])) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.var "cbuf_len")) (.seq (.exprStmt (.int 22)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignIndex (.var "cbuf") (.var "res") (.int 0)) (.seq (.callAssign "wbuf" "Py_DecodeLocale" [(.var "cbuf"), (.unop .addr (.var "r1"))]) (.seq (.ifElse (.binop .eq (.var "wbuf") (.int 0)) (.seq (.exprStmt (.int 22)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .le (.var "buflen") (.var "r1")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wbuf")])) (.seq (.exprStmt (.int 22)) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "wcsncpy" [(.var "buf"), (.var "wbuf"), (.var "buflen")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wbuf")])) (.ret (.var "r1"))))))))))))))) }

def c_Python_fileutils_c__Py_wreadlink_L2094_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_buf : CVal) (a_buflen : CVal),
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wreadlink_L2094_fn [a_path, a_buf, a_buflen] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; let s_2 := defaultCEnv "readlink" [s_1.1, CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wreadlink_L2094_fn [a_path, a_buf, a_buflen] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c__Py_wreadlink_L2094_thm : c_Python_fileutils_c__Py_wreadlink_L2094_spec := by unfold c_Python_fileutils_c__Py_wreadlink_L2094_spec c_Python_fileutils_c__Py_wreadlink_L2094_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2210-2264` (`_Py_abspath`). -/
def c_Python_fileutils_c__Py_abspath_L2210_fn : CFunc :=
  { name := "_Py_abspath"
    pyFile := "Python/fileutils.c"
    lineStart := 2210
    lineEnd := 2264
    params := ["path", "abspath_p"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.index (.var "path") (.int 0)) (.int 0)) (.unop .not (.call "wcscmp" [(.var "path"), (.str "L\".\"")]))) (.seq (.assignIndex (.var "cwd") (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1)) (.int 0)) (.seq (.ifElse (.unop .not (.call "_Py_wgetcwd" [(.var "cwd"), (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyMem_RawWcsdup" [(.var "cwd")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.call "_Py_isabs" [(.var "path")]) (.seq (.exprStmt (.call "_PyMem_RawWcsdup" [(.var "path")])) (.ret (.int 0))) .nop) (.seq (.assignIndex (.var "cwd") (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1)) (.int 0)) (.seq (.ifElse (.unop .not (.call "_Py_wgetcwd" [(.var "cwd"), (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "cwd_len" "wcslen" [(.var "cwd")]) (.seq (.callAssign "path_len" "wcslen" [(.var "path")]) (.seq (.assignLocal "len" (.binop .add (.binop .add (.binop .add (.var "cwd_len") (.int 1)) (.var "path_len")) (.int 1))) (.seq (.ifElse (.binop .le (.var "len") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" []))) (.exprStmt (.call "PyMem_RawMalloc" [(.binop .mul (.var "len") (.opaque "sizeof_wchar_t" []))])) (.exprStmt (.int 0))) (.seq (.ifElse (.binop .eq (.unop .deref (.var "abspath_p")) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "abspath" (.unop .deref (.var "abspath_p"))) (.seq (.exprStmt (.call "memcpy" [(.var "abspath"), (.var "cwd"), (.binop .mul (.var "cwd_len") (.opaque "sizeof_wchar_t" []))])) (.seq (.assignLocal "abspath" (.binop .add (.var "abspath") (.var "cwd_len"))) (.seq (.exprStmt (.int 47)) (.seq (.assignLocal "abspath" (.binop .add (.var "abspath") (.int 1))) (.seq (.exprStmt (.call "memcpy" [(.var "abspath"), (.var "path"), (.binop .mul (.var "path_len") (.opaque "sizeof_wchar_t" []))])) (.seq (.assignLocal "abspath" (.binop .add (.var "abspath") (.var "path_len"))) (.seq (.exprStmt (.int 0)) (.ret (.int 0))))))))))))))))))) }

def c_Python_fileutils_c__Py_abspath_L2210_spec : Prop :=
  ∀ (h : CHeap) (o_path : Nat) (a_abspath_p : CVal),
    (let s_1 := defaultCEnv "wcscmp" [(CVal.ptr o_path), (CVal.str "L\".\"")] h; let s_2 := defaultCEnv "_Py_isabs" [(CVal.ptr o_path)] s_1.2; (((evalBinOp .or (evalBinOp .eq (h.arr o_path 0) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_abspath_L2210_fn [(CVal.ptr o_path), a_abspath_p] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "wcscmp" [(CVal.ptr o_path), (CVal.str "L\".\"")] h; let s_2 := defaultCEnv "_Py_wgetcwd" [CVal.null, (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1))] (setIndexVal s_1.2 CVal.null (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)) (CVal.int 0)); (((evalBinOp .or (evalBinOp .eq (h.arr o_path 0) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_abspath_L2210_fn [(CVal.ptr o_path), a_abspath_p] h = (CVal.int 0))))

theorem c_Python_fileutils_c__Py_abspath_L2210_thm : c_Python_fileutils_c__Py_abspath_L2210_spec := by unfold c_Python_fileutils_c__Py_abspath_L2210_spec c_Python_fileutils_c__Py_abspath_L2210_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2428-2461` (`join_relfile`). -/
def c_Python_fileutils_c_join_relfile_L2428_fn : CFunc :=
  { name := "join_relfile"
    pyFile := "Python/fileutils.c"
    lineStart := 2428
    lineEnd := 2461
    params := ["buffer", "bufsize", "dirname", "relfile"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "dirlen" "wcslen" [(.var "dirname")]) (.seq (.callAssign "rellen" "wcslen" [(.var "relfile")]) (.seq (.assignLocal "maxlen" (.binop .sub (.var "bufsize") (.int 1))) (.seq (.ifElse (.binop .or (.binop .or (.binop .gt (.var "maxlen") (.int 4096)) (.binop .ge (.var "dirlen") (.var "maxlen"))) (.binop .ge (.var "rellen") (.binop .sub (.var "maxlen") (.var "dirlen")))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "dirlen") (.int 0)) (.exprStmt (.call "wcscpy" [(.var "buffer"), (.var "relfile")])) (.seq (.ifElse (.binop .ne (.var "dirname") (.var "buffer")) (.exprStmt (.call "wcscpy" [(.var "buffer"), (.var "dirname")])) .nop) (.seq (.assignLocal "relstart" (.var "dirlen")) (.seq (.ifElse (.binop .and (.binop .gt (.var "dirlen") (.int 1)) (.binop .ne (.index (.var "dirname") (.binop .sub (.var "dirlen") (.int 1))) (.int 47))) (.seq (.assignIndex (.var "buffer") (.var "dirlen") (.int 47)) (.assignLocal "relstart" (.binop .add (.var "relstart") (.int 1)))) .nop) (.exprStmt (.call "wcscpy" [(.unop .addr (.index (.var "buffer") (.var "relstart"))), (.var "relfile")])))))) (.ret (.int 0)))))))) }

def c_Python_fileutils_c_join_relfile_L2428_spec : Prop :=
  ∀ (h : CHeap) (o_buffer : Nat) (a_bufsize : CVal) (o_dirname : Nat) (a_relfile : CVal),
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_dirname)] h; let s_2 := defaultCEnv "wcslen" [a_relfile] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .gt (evalBinOp .sub a_bufsize (CVal.int 1)) (CVal.int 4096)) (evalBinOp .ge s_1.1 (evalBinOp .sub a_bufsize (CVal.int 1)))) (evalBinOp .ge s_2.1 (evalBinOp .sub (evalBinOp .sub a_bufsize (CVal.int 1)) s_1.1)))).truthy = true → (callCFuncRet c_Python_fileutils_c_join_relfile_L2428_fn [(CVal.ptr o_buffer), a_bufsize, (CVal.ptr o_dirname), a_relfile] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_dirname)] h; let s_2 := defaultCEnv "wcslen" [a_relfile] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .gt (evalBinOp .sub a_bufsize (CVal.int 1)) (CVal.int 4096)) (evalBinOp .ge s_1.1 (evalBinOp .sub a_bufsize (CVal.int 1)))) (evalBinOp .ge s_2.1 (evalBinOp .sub (evalBinOp .sub a_bufsize (CVal.int 1)) s_1.1)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c_join_relfile_L2428_fn [(CVal.ptr o_buffer), a_bufsize, (CVal.ptr o_dirname), a_relfile] h = (CVal.int 0))))

theorem c_Python_fileutils_c_join_relfile_L2428_thm : c_Python_fileutils_c_join_relfile_L2428_spec := by unfold c_Python_fileutils_c_join_relfile_L2428_spec c_Python_fileutils_c_join_relfile_L2428_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2521-2633` (`_Py_normpath_and_size`). -/
def c_Python_fileutils_c__Py_normpath_and_size_L2521_fn (fuel : Nat) : CFunc :=
  { name := "_Py_normpath_and_size"
    pyFile := "Python/fileutils.c"
    lineStart := 2521
    lineEnd := 2633
    params := ["path", "size", "normsize"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.binop .and (.binop .lt (.var "size") (.int 0)) (.unop .not (.index (.var "path") (.int 0)))) (.binop .eq (.var "size") (.int 0))) (.seq (.exprStmt (.int 0)) (.ret (.var "path"))) .nop) (.seq (.assignLocal "pEnd" (.ite (.binop .ge (.var "size") (.int 0)) (.unop .addr (.index (.var "path") (.var "size"))) (.int 0))) (.seq (.assignLocal "p1" (.var "path")) (.seq (.assignLocal "p2" (.var "path")) (.seq (.assignLocal "minP2" (.var "path")) (.seq (.assignLocal "lastC" (.int 0)) (.seq (.exprStmt (.call "_Py_skiproot" [(.var "path"), (.var "size"), (.unop .addr (.var "drvsize")), (.unop .addr (.var "rootsize"))])) (.seq (.ifElse (.binop .or (.var "drvsize") (.var "rootsize")) (.seq (.assignLocal "p1" (.unop .addr (.index (.var "path") (.binop .add (.var "drvsize") (.var "rootsize"))))) (.seq (.assignLocal "p2" (.var "p1")) (.seq (.assignLocal "minP2" (.binop .sub (.var "p2") (.int 1))) (.assignLocal "lastC" (.unop .deref (.var "minP2")))))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.index (.var "p1") (.int 0)) (.int 46)) (.binop .or (.binop .eq (.unop .deref (.unop .addr (.index (.var "p1") (.int 1)))) (.int 47)) (.ite (.var "pEnd") (.binop .eq (.unop .addr (.index (.var "p1") (.int 1))) (.var "pEnd")) (.unop .not (.unop .deref (.unop .addr (.index (.var "p1") (.int 1)))))))) (.seq (.assignLocal "lastC" (.unop .deref (.binop .add (.var "p1") (.int 1)))) (.whileLoop fuel (.binop .eq (.unop .deref (.var "p1")) (.int 47)) (.assignLocal "p1" (.binop .add (.var "p1") (.int 1))))) .nop) (.seq (.seq .nop (.whileLoop fuel (.unop .not (.ite (.var "pEnd") (.binop .eq (.var "p1") (.var "pEnd")) (.unop .not (.unop .deref (.var "p1"))))) (.seq (.seq (.assignLocal "c" (.unop .deref (.var "p1"))) (.ifElse (.binop .eq (.var "lastC") (.int 47)) (.ifElse (.binop .eq (.var "c") (.int 46)) (.seq (.assignLocal "sep_at_1" (.binop .or (.binop .eq (.unop .deref (.unop .addr (.index (.var "p1") (.int 1)))) (.int 47)) (.ite (.var "pEnd") (.binop .eq (.unop .addr (.index (.var "p1") (.int 1))) (.var "pEnd")) (.unop .not (.unop .deref (.unop .addr (.index (.var "p1") (.int 1)))))))) (.seq (.assignLocal "sep_at_2" (.binop .and (.unop .not (.var "sep_at_1")) (.binop .or (.binop .eq (.unop .deref (.unop .addr (.index (.var "p1") (.int 2)))) (.int 47)) (.ite (.var "pEnd") (.binop .eq (.unop .addr (.index (.var "p1") (.int 2))) (.var "pEnd")) (.unop .not (.unop .deref (.unop .addr (.index (.var "p1") (.int 2))))))))) (.ifElse (.binop .and (.var "sep_at_2") (.binop .eq (.index (.var "p1") (.int 1)) (.int 46))) (.seq (.assignLocal "p3" (.var "p2")) (.seq (.whileLoop fuel (.binop .and (.binop .ne (.var "p3") (.var "minP2")) (.binop .eq (.unop .deref (.binop .sub (.var "p3") (.int 1))) (.int 47))) .nop) (.seq (.whileLoop fuel (.binop .and (.binop .ne (.var "p3") (.var "minP2")) (.binop .ne (.unop .deref (.binop .sub (.var "p3") (.int 1))) (.int 47))) (.assignLocal "p3" (.binop .sub (.var "p3") (.int 1)))) (.seq (.ifElse (.binop .or (.binop .eq (.var "p2") (.var "minP2")) (.binop .and (.binop .and (.binop .eq (.index (.var "p3") (.int 0)) (.int 46)) (.binop .eq (.index (.var "p3") (.int 1)) (.int 46))) (.binop .eq (.unop .deref (.unop .addr (.index (.var "p3") (.int 2)))) (.int 47)))) (.seq (.exprStmt (.int 46)) (.seq (.exprStmt (.int 46)) (.assignLocal "lastC" (.int 46)))) (.ifElse (.binop .eq (.index (.var "p3") (.int 0)) (.int 47)) (.assignLocal "p2" (.binop .add (.var "p3") (.int 1))) (.assignLocal "p2" (.var "p3")))) (.assignLocal "p1" (.binop .add (.var "p1") (.int 1))))))) (.ifElse (.var "sep_at_1") .nop (.exprStmt (.var "c")))))) (.ifElse (.binop .eq (.var "c") (.int 47)) .nop (.exprStmt (.var "c")))) (.exprStmt (.var "c")))) (.assignLocal "p1" (.binop .add (.var "p1") (.int 1)))))) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .ne (.var "p2") (.var "minP2")) (.whileLoop fuel (.binop .and (.binop .ne (.binop .sub (.var "p2") (.int 1)) (.var "minP2")) (.binop .eq (.unop .deref (.var "p2")) (.int 47))) (.exprStmt (.int 0))) (.assignLocal "p2" (.binop .sub (.var "p2") (.int 1)))) (.seq (.exprStmt (.binop .add (.binop .sub (.var "p2") (.var "path")) (.int 1))) (.ret (.var "path")))))))))))))))) }

def c_Python_fileutils_c__Py_normpath_and_size_L2521_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_path : Nat) (i_size : Int) (a_normsize : CVal),
    (((evalBinOp .or (evalBinOp .and (evalBinOp .lt (CVal.int i_size) (CVal.int 0)) (evalUnOp .not (h.arr o_path 0))) (evalBinOp .eq (CVal.int i_size) (CVal.int 0)))).truthy = true → (callCFuncRet (c_Python_fileutils_c__Py_normpath_and_size_L2521_fn (fuel + 2)) [(CVal.ptr o_path), (CVal.int i_size), a_normsize] h = (CVal.ptr o_path)))

theorem c_Python_fileutils_c__Py_normpath_and_size_L2521_thm : c_Python_fileutils_c__Py_normpath_and_size_L2521_spec := by unfold c_Python_fileutils_c__Py_normpath_and_size_L2521_spec c_Python_fileutils_c__Py_normpath_and_size_L2521_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2949-3024` (`_Py_GetLocaleconvNumeric`). -/
def c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_fn : CFunc :=
  { name := "_Py_GetLocaleconvNumeric"
    pyFile := "Python/fileutils.c"
    lineStart := 2949
    lineEnd := 3024
    params := ["lc", "decimal_point", "thousands_sep"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "change_locale" (.int 0)) (.seq (.ifElse (.binop .or (.binop .gt (.call "strlen" [(.field (.var "lc") "decimal_point")]) (.int 1)) (.binop .gt (.index (.field (.var "lc") "decimal_point") (.int 0)) (.int 127))) (.assignLocal "change_locale" (.int 1)) .nop) (.seq (.ifElse (.binop .or (.binop .gt (.call "strlen" [(.field (.var "lc") "thousands_sep")]) (.int 1)) (.binop .gt (.index (.field (.var "lc") "thousands_sep") (.int 0)) (.int 127))) (.assignLocal "change_locale" (.int 1)) .nop) (.seq (.seq (.assignLocal "oldloc" (.int 0)) (.assignLocal "loc" (.int 0))) (.seq (.ifElse (.var "change_locale") (.seq (.callAssign "oldloc" "setlocale" [(.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.var "oldloc")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeWarning"), (.str "failed to get LC_CTYPE locale")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "oldloc" "_PyMem_Strdup" [(.var "oldloc")]) (.seq (.ifElse (.unop .not (.var "oldloc")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "loc" "setlocale" [(.int 1), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .ne (.var "loc") (.int 0)) (.binop .eq (.call "strcmp" [(.var "loc"), (.var "oldloc")]) (.int 0))) (.assignLocal "loc" (.int 0)) .nop) (.ifElse (.binop .ne (.var "loc") (.int 0)) (.exprStmt (.call "setlocale" [(.int 0), (.var "loc")])) .nop))))))) .nop) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyUnicode_DecodeLocale" [(.field (.var "lc") "decimal_point"), (.int 0)])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "decimal_point")) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "PyUnicode_DecodeLocale" [(.field (.var "lc") "thousands_sep"), (.int 0)])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "thousands_sep")) (.int 0)) .nop .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .ne (.var "loc") (.int 0)) (.exprStmt (.call "setlocale" [(.int 0), (.var "oldloc")])) .nop) (.seq (.exprStmt (.call "PyMem_Free" [(.var "oldloc")])) (.ret (.var "res"))))))))))))))))) }

def c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_spec : Prop :=
  ∀ (h : CHeap) (o_lc : Nat) (a_decimal_point : CVal) (a_thousands_sep : CVal),
    (let s_1 := defaultCEnv "strlen" [(h.fields o_lc "decimal_point")] h; let s_2 := defaultCEnv "strlen" [(s_1.2.fields o_lc "thousands_sep")] s_1.2; let s_3 := defaultCEnv "setlocale" [(CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .or (evalBinOp .gt s_1.1 (CVal.int 1)) (evalBinOp .gt (indexVal s_1.2 (s_1.2.fields o_lc "decimal_point") (CVal.int 0)) (CVal.int 127)))).truthy = true → ((evalBinOp .or (evalBinOp .gt s_2.1 (CVal.int 1)) (evalBinOp .gt (indexVal s_2.2 (s_2.2.fields o_lc "thousands_sep") (CVal.int 0)) (CVal.int 127)))).truthy = true → ((CVal.int 1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_fn [(CVal.ptr o_lc), a_decimal_point, a_thousands_sep] h).exc.isSome = true ∧ callCFuncRet c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_fn [(CVal.ptr o_lc), a_decimal_point, a_thousands_sep] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_thm : c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_spec := by unfold c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_spec c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:823-897` (`calculate_stackdepth`). -/
def c_Python_flowgraph_c_calculate_stackdepth_L823_fn (fuel : Nat) : CFunc :=
  { name := "calculate_stackdepth"
    pyFile := "Python/flowgraph.c"
    lineStart := 823
    lineEnd := 897
    params := ["g"]
    body := (.seq (.assignLocal "entryblock" (.field (.var "g") "g_entryblock")) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.assignField (.var "b") "b_startdepth" (.binop .sub (.unop .neg (.int 2147483647)) (.int 1))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.callAssign "stack" "make_cfg_traversal_stack" [(.var "entryblock")]) (.seq (.ifElse (.unop .not (.var "stack")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "stackdepth" (.unop .neg (.int 1))) (.seq (.assignLocal "maxdepth" (.int 0)) (.seq (.assignLocal "sp" (.var "stack")) (.seq (.ifElse (.binop .lt (.call "stackdepth_push" [(.unop .addr (.var "sp")), (.var "entryblock"), (.int 0)]) (.int 0)) .nop .nop) (.seq (.whileLoop fuel (.binop .ne (.var "sp") (.var "stack")) (.seq (.assignLocal "b" (.unop .deref (.binop .sub (.var "sp") (.int 1)))) (.seq (.assignLocal "depth" (.field (.var "b") "b_startdepth")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "depth") (.int 0))])) (.seq (.assignLocal "next" (.field (.var "b") "b_next")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.ifElse (.binop .lt (.call "get_stack_effects" [(.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg"), (.int 0), (.unop .addr (.var "effects"))]) (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "Invalid stack effect for opcode=%d, arg=%i"), (.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg")])) .nop) (.seq (.assignLocal "new_depth" (.binop .add (.var "depth") (.field (.var "effects") "net"))) (.seq (.ifElse (.binop .lt (.var "new_depth") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid CFG, stack underflow at line %d"), (.field (.field (.var "instr") "i_loc") "lineno")])) .nop) (.seq (.callAssign "maxdepth" "__cwp_Py_MAX" [(.var "maxdepth"), (.var "depth")]) (.seq (.ifElse (.binop .and (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 264)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 265))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 263)))) (.binop .ne (.field (.var "instr") "i_opcode") (.int 66))) (.seq (.ifElse (.binop .lt (.call "get_stack_effects" [(.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg"), (.int 1), (.unop .addr (.var "effects"))]) (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "Invalid stack effect for opcode=%d, arg=%i"), (.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg")])) .nop) (.seq (.assignLocal "target_depth" (.binop .add (.var "depth") (.field (.var "effects") "net"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "target_depth") (.int 0))])) (.seq (.callAssign "maxdepth" "__cwp_Py_MAX" [(.var "maxdepth"), (.var "depth")]) (.ifElse (.binop .lt (.call "stackdepth_push" [(.unop .addr (.var "sp")), (.field (.var "instr") "i_target"), (.var "target_depth")]) (.int 0)) .nop .nop))))) .nop) (.seq (.assignLocal "depth" (.var "new_depth")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 76)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 74))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75))))])) (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 257)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 260))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 76))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 74))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75))) (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 33)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 103))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 104)))) (.assignLocal "next" (.int 0)) .nop))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .ne (.var "next") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "basicblock_nofallthrough" [(.var "b")]))])) (.ifElse (.binop .lt (.call "stackdepth_push" [(.unop .addr (.var "sp")), (.var "next"), (.var "depth")]) (.int 0)) .nop .nop)) .nop))))))) (.seq (.assignLocal "stackdepth" (.var "maxdepth")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "stack")])) (.ret (.var "stackdepth"))))))))))))) }

def c_Python_flowgraph_c_calculate_stackdepth_L823_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (let s_1 := defaultCEnv "make_cfg_traversal_stack" [(h.fields o_g "g_entryblock")] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_flowgraph_c_calculate_stackdepth_L823_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "make_cfg_traversal_stack" [(h.fields o_g "g_entryblock")] (setFieldVal h (h.fields o_g "g_entryblock") "b_startdepth" (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1))); (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal h (h.fields o_g "g_entryblock") "b_startdepth" (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1))) (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_flowgraph_c_calculate_stackdepth_L823_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_flowgraph_c_calculate_stackdepth_L823_thm : c_Python_flowgraph_c_calculate_stackdepth_L823_spec := by unfold c_Python_flowgraph_c_calculate_stackdepth_L823_spec c_Python_flowgraph_c_calculate_stackdepth_L823_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1061-1119` (`basicblock_remove_redundant_nops`). -/
def c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_fn (fuel : Nat) : CFunc :=
  { name := "basicblock_remove_redundant_nops"
    pyFile := "Python/flowgraph.c"
    lineStart := 1061
    lineEnd := 1119
    params := ["bb"]
    body := (.seq (.assignLocal "dest" (.int 0)) (.seq (.assignLocal "prev_lineno" (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "src" (.int 0)) (.whileLoop fuel (.binop .lt (.var "src") (.field (.var "bb") "b_iused")) (.seq (.seq (.assignLocal "lineno" (.field (.field (.index (.field (.var "bb") "b_instr") (.var "src")) "i_loc") "lineno")) (.seq (.ifElse (.binop .eq (.field (.index (.field (.var "bb") "b_instr") (.var "src")) "i_opcode") (.int 25)) (.seq (.ifElse (.binop .lt (.var "lineno") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "prev_lineno") (.var "lineno")) .nop .nop) (.ifElse (.binop .lt (.var "src") (.binop .sub (.field (.var "bb") "b_iused") (.int 1))) (.seq (.assignLocal "next_lineno" (.field (.field (.index (.field (.var "bb") "b_instr") (.binop .add (.var "src") (.int 1))) "i_loc") "lineno")) (.seq (.ifElse (.binop .eq (.var "next_lineno") (.var "lineno")) .nop .nop) (.ifElse (.binop .lt (.var "next_lineno") (.int 0)) (.assignField (.index (.field (.var "bb") "b_instr") (.binop .add (.var "src") (.int 1))) "i_loc" (.field (.index (.field (.var "bb") "b_instr") (.var "src")) "i_loc")) .nop))) (.seq (.callAssign "next" "next_nonempty_block" [(.field (.var "bb") "b_next")]) (.ifElse (.var "next") (.seq (.assignLocal "next_loc" (.var "NO_LOCATION")) (.seq (.seq (.assignLocal "next_i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "next_i") (.field (.var "next") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "next") "b_instr") (.var "next_i")))) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "instr") "i_opcode") (.int 25)) (.binop .lt (.field (.field (.var "instr") "i_loc") "lineno") (.int 0))) .nop .nop) (.assignLocal "next_loc" (.field (.var "instr") "i_loc")))) (.assignLocal "next_i" (.binop .add (.var "next_i") (.int 1)))))) (.ifElse (.binop .eq (.var "lineno") (.field (.var "next_loc") "lineno")) .nop .nop))) .nop))))) .nop) (.seq (.ifElse (.binop .ne (.var "dest") (.var "src")) (.assignIndex (.field (.var "bb") "b_instr") (.var "dest") (.index (.field (.var "bb") "b_instr") (.var "src"))) .nop) (.seq (.assignLocal "dest" (.binop .add (.var "dest") (.int 1))) (.assignLocal "prev_lineno" (.var "lineno")))))) (.assignLocal "src" (.binop .add (.var "src") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "dest") (.field (.var "bb") "b_iused"))])) (.seq (.assignLocal "num_removed" (.binop .sub (.field (.var "bb") "b_iused") (.var "dest"))) (.seq (.assignField (.var "bb") "b_iused" (.var "dest")) (.seq (.exprStmt (.call "memset" [(.unop .addr (.index (.field (.var "bb") "b_instr") (.var "dest"))), (.int 0), (.binop .mul (.opaque "sizeof_cfg_instr" []) (.var "num_removed"))])) (.ret (.var "num_removed"))))))))) }

def c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bb : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_bb "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_fn (fuel + 2)) [(CVal.ptr o_bb)] h = (evalBinOp .sub (h.fields o_bb "b_iused") (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_thm : c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_spec := by unfold c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_spec c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1135-1176` (`remove_redundant_nops_and_pairs`). -/
def c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_fn (fuel : Nat) : CFunc :=
  { name := "remove_redundant_nops_and_pairs"
    pyFile := "Python/flowgraph.c"
    lineStart := 1135
    lineEnd := 1176
    params := ["entryblock"]
    body := (.seq (.assignLocal "done" (.int 0)) (.seq (.whileLoop fuel (.unop .not (.var "done")) (.seq (.assignLocal "done" (.int 1)) (.seq (.assignLocal "prev_instr" (.int 0)) (.seq (.assignLocal "instr" (.int 0)) (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.ifElse (.binop .eq (.call "basicblock_remove_redundant_nops" [(.var "b")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.binop .eq (.field (.field (.var "b") "b_label") "id") (.field (.opaque "compound_lit" []) "id"))) (.assignLocal "instr" (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "prev_instr" (.var "instr")) (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.assignLocal "prev_opcode" (.ite (.var "prev_instr") (.field (.var "prev_instr") "i_opcode") (.int 0))) (.seq (.assignLocal "prev_oparg" (.ite (.var "prev_instr") (.field (.var "prev_instr") "i_oparg") (.int 0))) (.seq (.assignLocal "opcode" (.field (.var "instr") "i_opcode")) (.seq (.assignLocal "is_redundant_pair" (.int 0)) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 29)) (.ifElse (.call "loads_const" [(.var "prev_opcode")]) (.assignLocal "is_redundant_pair" (.int 1)) (.ifElse (.binop .and (.binop .eq (.var "prev_opcode") (.int 57)) (.binop .eq (.var "prev_oparg") (.int 1))) (.assignLocal "is_redundant_pair" (.int 1)) .nop)) .nop) (.ifElse (.var "is_redundant_pair") (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "prev_instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.assignLocal "done" (.int 0)))) .nop)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .or (.binop .and (.var "instr") (.call "is_jump" [(.var "instr")])) (.unop .not (.unop .not (.call "basicblock_nofallthrough" [(.var "b")])))) (.assignLocal "instr" (.int 0)) .nop)))) (.assignLocal "b" (.field (.var "b") "b_next"))))))))) (.ret (.int 0)))) }

def c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((evalUnOp .not (CVal.int 1))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_thm : c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_spec := by unfold c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_spec c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1231-1262` (`basicblock_inline_small_or_no_lineno_blocks`). -/
def c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_fn : CFunc :=
  { name := "basicblock_inline_small_or_no_lineno_blocks"
    pyFile := "Python/flowgraph.c"
    lineStart := 1231
    lineEnd := 1262
    params := ["bb"]
    body := (.seq (.callAssign "last" "basicblock_last_instr" [(.var "bb")]) (.seq (.ifElse (.binop .eq (.var "last") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 257)) (.binop .eq (.field (.var "last") "i_opcode") (.int 260))) (.binop .eq (.field (.var "last") "i_opcode") (.int 76))) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75)))) (.ret (.int 0)) .nop) (.seq (.assignLocal "target" (.field (.var "last") "i_target")) (.seq (.assignLocal "small_exit_block" (.binop .and (.call "basicblock_exits_scope" [(.var "target")]) (.binop .le (.field (.var "target") "b_iused") (.int 4)))) (.seq (.assignLocal "no_lineno_no_fallthrough" (.binop .and (.call "basicblock_has_no_lineno" [(.var "target")]) (.unop .not (.unop .not (.call "basicblock_nofallthrough" [(.var "target")]))))) (.seq (.ifElse (.binop .or (.var "small_exit_block") (.var "no_lineno_no_fallthrough")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_jump" [(.var "last")])])) (.seq (.assignLocal "removed_jump_opcode" (.field (.var "last") "i_opcode")) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "last")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.seq (.ifElse (.binop .eq (.call "basicblock_append_instructions" [(.var "bb"), (.var "target")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "no_lineno_no_fallthrough") (.seq (.callAssign "last" "basicblock_last_instr" [(.var "bb")]) (.ifElse (.binop .and (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 257)) (.binop .eq (.field (.var "last") "i_opcode") (.int 260))) (.binop .eq (.field (.var "last") "i_opcode") (.int 76))) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75))) (.binop .eq (.var "removed_jump_opcode") (.int 257))) (.assignField (.var "last") "i_opcode" (.int 257)) .nop)) .nop) (.seq (.assignField (.var "target") "b_predecessors" (.binop .sub (.field (.var "target") "b_predecessors") (.int 1))) (.ret (.int 1)))))))) .nop) (.ret (.int 0))))))))) }

def c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_spec : Prop :=
  ∀ (h : CHeap) (a_bb : CVal),
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_bb] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_fn [a_bb] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_bb] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 257)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 260))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 76))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 74))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 75))))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_fn [a_bb] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_thm : c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_spec := by unfold c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_spec c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1284-1305` (`jump_thread`). -/
def c_Python_flowgraph_c_jump_thread_L1284_fn : CFunc :=
  { name := "jump_thread"
    pyFile := "Python/flowgraph.c"
    lineStart := 1284
    lineEnd := 1305
    params := ["bb", "inst", "target", "opcode"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_jump" [(.var "inst")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_jump" [(.var "target")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "inst") (.call "basicblock_last_instr" [(.var "bb")]))])) (.seq (.ifElse (.binop .ne (.field (.var "inst") "i_target") (.field (.var "target") "i_target")) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "inst")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.seq (.ifElse (.binop .eq (.call "basicblock_add_jump" [(.var "bb"), (.var "opcode"), (.field (.var "target") "i_target"), (.field (.var "target") "i_loc"), (.field (.var "target") "i_except")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 1)))) .nop) (.ret (.int 0)))))) }

def c_Python_flowgraph_c_jump_thread_L1284_spec : Prop :=
  ∀ (h : CHeap) (a_bb : CVal) (o_inst : Nat) (o_target : Nat) (a_opcode : CVal),
    (let s_1 := defaultCEnv "is_jump" [(CVal.ptr o_inst)] h; let s_2 := defaultCEnv "is_jump" [(CVal.ptr o_target)] s_1.2; let s_3 := defaultCEnv "basicblock_last_instr" [a_bb] s_2.2; (((evalBinOp .ne (s_3.2.fields o_inst "i_target") (s_3.2.fields o_target "i_target"))).truthy = false → (callCFuncRet c_Python_flowgraph_c_jump_thread_L1284_fn [a_bb, (CVal.ptr o_inst), (CVal.ptr o_target), a_opcode] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_jump_thread_L1284_thm : c_Python_flowgraph_c_jump_thread_L1284_spec := by unfold c_Python_flowgraph_c_jump_thread_L1284_spec c_Python_flowgraph_c_jump_thread_L1284_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1317-1346` (`get_const_value`). -/
def c_Python_flowgraph_c_get_const_value_L1317_fn : CFunc :=
  { name := "get_const_value"
    pyFile := "Python/flowgraph.c"
    lineStart := 1317
    lineEnd := 1346
    params := ["opcode", "oparg", "co_consts"]
    body := (.seq (.assignLocal "constant" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "loads_const" [(.var "opcode")])])) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 81)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "co_consts")]), (.binop .shl (.int 1) (.int 25))])])) (.seq (.callAssign "n" "__cwp_PyList_GET_SIZE" [(.var "co_consts")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "oparg") (.int 0)) (.binop .ge (.var "oparg") (.var "n"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "LOAD_CONST index %d is out of range for consts (len=%zd)"), (.var "oparg"), (.var "n")])) (.ret (.int 0))) .nop) (.callAssign "constant" "__cwp_PyList_GET_ITEM" [(.var "co_consts"), (.var "oparg")])))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 93)) (.ret (.call "PyLong_FromLong" [(.var "oparg")])) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 80)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "oparg") (.int 12))])) (.ret (.call "__cwp_Py_NewRef" [(.index (.field (.call "_PyInterpreterState_GET" []) "common_consts") (.var "oparg"))]))) .nop) (.seq (.ifElse (.binop .eq (.var "constant") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Internal error: failed to get value of a constant")])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "constant")])))))))) }

def c_Python_flowgraph_c_get_const_value_L1317_spec : Prop :=
  ∀ (h : CHeap) (a_opcode : CVal) (i_oparg : Int) (o_co_consts : Nat),
    (((evalBinOp .eq a_opcode (CVal.int 81))).truthy = false → ((evalBinOp .eq a_opcode (CVal.int 93))).truthy = false → ((evalBinOp .eq a_opcode (CVal.int 80))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_get_const_value_L1317_fn [a_opcode, (CVal.int i_oparg), (CVal.ptr o_co_consts)] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_get_const_value_L1317_fn [a_opcode, (CVal.int i_oparg), (CVal.ptr o_co_consts)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "loads_const" [a_opcode] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int i_oparg)] s_1.2; (((evalBinOp .eq a_opcode (CVal.int 81))).truthy = false → ((evalBinOp .eq a_opcode (CVal.int 93))).truthy = true → (callCFuncRet c_Python_flowgraph_c_get_const_value_L1317_fn [a_opcode, (CVal.int i_oparg), (CVal.ptr o_co_consts)] h = s_2.1)))

theorem c_Python_flowgraph_c_get_const_value_L1317_thm : c_Python_flowgraph_c_get_const_value_L1317_spec := by unfold c_Python_flowgraph_c_get_const_value_L1317_spec c_Python_flowgraph_c_get_const_value_L1317_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1459-1492` (`maybe_instr_make_load_common_const`). -/
def c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn : CFunc :=
  { name := "maybe_instr_make_load_common_const"
    pyFile := "Python/flowgraph.c"
    lineStart := 1459
    lineEnd := 1492
    params := ["instr", "newconst"]
    body := (.seq (.ifElse (.binop .eq (.var "newconst") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "oparg" (.int 7)) (.ifElse (.binop .eq (.var "newconst") (.unop .addr (.bool true))) (.assignLocal "oparg" (.int 9)) (.ifElse (.binop .eq (.var "newconst") (.unop .addr (.bool false))) (.assignLocal "oparg" (.int 10)) (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "newconst"), (.unop .addr (.var "PyUnicode_Type"))]) (.binop .eq (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "newconst")]) (.int 0))) (.assignLocal "oparg" (.int 8)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "newconst"), (.unop .addr (.var "PyLong_Type"))]) (.seq (.callAssign "val" "PyLong_AsLongAndOverflow" [(.var "newconst"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .or (.var "overflow") (.binop .ne (.var "val") (.unop .neg (.int 1)))) (.ret (.int 0)) .nop) (.assignLocal "oparg" (.int 11))))) (.ret (.int 0))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsImmortal" [(.var "newconst")])])) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 80)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 80)) (.assignField (.var "_instr__ptr_") "i_oparg" (.var "oparg"))))) (.ret (.int 1))))) }

def c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat) (o_newconst : Nat),
    (((evalBinOp .eq (CVal.ptr o_newconst) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst)] h).fields o_instr "i_opcode" = (CVal.int 80) ∧ (callCFuncHeap c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst)] h).fields o_instr "i_oparg" = (CVal.int 7) ∧ (∀ f' : String, f' ≠ "i_oparg" → f' ≠ "i_opcode" → (callCFuncHeap c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst)] h).fields o_instr f' = h.fields o_instr f') ∧ callCFuncRet c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst)] h = (CVal.int 1)))

theorem c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_thm : c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_spec := by unfold c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_spec c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1496-1520` (`instr_make_load_const`). -/
def c_Python_flowgraph_c_instr_make_load_const_L1496_fn : CFunc :=
  { name := "instr_make_load_const"
    pyFile := "Python/flowgraph.c"
    lineStart := 1496
    lineEnd := 1520
    params := ["instr", "newconst", "consts", "const_cache", "consts_index"]
    body := (.seq (.callAssign "res" "maybe_instr_make_load_smallint" [(.var "instr"), (.var "newconst"), (.var "consts"), (.var "const_cache")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newconst")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .gt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "maybe_instr_make_load_common_const" [(.var "instr"), (.var "newconst")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newconst")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .gt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "oparg" "add_const" [(.var "newconst"), (.var "consts"), (.var "const_cache"), (.var "consts_index")]) (.seq (.ifElse (.binop .eq (.var "oparg") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 81)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 81)) (.assignField (.var "_instr__ptr_") "i_oparg" (.var "oparg"))))) (.ret (.int 0))))))))))) }

def c_Python_flowgraph_c_instr_make_load_const_L1496_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat) (o_newconst : Nat) (a_consts : CVal) (a_const_cache : CVal) (a_consts_index : CVal),
    (let s_1 := defaultCEnv "maybe_instr_make_load_smallint" [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_instr_make_load_const_L1496_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache, a_consts_index] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "maybe_instr_make_load_smallint" [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_instr_make_load_const_L1496_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache, a_consts_index] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_instr_make_load_const_L1496_thm : c_Python_flowgraph_c_instr_make_load_const_L1496_spec := by unfold c_Python_flowgraph_c_instr_make_load_const_L1496_spec c_Python_flowgraph_c_instr_make_load_const_L1496_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1529-1568` (`fold_tuple_of_constants`). -/
def c_Python_flowgraph_c_fold_tuple_of_constants_L1529_fn (fuel : Nat) : CFunc :=
  { name := "fold_tuple_of_constants"
    pyFile := "Python/flowgraph.c"
    lineStart := 1529
    lineEnd := 1568
    params := ["bb", "i", "consts", "const_cache", "consts_index"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "const_cache"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "consts"), (.unop .addr (.var "PyList_Type"))])])) (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "instr") "i_opcode") (.int 49))])) (.seq (.assignLocal "seq_size" (.field (.var "instr") "i_oparg")) (.seq (.ifElse (.binop .gt (.var "seq_size") (.int 30)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "get_const_loading_instrs" [(.var "bb"), (.binop .sub (.var "i") (.int 1)), (.var "const_instrs"), (.var "seq_size")])) (.ret (.int 0)) .nop) (.seq (.callAssign "const_tuple" "PyTuple_New" [(.var "seq_size")]) (.seq (.ifElse (.binop .eq (.var "const_tuple") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "seq_size")) (.seq (.seq (.assignLocal "inst" (.index (.var "const_instrs") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "loads_const" [(.field (.var "inst") "i_opcode")])])) (.seq (.callAssign "element" "get_const_value" [(.field (.var "inst") "i_opcode"), (.field (.var "inst") "i_oparg"), (.var "consts")]) (.seq (.ifElse (.binop .eq (.var "element") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "const_tuple")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "const_tuple"), (.var "i"), (.var "element")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "nop_out" [(.var "const_instrs"), (.var "seq_size")])) (.ret (.call "instr_make_load_const" [(.var "instr"), (.var "const_tuple"), (.var "consts"), (.var "const_cache"), (.var "consts_index")]))))))))))))) }

def c_Python_flowgraph_c_fold_tuple_of_constants_L1529_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bb : Nat) (i_i : Int) (o_consts : Nat) (o_const_cache : Nat) (a_consts_index : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_const_cache), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_consts), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .gt (fieldVal s_2.2 (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_bb "b_instr") (CVal.int i_i))) "i_oparg") (CVal.int 30))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_fold_tuple_of_constants_L1529_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_i), (CVal.ptr o_consts), (CVal.ptr o_const_cache), a_consts_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_const_cache), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_consts), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "get_const_loading_instrs" [(CVal.ptr o_bb), (evalBinOp .sub (CVal.int i_i) (CVal.int 1)), CVal.null, (fieldVal s_2.2 (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_bb "b_instr") (CVal.int i_i))) "i_oparg")] s_2.2; (((evalBinOp .gt (fieldVal s_2.2 (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_bb "b_instr") (CVal.int i_i))) "i_oparg") (CVal.int 30))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Python_flowgraph_c_fold_tuple_of_constants_L1529_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_i), (CVal.ptr o_consts), (CVal.ptr o_const_cache), a_consts_index] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_fold_tuple_of_constants_L1529_thm : c_Python_flowgraph_c_fold_tuple_of_constants_L1529_spec := by unfold c_Python_flowgraph_c_fold_tuple_of_constants_L1529_spec c_Python_flowgraph_c_fold_tuple_of_constants_L1529_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1590-1682` (`fold_constant_seq_into_load_const`). -/
def c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_fn (fuel : Nat) : CFunc :=
  { name := "fold_constant_seq_into_load_const"
    pyFile := "Python/flowgraph.c"
    lineStart := 1590
    lineEnd := 1682
    params := ["bb", "i", "consts", "const_cache", "consts_index"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "const_cache"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "consts"), (.unop .addr (.var "PyList_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "i") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "i") (.field (.var "bb") "b_iused"))])) (.seq (.assignLocal "target" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.field (.var "target") "i_opcode") (.int 77)) (.binop .eq (.field (.var "target") "i_opcode") (.int 106))) (.binop .and (.binop .eq (.field (.var "target") "i_opcode") (.int 51)) (.binop .eq (.field (.var "target") "i_oparg") (.int 6))))])) (.seq (.assignLocal "expected_append" (.binop .eq (.field (.var "target") "i_opcode") (.int 51))) (.seq (.assignLocal "append_op" (.ite (.var "expected_append") (.int 77) (.field (.var "target") "i_opcode"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "append_op") (.int 77)) (.binop .eq (.var "append_op") (.int 106)))])) (.seq (.assignLocal "build_op" (.ite (.binop .eq (.var "append_op") (.int 77)) (.int 44) (.int 46))) (.seq (.assignLocal "consts_found" (.int 0)) (.seq (.assignLocal "expect_append" (.var "expected_append")) (.seq (.seq (.assignLocal "pos" (.binop .sub (.var "i") (.int 1))) (.whileLoop fuel (.binop .ge (.var "pos") (.int 0)) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "pos")))) (.seq (.assignLocal "opcode" (.field (.var "instr") "i_opcode")) (.seq (.assignLocal "oparg" (.field (.var "instr") "i_oparg")) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 25)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "opcode") (.var "build_op")) (.binop .eq (.var "oparg") (.int 0))) (.seq (.ifElse (.unop .not (.var "expect_append")) (.ret (.int 0)) .nop) (.seq (.callAssign "newconst" "PyTuple_New" [(.var "consts_found")]) (.seq (.ifElse (.binop .eq (.var "newconst") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "newpos_start" (.ite (.var "expected_append") (.binop .sub (.var "i") (.int 1)) (.var "i"))) (.seq (.seq (.assignLocal "newpos" (.var "newpos_start")) (.whileLoop fuel (.binop .ge (.var "newpos") (.var "pos")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "newpos")))) (.seq (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 25)) .nop .nop) (.seq (.ifElse (.call "loads_const" [(.field (.var "instr") "i_opcode")]) (.seq (.callAssign "constant" "get_const_value" [(.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg"), (.var "consts")]) (.seq (.ifElse (.binop .eq (.var "constant") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newconst")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "consts_found") (.int 0))])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "newconst"), (.binop .sub (.var "consts_found") (.int 1)), (.var "constant")]))))) .nop) (.exprStmt (.call "nop_out" [(.unop .addr (.var "instr")), (.int 1)]))))) (.assignLocal "newpos" (.binop .sub (.var "newpos") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "consts_found") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "build_op") (.int 46)) (.seq (.callAssign "frozen" "PyFrozenSet_New" [(.var "newconst")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newconst")])) (.seq (.ifElse (.binop .eq (.var "frozen") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "newconst" (.var "frozen"))))) .nop) (.ret (.call "instr_make_load_const" [(.var "target"), (.var "newconst"), (.var "consts"), (.var "const_cache"), (.var "consts_index")]))))))))) .nop) (.seq (.ifElse (.var "expect_append") (.ifElse (.binop .or (.binop .ne (.var "opcode") (.var "append_op")) (.binop .ne (.var "oparg") (.int 1))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "loads_const" [(.var "opcode")])) (.ret (.int 0)) .nop) (.assignLocal "consts_found" (.binop .add (.var "consts_found") (.int 1))))) (.assignLocal "expect_append" (.unop .not (.var "expect_append"))))))))) (.assignLocal "pos" (.binop .sub (.var "pos") (.int 1)))))) (.ret (.int 0))))))))))))))) }

def c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bb : Nat) (i_i : Int) (o_consts : Nat) (o_const_cache : Nat) (a_consts_index : CVal),
    (((evalBinOp .ge (evalBinOp .sub (CVal.int i_i) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_i), (CVal.ptr o_consts), (CVal.ptr o_const_cache), a_consts_index] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_thm : c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_spec := by unfold c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_spec c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1697-1767` (`optimize_lists_and_sets`). -/
def c_Python_flowgraph_c_optimize_lists_and_sets_L1697_fn (fuel : Nat) : CFunc :=
  { name := "optimize_lists_and_sets"
    pyFile := "Python/flowgraph.c"
    lineStart := 1697
    lineEnd := 1767
    params := ["bb", "i", "nextop", "consts", "const_cache", "consts_index"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "const_cache"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "consts"), (.unop .addr (.var "PyList_Type"))])])) (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 44)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 46)))])) (.seq (.assignLocal "contains_or_iter" (.binop .or (.binop .eq (.var "nextop") (.int 70)) (.binop .eq (.var "nextop") (.int 55)))) (.seq (.assignLocal "seq_size" (.field (.var "instr") "i_oparg")) (.seq (.ifElse (.binop .or (.binop .gt (.var "seq_size") (.int 30)) (.binop .and (.binop .lt (.var "seq_size") (.int 3)) (.unop .not (.var "contains_or_iter")))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "get_const_loading_instrs" [(.var "bb"), (.binop .sub (.var "i") (.int 1)), (.var "const_instrs"), (.var "seq_size")])) (.seq (.ifElse (.binop .and (.var "contains_or_iter") (.binop .eq (.field (.var "instr") "i_opcode") (.int 44))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 49)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 49)) (.assignField (.var "_instr__ptr_") "i_oparg" (.field (.var "instr") "i_oparg"))))) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "const_result" "PyTuple_New" [(.var "seq_size")]) (.seq (.ifElse (.binop .eq (.var "const_result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "seq_size")) (.seq (.seq (.assignLocal "inst" (.index (.var "const_instrs") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "loads_const" [(.field (.var "inst") "i_opcode")])])) (.seq (.callAssign "element" "get_const_value" [(.field (.var "inst") "i_opcode"), (.field (.var "inst") "i_oparg"), (.var "consts")]) (.seq (.ifElse (.binop .eq (.var "element") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "const_result")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "const_result"), (.var "i"), (.var "element")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 46)) (.seq (.callAssign "frozenset" "PyFrozenSet_New" [(.var "const_result")]) (.seq (.ifElse (.binop .eq (.var "frozenset") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "const_result")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "const_result")), (.var "frozenset")])))) .nop) (.seq (.callAssign "index" "add_const" [(.var "const_result"), (.var "consts"), (.var "const_cache"), (.var "consts_index")]) (.seq (.ifElse (.binop .eq (.var "index") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "nop_out" [(.var "const_instrs"), (.var "seq_size")])) (.seq (.ifElse (.var "contains_or_iter") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 81)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 81)) (.assignField (.var "_instr__ptr_") "i_oparg" (.var "index"))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "i") (.int 2))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 44)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 46)))])) (.seq (.seq (.assignLocal "_instr__ptr_" (.unop .addr (.index (.field (.var "bb") "b_instr") (.binop .sub (.var "i") (.int 2))))) (.assignField (.var "_instr__ptr_") "i_loc" (.field (.var "instr") "i_loc"))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.unop .addr (.index (.field (.var "bb") "b_instr") (.binop .sub (.var "i") (.int 2))))) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.field (.var "instr") "i_opcode")) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 81)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.unop .addr (.index (.field (.var "bb") "b_instr") (.binop .sub (.var "i") (.int 1))))) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 81)) (.assignField (.var "_instr__ptr_") "i_oparg" (.var "index"))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.ite (.binop .eq (.field (.var "instr") "i_opcode") (.int 44)) (.int 78) (.int 108))) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "i")))) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.ite (.binop .eq (.field (.var "instr") "i_opcode") (.int 44)) (.int 78) (.int 108))) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 1))))))))))) (.ret (.int 0)))))))))))))))))) }

def c_Python_flowgraph_c_optimize_lists_and_sets_L1697_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bb : Nat) (i_i : Int) (a_nextop : CVal) (o_consts : Nat) (o_const_cache : Nat) (a_consts_index : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_const_cache), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_consts), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .gt (fieldVal s_2.2 (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_bb "b_instr") (CVal.int i_i))) "i_oparg") (CVal.int 30)) (evalBinOp .and (evalBinOp .lt (fieldVal s_2.2 (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_bb "b_instr") (CVal.int i_i))) "i_oparg") (CVal.int 3)) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_nextop (CVal.int 70)) (evalBinOp .eq a_nextop (CVal.int 55))))))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_optimize_lists_and_sets_L1697_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_i), a_nextop, (CVal.ptr o_consts), (CVal.ptr o_const_cache), a_consts_index] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_optimize_lists_and_sets_L1697_thm : c_Python_flowgraph_c_optimize_lists_and_sets_L1697_spec := by unfold c_Python_flowgraph_c_optimize_lists_and_sets_L1697_spec c_Python_flowgraph_c_optimize_lists_and_sets_L1697_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-errors-c-write-unraisable-exc-file-L1470"
    pyFile := "Python/errors.c"
    pyFns := ["write_unraisable_exc_file"]
    statement := "write_unraisable_exc_file satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/errors.c:1470-1608"
    status := .proven
    prop := ``c_Python_errors_c_write_unraisable_exc_file_L1470_spec
    thm := some ``c_Python_errors_c_write_unraisable_exc_file_L1470_thm },
  { id := "c-wp-Python-errors-c-err-programtext-L2006"
    pyFile := "Python/errors.c"
    pyFns := ["err_programtext"]
    statement := "err_programtext satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/errors.c:2006-2044"
    status := .proven
    prop := ``c_Python_errors_c_err_programtext_L2006_spec
    thm := some ``c_Python_errors_c_err_programtext_L2006_thm },
  { id := "c-wp-Python-errors-c-PyErr-ProgramDecodedTextObject-L2067"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ProgramDecodedTextObject"]
    statement := "_PyErr_ProgramDecodedTextObject satisfies exact postconditions on 2 branch path(s)"
    source := "Python/errors.c:2067-2098"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_spec
    thm := some ``c_Python_errors_c__PyErr_ProgramDecodedTextObject_L2067_thm },
  { id := "c-wp-Python-fileutils-c-check-force-ascii-L239"
    pyFile := "Python/fileutils.c"
    pyFns := ["check_force_ascii"]
    statement := "check_force_ascii satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:239-336"
    status := .proven
    prop := ``c_Python_fileutils_c_check_force_ascii_L239_spec
    thm := some ``c_Python_fileutils_c_check_force_ascii_L239_thm },
  { id := "c-wp-Python-fileutils-c-encode-ascii-L357"
    pyFile := "Python/fileutils.c"
    pyFns := ["encode_ascii"]
    statement := "encode_ascii satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:357-414"
    status := .proven
    prop := ``c_Python_fileutils_c_encode_ascii_L357_spec
    thm := some ``c_Python_fileutils_c_encode_ascii_L357_thm },
  { id := "c-wp-Python-fileutils-c-decode-ascii-L432"
    pyFile := "Python/fileutils.c"
    pyFns := ["decode_ascii"]
    statement := "decode_ascii satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:432-480"
    status := .proven
    prop := ``c_Python_fileutils_c_decode_ascii_L432_spec
    thm := some ``c_Python_fileutils_c_decode_ascii_L432_thm },
  { id := "c-wp-Python-fileutils-c-decode-current-locale-L484"
    pyFile := "Python/fileutils.c"
    pyFns := ["decode_current_locale"]
    statement := "decode_current_locale satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:484-597"
    status := .proven
    prop := ``c_Python_fileutils_c_decode_current_locale_L484_spec
    thm := some ``c_Python_fileutils_c_decode_current_locale_L484_thm },
  { id := "c-wp-Python-fileutils-c-encode-current-locale-L703"
    pyFile := "Python/fileutils.c"
    pyFns := ["encode_current_locale"]
    statement := "encode_current_locale satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:703-793"
    status := .proven
    prop := ``c_Python_fileutils_c_encode_current_locale_L703_spec
    thm := some ``c_Python_fileutils_c_encode_current_locale_L703_thm },
  { id := "c-wp-Python-fileutils-c-encode-locale-ex-L814"
    pyFile := "Python/fileutils.c"
    pyFns := ["encode_locale_ex"]
    statement := "encode_locale_ex satisfies exact postconditions on 2 branch path(s)"
    source := "Python/fileutils.c:814-855"
    status := .proven
    prop := ``c_Python_fileutils_c_encode_locale_ex_L814_spec
    thm := some ``c_Python_fileutils_c_encode_locale_ex_L814_thm },
  { id := "c-wp-Python-fileutils-c-set-inheritable-L1472"
    pyFile := "Python/fileutils.c"
    pyFns := ["set_inheritable"]
    statement := "set_inheritable satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/fileutils.c:1472-1599"
    status := .proven
    prop := ``c_Python_fileutils_c_set_inheritable_L1472_spec
    thm := some ``c_Python_fileutils_c_set_inheritable_L1472_thm },
  { id := "c-wp-Python-fileutils-c-Py-open-impl-L1641"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_open_impl"]
    statement := "_Py_open_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/fileutils.c:1641-1699"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_open_impl_L1641_spec
    thm := some ``c_Python_fileutils_c__Py_open_impl_L1641_thm },
  { id := "c-wp-Python-fileutils-c-Py-wfopen-L1738"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_wfopen"]
    statement := "_Py_wfopen satisfies exact postconditions on 2 branch path(s)"
    source := "Python/fileutils.c:1738-1769"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_wfopen_L1738_spec
    thm := some ``c_Python_fileutils_c__Py_wfopen_L1738_thm },
  { id := "c-wp-Python-fileutils-c-Py-fopen-L1788"
    pyFile := "Python/fileutils.c"
    pyFns := ["Py_fopen"]
    statement := "Py_fopen satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/fileutils.c:1788-1862"
    status := .proven
    prop := ``c_Python_fileutils_c_Py_fopen_L1788_spec
    thm := some ``c_Python_fileutils_c_Py_fopen_L1788_thm },
  { id := "c-wp-Python-fileutils-c-Py-read-L1891"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_read"]
    statement := "_Py_read satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/fileutils.c:1891-1947"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_read_L1891_spec
    thm := some ``c_Python_fileutils_c__Py_read_L1891_thm },
  { id := "c-wp-Python-fileutils-c-Py-wreadlink-L2094"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_wreadlink"]
    statement := "_Py_wreadlink satisfies exact postconditions on 2 branch path(s)"
    source := "Python/fileutils.c:2094-2132"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_wreadlink_L2094_spec
    thm := some ``c_Python_fileutils_c__Py_wreadlink_L2094_thm },
  { id := "c-wp-Python-fileutils-c-Py-abspath-L2210"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_abspath"]
    statement := "_Py_abspath satisfies exact postconditions on 2 branch path(s)"
    source := "Python/fileutils.c:2210-2264"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_abspath_L2210_spec
    thm := some ``c_Python_fileutils_c__Py_abspath_L2210_thm },
  { id := "c-wp-Python-fileutils-c-join-relfile-L2428"
    pyFile := "Python/fileutils.c"
    pyFns := ["join_relfile"]
    statement := "join_relfile satisfies exact postconditions on 2 branch path(s)"
    source := "Python/fileutils.c:2428-2461"
    status := .proven
    prop := ``c_Python_fileutils_c_join_relfile_L2428_spec
    thm := some ``c_Python_fileutils_c_join_relfile_L2428_thm },
  { id := "c-wp-Python-fileutils-c-Py-normpath-and-size-L2521"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_normpath_and_size"]
    statement := "_Py_normpath_and_size satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/fileutils.c:2521-2633"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_normpath_and_size_L2521_spec
    thm := some ``c_Python_fileutils_c__Py_normpath_and_size_L2521_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetLocaleconvNumeric-L2949"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetLocaleconvNumeric"]
    statement := "_Py_GetLocaleconvNumeric satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/fileutils.c:2949-3024"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_spec
    thm := some ``c_Python_fileutils_c__Py_GetLocaleconvNumeric_L2949_thm },
  { id := "c-wp-Python-flowgraph-c-calculate-stackdepth-L823"
    pyFile := "Python/flowgraph.c"
    pyFns := ["calculate_stackdepth"]
    statement := "calculate_stackdepth satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/flowgraph.c:823-897"
    status := .proven
    prop := ``c_Python_flowgraph_c_calculate_stackdepth_L823_spec
    thm := some ``c_Python_flowgraph_c_calculate_stackdepth_L823_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-remove-redundant-nops-L1061"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_remove_redundant_nops"]
    statement := "basicblock_remove_redundant_nops satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/flowgraph.c:1061-1119"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_spec
    thm := some ``c_Python_flowgraph_c_basicblock_remove_redundant_nops_L1061_thm },
  { id := "c-wp-Python-flowgraph-c-remove-redundant-nops-and-pairs-L1135"
    pyFile := "Python/flowgraph.c"
    pyFns := ["remove_redundant_nops_and_pairs"]
    statement := "remove_redundant_nops_and_pairs satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/flowgraph.c:1135-1176"
    status := .proven
    prop := ``c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_spec
    thm := some ``c_Python_flowgraph_c_remove_redundant_nops_and_pairs_L1135_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-inline-small-or-no-lineno-blocks-L1231"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_inline_small_or_no_lineno_blocks"]
    statement := "basicblock_inline_small_or_no_lineno_blocks satisfies exact postconditions on 2 branch path(s)"
    source := "Python/flowgraph.c:1231-1262"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_spec
    thm := some ``c_Python_flowgraph_c_basicblock_inline_small_or_no_lineno_blocks_L1231_thm },
  { id := "c-wp-Python-flowgraph-c-jump-thread-L1284"
    pyFile := "Python/flowgraph.c"
    pyFns := ["jump_thread"]
    statement := "jump_thread satisfies exact postconditions on 1 branch path(s)"
    source := "Python/flowgraph.c:1284-1305"
    status := .proven
    prop := ``c_Python_flowgraph_c_jump_thread_L1284_spec
    thm := some ``c_Python_flowgraph_c_jump_thread_L1284_thm },
  { id := "c-wp-Python-flowgraph-c-get-const-value-L1317"
    pyFile := "Python/flowgraph.c"
    pyFns := ["get_const_value"]
    statement := "get_const_value satisfies exact postconditions on 2 branch path(s)"
    source := "Python/flowgraph.c:1317-1346"
    status := .proven
    prop := ``c_Python_flowgraph_c_get_const_value_L1317_spec
    thm := some ``c_Python_flowgraph_c_get_const_value_L1317_thm },
  { id := "c-wp-Python-flowgraph-c-maybe-instr-make-load-common-const-L1459"
    pyFile := "Python/flowgraph.c"
    pyFns := ["maybe_instr_make_load_common_const"]
    statement := "maybe_instr_make_load_common_const satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/flowgraph.c:1459-1492"
    status := .proven
    prop := ``c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_spec
    thm := some ``c_Python_flowgraph_c_maybe_instr_make_load_common_const_L1459_thm },
  { id := "c-wp-Python-flowgraph-c-instr-make-load-const-L1496"
    pyFile := "Python/flowgraph.c"
    pyFns := ["instr_make_load_const"]
    statement := "instr_make_load_const satisfies exact postconditions on 2 branch path(s)"
    source := "Python/flowgraph.c:1496-1520"
    status := .proven
    prop := ``c_Python_flowgraph_c_instr_make_load_const_L1496_spec
    thm := some ``c_Python_flowgraph_c_instr_make_load_const_L1496_thm },
  { id := "c-wp-Python-flowgraph-c-fold-tuple-of-constants-L1529"
    pyFile := "Python/flowgraph.c"
    pyFns := ["fold_tuple_of_constants"]
    statement := "fold_tuple_of_constants satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:1529-1568"
    status := .proven
    prop := ``c_Python_flowgraph_c_fold_tuple_of_constants_L1529_spec
    thm := some ``c_Python_flowgraph_c_fold_tuple_of_constants_L1529_thm },
  { id := "c-wp-Python-flowgraph-c-fold-constant-seq-into-load-const-L1590"
    pyFile := "Python/flowgraph.c"
    pyFns := ["fold_constant_seq_into_load_const"]
    statement := "fold_constant_seq_into_load_const satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/flowgraph.c:1590-1682"
    status := .proven
    prop := ``c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_spec
    thm := some ``c_Python_flowgraph_c_fold_constant_seq_into_load_const_L1590_thm },
  { id := "c-wp-Python-flowgraph-c-optimize-lists-and-sets-L1697"
    pyFile := "Python/flowgraph.c"
    pyFns := ["optimize_lists_and_sets"]
    statement := "optimize_lists_and_sets satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/flowgraph.c:1697-1767"
    status := .proven
    prop := ``c_Python_flowgraph_c_optimize_lists_and_sets_L1697_spec
    thm := some ``c_Python_flowgraph_c_optimize_lists_and_sets_L1697_thm }
]

end PyLean.CWP.CWave29al
