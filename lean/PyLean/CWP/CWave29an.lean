import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29an

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/getargs.c:2047-2125` (`parse_format`). -/
def c_Python_getargs_c_parse_format_L2047_fn (fuel : Nat) : CFunc :=
  { name := "parse_format"
    pyFile := "Python/getargs.c"
    lineStart := 2047
    lineEnd := 2125
    params := ["format", "total", "npos", "pfname", "pcustommsg", "pmin", "pmax"]
    body := (.seq (.callAssign "fname" "strchr" [(.var "format"), (.int 58)]) (.seq (.ifElse (.var "fname") (.seq (.assignLocal "fname" (.binop .add (.var "fname") (.int 1))) (.assignLocal "custommsg" (.int 0))) (.seq (.callAssign "custommsg" "strchr" [(.var "format"), (.int 59)]) (.ifElse (.var "custommsg") (.assignLocal "custommsg" (.binop .add (.var "custommsg") (.int 1))) .nop))) (.seq (.assignLocal "min" (.int 2147483647)) (.seq (.assignLocal "max" (.int 2147483647)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "total")) (.seq (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 124)) (.seq (.ifElse (.binop .ne (.var "min") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Invalid format string (| specified twice)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "max") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Invalid format string ($ before |)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "min" (.var "i")) (.assignLocal "format" (.binop .add (.var "format") (.int 1)))))) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 36)) (.seq (.ifElse (.binop .ne (.var "max") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Invalid format string ($ specified twice)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.var "i") (.var "npos")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Empty parameter name after $")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "max" (.var "i")) (.assignLocal "format" (.binop .add (.var "format") (.int 1)))))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 0)) (.binop .eq (.unop .deref (.var "format")) (.int 59))) (.binop .eq (.unop .deref (.var "format")) (.int 58))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "More keyword list entries (%d) than format specifiers (%d)"), (.var "total"), (.var "i")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "msg" "skipitem" [(.unop .addr (.var "format")), (.int 0), (.int 0)]) (.ifElse (.var "msg") (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "%s: '%s'"), (.var "msg"), (.var "format")])) (.ret (.unop .neg (.int 1)))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "min" "__cwp_Py_MIN" [(.var "min"), (.var "total")]) (.seq (.callAssign "max" "__cwp_Py_MIN" [(.var "max"), (.var "total")]) (.seq (.ifElse (.binop .and (.binop .and (.unop .not (.binop .or (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 0)) (.binop .eq (.unop .deref (.var "format")) (.int 59))) (.binop .eq (.unop .deref (.var "format")) (.int 58)))) (.binop .ne (.unop .deref (.var "format")) (.int 124))) (.binop .ne (.unop .deref (.var "format")) (.int 36))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "more argument specifiers than keyword list entries (remaining format:'%s')"), (.var "format")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "fname")) (.seq (.exprStmt (.var "custommsg")) (.seq (.exprStmt (.var "min")) (.seq (.exprStmt (.var "max")) (.ret (.int 0)))))))))))))) }

def c_Python_getargs_c_parse_format_L2047_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_format : CVal) (a_total : CVal) (a_npos : CVal) (a_pfname : CVal) (a_pcustommsg : CVal) (a_pmin : CVal) (a_pmax : CVal),
    (let s_1 := defaultCEnv "strchr" [a_format, (CVal.int 58)] h; ((s_1.1).truthy = true → ((evalBinOp .lt (CVal.int 0) a_total)).truthy = false → ((evalBinOp .and (evalBinOp .and (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_format) (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref a_format) (CVal.int 59))) (evalBinOp .eq (evalUnOp .deref a_format) (CVal.int 58)))) (evalBinOp .ne (evalUnOp .deref a_format) (CVal.int 124))) (evalBinOp .ne (evalUnOp .deref a_format) (CVal.int 36)))).truthy = false → (callCFuncRet (c_Python_getargs_c_parse_format_L2047_fn (fuel + 2)) [a_format, a_total, a_npos, a_pfname, a_pcustommsg, a_pmin, a_pmax] h = (CVal.int 0))))

theorem c_Python_getargs_c_parse_format_L2047_thm : c_Python_getargs_c_parse_format_L2047_spec := by unfold c_Python_getargs_c_parse_format_L2047_spec c_Python_getargs_c_parse_format_L2047_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2150-2224` (`_parser_init`). -/
def c_Python_getargs_c__parser_init_L2150_fn (fuel : Nat) : CFunc :=
  { name := "_parser_init"
    pyFile := "Python/getargs.c"
    lineStart := 2150
    lineEnd := 2224
    params := ["arg"]
    body := (.seq (.assignLocal "parser" (.var "arg")) (.seq (.assignLocal "keywords" (.field (.var "parser") "keywords")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "keywords") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .and (.binop .and (.binop .and (.binop .eq (.field (.var "parser") "pos") (.int 0)) (.binop .or (.binop .eq (.field (.var "parser") "format") (.int 0)) (.binop .eq (.field (.var "parser") "fname") (.int 0)))) (.binop .eq (.field (.var "parser") "custom_msg") (.int 0))) (.binop .eq (.field (.var "parser") "min") (.int 0))) (.binop .eq (.field (.var "parser") "max") (.int 0)))])) (.seq (.ifElse (.binop .lt (.call "scan_keywords" [(.var "keywords"), (.unop .addr (.var "len")), (.unop .addr (.var "pos"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "custommsg" (.int 0)) (.seq (.seq (.assignLocal "min" (.int 0)) (.assignLocal "max" (.int 0))) (.seq (.ifElse (.field (.var "parser") "format") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "parser") "fname") (.int 0))])) (.ifElse (.binop .lt (.call "parse_format" [(.field (.var "parser") "format"), (.var "len"), (.var "pos"), (.unop .addr (.var "fname")), (.unop .addr (.var "custommsg")), (.unop .addr (.var "min")), (.unop .addr (.var "max"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "parser") "fname") (.int 0))])) (.assignLocal "fname" (.field (.var "parser") "fname")))) (.seq (.assignLocal "kwtuple" (.field (.var "parser") "kwtuple")) (.seq (.ifElse (.binop .eq (.var "kwtuple") (.int 0)) (.seq (.assignLocal "save_tstate" (.int 0)) (.seq (.assignLocal "temp_tstate" (.int 0)) (.seq (.ifElse (.unop .not (.call "_Py_IsMainInterpreter" [(.call "PyInterpreterState_Get" [])])) (.seq (.callAssign "temp_tstate" "PyThreadState_New" [(.call "_PyInterpreterState_Main" [])]) (.seq (.ifElse (.binop .eq (.var "temp_tstate") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.callAssign "save_tstate" "PyThreadState_Swap" [(.var "temp_tstate")]))) .nop) (.seq (.callAssign "kwtuple" "new_kwtuple" [(.var "keywords"), (.var "len"), (.var "pos")]) (.seq (.ifElse (.binop .ne (.var "temp_tstate") (.int 0)) (.seq (.exprStmt (.call "PyThreadState_Clear" [(.var "temp_tstate")])) (.seq (.exprStmt (.call "PyThreadState_Swap" [(.var "save_tstate")])) (.exprStmt (.call "PyThreadState_Delete" [(.var "temp_tstate")])))) .nop) (.seq (.ifElse (.binop .eq (.var "kwtuple") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "owned" (.int 1)))))))) (.assignLocal "owned" (.int 0))) (.seq (.assignField (.var "parser") "pos" (.var "pos")) (.seq (.assignField (.var "parser") "fname" (.var "fname")) (.seq (.assignField (.var "parser") "custom_msg" (.var "custommsg")) (.seq (.assignField (.var "parser") "min" (.var "min")) (.seq (.assignField (.var "parser") "max" (.var "max")) (.seq (.assignField (.var "parser") "kwtuple" (.var "kwtuple")) (.seq (.assignField (.var "parser") "is_kwtuple_owned" (.var "owned")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "parser") "next") (.int 0))])) (.seq (.assignField (.var "parser") "next" (.call "_Py_atomic_load_ptr" [(.unop .addr (.field (.field (.var "_PyRuntime") "getargs") "static_parsers"))])) (.seq (.seq .nop (.whileLoop fuel (.unop .not (.call "_Py_atomic_compare_exchange_ptr" [(.unop .addr (.field (.field (.var "_PyRuntime") "getargs") "static_parsers")), (.unop .addr (.field (.var "parser") "next")), (.var "parser")])) .nop)) (.ret (.int 0)))))))))))))))))))))) }

def c_Python_getargs_c__parser_init_L2150_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_arg : Nat),
    (let s_1 := defaultCEnv "scan_keywords" [(h.fields o_arg "keywords"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c__parser_init_L2150_fn (fuel + 2)) [(CVal.ptr o_arg)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "scan_keywords" [(h.fields o_arg "keywords"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "parse_format" [(s_1.2.fields o_arg "format"), CVal.null, CVal.null, (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_arg "format")).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c__parser_init_L2150_fn (fuel + 2)) [(CVal.ptr o_arg)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_getargs_c__parser_init_L2150_thm : c_Python_getargs_c__parser_init_L2150_spec := by unfold c_Python_getargs_c__parser_init_L2150_spec c_Python_getargs_c__parser_init_L2150_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2280-2492` (`vgetargskeywordsfast_impl`). -/
def c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_fn (fuel : Nat) : CFunc :=
  { name := "vgetargskeywordsfast_impl"
    pyFile := "Python/getargs.c"
    lineStart := 2280
    lineEnd := 2492
    params := ["args", "nargs", "kwargs", "kwnames", "parser", "p_va", "flags"]
    body := (.seq (.assignLocal "kwstack" (.int 0)) (.seq (.assignField (.var "freelist") "entries" (.var "static_entries")) (.seq (.assignField (.var "freelist") "first_available" (.int 0)) (.seq (.assignField (.var "freelist") "entries_malloced" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.binop .eq (.var "kwnames") (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "p_va") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "parser") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2307)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwnames") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwnames")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2312)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "parser_init" [(.var "parser")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "kwtuple" (.field (.var "parser") "kwtuple")) (.seq (.assignLocal "pos" (.field (.var "parser") "pos")) (.seq (.assignLocal "len" (.binop .add (.var "pos") (.call "__cwp_PyTuple_GET_SIZE" [(.var "kwtuple")]))) (.seq (.ifElse (.binop .gt (.var "len") (.int 8)) (.seq (.assignField (.var "freelist") "entries" (.ite (.binop .gt (.var "len") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_freelistentry_t" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "len") (.opaque "sizeof_freelistentry_t" []))]))) (.seq (.ifElse (.binop .eq (.field (.var "freelist") "entries") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.assignField (.var "freelist") "entries_malloced" (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.callAssign "nkwargs" "__cwp_PyDict_GET_SIZE" [(.var "kwargs")]) (.ifElse (.binop .ne (.var "kwnames") (.int 0)) (.seq (.callAssign "nkwargs" "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.assignLocal "kwstack" (.binop .add (.var "args") (.var "nargs")))) (.assignLocal "nkwargs" (.int 0)))) (.seq (.ifElse (.binop .gt (.binop .add (.var "nargs") (.var "nkwargs")) (.var "len")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes at most %d %sargument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "len"), (.ite (.binop .eq (.var "nargs") (.int 0)) (.str "keyword ") (.str "")), (.ite (.binop .eq (.var "len") (.int 1)) (.str "") (.str "s"))])) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))]))) .nop) (.seq (.ifElse (.binop .lt (.field (.var "parser") "max") (.var "nargs")) (.seq (.ifElse (.binop .eq (.field (.var "parser") "max") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes no positional arguments"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()"))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes %s %d positional argument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.ite (.binop .lt (.field (.var "parser") "min") (.field (.var "parser") "max")) (.str "at most") (.str "exactly")), (.field (.var "parser") "max"), (.ite (.binop .eq (.field (.var "parser") "max") (.int 1)) (.str "") (.str "s"))]))) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))]))) .nop) (.seq (.assignLocal "format" (.field (.var "parser") "format")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .ne (.var "format") (.int 0)) (.binop .eq (.var "len") (.int 0)))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 124)) (.assignLocal "format" (.binop .add (.var "format") (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 36)) (.assignLocal "format" (.binop .add (.var "format") (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 0)) (.binop .eq (.unop .deref (.var "format")) (.int 59))) (.binop .eq (.unop .deref (.var "format")) (.int 58))))])) (.seq (.ifElse (.binop .lt (.var "i") (.var "nargs")) (.callAssign "current_arg" "__cwp_Py_NewRef" [(.index (.var "args") (.var "i"))]) (.ifElse (.binop .and (.var "nkwargs") (.binop .ge (.var "i") (.var "pos"))) (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "pos"))]) (.seq (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "kwargs"), (.var "keyword"), (.unop .addr (.var "current_arg"))]) (.int 0)) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))])) .nop) (.callAssign "current_arg" "find_keyword" [(.var "kwnames"), (.var "kwstack"), (.var "keyword")])) (.ifElse (.var "current_arg") (.assignLocal "nkwargs" (.binop .sub (.var "nkwargs") (.int 1))) .nop))) (.assignLocal "current_arg" (.int 0)))) (.seq (.ifElse (.var "current_arg") (.seq (.callAssign "msg" "convertitem" [(.var "current_arg"), (.unop .addr (.var "format")), (.var "p_va"), (.var "flags"), (.var "levels"), (.var "msgbuf"), (.opaque "sizeof_" [])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "current_arg")])) (.ifElse (.var "msg") (.seq (.exprStmt (.call "seterror" [(.binop .add (.var "i") (.int 1)), (.var "msg"), (.var "levels"), (.field (.var "parser") "fname"), (.field (.var "parser") "custom_msg")])) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))]))) .nop))) .nop) (.seq (.ifElse (.binop .lt (.var "i") (.field (.var "parser") "min")) (.seq (.ifElse (.binop .lt (.var "i") (.var "pos")) (.seq (.callAssign "min" "__cwp_Py_MIN" [(.var "pos"), (.field (.var "parser") "min")]) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes %s %d positional argument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.ite (.binop .lt (.var "min") (.field (.var "parser") "max")) (.str "at least") (.str "exactly")), (.var "min"), (.ite (.binop .eq (.var "min") (.int 1)) (.str "") (.str "s"))]))) (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "pos"))]) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s missing required argument '%U' (pos %zd)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "keyword"), (.binop .add (.var "i") (.int 1))])))) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))]))) .nop) (.seq (.ifElse (.unop .not (.var "nkwargs")) (.ret (.call "cleanreturn" [(.int 1), (.unop .addr (.var "freelist"))])) .nop) (.seq (.callAssign "msg" "skipitem" [(.unop .addr (.var "format")), (.var "p_va"), (.var "flags")]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "msg") (.int 0))])))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 0)) (.binop .eq (.unop .deref (.var "format")) (.int 59))) (.binop .eq (.unop .deref (.var "format")) (.int 58))) (.binop .eq (.unop .deref (.var "format")) (.int 124))) (.binop .eq (.unop .deref (.var "format")) (.int 36)))])) (.seq (.ifElse (.binop .gt (.var "nkwargs") (.int 0)) (.seq (.seq (.assignLocal "i" (.var "pos")) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "pos"))]) (.seq (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "kwargs"), (.var "keyword"), (.unop .addr (.var "current_arg"))]) (.int 0)) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))])) .nop) (.callAssign "current_arg" "find_keyword" [(.var "kwnames"), (.var "kwstack"), (.var "keyword")])) (.ifElse (.var "current_arg") (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "current_arg")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument for %.200s%s given by name ('%U') and position (%zd)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "keyword"), (.binop .add (.var "i") (.int 1))])) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))])))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "error_unexpected_keyword_arg" [(.var "kwargs"), (.var "kwnames"), (.var "kwtuple"), (.field (.var "parser") "fname")])) (.ret (.call "cleanreturn" [(.int 0), (.unop .addr (.var "freelist"))])))) .nop) (.ret (.call "cleanreturn" [(.int 1), (.unop .addr (.var "freelist"))])))))))))))))))))))))))) }

def c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_args : Nat) (a_nargs : CVal) (o_kwargs : Nat) (o_kwnames : Nat) (o_parser : Nat) (a_p_va : CVal) (a_flags : CVal),
    (((evalBinOp .eq (CVal.ptr o_parser) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, (CVal.ptr o_kwargs), (CVal.ptr o_kwnames), (CVal.ptr o_parser), a_p_va, a_flags] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [((setFieldVal (setFieldVal (setFieldVal h CVal.null "entries" CVal.null) CVal.null "first_available" (CVal.int 0)) CVal.null "entries_malloced" (CVal.int 0)).fields o_kwargs "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (setFieldVal (setFieldVal (setFieldVal h CVal.null "entries" CVal.null) CVal.null "first_available" (CVal.int 0)) CVal.null "entries_malloced" (CVal.int 0)); let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_kwnames "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .eq (CVal.ptr o_parser) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet (c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, (CVal.ptr o_kwargs), (CVal.ptr o_kwnames), (CVal.ptr o_parser), a_p_va, a_flags] h = (CVal.int 0))))

theorem c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_thm : c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_spec := by unfold c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_spec c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2519-2695` (`_PyArg_UnpackKeywords`). -/
def c_Python_getargs_c__PyArg_UnpackKeywords_L2519_fn (fuel : Nat) : CFunc :=
  { name := "_PyArg_UnpackKeywords"
    pyFile := "Python/getargs.c"
    lineStart := 2519
    lineEnd := 2695
    params := ["args", "nargs", "kwargs", "kwnames", "parser", "minpos", "maxpos", "minkw", "varpos", "buf"]
    body := (.seq (.assignLocal "reqlimit" (.ite (.var "minkw") (.binop .add (.var "maxpos") (.var "minkw")) (.var "minpos"))) (.seq (.assignLocal "kwstack" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.binop .eq (.var "kwnames") (.int 0)))])) (.seq (.ifElse (.binop .eq (.var "parser") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2536)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwnames") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwnames")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/getargs.c"), (.int 2541)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "args") (.int 0)) (.binop .eq (.var "nargs") (.int 0))) (.assignLocal "args" (.var "buf")) .nop) (.seq (.ifElse (.binop .lt (.call "parser_init" [(.var "parser")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "kwtuple" (.field (.var "parser") "kwtuple")) (.seq (.assignLocal "posonly" (.field (.var "parser") "pos")) (.seq (.callAssign "minposonly" "__cwp_Py_MIN" [(.var "posonly"), (.var "minpos")]) (.seq (.assignLocal "maxargs" (.binop .add (.var "posonly") (.call "__cwp_PyTuple_GET_SIZE" [(.var "kwtuple")]))) (.seq (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.callAssign "nkwargs" "__cwp_PyDict_GET_SIZE" [(.var "kwargs")]) (.ifElse (.binop .ne (.var "kwnames") (.int 0)) (.seq (.callAssign "nkwargs" "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.assignLocal "kwstack" (.binop .add (.var "args") (.var "nargs")))) (.assignLocal "nkwargs" (.int 0)))) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .eq (.var "nkwargs") (.int 0)) (.binop .eq (.var "minkw") (.int 0))) (.binop .le (.var "minpos") (.var "nargs"))) (.binop .or (.var "varpos") (.binop .le (.var "nargs") (.var "maxpos")))) (.ret (.var "args")) .nop) (.seq (.ifElse (.binop .and (.unop .not (.var "varpos")) (.binop .gt (.binop .add (.var "nargs") (.var "nkwargs")) (.var "maxargs"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes at most %d %sargument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "maxargs"), (.ite (.binop .eq (.var "nargs") (.int 0)) (.str "keyword ") (.str "")), (.ite (.binop .eq (.var "maxargs") (.int 1)) (.str "") (.str "s"))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.var "varpos")) (.binop .gt (.var "nargs") (.var "maxpos"))) (.seq (.ifElse (.binop .eq (.var "maxpos") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes no positional arguments"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()"))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes %s %d positional argument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.ite (.binop .lt (.var "minpos") (.var "maxpos")) (.str "at most") (.str "exactly")), (.var "maxpos"), (.ite (.binop .eq (.var "maxpos") (.int 1)) (.str "") (.str "s"))]))) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.var "nargs") (.var "minposonly")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s takes %s %d positional argument%s (%zd given)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.ite (.binop .or (.var "varpos") (.binop .lt (.var "minposonly") (.var "maxpos"))) (.str "at least") (.str "exactly")), (.var "minposonly"), (.ite (.binop .eq (.var "minposonly") (.int 1)) (.str "") (.str "s"))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "varpos") (.callAssign "nargs" "__cwp_Py_MIN" [(.var "maxpos"), (.var "nargs")]) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.assignIndex (.var "buf") (.var "i") (.index (.var "args") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.callAssign "i" "__cwp_Py_MAX" [(.var "nargs"), (.var "posonly")]) (.whileLoop fuel (.binop .lt (.var "i") (.var "maxargs")) (.seq (.seq (.ifElse (.var "nkwargs") (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "posonly"))]) (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "kwargs"), (.var "keyword"), (.unop .addr (.var "current_arg"))]) (.int 0)) (.ret (.int 0)) .nop) (.callAssign "current_arg" "find_keyword" [(.var "kwnames"), (.var "kwstack"), (.var "keyword")]))) (.ifElse (.binop .ge (.var "i") (.var "reqlimit")) .nop (.assignLocal "current_arg" (.int 0)))) (.seq (.assignIndex (.var "buf") (.var "i") (.var "current_arg")) (.ifElse (.var "current_arg") (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "current_arg")])) (.assignLocal "nkwargs" (.binop .sub (.var "nkwargs") (.int 1)))) (.ifElse (.binop .or (.binop .lt (.var "i") (.var "minpos")) (.binop .and (.binop .le (.var "maxpos") (.var "i")) (.binop .lt (.var "i") (.var "reqlimit")))) (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "posonly"))]) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s%s missing required argument '%U' (pos %d)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "keyword"), (.binop .add (.var "i") (.int 1))])) (.ret (.int 0)))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .gt (.var "nkwargs") (.int 0)) (.seq (.seq (.assignLocal "i" (.var "posonly")) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.seq (.callAssign "keyword" "__cwp_PyTuple_GET_ITEM" [(.var "kwtuple"), (.binop .sub (.var "i") (.var "posonly"))]) (.seq (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "kwargs"), (.var "keyword"), (.unop .addr (.var "current_arg"))]) (.int 0)) (.ret (.int 0)) .nop) (.callAssign "current_arg" "find_keyword" [(.var "kwnames"), (.var "kwstack"), (.var "keyword")])) (.ifElse (.var "current_arg") (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "current_arg")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument for %.200s%s given by name ('%U') and position (%d)"), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "function") (.field (.var "parser") "fname")), (.ite (.binop .eq (.field (.var "parser") "fname") (.int 0)) (.str "") (.str "()")), (.var "keyword"), (.binop .add (.var "i") (.int 1))])) (.ret (.int 0)))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "error_unexpected_keyword_arg" [(.var "kwargs"), (.var "kwnames"), (.var "kwtuple"), (.field (.var "parser") "fname")])) (.ret (.int 0)))) .nop) (.ret (.var "buf"))))))))))))))))))))))) }

def c_Python_getargs_c__PyArg_UnpackKeywords_L2519_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_args : Nat) (a_nargs : CVal) (o_kwargs : Nat) (o_kwnames : Nat) (o_parser : Nat) (a_minpos : CVal) (a_maxpos : CVal) (a_minkw : CVal) (a_varpos : CVal) (o_buf : Nat),
    (((evalBinOp .eq (CVal.ptr o_parser) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c__PyArg_UnpackKeywords_L2519_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, (CVal.ptr o_kwargs), (CVal.ptr o_kwnames), (CVal.ptr o_parser), a_minpos, a_maxpos, a_minkw, a_varpos, (CVal.ptr o_buf)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [((if (a_minkw).truthy then ((evalBinOp .add a_maxpos a_minkw), h) else (a_minpos, h)).2.fields o_kwargs "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (if (a_minkw).truthy then ((evalBinOp .add a_maxpos a_minkw), h) else (a_minpos, h)).2; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_kwnames "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .eq (CVal.ptr o_parser) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet (c_Python_getargs_c__PyArg_UnpackKeywords_L2519_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, (CVal.ptr o_kwargs), (CVal.ptr o_kwnames), (CVal.ptr o_parser), a_minpos, a_maxpos, a_minkw, a_varpos, (CVal.ptr o_buf)] h = (CVal.int 0))))

theorem c_Python_getargs_c__PyArg_UnpackKeywords_L2519_thm : c_Python_getargs_c__PyArg_UnpackKeywords_L2519_spec := by unfold c_Python_getargs_c__PyArg_UnpackKeywords_L2519_spec c_Python_getargs_c__PyArg_UnpackKeywords_L2519_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2698-2830` (`skipitem`). -/
def c_Python_getargs_c_skipitem_L2698_fn (fuel : Nat) : CFunc :=
  { name := "skipitem"
    pyFile := "Python/getargs.c"
    lineStart := 2698
    lineEnd := 2830
    params := ["p_format", "p_va", "flags"]
    body := (.seq (.assignLocal "format" (.unop .deref (.var "p_format"))) (.seq (.assignLocal "c" (.unop .deref (.binop .add (.var "format") (.int 1)))) (.seq (.switch (.var "c") [(98, .nop), (101, (.seq (.ifElse (.binop .ne (.var "p_va") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 115)) (.binop .eq (.unop .deref (.var "format")) (.int 116)))) .nop .nop) (.assignLocal "format" (.binop .add (.var "format") (.int 1)))))), (115, .nop), (79, (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 33)) (.seq (.assignLocal "format" (.binop .add (.var "format") (.int 1))) (.ifElse (.binop .ne (.var "p_va") (.int 0)) .nop .nop)) (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 38)) (.seq (.ifElse (.binop .ne (.var "p_va") (.int 0)) .nop .nop) (.assignLocal "format" (.binop .add (.var "format") (.int 1)))) (.ifElse (.binop .ne (.var "p_va") (.int 0)) .nop .nop)))), (40, (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.ifElse (.binop .eq (.unop .deref (.var "format")) (.int 41)) .nop .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.unop .deref (.var "format")) (.int 0)) (.binop .eq (.unop .deref (.var "format")) (.int 59))) (.binop .eq (.unop .deref (.var "format")) (.int 58))) (.ret (.str "Unmatched left paren in format string")) .nop) (.seq (.callAssign "msg" "skipitem" [(.unop .addr (.var "format")), (.var "p_va"), (.var "flags")]) (.ifElse (.var "msg") (.ret (.var "msg")) .nop)))))) (.assignLocal "format" (.binop .add (.var "format") (.int 1))))), (41, (.ret (.str "Unmatched right paren in format string")))] (.ret (.str "impossible<bad format char>"))) (.seq (.exprStmt (.var "format")) (.ret (.int 0)))))) }

def c_Python_getargs_c_skipitem_L2698_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_p_format : CVal) (a_p_va : CVal) (a_flags : CVal),
    ((evalUnOp .deref (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))) = CVal.int 98 → (callCFuncRet (c_Python_getargs_c_skipitem_L2698_fn (fuel + 2)) [a_p_format, a_p_va, a_flags] h = (CVal.int 0))) ∧
    ((evalUnOp .deref (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))) = CVal.int 115 → (callCFuncRet (c_Python_getargs_c_skipitem_L2698_fn (fuel + 2)) [a_p_format, a_p_va, a_flags] h = (CVal.int 0))) ∧
    ((evalUnOp .deref (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))) = CVal.int 79 → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 33))).truthy = true → ((evalBinOp .ne a_p_va (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_getargs_c_skipitem_L2698_fn (fuel + 2)) [a_p_format, a_p_va, a_flags] h = (CVal.int 0)))

theorem c_Python_getargs_c_skipitem_L2698_thm : c_Python_getargs_c_skipitem_L2698_spec := by unfold c_Python_getargs_c_skipitem_L2698_spec c_Python_getargs_c_skipitem_L2698_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:586-641` (`hamt_node_new_bitmap_or_collision`). -/
def c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_fn : CFunc :=
  { name := "hamt_node_new_bitmap_or_collision"
    pyFile := "Python/hamt.c"
    lineStart := 586
    lineEnd := 641
    params := ["shift", "key1", "val1", "key2_hash", "key2", "val2"]
    body := (.seq (.callAssign "key1_hash" "hamt_hash" [(.var "key1")]) (.seq (.ifElse (.binop .eq (.var "key1_hash") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "key1_hash") (.var "key2_hash")) (.seq (.callAssign "n" "hamt_node_collision_new" [(.var "key1_hash"), (.int 4)]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignIndex (.field (.var "n") "c_array") (.int 0) (.call "__cwp_Py_NewRef" [(.var "key1")])) (.seq (.assignIndex (.field (.var "n") "c_array") (.int 1) (.call "__cwp_Py_NewRef" [(.var "val1")])) (.seq (.assignIndex (.field (.var "n") "c_array") (.int 2) (.call "__cwp_Py_NewRef" [(.var "key2")])) (.seq (.assignIndex (.field (.var "n") "c_array") (.int 3) (.call "__cwp_Py_NewRef" [(.var "val2")])) (.ret (.var "n")))))))) (.seq (.assignLocal "added_leaf" (.int 0)) (.seq (.callAssign "n" "hamt_node_bitmap_new" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "n2" "hamt_node_assoc" [(.var "n"), (.var "shift"), (.var "key1_hash"), (.var "key1"), (.var "val1"), (.unop .addr (.var "added_leaf"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "n")])) (.seq (.ifElse (.binop .eq (.var "n2") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "n" "hamt_node_assoc" [(.var "n2"), (.var "shift"), (.var "key2_hash"), (.var "key2"), (.var "val2"), (.unop .addr (.var "added_leaf"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "n2")])) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "n")))))))))))))) }

def c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_spec : Prop :=
  ∀ (h : CHeap) (a_shift : CVal) (o_key1 : Nat) (o_val1 : Nat) (a_key2_hash : CVal) (o_key2 : Nat) (o_val2 : Nat),
    (let s_1 := defaultCEnv "hamt_hash" [(CVal.ptr o_key1)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_fn [a_shift, (CVal.ptr o_key1), (CVal.ptr o_val1), a_key2_hash, (CVal.ptr o_key2), (CVal.ptr o_val2)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [(CVal.ptr o_key1)] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_1.1 a_key2_hash)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_fn [a_shift, (CVal.ptr o_key1), (CVal.ptr o_val1), a_key2_hash, (CVal.ptr o_key2), (CVal.ptr o_val2)] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_thm : c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_spec := by unfold c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_spec c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:905-1041` (`hamt_node_bitmap_without`). -/
def c_Python_hamt_c_hamt_node_bitmap_without_L905_fn : CFunc :=
  { name := "hamt_node_bitmap_without"
    pyFile := "Python/hamt.c"
    lineStart := 905
    lineEnd := 1041
    params := ["self", "shift", "hash", "key", "new_node"]
    body := (.seq (.callAssign "bit" "hamt_bitpos" [(.var "hash"), (.var "shift")]) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "self") "b_bitmap") (.var "bit")) (.int 0)) (.ret (.int 1)) .nop) (.seq (.callAssign "idx" "hamt_bitindex" [(.field (.var "self") "b_bitmap"), (.var "bit")]) (.seq (.assignLocal "key_idx" (.binop .mul (.int 2) (.var "idx"))) (.seq (.assignLocal "val_idx" (.binop .add (.var "key_idx") (.int 1))) (.seq (.assignLocal "key_or_null" (.index (.field (.var "self") "b_array") (.var "key_idx"))) (.seq (.assignLocal "val_or_node" (.index (.field (.var "self") "b_array") (.var "val_idx"))) (.ifElse (.binop .eq (.var "key_or_null") (.int 0)) (.seq (.assignLocal "sub_node" (.int 0)) (.seq (.callAssign "res" "hamt_node_without" [(.var "val_or_node"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.unop .addr (.var "sub_node"))]) (.switch (.var "res") [(2, (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))), (3, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "sub_node") (.int 0))])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub_node"), (.unop .addr (.var "_PyHamt_BitmapNode_Type"))]) (.seq (.assignLocal "sub_tree" (.var "sub_node")) (.ifElse (.binop .and (.binop .eq (.call "hamt_node_bitmap_count" [(.var "sub_tree")]) (.int 1)) (.binop .ne (.index (.field (.var "sub_tree") "b_array") (.int 0)) (.int 0))) (.seq (.callAssign "clone" "hamt_node_bitmap_clone" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "clone") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sub_node")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "key" (.index (.field (.var "sub_tree") "b_array") (.int 0))) (.seq (.assignLocal "val" (.index (.field (.var "sub_tree") "b_array") (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.index (.field (.var "clone") "b_array") (.var "key_idx"))), (.call "__cwp_Py_NewRef" [(.var "key")])])) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.index (.field (.var "clone") "b_array") (.var "val_idx"))), (.call "__cwp_Py_NewRef" [(.var "val")])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sub_tree")])) (.seq (.exprStmt (.var "clone")) (.ret (.int 3)))))))))) .nop)) .nop) (.seq (.callAssign "clone" "hamt_node_bitmap_clone" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "clone") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sub_node")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.index (.field (.var "clone") "b_array") (.var "val_idx"))), (.var "sub_node")])) (.seq (.exprStmt (.var "clone")) (.ret (.int 3))))))))), (0, (.ret (.var "res")))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) (.seq (.callAssign "cmp" "PyObject_RichCompareBool" [(.var "key_or_null"), (.var "key"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .eq (.call "hamt_node_bitmap_count" [(.var "self")]) (.int 1)) (.ret (.int 2)) .nop) (.seq (.exprStmt (.call "hamt_node_bitmap_clone_without" [(.var "self"), (.var "bit")])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "new_node")) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 3)))))))))))))))) }

def c_Python_hamt_c_hamt_node_bitmap_without_L905_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (o_key : Nat) (a_new_node : CVal),
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_without_L905_fn [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), a_new_node] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_bitindex" [(s_1.2.fields o_self "b_bitmap"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [(indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul (CVal.int 2) s_2.1)), (CVal.ptr o_key), (CVal.int 2)] s_2.2; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul (CVal.int 2) s_2.1)) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_without_L905_fn [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), a_new_node] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_bitmap_without_L905_thm : c_Python_hamt_c_hamt_node_bitmap_without_L905_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_without_L905_spec c_Python_hamt_c_hamt_node_bitmap_without_L905_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1272-1373` (`hamt_node_collision_assoc`). -/
def c_Python_hamt_c_hamt_node_collision_assoc_L1272_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_collision_assoc"
    pyFile := "Python/hamt.c"
    lineStart := 1272
    lineEnd := 1373
    params := ["self", "shift", "hash", "key", "val", "added_leaf"]
    body := (.ifElse (.binop .eq (.var "hash") (.field (.var "self") "c_hash")) (.seq (.assignLocal "key_idx" (.unop .neg (.int 1))) (.seq (.callAssign "found" "hamt_node_collision_find_index" [(.var "self"), (.var "key"), (.unop .addr (.var "key_idx"))]) (.switch (.var "found") [(0, (.ret (.int 0))), (1, (.seq (.callAssign "new_node" "hamt_node_collision_new" [(.field (.var "self") "c_hash"), (.binop .add (.call "__cwp_Py_SIZE" [(.var "self")]) (.int 2))]) (.seq (.ifElse (.binop .eq (.var "new_node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "self")])) (.seq (.assignIndex (.field (.var "new_node") "c_array") (.var "i") (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignIndex (.field (.var "new_node") "c_array") (.var "i") (.call "__cwp_Py_NewRef" [(.var "key")])) (.seq (.assignIndex (.field (.var "new_node") "c_array") (.binop .add (.var "i") (.int 1)) (.call "__cwp_Py_NewRef" [(.var "val")])) (.seq (.exprStmt (.int 1)) (.ret (.var "new_node"))))))))), (2, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "key_idx") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "key_idx") (.call "__cwp_Py_SIZE" [(.var "self")]))])) (.seq (.assignLocal "val_idx" (.binop .add (.var "key_idx") (.int 1))) (.seq (.ifElse (.binop .eq (.index (.field (.var "self") "c_array") (.var "val_idx")) (.var "val")) (.ret (.call "__cwp_Py_NewRef" [(.var "self")])) .nop) (.seq (.callAssign "new_node" "hamt_node_collision_new" [(.field (.var "self") "c_hash"), (.call "__cwp_Py_SIZE" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "new_node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "self")])) (.seq (.assignIndex (.field (.var "new_node") "c_array") (.var "i") (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.index (.field (.var "new_node") "c_array") (.var "val_idx"))), (.call "__cwp_Py_NewRef" [(.var "val")])])) (.ret (.var "new_node")))))))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) (.seq (.callAssign "new_node" "hamt_node_bitmap_new" [(.int 2)]) (.seq (.ifElse (.binop .eq (.var "new_node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "new_node") "b_bitmap" (.call "hamt_bitpos" [(.field (.var "self") "c_hash"), (.var "shift")])) (.seq (.assignIndex (.field (.var "new_node") "b_array") (.int 1) (.call "__cwp_Py_NewRef" [(.var "self")])) (.seq (.callAssign "assoc_res" "hamt_node_bitmap_assoc" [(.var "new_node"), (.var "shift"), (.var "hash"), (.var "key"), (.var "val"), (.var "added_leaf")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_node")])) (.ret (.var "assoc_res"))))))))) }

def c_Python_hamt_c_hamt_node_collision_assoc_L1272_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (o_key : Nat) (o_val : Nat) (a_added_leaf : CVal),
    (let s_1 := defaultCEnv "hamt_node_bitmap_new" [(CVal.int 2)] h; (((evalBinOp .eq a_hash (h.fields o_self "c_hash"))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_assoc_L1272_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), (CVal.ptr o_val), a_added_leaf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_node_collision_find_index" [(CVal.ptr o_self), (CVal.ptr o_key), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalBinOp .eq a_hash (h.fields o_self "c_hash"))).truthy = true → s_1.1 = CVal.int 0 → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_assoc_L1272_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), (CVal.ptr o_val), a_added_leaf] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_collision_assoc_L1272_thm : c_Python_hamt_c_hamt_node_collision_assoc_L1272_spec := by unfold c_Python_hamt_c_hamt_node_collision_assoc_L1272_spec c_Python_hamt_c_hamt_node_collision_assoc_L1272_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1382-1467` (`hamt_node_collision_without`). -/
def c_Python_hamt_c_hamt_node_collision_without_L1382_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_collision_without"
    pyFile := "Python/hamt.c"
    lineStart := 1382
    lineEnd := 1467
    params := ["self", "shift", "hash", "key", "new_node"]
    body := (.seq (.ifElse (.binop .ne (.var "hash") (.field (.var "self") "c_hash")) (.ret (.int 1)) .nop) (.seq (.assignLocal "key_idx" (.unop .neg (.int 1))) (.seq (.callAssign "found" "hamt_node_collision_find_index" [(.var "self"), (.var "key"), (.unop .addr (.var "key_idx"))]) (.switch (.var "found") [(0, (.ret (.int 0))), (1, (.ret (.int 1))), (2, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "key_idx") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "key_idx") (.call "__cwp_Py_SIZE" [(.var "self")]))])) (.seq (.assignLocal "new_count" (.binop .sub (.call "hamt_node_collision_count" [(.var "self")]) (.int 1))) (.seq (.ifElse (.binop .eq (.var "new_count") (.int 0)) (.ret (.int 2)) .nop) (.seq (.ifElse (.binop .eq (.var "new_count") (.int 1)) (.seq (.callAssign "node" "hamt_node_bitmap_new" [(.int 2)]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "key_idx") (.int 0)) (.seq (.assignIndex (.field (.var "node") "b_array") (.int 0) (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.int 2))])) (.assignIndex (.field (.var "node") "b_array") (.int 1) (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.int 3))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "key_idx") (.int 2))])) (.seq (.assignIndex (.field (.var "node") "b_array") (.int 0) (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.int 0))])) (.assignIndex (.field (.var "node") "b_array") (.int 1) (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.int 1))]))))) (.seq (.assignField (.var "node") "b_bitmap" (.call "hamt_bitpos" [(.var "hash"), (.var "shift")])) (.seq (.exprStmt (.var "node")) (.ret (.int 3))))))) .nop) (.seq (.callAssign "new" "hamt_node_collision_new" [(.field (.var "self") "c_hash"), (.binop .sub (.call "__cwp_Py_SIZE" [(.var "self")]) (.int 2))]) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "key_idx")) (.seq (.assignIndex (.field (.var "new") "c_array") (.var "i") (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.binop .add (.var "key_idx") (.int 2))) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "self")])) (.seq (.assignIndex (.field (.var "new") "c_array") (.binop .sub (.var "i") (.int 2)) (.call "__cwp_Py_NewRef" [(.index (.field (.var "self") "c_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.var "new")) (.ret (.int 3)))))))))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))))) }

def c_Python_hamt_c_hamt_node_collision_without_L1382_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (a_key : CVal) (a_new_node : CVal),
    (((evalBinOp .ne a_hash (h.fields o_self "c_hash"))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_without_L1382_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, a_key, a_new_node] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "hamt_node_collision_find_index" [(CVal.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalBinOp .ne a_hash (h.fields o_self "c_hash"))).truthy = false → s_1.1 = CVal.int 0 → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_without_L1382_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, a_key, a_new_node] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_node_collision_find_index" [(CVal.ptr o_self), a_key, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalBinOp .ne a_hash (h.fields o_self "c_hash"))).truthy = false → s_1.1 = CVal.int 1 → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_without_L1382_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, a_key, a_new_node] h = (CVal.int 1))))

theorem c_Python_hamt_c_hamt_node_collision_without_L1382_thm : c_Python_hamt_c_hamt_node_collision_without_L1382_spec := by unfold c_Python_hamt_c_hamt_node_collision_without_L1382_spec c_Python_hamt_c_hamt_node_collision_without_L1382_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1564-1582` (`hamt_node_array_new`). -/
def c_Python_hamt_c_hamt_node_array_new_L1564_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_array_new"
    pyFile := "Python/hamt.c"
    lineStart := 1564
    lineEnd := 1582
    params := ["count"]
    body := (.seq (.callAssign "node" "_PyObject_GC_New" [(.unop .addr (.var "_PyHamt_ArrayNode_Type"))]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.assignIndex (.field (.var "node") "a_array") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "node") "a_count" (.var "count")) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/hamt.c"), (.int 1580), (.var "node")])) (.ret (.var "node"))))))) }

def c_Python_hamt_c_hamt_node_array_new_L1564_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_count : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_array_new_L1564_fn (fuel + 2)) [a_count] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_array_new_L1564_thm : c_Python_hamt_c_hamt_node_array_new_L1564_spec := by unfold c_Python_hamt_c_hamt_node_array_new_L1564_spec c_Python_hamt_c_hamt_node_array_new_L1564_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1585-1605` (`hamt_node_array_clone`). -/
def c_Python_hamt_c_hamt_node_array_clone_L1585_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_array_clone"
    pyFile := "Python/hamt.c"
    lineStart := 1585
    lineEnd := 1605
    params := ["node"]
    body := (.seq (.callAssign "clone" "hamt_node_array_new" [(.field (.var "node") "a_count")]) (.seq (.ifElse (.binop .eq (.var "clone") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.assignIndex (.field (.var "clone") "a_array") (.var "i") (.call "__cwp_Py_XNewRef" [(.index (.field (.var "node") "a_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "clone"))))) }

def c_Python_hamt_c_hamt_node_array_clone_L1585_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_node : Nat),
    (let s_1 := defaultCEnv "hamt_node_array_new" [(h.fields o_node "a_count")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_array_clone_L1585_fn (fuel + 2)) [(CVal.ptr o_node)] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_array_clone_L1585_thm : c_Python_hamt_c_hamt_node_array_clone_L1585_spec := by unfold c_Python_hamt_c_hamt_node_array_clone_L1585_spec c_Python_hamt_c_hamt_node_array_clone_L1585_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1608-1688` (`hamt_node_array_assoc`). -/
def c_Python_hamt_c_hamt_node_array_assoc_L1608_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_array_assoc"
    pyFile := "Python/hamt.c"
    lineStart := 1608
    lineEnd := 1688
    params := ["self", "shift", "hash", "key", "val", "added_leaf"]
    body := (.seq (.callAssign "idx" "hamt_mask" [(.var "hash"), (.var "shift")]) (.seq (.assignLocal "node" (.index (.field (.var "self") "a_array") (.var "idx"))) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.seq (.assignLocal "empty" (.int 0)) (.seq (.callAssign "empty" "hamt_node_bitmap_new" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "empty") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "child_node" "hamt_node_bitmap_assoc" [(.var "empty"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.var "val"), (.var "added_leaf")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "empty")])) (.seq (.ifElse (.binop .eq (.var "child_node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "new_node" "hamt_node_array_new" [(.binop .add (.field (.var "self") "a_count") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "new_node") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child_node")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.assignIndex (.field (.var "new_node") "a_array") (.var "i") (.call "__cwp_Py_XNewRef" [(.index (.field (.var "self") "a_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.field (.var "new_node") "a_array") (.var "idx")) (.int 0))])) (.assignIndex (.field (.var "new_node") "a_array") (.var "idx") (.var "child_node")))))))))))) (.seq (.callAssign "child_node" "hamt_node_assoc" [(.var "node"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.var "val"), (.var "added_leaf")]) (.seq (.ifElse (.binop .eq (.var "child_node") (.int 0)) (.ret (.int 0)) (.ifElse (.binop .eq (.var "child_node") (.var "self")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child_node")])) (.ret (.var "self"))) .nop)) (.seq (.callAssign "new_node" "hamt_node_array_clone" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "new_node") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child_node")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.index (.field (.var "new_node") "a_array") (.var "idx"))), (.var "child_node")]))))))) (.ret (.var "new_node"))))) }

def c_Python_hamt_c_hamt_node_array_assoc_L1608_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (a_key : CVal) (a_val : CVal) (a_added_leaf : CVal),
    (let s_1 := defaultCEnv "hamt_mask" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(CVal.int 0)] s_1.2; (((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_array_assoc_L1608_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val, a_added_leaf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_mask" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_node_assoc" [(indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1), (evalBinOp .add a_shift (CVal.int 5)), a_hash, a_key, a_val, a_added_leaf] s_1.2; (((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_array_assoc_L1608_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val, a_added_leaf] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_node_array_assoc_L1608_thm : c_Python_hamt_c_hamt_node_array_assoc_L1608_spec := by unfold c_Python_hamt_c_hamt_node_array_assoc_L1608_spec c_Python_hamt_c_hamt_node_array_assoc_L1608_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1691-1842` (`hamt_node_array_without`). -/
def c_Python_hamt_c_hamt_node_array_without_L1691_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_array_without"
    pyFile := "Python/hamt.c"
    lineStart := 1691
    lineEnd := 1842
    params := ["self", "shift", "hash", "key", "new_node"]
    body := (.seq (.callAssign "idx" "hamt_mask" [(.var "hash"), (.var "shift")]) (.seq (.assignLocal "node" (.index (.field (.var "self") "a_array") (.var "idx"))) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 1)) .nop) (.seq (.assignLocal "sub_node" (.int 0)) (.seq (.callAssign "res" "hamt_node_without" [(.var "node"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.unop .addr (.var "sub_node"))]) (.switch (.var "res") [(1, (.ret (.var "res"))), (3, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "sub_node") (.int 0))])) (.seq (.callAssign "clone" "hamt_node_array_clone" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "clone") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sub_node")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.index (.field (.var "clone") "a_array") (.var "idx"))), (.var "sub_node")])) (.seq (.exprStmt (.var "clone")) (.ret (.int 3)))))))), (2, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "sub_node") (.int 0))])) (.seq (.assignLocal "new_count" (.binop .sub (.field (.var "self") "a_count") (.int 1))) (.seq (.ifElse (.binop .eq (.var "new_count") (.int 0)) (.ret (.int 2)) .nop) (.seq (.ifElse (.binop .ge (.var "new_count") (.int 16)) (.seq (.callAssign "new" "hamt_node_array_clone" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "new") "a_count" (.var "new_count")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.index (.field (.var "new") "a_array") (.var "idx")))])) (.seq (.exprStmt (.var "new")) (.ret (.int 3))))))) .nop) (.seq (.assignLocal "bitmap_size" (.binop .mul (.var "new_count") (.int 2))) (.seq (.assignLocal "bitmap" (.int 0)) (.seq (.callAssign "new" "hamt_node_bitmap_new" [(.var "bitmap_size")]) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "new_i" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.seq (.ifElse (.binop .eq (.var "i") (.var "idx")) .nop .nop) (.seq (.assignLocal "node" (.index (.field (.var "self") "a_array") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) .nop .nop) (.seq (.assignLocal "bitmap" (.binop .bor (.var "bitmap") (.binop .shl (.int 1) (.var "i")))) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "node"), (.unop .addr (.var "_PyHamt_BitmapNode_Type"))]) (.seq (.assignLocal "child" (.var "node")) (.ifElse (.binop .and (.binop .eq (.call "hamt_node_bitmap_count" [(.var "child")]) (.int 1)) (.binop .ne (.index (.field (.var "child") "b_array") (.int 0)) (.int 0))) (.seq (.assignLocal "key" (.index (.field (.var "child") "b_array") (.int 0))) (.seq (.assignLocal "val" (.index (.field (.var "child") "b_array") (.int 1))) (.seq (.assignIndex (.field (.var "new") "b_array") (.var "new_i") (.call "__cwp_Py_NewRef" [(.var "key")])) (.assignIndex (.field (.var "new") "b_array") (.binop .add (.var "new_i") (.int 1)) (.call "__cwp_Py_NewRef" [(.var "val")]))))) (.seq (.assignIndex (.field (.var "new") "b_array") (.var "new_i") (.int 0)) (.assignIndex (.field (.var "new") "b_array") (.binop .add (.var "new_i") (.int 1)) (.call "__cwp_Py_NewRef" [(.var "node")]))))) (.seq (.assignIndex (.field (.var "new") "b_array") (.var "new_i") (.int 0)) (.assignIndex (.field (.var "new") "b_array") (.binop .add (.var "new_i") (.int 1)) (.call "__cwp_Py_NewRef" [(.var "node")])))) (.assignLocal "new_i" (.binop .add (.var "new_i") (.int 2)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "new") "b_bitmap" (.var "bitmap")) (.seq (.exprStmt (.var "new")) (.ret (.int 3)))))))))))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))))))) }

def c_Python_hamt_c_hamt_node_array_without_L1691_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (o_key : Nat) (a_new_node : CVal),
    (let s_1 := defaultCEnv "hamt_mask" [a_hash, a_shift] h; (((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_array_without_L1691_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), a_new_node] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "hamt_mask" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_node_without" [(indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1), (evalBinOp .add a_shift (CVal.int 5)), a_hash, (CVal.ptr o_key), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_self "a_array") s_1.1) (CVal.int 0))).truthy = false → s_2.1 = CVal.int 1 → (callCFuncRet (c_Python_hamt_c_hamt_node_array_without_L1691_fn (fuel + 2)) [(CVal.ptr o_self), a_shift, a_hash, (CVal.ptr o_key), a_new_node] h = s_2.1)))

theorem c_Python_hamt_c_hamt_node_array_without_L1691_thm : c_Python_hamt_c_hamt_node_array_without_L1691_spec := by unfold c_Python_hamt_c_hamt_node_array_without_L1691_spec c_Python_hamt_c_hamt_node_array_without_L1691_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:2084-2118` (`hamt_iterator_bitmap_next`). -/
def c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_fn : CFunc :=
  { name := "hamt_iterator_bitmap_next"
    pyFile := "Python/hamt.c"
    lineStart := 2084
    lineEnd := 2118
    params := ["iter", "key", "val"]
    body := (.seq (.assignLocal "level" (.field (.var "iter") "i_level")) (.seq (.assignLocal "node" (.index (.field (.var "iter") "i_nodes") (.var "level"))) (.seq (.assignLocal "pos" (.index (.field (.var "iter") "i_pos") (.var "level"))) (.seq (.ifElse (.binop .ge (.binop .add (.var "pos") (.int 1)) (.call "__cwp_Py_SIZE" [(.var "node")])) (.seq (.assignField (.var "iter") "i_level" (.binop .sub (.field (.var "iter") "i_level") (.int 1))) (.ret (.call "hamt_iterator_next" [(.var "iter"), (.var "key"), (.var "val")]))) .nop) (.seq (.ifElse (.binop .eq (.index (.field (.var "node") "b_array") (.var "pos")) (.int 0)) (.seq (.assignIndex (.field (.var "iter") "i_pos") (.var "level") (.binop .add (.var "pos") (.int 2))) (.seq (.assignLocal "next_level" (.binop .add (.var "level") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "next_level") (.int 8))])) (.seq (.assignField (.var "iter") "i_level" (.var "next_level")) (.seq (.assignIndex (.field (.var "iter") "i_pos") (.var "next_level") (.int 0)) (.seq (.assignIndex (.field (.var "iter") "i_nodes") (.var "next_level") (.index (.field (.var "node") "b_array") (.binop .add (.var "pos") (.int 1)))) (.ret (.call "hamt_iterator_next" [(.var "iter"), (.var "key"), (.var "val")])))))))) .nop) (.seq (.exprStmt (.index (.field (.var "node") "b_array") (.var "pos"))) (.seq (.exprStmt (.index (.field (.var "node") "b_array") (.binop .add (.var "pos") (.int 1)))) (.seq (.assignIndex (.field (.var "iter") "i_pos") (.var "level") (.binop .add (.var "pos") (.int 2))) (.ret (.int 0)))))))))) }

def c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_spec : Prop :=
  ∀ (h : CHeap) (o_iter : Nat) (a_key : CVal) (a_val : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level"))] h; (((evalBinOp .ge (evalBinOp .add (indexVal h (h.fields o_iter "i_pos") (h.fields o_iter "i_level")) (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (indexVal s_1.2 (fieldVal s_1.2 (indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")) "b_array") (indexVal h (h.fields o_iter "i_pos") (h.fields o_iter "i_level"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_fn [(CVal.ptr o_iter), a_key, a_val] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_thm : c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_spec := by unfold c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_spec c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:2671-2692` (`hamt_tp_richcompare`). -/
def c_Python_hamt_c_hamt_tp_richcompare_L2671_fn : CFunc :=
  { name := "hamt_tp_richcompare"
    pyFile := "Python/hamt.c"
    lineStart := 2671
    lineEnd := 2692
    params := ["v", "w", "op"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "_PyHamt_Type"))])) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "w"), (.unop .addr (.var "_PyHamt_Type"))]))) (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3)))) (.ret (.call "__cwp_Py_NotImplemented" [])) .nop) (.seq (.callAssign "res" "_PyHamt_Eq" [(.var "v"), (.var "w")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.assignLocal "res" (.unop .not (.var "res"))) .nop) (.ifElse (.var "res") (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))))))) }

def c_Python_hamt_c_hamt_tp_richcompare_L2671_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (o_w : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1)) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_tp_richcompare_L2671_fn [(CVal.ptr o_v), (CVal.ptr o_w), a_op] h = (CVal.opaque "Py_NotImplemented" [])))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyHamt_Eq" [(CVal.ptr o_v), (CVal.ptr o_w)] s_2.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1)) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_tp_richcompare_L2671_fn [(CVal.ptr o_v), (CVal.ptr o_w), a_op] h = (CVal.int 0))))

theorem c_Python_hamt_c_hamt_tp_richcompare_L2671_thm : c_Python_hamt_c_hamt_tp_richcompare_L2671_spec := by unfold c_Python_hamt_c_hamt_tp_richcompare_L2671_spec c_Python_hamt_c_hamt_tp_richcompare_L2671_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:217-251` (`_Py_hashtable_set`). -/
def c_Python_hashtable_c__Py_hashtable_set_L217_fn : CFunc :=
  { name := "_Py_hashtable_set"
    pyFile := "Python/hashtable.c"
    lineStart := 217
    lineEnd := 251
    params := ["ht", "key", "value"]
    body := (.seq (.callAssign "entry" "get_entry_func" [(.var "ht"), (.var "key")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "entry") (.int 0))])) (.seq (.callAssign "entry" "malloc" [(.opaque "sizeof__Py_hashtable_entry_t" [])]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "entry") "key_hash" (.call "hash_func" [(.var "key")])) (.seq (.assignField (.var "entry") "key" (.var "key")) (.seq (.assignField (.var "entry") "value" (.var "value")) (.seq (.assignField (.var "ht") "nentries" (.binop .add (.field (.var "ht") "nentries") (.int 1))) (.seq (.ifElse (.binop .gt (.binop .div (.field (.var "ht") "nentries") (.field (.var "ht") "nbuckets")) (.opaque "float_0.5" [])) (.ifElse (.binop .lt (.call "hashtable_rehash" [(.var "ht")]) (.int 0)) (.seq (.assignField (.var "ht") "nentries" (.binop .sub (.field (.var "ht") "nentries") (.int 1))) (.seq (.exprStmt (.call "free" [(.var "entry")])) (.ret (.unop .neg (.int 1))))) .nop) .nop) (.seq (.assignLocal "index" (.binop .band (.field (.var "entry") "key_hash") (.binop .sub (.field (.var "ht") "nbuckets") (.int 1)))) (.seq (.exprStmt (.call "_Py_slist_prepend" [(.unop .addr (.index (.field (.var "ht") "buckets") (.var "index"))), (.var "entry")])) (.ret (.int 0))))))))))))) }

def c_Python_hashtable_c__Py_hashtable_set_L217_spec : Prop :=
  ∀ (h : CHeap) (o_ht : Nat) (a_key : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "get_entry_func" [(CVal.ptr o_ht), a_key] h; let s_2 := defaultCEnv "malloc" [(CVal.opaque "sizeof__Py_hashtable_entry_t" [])] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hashtable_c__Py_hashtable_set_L217_fn [(CVal.ptr o_ht), a_key, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_hashtable_c__Py_hashtable_set_L217_thm : c_Python_hashtable_c__Py_hashtable_set_L217_spec := by unfold c_Python_hashtable_c__Py_hashtable_set_L217_spec c_Python_hashtable_c__Py_hashtable_set_L217_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:323-366` (`_Py_hashtable_new_full`). -/
def c_Python_hashtable_c__Py_hashtable_new_full_L323_fn : CFunc :=
  { name := "_Py_hashtable_new_full"
    pyFile := "Python/hashtable.c"
    lineStart := 323
    lineEnd := 366
    params := ["hash_func", "compare_func", "key_destroy_func", "value_destroy_func", "allocator"]
    body := (.seq (.ifElse (.binop .eq (.var "allocator") (.int 0)) (.seq (.assignField (.var "alloc") "malloc" (.var "PyMem_Malloc")) (.assignField (.var "alloc") "free" (.var "PyMem_Free"))) (.assignLocal "alloc" (.unop .deref (.var "allocator")))) (.seq (.callAssign "ht" "malloc" [(.opaque "sizeof__Py_hashtable_t" [])]) (.seq (.ifElse (.binop .eq (.var "ht") (.int 0)) (.ret (.var "ht")) .nop) (.seq (.assignField (.var "ht") "nbuckets" (.int 16)) (.seq (.assignField (.var "ht") "nentries" (.int 0)) (.seq (.assignLocal "buckets_size" (.binop .mul (.field (.var "ht") "nbuckets") (.opaque "sizeof_" []))) (.seq (.assignField (.var "ht") "buckets" (.call "malloc" [(.var "buckets_size")])) (.seq (.ifElse (.binop .eq (.field (.var "ht") "buckets") (.int 0)) (.seq (.exprStmt (.call "free" [(.var "ht")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memset" [(.field (.var "ht") "buckets"), (.int 0), (.var "buckets_size")])) (.seq (.assignField (.var "ht") "get_entry_func" (.var "_Py_hashtable_get_entry_generic")) (.seq (.assignField (.var "ht") "hash_func" (.var "hash_func")) (.seq (.assignField (.var "ht") "compare_func" (.var "compare_func")) (.seq (.assignField (.var "ht") "key_destroy_func" (.var "key_destroy_func")) (.seq (.assignField (.var "ht") "value_destroy_func" (.var "value_destroy_func")) (.seq (.assignField (.var "ht") "alloc" (.var "alloc")) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "ht") "hash_func") (.var "_Py_hashtable_hash_ptr")) (.binop .eq (.field (.var "ht") "compare_func") (.var "_Py_hashtable_compare_direct"))) (.assignField (.var "ht") "get_entry_func" (.var "_Py_hashtable_get_entry_ptr")) .nop) (.ret (.var "ht")))))))))))))))))) }

def c_Python_hashtable_c__Py_hashtable_new_full_L323_spec : Prop :=
  ∀ (h : CHeap) (a_hash_func : CVal) (a_compare_func : CVal) (a_key_destroy_func : CVal) (a_value_destroy_func : CVal) (a_allocator : CVal),
    (let s_1 := defaultCEnv "malloc" [(CVal.opaque "sizeof__Py_hashtable_t" [])] h; (((evalBinOp .eq a_allocator (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hashtable_c__Py_hashtable_new_full_L323_fn [a_hash_func, a_compare_func, a_key_destroy_func, a_value_destroy_func, a_allocator] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "malloc" [(CVal.opaque "sizeof__Py_hashtable_t" [])] (setFieldVal (setFieldVal h CVal.null "malloc" CVal.null) CVal.null "free" CVal.null); (((evalBinOp .eq a_allocator (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hashtable_c__Py_hashtable_new_full_L323_fn [a_hash_func, a_compare_func, a_key_destroy_func, a_value_destroy_func, a_allocator] h = s_1.1)))

theorem c_Python_hashtable_c__Py_hashtable_new_full_L323_thm : c_Python_hashtable_c__Py_hashtable_new_full_L323_spec := by unfold c_Python_hashtable_c__Py_hashtable_new_full_L323_spec c_Python_hashtable_c__Py_hashtable_new_full_L323_fn; c_wp_loop

/-- Mirror of `Python/import.c:313-358` (`import_ensure_initialized`). -/
def c_Python_import_c_import_ensure_initialized_L313_fn : CFunc :=
  { name := "import_ensure_initialized"
    pyFile := "Python/import.c"
    lineStart := 313
    lineEnd := 358
    params := ["interp", "mod", "name"]
    body := (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "mod"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.callAssign "rc" "_PyModuleSpec_IsInitializing" [(.var "spec")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "spec")]))) .nop) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) .nop (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.var "rc")) .nop)) (.seq (.callAssign "value" "PyObject_CallMethodOneArg" [(.field (.field (.var "interp") "imports") "importlib"), (.unop .addr (.opaque "_Py_ID:_lock_unlock_module" [])), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .eq (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "import_time") (.int 2)) (.seq (.ifElse (.field (.field (.field (.var "interp") "imports") "find_and_load") "header") (.seq (.exprStmt (.call "fputs" [(.str "import time: self [us] | cumulative | imported package\\n"), (.var "stderr")])) (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "header" (.int 0))) .nop) (.seq (.callAssign "encoded_name" "get_importtime_name" [(.var "name")]) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "import time: cached    | cached     | %*s\\n"), (.binop .mul (.field (.field (.field (.var "interp") "imports") "find_and_load") "import_level") (.int 2)), (.ite (.binop .ne (.var "encoded_name") (.int 0)) (.call "__cwp_PyBytes_AS_STRING" [(.var "encoded_name")]) (.str "?"))])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "encoded_name")]))))) .nop) (.ret (.var "rc"))))))))) }

def c_Python_import_c_import_ensure_initialized_L313_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_mod : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_mod, (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModuleSpec_IsInitializing" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 (s_3.2.fields o_interp "imports") "importlib"), (evalUnOp .addr (CVal.opaque "_Py_ID:_lock_unlock_module" [])), a_name] s_3.2; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_ensure_initialized_L313_fn [(CVal.ptr o_interp), a_mod, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_mod, (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModuleSpec_IsInitializing" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 (s_3.2.fields o_interp "imports") "importlib"), (evalUnOp .addr (CVal.opaque "_Py_ID:_lock_unlock_module" [])), a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyInterpreterState_GetConfig" [(CVal.ptr o_interp)] s_5.2; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_6.2 s_6.1 "import_time") (CVal.int 2))).truthy = true → ((fieldVal s_6.2 (fieldVal s_6.2 (s_6.2.fields o_interp "imports") "find_and_load") "header")).truthy = true → (callCFuncRet c_Python_import_c_import_ensure_initialized_L313_fn [(CVal.ptr o_interp), a_mod, a_name] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_mod, (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModuleSpec_IsInitializing" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 (s_3.2.fields o_interp "imports") "importlib"), (evalUnOp .addr (CVal.opaque "_Py_ID:_lock_unlock_module" [])), a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyInterpreterState_GetConfig" [(CVal.ptr o_interp)] s_5.2; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_6.2 s_6.1 "import_time") (CVal.int 2))).truthy = true → ((fieldVal s_6.2 (fieldVal s_6.2 (s_6.2.fields o_interp "imports") "find_and_load") "header")).truthy = false → (callCFuncRet c_Python_import_c_import_ensure_initialized_L313_fn [(CVal.ptr o_interp), a_mod, a_name] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_mod, (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModuleSpec_IsInitializing" [CVal.null] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 (s_3.2.fields o_interp "imports") "importlib"), (evalUnOp .addr (CVal.opaque "_Py_ID:_lock_unlock_module" [])), a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyInterpreterState_GetConfig" [(CVal.ptr o_interp)] s_5.2; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_6.2 s_6.1 "import_time") (CVal.int 2))).truthy = false → (callCFuncRet c_Python_import_c_import_ensure_initialized_L313_fn [(CVal.ptr o_interp), a_mod, a_name] h = s_2.1)))

theorem c_Python_import_c_import_ensure_initialized_L313_thm : c_Python_import_c_import_ensure_initialized_L313_spec := by unfold c_Python_import_c_import_ensure_initialized_L313_spec c_Python_import_c_import_ensure_initialized_L313_fn; c_wp_loop

/-- Mirror of `Python/import.c:363-397` (`PyImport_GetModule`). -/
def c_Python_import_c_PyImport_GetModule_L363_fn : CFunc :=
  { name := "PyImport_GetModule"
    pyFile := "Python/import.c"
    lineStart := 363
    lineEnd := 397
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "mod" "import_get_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "mod") (.int 0)) (.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "import_ensure_initialized" [(.field (.var "tstate") "interp"), (.var "mod"), (.var "name")]) (.int 0)) .nop .nop) (.seq (.callAssign "mod_check" "import_get_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .ne (.var "mod_check") (.var "mod")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod_check")])) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0))))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod_check")]))))) .nop) (.seq (.ret (.var "mod")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.seq (.exprStmt (.call "remove_importlib_frames" [(.var "tstate")])) (.ret (.int 0)))))))) }

def c_Python_import_c_PyImport_GetModule_L363_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_get_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "import_ensure_initialized" [(fieldVal s_2.2 s_1.1 "interp"), s_2.1, a_name] s_2.2; let s_4 := defaultCEnv "import_get_module" [s_1.1, a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_5.2; (((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 s_2.1)).truthy = true → (s_6.1).truthy = true → (callCFuncRet c_Python_import_c_PyImport_GetModule_L363_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_get_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "import_ensure_initialized" [(fieldVal s_2.2 s_1.1 "interp"), s_2.1, a_name] s_2.2; let s_4 := defaultCEnv "import_get_module" [s_1.1, a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_5.2; (((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 s_2.1)).truthy = true → (s_6.1).truthy = false → (callCFuncRet c_Python_import_c_PyImport_GetModule_L363_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_get_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "import_ensure_initialized" [(fieldVal s_2.2 s_1.1 "interp"), s_2.1, a_name] s_2.2; let s_4 := defaultCEnv "import_get_module" [s_1.1, a_name] s_3.2; (((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 s_2.1)).truthy = false → (callCFuncRet c_Python_import_c_PyImport_GetModule_L363_fn [a_name] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_get_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "import_ensure_initialized" [(fieldVal s_2.2 s_1.1 "interp"), s_2.1, a_name] s_2.2; let s_4 := defaultCEnv "import_get_module" [s_1.1, a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_5.2; (((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 s_2.1)).truthy = true → (s_6.1).truthy = true → (callCFuncRet c_Python_import_c_PyImport_GetModule_L363_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_get_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "import_ensure_initialized" [(fieldVal s_2.2 s_1.1 "interp"), s_2.1, a_name] s_2.2; let s_4 := defaultCEnv "import_get_module" [s_1.1, a_name] s_3.2; let s_5 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_5.2; (((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 s_2.1)).truthy = true → (s_6.1).truthy = false → (callCFuncRet c_Python_import_c_PyImport_GetModule_L363_fn [a_name] h = (CVal.int 0))))

theorem c_Python_import_c_PyImport_GetModule_L363_thm : c_Python_import_c_PyImport_GetModule_L363_spec := by unfold c_Python_import_c_PyImport_GetModule_L363_spec c_Python_import_c_PyImport_GetModule_L363_fn; c_wp_loop

/-- Mirror of `Python/import.c:716-744` (`_PyImport_ClearModulesByIndex`). -/
def c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel : Nat) : CFunc :=
  { name := "_PyImport_ClearModulesByIndex"
    pyFile := "Python/import.c"
    lineStart := 716
    lineEnd := 744
    params := ["interp"]
    body := (.seq (.ifElse (.unop .not (.field (.field (.var "interp") "imports") "modules_by_index")) (.ret .void) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.field (.field (.var "interp") "imports") "modules_by_index")])) (.seq (.seq (.callAssign "m" "__cwp_PyList_GET_ITEM" [(.field (.field (.var "interp") "imports") "modules_by_index"), (.var "i")]) (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))]) (.seq (.callAssign "md" "PyModule_GetDef" [(.var "m")]) (.ifElse (.var "md") (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "md") "m_base") "m_copy"))])) .nop)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.call "PyList_SetSlice" [(.field (.field (.var "interp") "imports") "modules_by_index"), (.int 0), (.call "__cwp_PyList_GET_SIZE" [(.field (.field (.var "interp") "imports") "modules_by_index")]), (.int 0)]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing interpreters module list")])) .nop))) }

def c_Python_import_c__PyImport_ClearModulesByIndex_L716_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (((evalUnOp .not (fieldVal h (h.fields o_interp "imports") "modules_by_index"))).truthy = true → (callCFuncRet (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal h (h.fields o_interp "imports") "modules_by_index")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index")] s_1.2; let s_3 := defaultCEnv "PyList_SetSlice" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index"), (CVal.int 0), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing interpreters module list")] s_3.2; (((evalUnOp .not (fieldVal h (h.fields o_interp "imports") "modules_by_index"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (s_3.1).truthy = true → ((callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal h (h.fields o_interp "imports") "modules_by_index")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index")] s_1.2; let s_3 := defaultCEnv "PyList_SetSlice" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index"), (CVal.int 0), s_2.1, (CVal.int 0)] s_2.2; (((evalUnOp .not (fieldVal h (h.fields o_interp "imports") "modules_by_index"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal h (h.fields o_interp "imports") "modules_by_index")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyModule_GetDef" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_4.2 (s_4.2.fields o_interp "imports") "modules_by_index")] s_4.2; let s_6 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_5.2 (s_5.2.fields o_interp "imports") "modules_by_index")] s_5.2; let s_7 := defaultCEnv "PyList_SetSlice" [(fieldVal s_5.2 (s_5.2.fields o_interp "imports") "modules_by_index"), (CVal.int 0), s_6.1, (CVal.int 0)] s_6.2; let s_8 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing interpreters module list")] s_7.2; (((evalUnOp .not (fieldVal h (h.fields o_interp "imports") "modules_by_index"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = true → (s_4.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_5.1)).truthy = false → (s_7.1).truthy = true → ((callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_8.2).fields ∧ (callCFuncHeap (c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_8.2).exc)))

theorem c_Python_import_c__PyImport_ClearModulesByIndex_L716_thm : c_Python_import_c__PyImport_ClearModulesByIndex_L716_spec := by unfold c_Python_import_c__PyImport_ClearModulesByIndex_L716_spec c_Python_import_c__PyImport_ClearModulesByIndex_L716_fn; c_wp_loop

/-- Mirror of `Python/import.c:1571-1597` (`_extensions_cache_delete`). -/
def c_Python_import_c__extensions_cache_delete_L1571_fn : CFunc :=
  { name := "_extensions_cache_delete"
    pyFile := "Python/import.c"
    lineStart := 1571
    lineEnd := 1597
    params := ["path", "name"]
    body := (.seq (.exprStmt (.call "extensions_lock_acquire" [])) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable") (.int 0)) .nop .nop) (.seq (.callAssign "entry" "_extensions_cache_find_unlocked" [(.var "path"), (.var "name"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "entry") "value") (.int 0)) .nop .nop) (.seq (.assignLocal "value" (.field (.var "entry") "value")) (.seq (.assignField (.var "entry") "value" (.int 0)) (.seq (.exprStmt (.call "del_extensions_cache_value" [(.var "value")])) (.exprStmt (.call "extensions_lock_release" [])))))))))) }

def c_Python_import_c__extensions_cache_delete_L1571_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "extensions_lock_acquire" [] h; let s_2 := defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "del_extensions_cache_value" [(fieldVal s_2.2 s_2.1 "value")] (setFieldVal s_2.2 s_2.1 "value" (CVal.int 0)); let s_4 := defaultCEnv "extensions_lock_release" [] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "value") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__extensions_cache_delete_L1571_fn [a_path, a_name] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_import_c__extensions_cache_delete_L1571_fn [a_path, a_name] h).exc = (s_4.2).exc)))

theorem c_Python_import_c__extensions_cache_delete_L1571_thm : c_Python_import_c__extensions_cache_delete_L1571_spec := by unfold c_Python_import_c__extensions_cache_delete_L1571_spec c_Python_import_c__extensions_cache_delete_L1571_fn; c_wp_loop

/-- Mirror of `Python/import.c:1644-1667` (`_PyImport_CheckGILForModule`). -/
def c_Python_import_c__PyImport_CheckGILForModule_L1644_fn : CFunc :=
  { name := "_PyImport_CheckGILForModule"
    pyFile := "Python/import.c"
    lineStart := 1644
    lineEnd := 1667
    params := ["module", "module_name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.seq (.exprStmt (.call "_PyEval_DisableGIL" [(.var "tstate")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "module"), (.unop .addr (.var "PyModule_Type"))])) (.field (.var "module") "md_requires_gil")) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "module"), (.unop .addr (.var "PyModule_Type"))]) (.exprStmt (.call "__cwp_assert" [(.field (.var "module") "md_token_is_def")])) .nop) (.ifElse (.binop .lt (.call "_PyImport_EnableGILAndWarn" [(.var "tstate"), (.var "module_name")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.exprStmt (.call "_PyEval_DisableGIL" [(.var "tstate")]))) (.ret (.int 0))))) }

def c_Python_import_c__PyImport_CheckGILForModule_L1644_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat) (a_module_name : CVal),
    (((evalBinOp .eq (CVal.ptr o_module) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_CheckGILForModule_L1644_fn [(CVal.ptr o_module), a_module_name] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (CVal.ptr o_module) (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not s_2.1) (s_2.2.fields o_module "md_requires_gil"))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_CheckGILForModule_L1644_fn [(CVal.ptr o_module), a_module_name] h = (CVal.int 0))))

theorem c_Python_import_c__PyImport_CheckGILForModule_L1644_thm : c_Python_import_c__PyImport_CheckGILForModule_L1644_spec := by unfold c_Python_import_c__PyImport_CheckGILForModule_L1644_spec c_Python_import_c__PyImport_CheckGILForModule_L1644_fn; c_wp_loop

/-- Mirror of `Python/import.c:1844-1908` (`update_global_state_for_extension`). -/
def c_Python_import_c_update_global_state_for_extension_L1844_fn : CFunc :=
  { name := "update_global_state_for_extension"
    pyFile := "Python/import.c"
    lineStart := 1844
    lineEnd := 1908
    params := ["tstate", "path", "name", "def", "singlephase"]
    body := (.seq (.assignLocal "cached" (.int 0)) (.seq (.assignLocal "m_init" (.int 0)) (.seq (.assignLocal "m_dict" (.int 0)) (.seq (.ifElse (.binop .eq (.var "singlephase") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_init") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))]))) (.ifElse (.binop .ne (.field (.var "singlephase") "m_init") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "singlephase") "m_dict") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "def") "m_size") (.int 0))])) (.assignLocal "m_init" (.field (.var "singlephase") "m_init"))))) (.ifElse (.binop .eq (.field (.var "singlephase") "m_dict") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_core_module" [(.field (.var "tstate") "interp"), (.var "name"), (.var "path")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_init") (.int 0))]))))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "singlephase") "m_dict")]), (.binop .shl (.int 1) (.int 29))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "is_core_module" [(.field (.var "tstate") "interp"), (.var "name"), (.var "path")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "sys")]) (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "builtins")]) (.int 0))])) (.assignLocal "m_dict" (.field (.var "singlephase") "m_dict")))))))))) (.seq (.ifElse (.binop .or (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")]) (.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1)))) (.seq (.callAssign "cached" "_extensions_cache_get" [(.var "path"), (.var "name")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "cached") (.int 0)) (.binop .eq (.field (.var "cached") "def") (.var "def")))])) (.seq (.callAssign "cached" "_extensions_cache_set" [(.var "path"), (.var "name"), (.var "def"), (.var "m_init"), (.field (.var "singlephase") "m_index"), (.var "m_dict"), (.field (.var "singlephase") "origin")]) (.ifElse (.binop .eq (.var "cached") (.int 0)) (.ret (.int 0)) .nop)))) .nop) (.ret (.var "cached"))))))) }

def c_Python_import_c_update_global_state_for_extension_L1844_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_path : CVal) (a_name : CVal) (o_def : Nat) (o_singlephase : Nat),
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h; (((evalBinOp .eq (CVal.ptr o_singlephase) (CVal.int 0))).truthy = true → ((evalBinOp .or s_1.1 (evalBinOp .eq (s_1.2.fields o_def "m_size") (evalUnOp .neg (CVal.int 1))))).truthy = false → (callCFuncRet c_Python_import_c_update_global_state_for_extension_L1844_fn [(CVal.ptr o_tstate), a_path, a_name, (CVal.ptr o_def), (CVal.ptr o_singlephase)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h; (((evalBinOp .eq (CVal.ptr o_singlephase) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_singlephase "m_init") (CVal.int 0))).truthy = true → ((evalBinOp .or s_1.1 (evalBinOp .eq (s_1.2.fields o_def "m_size") (evalUnOp .neg (CVal.int 1))))).truthy = false → (callCFuncRet c_Python_import_c_update_global_state_for_extension_L1844_fn [(CVal.ptr o_tstate), a_path, a_name, (CVal.ptr o_def), (CVal.ptr o_singlephase)] h = (CVal.int 0))))

theorem c_Python_import_c_update_global_state_for_extension_L1844_thm : c_Python_import_c_update_global_state_for_extension_L1844_spec := by unfold c_Python_import_c_update_global_state_for_extension_L1844_spec c_Python_import_c_update_global_state_for_extension_L1844_fn; c_wp_loop

/-- Mirror of `Python/import.c:1936-2044` (`reload_singlephase_extension`). -/
def c_Python_import_c_reload_singlephase_extension_L1936_fn : CFunc :=
  { name := "reload_singlephase_extension"
    pyFile := "Python/import.c"
    lineStart := 1936
    lineEnd := 2044
    params := ["tstate", "cached", "info"]
    body := (.seq (.assignLocal "def" (.field (.var "cached") "def")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "def") (.int 0))])) (.seq (.seq (.callAssign "kind" "_get_extension_kind" [(.field (.var "cached") "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "kind") (.int 1))]))) (.seq (.assignLocal "mod" (.int 0)) (.seq (.callAssign "name_buf" "PyUnicode_AsUTF8" [(.field (.var "info") "name")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "name_buf") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [(.var "name_buf")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 1)]) (.seq (.ifElse (.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "cached") "m_init") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_init") (.int 0))])) (.seq (.callAssign "m_copy" "get_cached_m_dict" [(.var "cached"), (.field (.var "info") "name"), (.field (.var "info") "path")]) (.seq (.ifElse (.binop .eq (.var "m_copy") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0))) .nop) (.seq (.callAssign "mod" "import_add_module" [(.var "tstate"), (.field (.var "info") "name")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m_copy")])) (.ret (.int 0))) .nop) (.seq (.callAssign "mdict" "PyModule_GetDict" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "mdict") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m_copy")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "rc" "PyDict_Update" [(.var "mdict"), (.var "m_copy")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m_copy")])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.call "_PyModule_GetDefOrNull" [(.var "mod")]) (.int 0)) (.binop .eq (.call "_PyModule_GetDefOrNull" [(.var "mod")]) (.var "def")))]))))))))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "cached") "m_dict") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))])) (.seq (.assignLocal "p0" (.field (.field (.var "def") "m_base") "m_init")) (.seq (.ifElse (.binop .eq (.var "p0") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyImport_RunModInitFunc" [(.var "p0"), (.var "info"), (.unop .addr (.var "res"))]) (.int 0)) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_apply_error" [(.unop .addr (.var "res")), (.var "name_buf")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "err") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "kind") (.int 1))])) (.seq (.assignLocal "mod" (.field (.var "res") "module")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "def") (.var "def"))])) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_clear" [(.unop .addr (.var "res"))])) (.seq (.ifElse (.binop .ne (.field (.var "info") "filename") (.int 0)) (.ifElse (.binop .lt (.call "PyModule_AddObjectRef" [(.var "mod"), (.str "__file__"), (.field (.var "info") "filename")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) .nop) (.ifElse (.binop .eq (.call "PyObject_SetItem" [(.var "modules"), (.field (.var "info") "name"), (.var "mod")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0))) .nop)))))))))))))) (.seq (.callAssign "index" "_get_cached_module_index" [(.var "cached")]) (.seq (.ifElse (.binop .lt (.call "_modules_by_index_set" [(.field (.var "tstate") "interp"), (.var "index"), (.var "mod")]) (.int 0)) (.seq (.exprStmt (.call "PyObject_DelItem" [(.var "modules"), (.field (.var "info") "name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0)))) .nop) (.ret (.var "mod"))))))))))))) }

def c_Python_import_c_reload_singlephase_extension_L1936_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_cached : Nat) (o_info : Nat),
    (let s_1 := defaultCEnv "_get_extension_kind" [(h.fields o_cached "def"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8" [(s_1.2.fields o_info "name")] s_1.2; let s_3 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_2.1] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_reload_singlephase_extension_L1936_fn [(CVal.ptr o_tstate), (CVal.ptr o_cached), (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_extension_kind" [(h.fields o_cached "def"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8" [(s_1.2.fields o_info "name")] s_1.2; let s_3 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_2.1] s_2.2; let s_4 := defaultCEnv "get_modules_dict" [(CVal.ptr o_tstate), (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "get_cached_m_dict" [(CVal.ptr o_cached), (s_4.2.fields o_info "name"), (s_4.2.fields o_info "path")] s_4.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 (h.fields o_cached "def") "m_size") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_reload_singlephase_extension_L1936_fn [(CVal.ptr o_tstate), (CVal.ptr o_cached), (CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Python_import_c_reload_singlephase_extension_L1936_thm : c_Python_import_c_reload_singlephase_extension_L1936_spec := by unfold c_Python_import_c_reload_singlephase_extension_L1936_spec c_Python_import_c_reload_singlephase_extension_L1936_fn; c_wp_loop

/-- Mirror of `Python/import.c:2085-2119` (`import_run_modexport`). -/
def c_Python_import_c_import_run_modexport_L2085_fn : CFunc :=
  { name := "import_run_modexport"
    pyFile := "Python/import.c"
    lineStart := 2085
    lineEnd := 2119
    params := ["tstate", "ex0", "info", "spec"]
    body := (.seq (.callAssign "slots" "ex0" []) (.seq (.ifElse (.unop .not (.var "slots")) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "module export hook for module %R failed without setting an exception"), (.field (.var "info") "name")])) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "PyErr_Occurred" []) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "module export hook for module %R raised unreported exception"), (.field (.var "info") "name")])) .nop) (.seq (.callAssign "result" "PyModule_FromSlotsAndSpec" [(.var "slots"), (.var "spec")]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "result"), (.unop .addr (.var "PyModule_Type"))]) (.seq (.assignLocal "mod" (.var "result")) (.ifElse (.binop .and (.var "mod") (.unop .not (.field (.var "mod") "md_token"))) (.assignField (.var "mod") "md_token" (.var "slots")) .nop)) .nop) (.ret (.var "result")))))))) }

def c_Python_import_c_import_run_modexport_L2085_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_ex0 : CVal) (o_info : Nat) (a_spec : CVal),
    (let s_1 := defaultCEnv "ex0" [] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_import_c_import_run_modexport_L2085_fn [a_tstate, a_ex0, (CVal.ptr o_info), a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ex0" [] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_import_c_import_run_modexport_L2085_fn [a_tstate, a_ex0, (CVal.ptr o_info), a_spec] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_import_run_modexport_L2085_fn [a_tstate, a_ex0, (CVal.ptr o_info), a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ex0" [] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyModule_FromSlotsAndSpec" [s_1.1, a_spec] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_import_c_import_run_modexport_L2085_fn [a_tstate, a_ex0, (CVal.ptr o_info), a_spec] h = (CVal.int 0))))

theorem c_Python_import_c_import_run_modexport_L2085_thm : c_Python_import_c_import_run_modexport_L2085_spec := by unfold c_Python_import_c_import_run_modexport_L2085_spec c_Python_import_c_import_run_modexport_L2085_fn; c_wp_loop

/-- Mirror of `Python/import.c:2122-2357` (`import_run_extension`). -/
def c_Python_import_c_import_run_extension_L2122_fn : CFunc :=
  { name := "import_run_extension"
    pyFile := "Python/import.c"
    lineStart := 2122
    lineEnd := 2357
    params := ["tstate", "p0", "info", "spec", "modules"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "is_core_module" [(.field (.var "tstate") "interp"), (.field (.var "info") "name"), (.field (.var "info") "path")]))])) (.seq (.assignLocal "mod" (.int 0)) (.seq (.assignLocal "def" (.int 0)) (.seq (.assignLocal "cached" (.int 0)) (.seq (.callAssign "name_buf" "__cwp_PyBytes_AS_STRING" [(.field (.var "info") "name_encoded")]) (.seq (.assignLocal "switched" (.int 0)) (.seq (.callAssign "main_tstate" "switch_to_main_interpreter" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "main_tstate") (.int 0)) (.ret (.int 0)) (.ifElse (.binop .ne (.var "main_tstate") (.var "tstate")) (.assignLocal "switched" (.int 1)) .nop)) (.seq (.callAssign "rc" "_PyImport_RunModInitFunc" [(.var "p0"), (.var "info"), (.unop .addr (.var "res"))]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "module") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "err") (.int 0))])) (.seq (.assignLocal "mod" (.field (.var "res") "module")) (.seq (.assignField (.var "res") "module" (.int 0)) (.seq (.assignLocal "def" (.field (.var "res") "def")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "def") (.int 0))])) (.ifElse (.binop .eq (.field (.var "res") "kind") (.int 1)) (.seq (.ifElse (.binop .ne (.field (.var "info") "filename") (.int 0)) (.seq (.assignLocal "filename" (.int 0)) (.seq (.ifElse (.var "switched") (.seq (.callAssign "filename" "_PyUnicode_Copy" [(.field (.var "info") "filename")]) (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop)) (.callAssign "filename" "__cwp_Py_NewRef" [(.field (.var "info") "filename")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "filename"))])) (.ifElse (.binop .lt (.call "PyModule_AddObjectRef" [(.var "mod"), (.str "__file__"), (.var "filename")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "def") "m_base") "m_index") (.int 0))])) (.seq (.assignLocal "singlephase" (.opaque "init_list" [(.opaque "ImplicitValueInitExpr" []), (.field (.field (.var "def") "m_base") "m_index"), (.opaque "ImplicitValueInitExpr" []), (.field (.var "info") "origin")])) (.seq (.ifElse (.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_init") (.int 0))])) (.seq (.assignField (.var "singlephase") "m_dict" (.call "PyModule_GetDict" [(.var "mod")])) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "singlephase") "m_dict") (.int 0))])))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "def") "m_size") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))])) (.assignField (.var "singlephase") "m_init" (.var "p0"))))) (.seq (.callAssign "cached" "update_global_state_for_extension" [(.var "main_tstate"), (.field (.var "info") "path"), (.field (.var "info") "name"), (.var "def"), (.unop .addr (.var "singlephase"))]) (.ifElse (.binop .eq (.var "cached") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) .nop)))))) .nop)))))))) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.exprStmt (.call "_Py_ext_module_loader_result_apply_error" [(.unop .addr (.var "res")), (.var "name_buf")])) .nop) (.seq (.ifElse (.var "switched") (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception while importing from subinterpreter")]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "main_tstate") (.var "tstate"))])) (.seq (.exprStmt (.call "switch_back_from_main_interpreter" [(.var "tstate"), (.var "main_tstate"), (.var "mod")])) (.seq (.assignLocal "mod" (.int 0)) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ImportError"), (.str "failed to import from subinterpreter due to exception")])) .nop))))) .nop) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "res") "kind") (.int 2)) (.seq (.seq (.callAssign "kind" "_get_extension_kind" [(.var "def"), (.int 0)]) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kind") (.int 2)) (.binop .eq (.var "kind") (.int 0)))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "mod") (.int 0))])) (.seq (.callAssign "mod" "PyModule_FromDefAndSpec2" [(.var "def"), (.var "spec"), (.int 1013)]) (.ifElse (.binop .eq (.var "mod") (.int 0)) .nop .nop)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "kind") (.int 1))])) (.seq (.seq (.callAssign "kind" "_get_extension_kind" [(.var "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kind") (.int 1)) (.binop .eq (.var "kind") (.int 0)))]))) (.seq (.ifElse (.binop .lt (.call "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [(.var "name_buf")]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ifElse (.var "switched") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "mod") (.int 0))])) (.seq (.callAssign "mod" "reload_singlephase_extension" [(.var "tstate"), (.var "cached"), (.var "info")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])])))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])])) (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 1)]) (.ifElse (.binop .lt (.call "finish_singlephase_extension" [(.var "tstate"), (.var "mod"), (.var "cached"), (.field (.var "info") "name"), (.var "modules")]) (.int 0)) .nop .nop)))))))))) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_clear" [(.unop .addr (.var "res"))])) (.seq (.ret (.var "mod")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")])) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_clear" [(.unop .addr (.var "res"))])) (.ret (.int 0)))))))))))))))))))) }

def c_Python_import_c_import_run_extension_L2122_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_p0 : CVal) (o_info : Nat) (a_spec : CVal) (a_modules : CVal),
    (let s_1 := defaultCEnv "is_core_module" [(h.fields o_tstate "interp"), (h.fields o_info "name"), (h.fields o_info "path")] h; let s_2 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(s_1.2.fields o_info "name_encoded")] s_1.2; let s_3 := defaultCEnv "switch_to_main_interpreter" [(CVal.ptr o_tstate)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_run_extension_L2122_fn [(CVal.ptr o_tstate), a_p0, (CVal.ptr o_info), a_spec, a_modules] h = (CVal.int 0))))

theorem c_Python_import_c_import_run_extension_L2122_thm : c_Python_import_c_import_run_extension_L2122_spec := by unfold c_Python_import_c_import_run_extension_L2122_spec c_Python_import_c_import_run_extension_L2122_fn; c_wp_loop

/-- Mirror of `Python/import.c:2362-2403` (`clear_singlephase_extension`). -/
def c_Python_import_c_clear_singlephase_extension_L2362_fn : CFunc :=
  { name := "clear_singlephase_extension"
    pyFile := "Python/import.c"
    lineStart := 2362
    lineEnd := 2403
    params := ["interp", "name", "path"]
    body := (.seq (.callAssign "cached" "_extensions_cache_get" [(.var "path"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "cached") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.assignLocal "def" (.field (.var "cached") "def")) (.seq (.assignField (.field (.var "def") "m_base") "m_init" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "def") "m_base") "m_copy"))])) (.seq (.assignField (.field (.var "def") "m_base") "m_index" (.int 0)) (.seq (.callAssign "index" "_get_cached_module_index" [(.var "cached")]) (.seq (.ifElse (.binop .eq (.call "_modules_by_index_check" [(.var "interp"), (.var "index")]) (.int 0)) (.ifElse (.binop .lt (.call "_modules_by_index_clear_one" [(.var "interp"), (.var "index")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.callAssign "main_tstate" "switch_to_main_interpreter" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "main_tstate") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_extensions_cache_delete" [(.var "path"), (.var "name")])) (.seq (.ifElse (.binop .ne (.var "main_tstate") (.var "tstate")) (.exprStmt (.call "switch_back_from_main_interpreter" [(.var "tstate"), (.var "main_tstate"), (.int 0)])) .nop) (.ret (.int 0))))))))))))))) }

def c_Python_import_c_clear_singlephase_extension_L2362_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_name : CVal) (a_path : CVal),
    (let s_1 := defaultCEnv "_extensions_cache_get" [a_path, a_name] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Python_import_c_clear_singlephase_extension_L2362_fn [a_interp, a_name, a_path] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_extensions_cache_get" [a_path, a_name] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Python_import_c_clear_singlephase_extension_L2362_fn [a_interp, a_name, a_path] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_import_c_clear_singlephase_extension_L2362_thm : c_Python_import_c_clear_singlephase_extension_L2362_spec := by unfold c_Python_import_c_clear_singlephase_extension_L2362_spec c_Python_import_c_clear_singlephase_extension_L2362_fn; c_wp_loop

/-- Mirror of `Python/import.c:2411-2473` (`_PyImport_FixupBuiltin`). -/
def c_Python_import_c__PyImport_FixupBuiltin_L2411_fn : CFunc :=
  { name := "_PyImport_FixupBuiltin"
    pyFile := "Python/import.c"
    lineStart := 2411
    lineEnd := 2473
    params := ["tstate", "mod", "name", "modules"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "mod") (.int 0)) (.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))]))])) (.seq (.callAssign "nameobj" "PyUnicode_InternFromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "def" "_PyModule_GetDefOrNull" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "def") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/import.c"), (.int 2426)]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_core_module" [(.field (.var "tstate") "interp"), (.var "nameobj"), (.var "nameobj")])])) (.seq (.seq (.callAssign "kind" "_get_extension_kind" [(.var "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "kind") (.int 1)) (.binop .eq (.var "kind") (.int 0)))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "def") "m_size") (.unop .neg (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.field (.var "def") "m_base") "m_index") (.int 0))])) (.seq (.callAssign "cached" "_extensions_cache_get" [(.var "nameobj"), (.var "nameobj")]) (.seq (.ifElse (.binop .eq (.var "cached") (.int 0)) (.seq (.assignLocal "singlephase" (.opaque "init_list" [(.opaque "ImplicitValueInitExpr" []), (.field (.field (.var "def") "m_base") "m_index"), (.int 0), (.int 1)])) (.seq (.callAssign "cached" "update_global_state_for_extension" [(.var "tstate"), (.var "nameobj"), (.var "nameobj"), (.var "def"), (.unop .addr (.var "singlephase"))]) (.ifElse (.binop .eq (.var "cached") (.int 0)) .nop .nop))) .nop) (.seq (.ifElse (.binop .lt (.call "finish_singlephase_extension" [(.var "tstate"), (.var "mod"), (.var "cached"), (.var "nameobj"), (.var "modules")]) (.int 0)) .nop .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ret (.var "res")))))))))))))))))) }

def c_Python_import_c__PyImport_FixupBuiltin_L2411_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_mod : Nat) (a_name : CVal) (a_modules : CVal),
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_InternFromString" [a_name] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_FixupBuiltin_L2411_fn [(CVal.ptr o_tstate), (CVal.ptr o_mod), a_name, a_modules] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_import_c__PyImport_FixupBuiltin_L2411_thm : c_Python_import_c__PyImport_FixupBuiltin_L2411_spec := by unfold c_Python_import_c__PyImport_FixupBuiltin_L2411_spec c_Python_import_c__PyImport_FixupBuiltin_L2411_fn; c_wp_loop

/-- Mirror of `Python/import.c:2506-2597` (`create_builtin`). -/
def c_Python_import_c_create_builtin_L2506_fn : CFunc :=
  { name := "create_builtin"
    pyFile := "Python/import.c"
    lineStart := 2506
    lineEnd := 2597
    params := ["tstate", "name", "spec", "initfunc"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_ext_module_loader_info_init_for_builtin" [(.unop .addr (.var "info")), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "initfunc") (.int 0)) (.seq (.assignField (.var "info") "newcontext" (.call "PyUnicode_AsUTF8" [(.field (.var "info") "name")])) (.ifElse (.binop .eq (.field (.var "info") "newcontext") (.int 0)) (.seq (.exprStmt (.call "_Py_ext_module_loader_info_clear" [(.unop .addr (.var "info"))])) (.ret (.int 0))) .nop)) .nop) (.seq (.assignLocal "cached" (.int 0)) (.seq (.callAssign "mod" "import_find_extension" [(.var "tstate"), (.unop .addr (.var "info")), (.unop .addr (.var "cached"))]) (.seq (.ifElse (.binop .ne (.var "mod") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cached") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.call "_PyModule_GetDefOrNull" [(.var "mod")]) (.int 0)) (.binop .eq (.field (.var "cached") "def") (.call "_PyModule_GetDefOrNull" [(.var "mod")])))])) (.seq (.callAssign "kind" "_get_extension_kind" [(.field (.var "cached") "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "kind") (.int 1))])))))) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) .nop .nop)) (.seq (.ifElse (.binop .ne (.var "cached") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "cached") "def") "m_base") "m_copy") (.int 0))])) (.exprStmt (.call "_extensions_cache_delete" [(.field (.var "info") "path"), (.field (.var "info") "name")]))) .nop) (.seq (.assignLocal "p0" (.int 0)) (.seq (.ifElse (.binop .eq (.var "initfunc") (.int 0)) (.seq (.callAssign "entry" "lookup_inittab_entry" [(.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.seq (.assignLocal "mod" (.int 0)) (.exprStmt (.call "_PyErr_SetModuleNotFoundError" [(.var "name")]))) .nop) (.assignLocal "p0" (.field (.var "entry") "initfunc")))) (.assignLocal "p0" (.var "initfunc"))) (.seq (.ifElse (.binop .eq (.var "p0") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_core_module" [(.field (.var "tstate") "interp"), (.field (.var "info") "name"), (.field (.var "info") "path")])])) (.callAssign "mod" "import_add_module" [(.var "tstate"), (.field (.var "info") "name")])) .nop) (.seq (.callAssign "mod" "import_run_extension" [(.var "tstate"), (.var "p0"), (.unop .addr (.var "info")), (.var "spec"), (.call "get_modules_dict" [(.var "tstate"), (.int 1)])]) (.seq (.exprStmt (.call "_Py_ext_module_loader_info_clear" [(.unop .addr (.var "info"))])) (.ret (.var "mod"))))))))))))) }

def c_Python_import_c_create_builtin_L2506_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_name : CVal) (a_spec : CVal) (a_initfunc : CVal),
    (let s_1 := defaultCEnv "_Py_ext_module_loader_info_init_for_builtin" [(evalUnOp .addr CVal.null), a_name] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_create_builtin_L2506_fn [(CVal.ptr o_tstate), a_name, a_spec, a_initfunc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_ext_module_loader_info_init_for_builtin" [(evalUnOp .addr CVal.null), a_name] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8" [(fieldVal s_1.2 CVal.null "name")] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_initfunc (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 CVal.null "newcontext" s_2.1) CVal.null "newcontext") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_create_builtin_L2506_fn [(CVal.ptr o_tstate), a_name, a_spec, a_initfunc] h = (CVal.int 0))))

theorem c_Python_import_c_create_builtin_L2506_thm : c_Python_import_c_create_builtin_L2506_spec := by unfold c_Python_import_c_create_builtin_L2506_spec c_Python_import_c_create_builtin_L2506_fn; c_wp_loop

/-- Mirror of `Python/import.c:2639-2679` (`PyImport_ExtendInittab`). -/
def c_Python_import_c_PyImport_ExtendInittab_L2639_fn (fuel : Nat) : CFunc :=
  { name := "PyImport_ExtendInittab"
    pyFile := "Python/import.c"
    lineStart := 2639
    lineEnd := 2679
    params := ["newtab"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.field (.var "_PyRuntime") "imports") "inittab") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "PyImport_ExtendInittab() may not be called after Py_Initialize()")])) .nop) (.seq (.seq (.assignLocal "n" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "newtab") (.var "n")) "name") (.int 0)) (.assignLocal "n" (.binop .add (.var "n") (.int 1))))) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "PyImport_Inittab") (.var "i")) "name") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))) (.seq (.assignLocal "p" (.int 0)) (.seq (.ifElse (.binop .le (.binop .add (.var "i") (.var "n")) (.binop .sub (.binop .div (.int 18446744073709551615) (.opaque "sizeof_struct__inittab" [])) (.int 1))) (.seq (.assignLocal "size" (.binop .mul (.opaque "sizeof_struct__inittab" []) (.binop .add (.binop .add (.var "i") (.var "n")) (.int 1)))) (.callAssign "p" "_PyMem_DefaultRawRealloc" [(.var "inittab_copy"), (.var "size")])) .nop) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.assignLocal "res" (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "inittab_copy") (.var "PyImport_Inittab")) (.exprStmt (.call "memcpy" [(.var "p"), (.var "PyImport_Inittab"), (.binop .mul (.binop .add (.var "i") (.int 1)) (.opaque "sizeof_struct__inittab" []))])) .nop) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "p") (.var "i")), (.var "newtab"), (.binop .mul (.binop .add (.var "n") (.int 1)) (.opaque "sizeof_struct__inittab" []))])) (.seq (.assignLocal "PyImport_Inittab" (.var "p")) (.ret (.var "res"))))))))))))) }

def c_Python_import_c_PyImport_ExtendInittab_L2639_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_newtab : Nat),
    (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.arr o_newtab 0) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_PyImport_ExtendInittab_L2639_fn (fuel + 2)) [(CVal.ptr o_newtab)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.arr o_newtab 0) "name") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal h (indexVal h (CVal.ptr o_newtab) (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → ((evalBinOp .le (evalBinOp .add (CVal.int 0) (evalBinOp .add (CVal.int 0) (CVal.int 1))) (evalBinOp .sub (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_struct__inittab" [])) (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne CVal.null CVal.null)).truthy = false → (callCFuncRet (c_Python_import_c_PyImport_ExtendInittab_L2639_fn (fuel + 2)) [(CVal.ptr o_newtab)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_import_c_PyImport_ExtendInittab_L2639_thm : c_Python_import_c_PyImport_ExtendInittab_L2639_spec := by unfold c_Python_import_c_PyImport_ExtendInittab_L2639_spec c_Python_import_c_PyImport_ExtendInittab_L2639_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-getargs-c-parse-format-L2047"
    pyFile := "Python/getargs.c"
    pyFns := ["parse_format"]
    statement := "parse_format satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/getargs.c:2047-2125"
    status := .proven
    prop := ``c_Python_getargs_c_parse_format_L2047_spec
    thm := some ``c_Python_getargs_c_parse_format_L2047_thm },
  { id := "c-wp-Python-getargs-c-parser-init-L2150"
    pyFile := "Python/getargs.c"
    pyFns := ["_parser_init"]
    statement := "_parser_init satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/getargs.c:2150-2224"
    status := .proven
    prop := ``c_Python_getargs_c__parser_init_L2150_spec
    thm := some ``c_Python_getargs_c__parser_init_L2150_thm },
  { id := "c-wp-Python-getargs-c-vgetargskeywordsfast-impl-L2280"
    pyFile := "Python/getargs.c"
    pyFns := ["vgetargskeywordsfast_impl"]
    statement := "vgetargskeywordsfast_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/getargs.c:2280-2492"
    status := .proven
    prop := ``c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_spec
    thm := some ``c_Python_getargs_c_vgetargskeywordsfast_impl_L2280_thm },
  { id := "c-wp-Python-getargs-c-PyArg-UnpackKeywords-L2519"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_UnpackKeywords"]
    statement := "_PyArg_UnpackKeywords satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/getargs.c:2519-2695"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_UnpackKeywords_L2519_spec
    thm := some ``c_Python_getargs_c__PyArg_UnpackKeywords_L2519_thm },
  { id := "c-wp-Python-getargs-c-skipitem-L2698"
    pyFile := "Python/getargs.c"
    pyFns := ["skipitem"]
    statement := "skipitem satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/getargs.c:2698-2830"
    status := .proven
    prop := ``c_Python_getargs_c_skipitem_L2698_spec
    thm := some ``c_Python_getargs_c_skipitem_L2698_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-new-bitmap-or-collision-L586"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_new_bitmap_or_collision"]
    statement := "hamt_node_new_bitmap_or_collision satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/hamt.c:586-641"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_spec
    thm := some ``c_Python_hamt_c_hamt_node_new_bitmap_or_collision_L586_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-without-L905"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_without"]
    statement := "hamt_node_bitmap_without satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/hamt.c:905-1041"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_without_L905_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_without_L905_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-assoc-L1272"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_assoc"]
    statement := "hamt_node_collision_assoc satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/hamt.c:1272-1373"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_assoc_L1272_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_assoc_L1272_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-without-L1382"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_without"]
    statement := "hamt_node_collision_without satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/hamt.c:1382-1467"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_without_L1382_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_without_L1382_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-array-new-L1564"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_array_new"]
    statement := "hamt_node_array_new satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/hamt.c:1564-1582"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_array_new_L1564_spec
    thm := some ``c_Python_hamt_c_hamt_node_array_new_L1564_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-array-clone-L1585"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_array_clone"]
    statement := "hamt_node_array_clone satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/hamt.c:1585-1605"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_array_clone_L1585_spec
    thm := some ``c_Python_hamt_c_hamt_node_array_clone_L1585_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-array-assoc-L1608"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_array_assoc"]
    statement := "hamt_node_array_assoc satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/hamt.c:1608-1688"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_array_assoc_L1608_spec
    thm := some ``c_Python_hamt_c_hamt_node_array_assoc_L1608_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-array-without-L1691"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_array_without"]
    statement := "hamt_node_array_without satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/hamt.c:1691-1842"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_array_without_L1691_spec
    thm := some ``c_Python_hamt_c_hamt_node_array_without_L1691_thm },
  { id := "c-wp-Python-hamt-c-hamt-iterator-bitmap-next-L2084"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_iterator_bitmap_next"]
    statement := "hamt_iterator_bitmap_next satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/hamt.c:2084-2118"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_spec
    thm := some ``c_Python_hamt_c_hamt_iterator_bitmap_next_L2084_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-richcompare-L2671"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_richcompare"]
    statement := "hamt_tp_richcompare satisfies exact postconditions on 2 branch path(s)"
    source := "Python/hamt.c:2671-2692"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_richcompare_L2671_spec
    thm := some ``c_Python_hamt_c_hamt_tp_richcompare_L2671_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-set-L217"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_set"]
    statement := "_Py_hashtable_set satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/hashtable.c:217-251"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_set_L217_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_set_L217_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-new-full-L323"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_new_full"]
    statement := "_Py_hashtable_new_full satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/hashtable.c:323-366"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_new_full_L323_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_new_full_L323_thm },
  { id := "c-wp-Python-import-c-import-ensure-initialized-L313"
    pyFile := "Python/import.c"
    pyFns := ["import_ensure_initialized"]
    statement := "import_ensure_initialized satisfies exact postconditions on 4 concrete branch path(s)"
    source := "Python/import.c:313-358"
    status := .proven
    prop := ``c_Python_import_c_import_ensure_initialized_L313_spec
    thm := some ``c_Python_import_c_import_ensure_initialized_L313_thm },
  { id := "c-wp-Python-import-c-PyImport-GetModule-L363"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetModule"]
    statement := "PyImport_GetModule satisfies exact postconditions on 5 concrete branch path(s)"
    source := "Python/import.c:363-397"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetModule_L363_spec
    thm := some ``c_Python_import_c_PyImport_GetModule_L363_thm },
  { id := "c-wp-Python-import-c-PyImport-ClearModulesByIndex-L716"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ClearModulesByIndex"]
    statement := "_PyImport_ClearModulesByIndex satisfies universal fuel bounded-unroll postconditions on 4 bounded loop path(s)"
    source := "Python/import.c:716-744"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ClearModulesByIndex_L716_spec
    thm := some ``c_Python_import_c__PyImport_ClearModulesByIndex_L716_thm },
  { id := "c-wp-Python-import-c-extensions-cache-delete-L1571"
    pyFile := "Python/import.c"
    pyFns := ["_extensions_cache_delete"]
    statement := "_extensions_cache_delete satisfies exact postconditions on 1 branch path(s)"
    source := "Python/import.c:1571-1597"
    status := .proven
    prop := ``c_Python_import_c__extensions_cache_delete_L1571_spec
    thm := some ``c_Python_import_c__extensions_cache_delete_L1571_thm },
  { id := "c-wp-Python-import-c-PyImport-CheckGILForModule-L1644"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_CheckGILForModule"]
    statement := "_PyImport_CheckGILForModule satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:1644-1667"
    status := .proven
    prop := ``c_Python_import_c__PyImport_CheckGILForModule_L1644_spec
    thm := some ``c_Python_import_c__PyImport_CheckGILForModule_L1644_thm },
  { id := "c-wp-Python-import-c-update-global-state-for-extension-L1844"
    pyFile := "Python/import.c"
    pyFns := ["update_global_state_for_extension"]
    statement := "update_global_state_for_extension satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:1844-1908"
    status := .proven
    prop := ``c_Python_import_c_update_global_state_for_extension_L1844_spec
    thm := some ``c_Python_import_c_update_global_state_for_extension_L1844_thm },
  { id := "c-wp-Python-import-c-reload-singlephase-extension-L1936"
    pyFile := "Python/import.c"
    pyFns := ["reload_singlephase_extension"]
    statement := "reload_singlephase_extension satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:1936-2044"
    status := .proven
    prop := ``c_Python_import_c_reload_singlephase_extension_L1936_spec
    thm := some ``c_Python_import_c_reload_singlephase_extension_L1936_thm },
  { id := "c-wp-Python-import-c-import-run-modexport-L2085"
    pyFile := "Python/import.c"
    pyFns := ["import_run_modexport"]
    statement := "import_run_modexport satisfies exact postconditions on 3 branch path(s)"
    source := "Python/import.c:2085-2119"
    status := .proven
    prop := ``c_Python_import_c_import_run_modexport_L2085_spec
    thm := some ``c_Python_import_c_import_run_modexport_L2085_thm },
  { id := "c-wp-Python-import-c-import-run-extension-L2122"
    pyFile := "Python/import.c"
    pyFns := ["import_run_extension"]
    statement := "import_run_extension satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:2122-2357"
    status := .proven
    prop := ``c_Python_import_c_import_run_extension_L2122_spec
    thm := some ``c_Python_import_c_import_run_extension_L2122_thm },
  { id := "c-wp-Python-import-c-clear-singlephase-extension-L2362"
    pyFile := "Python/import.c"
    pyFns := ["clear_singlephase_extension"]
    statement := "clear_singlephase_extension satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:2362-2403"
    status := .proven
    prop := ``c_Python_import_c_clear_singlephase_extension_L2362_spec
    thm := some ``c_Python_import_c_clear_singlephase_extension_L2362_thm },
  { id := "c-wp-Python-import-c-PyImport-FixupBuiltin-L2411"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_FixupBuiltin"]
    statement := "_PyImport_FixupBuiltin satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:2411-2473"
    status := .proven
    prop := ``c_Python_import_c__PyImport_FixupBuiltin_L2411_spec
    thm := some ``c_Python_import_c__PyImport_FixupBuiltin_L2411_thm },
  { id := "c-wp-Python-import-c-create-builtin-L2506"
    pyFile := "Python/import.c"
    pyFns := ["create_builtin"]
    statement := "create_builtin satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:2506-2597"
    status := .proven
    prop := ``c_Python_import_c_create_builtin_L2506_spec
    thm := some ``c_Python_import_c_create_builtin_L2506_thm },
  { id := "c-wp-Python-import-c-PyImport-ExtendInittab-L2639"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ExtendInittab"]
    statement := "PyImport_ExtendInittab satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/import.c:2639-2679"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ExtendInittab_L2639_spec
    thm := some ``c_Python_import_c_PyImport_ExtendInittab_L2639_thm }
]

end PyLean.CWP.CWave29an
