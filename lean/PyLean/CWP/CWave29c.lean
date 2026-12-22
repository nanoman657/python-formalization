import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/_ctypes.c:6358-6403` (`_ctypes_add_objects`). -/
def c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn : CFunc :=
  { name := "_ctypes_add_objects"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6358
    lineEnd := 6403
    params := ["mod"]
    body := (.seq (.callAssign "st" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "FUNCFLAG_CDECL"), (.call "PyLong_FromLong" [(.int 1)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "FUNCFLAG_USE_ERRNO"), (.call "PyLong_FromLong" [(.int 8)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "FUNCFLAG_USE_LASTERROR"), (.call "PyLong_FromLong" [(.int 16)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "FUNCFLAG_PYTHONAPI"), (.call "PyLong_FromLong" [(.int 4)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_memmove_addr"), (.call "PyLong_FromVoidPtr" [(.var "memmove")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_memset_addr"), (.call "PyLong_FromVoidPtr" [(.var "memset")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_string_at_addr"), (.call "PyLong_FromVoidPtr" [(.var "string_at")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_cast_addr"), (.call "PyLong_FromVoidPtr" [(.var "cast")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_wstring_at_addr"), (.call "PyLong_FromVoidPtr" [(.var "wstring_at")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "_memoryview_at_addr"), (.call "PyLong_FromVoidPtr" [(.var "memoryview_at")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "RTLD_LOCAL"), (.call "PyLong_FromLong" [(.int 0)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "RTLD_GLOBAL"), (.call "PyLong_FromLong" [(.int 256)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "CTYPES_MAX_ARGCOUNT"), (.call "PyLong_FromLong" [(.int 1024)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "ArgumentError"), (.call "_Py_NewRef" [(.field (.var "st") "PyExc_ArgError")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.str "SIZEOF_TIME_T"), (.call "PyLong_FromSsize_t" [(.int 8)])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_CDECL"), s_2.1] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_CDECL"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_3.2; let s_5 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_ERRNO"), s_4.1] s_4.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_CDECL"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_3.2; let s_5 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_ERRNO"), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 16)] s_5.2; let s_7 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_LASTERROR"), s_6.1] s_6.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_CDECL"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_3.2; let s_5 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_ERRNO"), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 16)] s_5.2; let s_7 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_LASTERROR"), s_6.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromLong" [(CVal.int 4)] s_7.2; let s_9 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_PYTHONAPI"), s_8.1] s_8.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_CDECL"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_3.2; let s_5 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_ERRNO"), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 16)] s_5.2; let s_7 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_USE_LASTERROR"), s_6.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromLong" [(CVal.int 4)] s_7.2; let s_9 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "FUNCFLAG_PYTHONAPI"), s_8.1] s_8.2; let s_10 := defaultCEnv "PyLong_FromVoidPtr" [CVal.null] s_9.2; let s_11 := defaultCEnv "PyModule_Add" [a_mod, (CVal.str "_memmove_addr"), s_10.1] s_10.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_11.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn [a_mod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_thm : c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_spec c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1045-1088` (`c_set`). -/
def c_Modules__ctypes_cfield_c_c_set_L1045_fn : CFunc :=
  { name := "c_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1045
    lineEnd := 1088
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_char" [])))])) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 27))]) (.seq (.ifElse (.binop .ne (.call "__cwp_PyBytes_GET_SIZE" [(.var "value")]) (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "one character bytes, bytearray, or an integer in range(256) expected, not bytes "), (.call "__cwp_PyBytes_GET_SIZE" [(.var "value")])])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.index (.call "__cwp_PyBytes_AS_STRING" [(.var "value")]) (.int 0))) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "value"), (.unop .addr (.var "PyByteArray_Type"))]) (.seq (.ifElse (.binop .ne (.call "__cwp_PyByteArray_GET_SIZE" [(.var "value")]) (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "one character bytes, bytearray, or an integer in range(256) expected, not bytear"), (.call "__cwp_PyByteArray_GET_SIZE" [(.var "value")])])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.index (.call "__cwp_PyByteArray_AS_STRING" [(.var "value")]) (.int 0))) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "longval" "PyLong_AsLongAndOverflow" [(.var "value"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "longval") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .or (.var "overflow") (.binop .lt (.var "longval") (.int 0))) (.binop .ge (.var "longval") (.int 256))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "integer not in range(256)")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.var "longval")) (.ret (.call "__cwp_Py_None" [])))))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "one character bytes, bytearray, or an integer in range(256) expected, not %T"), (.var "value")])) (.ret (.int 0))))))) }

def c_Modules__ctypes_cfield_c_c_set_L1045_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .ne (s_2.2.fields o_value "__size__") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_c_set_L1045_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .ne (s_2.2.fields o_value "__size__") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_c_set_L1045_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_c_set_L1045_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0))))

theorem c_Modules__ctypes_cfield_c_c_set_L1045_thm : c_Modules__ctypes_cfield_c_c_set_L1045_spec := by unfold c_Modules__ctypes_cfield_c_c_set_L1045_spec c_Modules__ctypes_cfield_c_c_set_L1045_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1776-1835` (`_ctypes_get_fielddesc`). -/
def c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_fn : CFunc :=
  { name := "_ctypes_get_fielddesc"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1776
    lineEnd := 1835
    params := ["fmt"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.switch (.index (.var "fmt") (.int 0)) [(115, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_s")))), (98, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_b")))), (66, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_B")))), (99, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_c")))), (100, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_d")))), (103, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_g")))), (102, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_f")))), (104, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_h")))), (72, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_H")))), (105, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_i")))), (73, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_I")))), (108, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_l")))), (76, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_L")))), (113, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_q")))), (81, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_Q")))), (80, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_P")))), (122, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_z")))), (117, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_u")))), (85, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_U")))), (88, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_X")))), (118, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_v")))), (79, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_O")))), (90, (.switch (.index (.var "fmt") (.int 1)) [(0, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_Z")))), (100, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_Zd")))), (102, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_Zf")))), (103, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_Zg"))))] .nop)), (63, (.assignLocal "result" (.unop .addr (.field (.var "formattable") "fmt_bool"))))] .nop) (.seq (.ifElse (.binop .or (.unop .not (.var "result")) (.unop .not (.field (.var "result") "code"))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.index (.var "fmt") (.int 1)) (.int 0)) (.ifElse (.binop .eq (.index (.var "fmt") (.int 0)) (.int 90)) (.ifElse (.binop .ne (.index (.var "fmt") (.int 2)) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "result") "pffi_type")])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "result") "setfunc")])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "result") "getfunc")])) (.ret (.var "result"))))))))) }

def c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_spec : Prop :=
  ∀ (h : CHeap) (o_fmt : Nat),
    ((h.arr o_fmt 0) = CVal.int 98 → ((evalBinOp .or (evalUnOp .not (evalUnOp .addr (fieldVal h CVal.null "fmt_b"))) (evalUnOp .not (fieldVal h (evalUnOp .addr (fieldVal h CVal.null "fmt_b")) "code")))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_fn [(CVal.ptr o_fmt)] h = (CVal.int 0))) ∧
    ((h.arr o_fmt 0) = CVal.int 115 → ((evalBinOp .or (evalUnOp .not (evalUnOp .addr (fieldVal h CVal.null "fmt_s"))) (evalUnOp .not (fieldVal h (evalUnOp .addr (fieldVal h CVal.null "fmt_s")) "code")))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_fn [(CVal.ptr o_fmt)] h = (CVal.int 0))) ∧
    ((h.arr o_fmt 0) = CVal.int 115 → ((evalBinOp .or (evalUnOp .not (evalUnOp .addr (fieldVal h CVal.null "fmt_s"))) (evalUnOp .not (fieldVal h (evalUnOp .addr (fieldVal h CVal.null "fmt_s")) "code")))).truthy = false → ((evalBinOp .ne (h.arr o_fmt 1) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_fn [(CVal.ptr o_fmt)] h = (evalUnOp .addr (fieldVal h CVal.null "fmt_s"))))

theorem c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_thm : c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_spec := by unfold c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_spec c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_fn; c_wp_loop

/-- Mirror of `Modules/_datetimemodule.c:943-1012` (`parse_isoformat_date`). -/
def c_Modules__datetimemodule_c_parse_isoformat_date_L943_fn : CFunc :=
  { name := "parse_isoformat_date"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 943
    lineEnd := 1012
    params := ["dtstr", "len", "year", "month", "day"]
    body := (.seq (.assignLocal "p" (.var "dtstr")) (.seq (.callAssign "p" "parse_digits" [(.var "p"), (.var "year"), (.int 4)]) (.seq (.ifElse (.binop .eq (.int 0) (.var "p")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "uses_separator" (.binop .eq (.unop .deref (.var "p")) (.int 45))) (.seq (.ifElse (.var "uses_separator") (.assignLocal "p" (.binop .add (.var "p") (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 87)) (.seq (.assignLocal "p" (.binop .add (.var "p") (.int 1))) (.seq (.assignLocal "iso_week" (.int 0)) (.seq (.assignLocal "iso_day" (.int 0)) (.seq (.callAssign "p" "parse_digits" [(.var "p"), (.unop .addr (.var "iso_week")), (.int 2)]) (.seq (.ifElse (.binop .eq (.int 0) (.var "p")) (.ret (.unop .neg (.int 3))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.binop .sub (.var "p") (.var "dtstr")) (.var "len")) (.seq (.ifElse (.binop .and (.var "uses_separator") (.binop .ne (.unop .deref (.binop .add (.var "p") (.int 1))) (.int 45))) (.ret (.unop .neg (.int 2))) .nop) (.seq (.callAssign "p" "parse_digits" [(.var "p"), (.unop .addr (.var "iso_day")), (.int 1)]) (.ifElse (.binop .eq (.int 0) (.var "p")) (.ret (.unop .neg (.int 4))) .nop))) (.assignLocal "iso_day" (.int 1))) (.seq (.callAssign "rv" "iso_to_ymd" [(.unop .deref (.var "year")), (.var "iso_week"), (.var "iso_day"), (.var "year"), (.var "month"), (.var "day")]) (.ifElse (.var "rv") (.ret (.binop .add (.unop .neg (.int 3)) (.var "rv"))) (.ret (.int 0))))))))))) .nop) (.seq (.callAssign "p" "parse_digits" [(.var "p"), (.var "month"), (.int 2)]) (.seq (.ifElse (.binop .eq (.int 0) (.var "p")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.var "uses_separator") (.binop .ne (.unop .deref (.binop .add (.var "p") (.int 1))) (.int 45))) (.ret (.unop .neg (.int 2))) .nop) (.seq (.callAssign "p" "parse_digits" [(.var "p"), (.var "day"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))))) }

def c_Modules__datetimemodule_c_parse_isoformat_date_L943_spec : Prop :=
  ∀ (h : CHeap) (a_dtstr : CVal) (a_len : CVal) (a_year : CVal) (a_month : CVal) (a_day : CVal),
    (let s_1 := defaultCEnv "parse_digits" [a_dtstr, a_year, (CVal.int 4)] h; (((evalBinOp .eq (CVal.int 0) s_1.1)).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_parse_isoformat_date_L943_fn [a_dtstr, a_len, a_year, a_month, a_day] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "parse_digits" [a_dtstr, a_year, (CVal.int 4)] h; let s_2 := defaultCEnv "parse_digits" [(evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 1)), (evalUnOp .addr (CVal.int 0)), (CVal.int 2)] s_1.2; (((evalBinOp .eq (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .deref s_1.1) (CVal.int 45))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add s_1.1 (CVal.int 1))) (CVal.int 87))).truthy = true → ((evalBinOp .eq (CVal.int 0) s_2.1)).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_parse_isoformat_date_L943_fn [a_dtstr, a_len, a_year, a_month, a_day] h = (evalUnOp .neg (CVal.int 3)))))

theorem c_Modules__datetimemodule_c_parse_isoformat_date_L943_thm : c_Modules__datetimemodule_c_parse_isoformat_date_L943_spec := by unfold c_Modules__datetimemodule_c_parse_isoformat_date_L943_spec c_Modules__datetimemodule_c_parse_isoformat_date_L943_fn; c_wp_loop

/-- Mirror of `Modules/_datetimemodule.c:1820-1860` (`make_Zreplacement`). -/
def c_Modules__datetimemodule_c_make_Zreplacement_L1820_fn : CFunc :=
  { name := "make_Zreplacement"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 1820
    lineEnd := 1860
    params := ["object", "tzinfoarg"]
    body := (.seq (.callAssign "tzinfo" "get_tzinfo_member" [(.var "object")]) (.seq (.callAssign "Zreplacement" "Py_GetConstant" [(.int 7)]) (.seq (.ifElse (.binop .eq (.var "Zreplacement") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "tzinfo") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "tzinfo") (.int 0))) (.ret (.var "Zreplacement")) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "temp" "call_tzname" [(.var "tzinfo"), (.var "tzinfoarg")]) (.seq (.ifElse (.binop .eq (.var "temp") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "temp") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "temp")])) (.ret (.var "Zreplacement"))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "Zreplacement")])) (.seq (.callAssign "Zreplacement" "PyObject_CallMethod" [(.var "temp"), (.str "replace"), (.str "ss"), (.str "%"), (.str "%%")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "temp")])) (.seq (.ifElse (.binop .eq (.var "Zreplacement") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "Zreplacement")]), (.binop .shl (.int 1) (.int 28))])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "tzname.replace() did not return a string")])) .nop) (.seq (.ret (.var "Zreplacement")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "Zreplacement")])) (.ret (.int 0)))))))))))))))))) }

def c_Modules__datetimemodule_c_make_Zreplacement_L1820_spec : Prop :=
  ∀ (h : CHeap) (a_object : CVal) (a_tzinfoarg : CVal),
    (let s_1 := defaultCEnv "get_tzinfo_member" [a_object] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_make_Zreplacement_L1820_fn [a_object, a_tzinfoarg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_tzinfo_member" [a_object] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_make_Zreplacement_L1820_fn [a_object, a_tzinfoarg] h = s_2.1)))

theorem c_Modules__datetimemodule_c_make_Zreplacement_L1820_thm : c_Modules__datetimemodule_c_make_Zreplacement_L1820_spec := by unfold c_Modules__datetimemodule_c_make_Zreplacement_L1820_spec c_Modules__datetimemodule_c_make_Zreplacement_L1820_fn; c_wp_loop

/-- Mirror of `Modules/_datetimemodule.c:7083-7118` (`datetime_timestamp`). -/
def c_Modules__datetimemodule_c_datetime_timestamp_L7083_fn : CFunc :=
  { name := "datetime_timestamp"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 7083
    lineEnd := 7118
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .and (.field (.var "self") "hastzinfo") (.binop .ne (.field (.var "self") "tzinfo") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "st" "_get_current_state" [(.unop .addr (.var "current_mod"))]) (.seq (.ifElse (.binop .eq (.var "st") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "delta" "datetime_subtract" [(.var "op"), (.field (.var "st") "epoch")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "current_mod")])) (.seq (.ifElse (.binop .eq (.var "delta") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "delta_total_seconds" [(.var "delta"), (.int 0)]) (.exprStmt (.call "Py_DECREF" [(.var "delta")])))))))) (.seq (.callAssign "seconds" "local_to_seconds" [(.binop .bor (.binop .shl (.index (.field (.var "self") "data") (.int 0)) (.int 8)) (.index (.field (.var "self") "data") (.int 1))), (.index (.field (.var "self") "data") (.int 2)), (.index (.field (.var "self") "data") (.int 3)), (.index (.field (.var "self") "data") (.int 4)), (.index (.field (.var "self") "data") (.int 5)), (.index (.field (.var "self") "data") (.int 6)), (.field (.var "self") "fold")]) (.seq (.ifElse (.binop .eq (.var "seconds") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.callAssign "result" "PyFloat_FromDouble" [(.binop .add (.binop .sub (.var "seconds") (.binop .mul (.binop .mul (.binop .mul (.int 719163) (.int 24)) (.int 60)) (.int 60))) (.binop .div (.binop .bor (.binop .bor (.binop .shl (.index (.field (.var "self") "data") (.int 7)) (.int 16)) (.binop .shl (.index (.field (.var "self") "data") (.int 8)) (.int 8))) (.index (.field (.var "self") "data") (.int 9))) (.opaque "float_1.0E+6" [])))])))) (.ret (.var "result")))) }

def c_Modules__datetimemodule_c_datetime_timestamp_L7083_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "_get_current_state" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .and (h.fields o_op "hastzinfo") (evalBinOp .ne (h.fields o_op "tzinfo") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_timestamp_L7083_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "local_to_seconds" [(evalBinOp .bor (evalBinOp .shl (indexVal h (h.fields o_op "data") (CVal.int 0)) (CVal.int 8)) (indexVal h (h.fields o_op "data") (CVal.int 1))), (indexVal h (h.fields o_op "data") (CVal.int 2)), (indexVal h (h.fields o_op "data") (CVal.int 3)), (indexVal h (h.fields o_op "data") (CVal.int 4)), (indexVal h (h.fields o_op "data") (CVal.int 5)), (indexVal h (h.fields o_op "data") (CVal.int 6)), (h.fields o_op "fold")] h; (((evalBinOp .and (h.fields o_op "hastzinfo") (evalBinOp .ne (h.fields o_op "tzinfo") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_timestamp_L7083_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0))))

theorem c_Modules__datetimemodule_c_datetime_timestamp_L7083_thm : c_Modules__datetimemodule_c_datetime_timestamp_L7083_spec := by unfold c_Modules__datetimemodule_c_datetime_timestamp_L7083_spec c_Modules__datetimemodule_c_datetime_timestamp_L7083_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:611-639` (`dec_addstatus`). -/
def c_Modules__decimal__decimal_c_dec_addstatus_L611_fn : CFunc :=
  { name := "dec_addstatus"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 611
    lineEnd := 639
    params := ["context", "status"]
    body := (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "context") "ctx"))) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.assignField (.var "ctx") "status" (.binop .bor (.field (.var "ctx") "status") (.var "status"))) (.seq (.ifElse (.binop .band (.var "status") (.binop .bor (.field (.var "ctx") "traps") (.int 512))) (.seq (.ifElse (.binop .band (.var "status") (.int 512)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 1))) .nop) (.seq (.callAssign "ex" "flags_as_exception" [(.var "state"), (.binop .band (.field (.var "ctx") "traps") (.var "status"))]) (.seq (.ifElse (.binop .eq (.var "ex") (.int 0)) (.ret (.int 1)) .nop) (.seq (.callAssign "siglist" "flags_as_list" [(.var "state"), (.binop .band (.field (.var "ctx") "traps") (.var "status"))]) (.seq (.ifElse (.binop .eq (.var "siglist") (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "ex"), (.var "siglist")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "siglist")])) (.ret (.int 1))))))))) .nop) (.ret (.int 0)))))) }

def c_Modules__decimal__decimal_c_dec_addstatus_L611_spec : Prop :=
  ∀ (h : CHeap) (o_context : Nat) (a_status : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; (((evalBinOp .band a_status (evalBinOp .bor (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_context "ctx")) "status" (evalBinOp .bor (fieldVal s_1.2 (evalUnOp .addr (h.fields o_context "ctx")) "status") a_status)) (evalUnOp .addr (h.fields o_context "ctx")) "traps") (CVal.int 512)))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_addstatus_L611_fn [(CVal.ptr o_context), a_status] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; (((evalBinOp .band a_status (evalBinOp .bor (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (h.fields o_context "ctx")) "status" (evalBinOp .bor (fieldVal s_1.2 (evalUnOp .addr (h.fields o_context "ctx")) "status") a_status)) (evalUnOp .addr (h.fields o_context "ctx")) "traps") (CVal.int 512)))).truthy = true → ((evalBinOp .band a_status (CVal.int 512))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dec_addstatus_L611_fn [(CVal.ptr o_context), a_status] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_dec_addstatus_L611_fn [(CVal.ptr o_context), a_status] h = (CVal.int 1))))

theorem c_Modules__decimal__decimal_c_dec_addstatus_L611_thm : c_Modules__decimal__decimal_c_dec_addstatus_L611_spec := by unfold c_Modules__decimal__decimal_c_dec_addstatus_L611_spec c_Modules__decimal__decimal_c_dec_addstatus_L611_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1641-1669` (`_decimal_IEEEContext_impl`). -/
def c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_fn : CFunc :=
  { name := "_decimal_IEEEContext_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1641
    lineEnd := 1669
    params := ["module", "bits"]
    body := (.seq (.ifElse (.binop .or (.binop .le (.var "bits") (.int 0)) (.binop .gt (.var "bits") (.int 2147483647))) .nop .nop) (.seq (.ifElse (.binop .lt (.call "mpd_ieee_context" [(.unop .addr (.var "ctx")), (.var "bits")]) (.int 0)) .nop .nop) (.seq (.callAssign "state" "get_module_state" [(.var "module")]) (.seq (.callAssign "context" "PyObject_CallObject" [(.field (.var "state") "PyDecContext_Type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "ctx")) (.seq (.ret (.var "context")) (.ret (.int 0))))))))) }

def c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_bits : CVal),
    (let s_1 := defaultCEnv "mpd_ieee_context" [(evalUnOp .addr CVal.null), a_bits] h; let s_2 := defaultCEnv "get_module_state" [a_module] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [(fieldVal s_2.2 s_2.1 "PyDecContext_Type"), (CVal.int 0)] s_2.2; (((evalBinOp .or (evalBinOp .le a_bits (CVal.int 0)) (evalBinOp .gt a_bits (CVal.int 2147483647)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_fn [a_module, a_bits] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "mpd_ieee_context" [(evalUnOp .addr CVal.null), a_bits] h; let s_2 := defaultCEnv "get_module_state" [a_module] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [(fieldVal s_2.2 s_2.1 "PyDecContext_Type"), (CVal.int 0)] s_2.2; (((evalBinOp .or (evalBinOp .le a_bits (CVal.int 0)) (evalBinOp .gt a_bits (CVal.int 2147483647)))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_fn [a_module, a_bits] h = s_3.1)))

theorem c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_thm : c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_spec := by unfold c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_spec c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1892-1929` (`PyDec_SetCurrentContext`). -/
def c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_fn : CFunc :=
  { name := "PyDec_SetCurrentContext"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1892
    lineEnd := 1929
    params := ["self", "v"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be a context")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "v") (.field (.var "state") "default_context_template")) (.binop .eq (.var "v") (.field (.var "state") "basic_context_template"))) (.binop .eq (.var "v") (.field (.var "state") "extended_context_template"))) (.seq (.callAssign "v" "context_copy" [(.var "state"), (.var "v")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.int 0)) .nop) (.assignField (.unop .addr (.field (.var "v") "ctx")) "status" (.int 0)))) (.exprStmt (.call "Py_INCREF" [(.var "v")]))) (.seq (.callAssign "tok" "PyContextVar_Set" [(.field (.var "state") "current_context_var"), (.var "v")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tok")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))))) }

def c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_v : Nat),
    (let s_1 := defaultCEnv "get_module_state" [a_self] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_fn [a_self, (CVal.ptr o_v)] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_fn [a_self, (CVal.ptr o_v)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_self] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; let s_3 := defaultCEnv "context_copy" [s_1.1, (CVal.ptr o_v)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "default_context_template")) (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "basic_context_template"))) (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "extended_context_template")))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_fn [a_self, (CVal.ptr o_v)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_thm : c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_spec := by unfold c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_spec c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1985-2013` (`PyDec_SetCurrentContext`). -/
def c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_fn : CFunc :=
  { name := "PyDec_SetCurrentContext"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1985
    lineEnd := 2013
    params := ["self", "v"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be a context")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "v") (.field (.var "state") "default_context_template")) (.binop .eq (.var "v") (.field (.var "state") "basic_context_template"))) (.binop .eq (.var "v") (.field (.var "state") "extended_context_template"))) (.seq (.callAssign "v" "context_copy" [(.var "state"), (.var "v")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.int 0)) .nop) (.assignField (.unop .addr (.field (.var "v") "ctx")) "status" (.int 0)))) (.exprStmt (.call "Py_INCREF" [(.var "v")]))) (.seq (.callAssign "tok" "PyContextVar_Set" [(.field (.var "state") "current_context_var"), (.var "v")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tok")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))))) }

def c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_v : Nat),
    (let s_1 := defaultCEnv "get_module_state" [a_self] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_fn [a_self, (CVal.ptr o_v)] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_fn [a_self, (CVal.ptr o_v)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_self] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_v), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; let s_3 := defaultCEnv "context_copy" [s_1.1, (CVal.ptr o_v)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "default_context_template")) (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "basic_context_template"))) (evalBinOp .eq (CVal.ptr o_v) (fieldVal s_2.2 s_1.1 "extended_context_template")))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_fn [a_self, (CVal.ptr o_v)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_thm : c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_spec := by unfold c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_spec c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2073-2120` (`_decimal_localcontext_impl`). -/
def c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_fn : CFunc :=
  { name := "_decimal_localcontext_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2073
    lineEnd := 2120
    params := ["module", "local", "prec", "rounding", "Emin", "Emax", "capitals", "clamp", "flags", "traps"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "module")]) (.seq (.seq (.callAssign "global" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "global") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "global")])))) (.seq (.ifElse (.binop .eq (.var "local") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "local" (.var "global")) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "local"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.callAssign "local_copy" "context_copy" [(.var "state"), (.var "local")]) (.seq (.ifElse (.binop .eq (.var "local_copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "context_setattrs" [(.var "local_copy"), (.var "prec"), (.var "rounding"), (.var "Emin"), (.var "Emax"), (.var "capitals"), (.var "clamp")]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "local_copy")])) (.ret (.int 0))) .nop) (.seq (.callAssign "self" "_PyObject_GC_New" [(.field (.var "state") "PyDecContextManager_Type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "local_copy")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "local" (.var "local_copy")) (.seq (.assignField (.var "self") "global" (.call "_Py_NewRef" [(.var "global")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.ret (.var "self")))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_local : CVal) (a_prec : CVal) (a_rounding : CVal) (a_Emin : CVal) (a_Emax : CVal) (a_capitals : CVal) (a_clamp : CVal) (a_flags : CVal) (a_traps : CVal),
    (let s_1 := defaultCEnv "get_module_state" [a_module] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_fn [a_module, a_local, a_prec, a_rounding, a_Emin, a_Emax, a_capitals, a_clamp, a_flags, a_traps] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_module] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "context_copy" [s_1.1, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_local (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_fn [a_module, a_local, a_prec, a_rounding, a_Emin, a_Emax, a_capitals, a_clamp, a_flags, a_traps] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_thm : c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_spec := by unfold c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_spec c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2596-2715` (`PyDecType_FromFloatExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_fn : CFunc :=
  { name := "PyDecType_FromFloatExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2596
    lineEnd := 2715
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.ret (.call "PyDecType_FromLongExact" [(.var "type"), (.var "v"), (.var "context")])) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be int or float")])) (.ret (.int 0))) .nop) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "v")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignLocal "sign" (.ite (.binop .eq (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.opaque "float_1" [])) (.int 0) (.int 1))) (.seq (.ifElse (.binop .or (.call "__builtin_isnan" [(.var "x")]) (.call "__builtin_isinf_sign" [(.var "x")])) (.seq (.callAssign "dec" "PyDecType_New" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "x")]) (.exprStmt (.call "mpd_setspecial" [(.unop .addr (.opaque "RecoveryExpr" [])), (.int 0), (.int 4)])) (.exprStmt (.call "mpd_setspecial" [(.unop .addr (.opaque "RecoveryExpr" [])), (.var "sign"), (.int 2)]))) (.ret (.var "dec"))))) .nop) (.seq (.callAssign "tmp" "_py_float_abs" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "n_d" "_py_float_as_integer_ratio" [(.var "tmp"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.seq (.ifElse (.binop .eq (.var "n_d") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "n" (.index (.field (.var "n_d") "ob_item") (.int 0))) (.seq (.assignLocal "d" (.index (.field (.var "n_d") "ob_item") (.int 1))) (.seq (.callAssign "tmp" "_py_long_bit_length" [(.var "d"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "n_d")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "Py_DECREF" [(.var "n_d")])) (.ret (.int 0))) .nop) (.seq (.callAssign "dec" "PyDecType_FromLongExact" [(.var "type"), (.var "n"), (.var "context")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "n_d")])) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "d1" "mpd_qnew" []) (.seq (.ifElse (.binop .eq (.var "d1") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.callAssign "d2" "mpd_qnew" []) (.seq (.ifElse (.binop .eq (.var "d2") (.int 0)) (.seq (.exprStmt (.call "mpd_del" [(.var "d1")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "mpd_maxcontext" [(.unop .addr (.var "maxctx"))])) (.seq (.exprStmt (.call "indirect_call" [(.var "d1"), (.int 5), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "mpd_qpow" [(.var "d1"), (.var "d1"), (.var "d2"), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "mpd_del" [(.var "d1")])) (.seq (.exprStmt (.call "mpd_del" [(.var "d2")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "mpd_qmul" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.var "d1"), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "mpd_del" [(.var "d1")])) (.seq (.exprStmt (.call "mpd_del" [(.var "d2")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_set_sign" [(.unop .addr (.opaque "RecoveryExpr" [])), (.var "sign")])) (.ret (.var "dec"))))))))))))))))))))))))))))))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_v] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_2.2; let s_4 := defaultCEnv "PyDecType_FromLongExact" [a_type, a_v, a_context] s_3.2; ((s_3.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_fn [a_type, a_v, a_context] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_v] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_2.2; let s_4 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] s_3.2; ((s_3.1).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_fn [a_type, a_v, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_fn [a_type, a_v, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_thm : c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_spec c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3182-3212` (`PyDecType_FromObjectExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_fn : CFunc :=
  { name := "PyDecType_FromObjectExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3182
    lineEnd := 3212
    params := ["type", "v", "context"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "indirect_call" [(.var "type"), (.int 0), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDec_Type")]) (.ret (.call "PyDecType_FromDecimalExact" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "PyDecType_FromUnicodeExactWS" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.ret (.call "PyDecType_FromLongExact" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 26))]) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 25))])) (.ret (.call "PyDecType_FromSequenceExact" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.int 1024)]) (.ret (.int 0)) .nop) (.ret (.call "PyDecType_FromFloatExact" [(.var "type"), (.var "v"), (.var "context")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "conversion from %s to Decimal is not supported"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name")])) (.ret (.int 0)))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "indirect_call" [a_type, (CVal.int 0), a_context] s_1.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_fn [a_type, a_v, a_context] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_FromDecimalExact" [a_type, a_v, a_context] s_2.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_fn [a_type, a_v, a_context] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_thm : c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_spec c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3217-3262` (`PyDec_FromObject`). -/
def c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_fn : CFunc :=
  { name := "PyDec_FromObject"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3217
    lineEnd := 3262
    params := ["v", "context"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "indirect_call" [(.field (.var "state") "PyDec_Type"), (.int 0), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDec_Type")]) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "context") "ctx"))) (.seq (.ifElse (.binop .and (.call "mpd_isnan" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.binop .gt (.opaque "CXXDependentScopeMemberExpr" []) (.binop .sub (.field (.var "ctx") "prec") (.field (.var "ctx") "clamp")))) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.int 2)]) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_setspecial" [(.unop .addr (.opaque "RecoveryExpr" [])), (.int 0), (.int 4)])) (.ret (.var "result")))))) .nop) (.ret (.call "dec_apply" [(.var "v"), (.var "context")])))) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "PyDecType_FromUnicode" [(.field (.var "state") "PyDec_Type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.ret (.call "PyDecType_FromLong" [(.field (.var "state") "PyDec_Type"), (.var "v"), (.var "context")])) (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 26))]) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 25))])) (.ret (.call "PyDecType_FromSequence" [(.field (.var "state") "PyDec_Type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.int 1024)]) (.ret (.int 0)) .nop) (.ret (.call "PyDecType_FromFloat" [(.field (.var "state") "PyDec_Type"), (.var "v"), (.var "context")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "conversion from %s to Decimal is not supported"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name")])) (.ret (.int 0)))))))))) }

def c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "indirect_call" [(fieldVal s_1.2 s_1.1 "PyDec_Type"), (CVal.int 0), (CVal.ptr o_context)] s_1.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_fn [a_v, (CVal.ptr o_context)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "dec_apply" [a_v, (CVal.ptr o_context)] s_3.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and s_3.1 (evalBinOp .gt (CVal.opaque "CXXDependentScopeMemberExpr" []) (evalBinOp .sub (fieldVal s_3.2 (evalUnOp .addr (s_2.2.fields o_context "ctx")) "prec") (fieldVal s_3.2 (evalUnOp .addr (s_2.2.fields o_context "ctx")) "clamp"))))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_fn [a_v, (CVal.ptr o_context)] h = s_4.1)))

theorem c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_thm : c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_spec := by unfold c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_spec c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3492-3562` (`convert_op_cmp`). -/
def c_Modules__decimal__decimal_c_convert_op_cmp_L3492_fn : CFunc :=
  { name := "convert_op_cmp"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3492
    lineEnd := 3562
    params := ["vcmp", "wcmp", "v", "w", "op", "context"]
    body := (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "context") "ctx"))) (.seq (.exprStmt (.var "v")) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "w"), (.field (.var "state") "PyDec_Type")]) (.exprStmt (.call "_Py_NewRef" [(.var "w")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "w")]), (.binop .shl (.int 1) (.int 24))]) (.exprStmt (.call "PyDecType_FromLongExact" [(.field (.var "state") "PyDec_Type"), (.var "w"), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "w"), (.unop .addr (.var "PyFloat_Type"))]) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.call "dec_addstatus" [(.var "context"), (.int 1024)])) (.exprStmt (.int 0)) (.seq (.assignField (.var "ctx") "status" (.binop .bor (.field (.var "ctx") "status") (.int 1024))) (.exprStmt (.call "PyDecType_FromFloatExact" [(.field (.var "state") "PyDec_Type"), (.var "w"), (.var "context")])))) (.ifElse (.binop .and (.call "PyObject_TypeCheck" [(.var "w"), (.unop .addr (.var "PyComplex_Type"))]) (.binop .or (.binop .eq (.var "op") (.int 2)) (.binop .eq (.var "op") (.int 3)))) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "w")]) (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.exprStmt (.int 0)) (.ifElse (.binop .eq (.field (.var "c") "imag") (.opaque "float_0" [])) (.seq (.callAssign "tmp" "PyFloat_FromDouble" [(.field (.var "c") "real")]) (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.exprStmt (.int 0)) (.seq (.assignField (.var "ctx") "status" (.binop .bor (.field (.var "ctx") "status") (.int 1024))) (.seq (.exprStmt (.call "PyDecType_FromFloatExact" [(.field (.var "state") "PyDec_Type"), (.var "tmp"), (.var "context")])) (.exprStmt (.call "Py_DECREF" [(.var "tmp")])))))) (.exprStmt (.call "_Py_NewRef" [(.unop .addr (.var "_Py_NotImplementedStruct"))]))))) (.seq (.callAssign "is_rational" "PyObject_IsInstance" [(.var "w"), (.field (.var "state") "Rational")]) (.ifElse (.binop .lt (.var "is_rational") (.int 0)) (.exprStmt (.int 0)) (.ifElse (.binop .gt (.var "is_rational") (.int 0)) (.seq (.exprStmt (.call "numerator_as_decimal" [(.var "w"), (.var "context")])) (.ifElse (.binop .and (.unop .deref (.var "wcmp")) (.unop .not (.call "mpd_isspecial" [(.unop .addr (.opaque "RecoveryExpr" []))]))) (.seq (.exprStmt (.call "multiply_by_denominator" [(.var "v"), (.var "w"), (.var "context")])) (.ifElse (.binop .eq (.unop .deref (.var "vcmp")) (.int 0)) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.unop .deref (.var "wcmp")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop)) .nop)) (.exprStmt (.call "_Py_NewRef" [(.unop .addr (.var "_Py_NotImplementedStruct"))]))))))))) (.seq (.ifElse (.binop .or (.binop .eq (.unop .deref (.var "wcmp")) (.int 0)) (.binop .eq (.unop .deref (.var "wcmp")) (.unop .addr (.var "_Py_NotImplementedStruct")))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "vcmp")) (.var "v")) (.exprStmt (.call "Py_INCREF" [(.var "v")])) .nop) (.ret (.int 1)))))))) }

def c_Modules__decimal__decimal_c_convert_op_cmp_L3492_spec : Prop :=
  ∀ (h : CHeap) (a_vcmp : CVal) (a_wcmp : CVal) (a_v : CVal) (a_w : CVal) (a_op : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_w, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_wcmp) (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref a_wcmp) (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_cmp_L3492_fn [a_vcmp, a_wcmp, a_v, a_w, a_op, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_w, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_wcmp) (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref a_wcmp) (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_vcmp) a_v)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_cmp_L3492_fn [a_vcmp, a_wcmp, a_v, a_w, a_op, (CVal.ptr o_context)] h = (CVal.int 1))))

theorem c_Modules__decimal__decimal_c_convert_op_cmp_L3492_thm : c_Modules__decimal__decimal_c_convert_op_cmp_L3492_spec := by unfold c_Modules__decimal__decimal_c_convert_op_cmp_L3492_spec c_Modules__decimal__decimal_c_convert_op_cmp_L3492_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3710-3744` (`pydec_format`). -/
def c_Modules__decimal__decimal_c_pydec_format_L3710_fn : CFunc :=
  { name := "pydec_format"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3710
    lineEnd := 3744
    params := ["dec", "context", "fmt", "state"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "state") "PyDecimal") (.int 0)) (.seq (.assignField (.var "state") "PyDecimal" (.call "PyImport_ImportModuleAttrString" [(.str "_pydecimal"), (.str "Decimal")])) (.ifElse (.binop .eq (.field (.var "state") "PyDecimal") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "u" "dec_str" [(.var "dec")]) (.seq (.ifElse (.binop .eq (.var "u") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "pydec" "PyObject_CallOneArg" [(.field (.var "state") "PyDecimal"), (.var "u")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "u")])) (.seq (.ifElse (.binop .eq (.var "pydec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_CallMethod" [(.var "pydec"), (.str "__format__"), (.str "(OO)"), (.var "fmt"), (.var "context")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pydec")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "result") (.int 0)) (.call "PyErr_ExceptionMatches" [(.var "PyExc_ValueError")])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid format string")]))) .nop) (.ret (.var "result"))))))))))) }

def c_Modules__decimal__decimal_c_pydec_format_L3710_spec : Prop :=
  ∀ (h : CHeap) (a_dec : CVal) (a_context : CVal) (a_fmt : CVal) (o_state : Nat),
    (let s_1 := defaultCEnv "dec_str" [a_dec] h; (((evalBinOp .eq (h.fields o_state "PyDecimal") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_pydec_format_L3710_fn [a_dec, a_context, a_fmt, (CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "_pydecimal"), (CVal.str "Decimal")] h; (((evalBinOp .eq (h.fields o_state "PyDecimal") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_1.2.setField o_state "PyDecimal" s_1.1).fields o_state "PyDecimal") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_pydec_format_L3710_fn [a_dec, a_context, a_fmt, (CVal.ptr o_state)] h).fields o_state "PyDecimal" = s_1.1 ∧ (∀ f' : String, f' ≠ "PyDecimal" → (callCFuncHeap c_Modules__decimal__decimal_c_pydec_format_L3710_fn [a_dec, a_context, a_fmt, (CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules__decimal__decimal_c_pydec_format_L3710_fn [a_dec, a_context, a_fmt, (CVal.ptr o_state)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_pydec_format_L3710_thm : c_Modules__decimal__decimal_c_pydec_format_L3710_spec := by unfold c_Modules__decimal__decimal_c_pydec_format_L3710_spec c_Modules__decimal__decimal_c_pydec_format_L3710_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4107-4142` (`_decimal_Decimal_to_integral_value_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_fn : CFunc :=
  { name := "_decimal_Decimal_to_integral_value_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4107
    lineEnd := 4142
    params := ["self", "cls", "rounding", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.assignLocal "workctx" (.unop .deref (.unop .addr (.field (.var "context") "ctx")))) (.seq (.ifElse (.binop .ne (.var "rounding") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "round" "getround" [(.var "state"), (.var "rounding")]) (.seq (.ifElse (.binop .lt (.var "round") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.unop .not (.call "mpd_qsetround" [(.unop .addr (.var "workctx")), (.var "round")])) (.ret (.call "runtime_error_ptr" [(.str "internal error in PyDec_ToIntegralValue")])) .nop))) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qround_to_int" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "workctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_rounding : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_fn [a_self, a_cls, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "getround" [s_1.1, a_rounding] s_3.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_rounding (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_fn [a_self, a_cls, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_thm : c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_spec c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4174-4209` (`_decimal_Decimal_to_integral_exact_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_fn : CFunc :=
  { name := "_decimal_Decimal_to_integral_exact_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4174
    lineEnd := 4209
    params := ["self", "cls", "rounding", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.assignLocal "workctx" (.unop .deref (.unop .addr (.field (.var "context") "ctx")))) (.seq (.ifElse (.binop .ne (.var "rounding") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "round" "getround" [(.var "state"), (.var "rounding")]) (.seq (.ifElse (.binop .lt (.var "round") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.unop .not (.call "mpd_qsetround" [(.unop .addr (.var "workctx")), (.var "round")])) (.ret (.call "runtime_error_ptr" [(.str "internal error in PyDec_ToIntegralExact")])) .nop))) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qround_to_intx" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "workctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_rounding : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_fn [a_self, a_cls, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "getround" [s_1.1, a_rounding] s_3.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_rounding (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_fn [a_self, a_cls, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_thm : c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_spec c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4627-4662` (`nm_mpd_qdivmod`). -/
def c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_fn : CFunc :=
  { name := "nm_mpd_qdivmod"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4627
    lineEnd := 4662
    params := ["v", "w"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "find_state_left_or_right" [(.var "v"), (.var "w")]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 0), (.unop .addr (.var "a")), (.var "v"), (.var "context")])) (.ret (.unop .deref (.unop .addr (.var "a")))) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 0), (.unop .addr (.var "b")), (.var "w"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.unop .deref (.unop .addr (.var "b"))))) .nop) (.seq (.callAssign "q" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "q") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "r" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "q")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "mpd_qdivmod" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "q")])) (.ret (.int 0)))) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "q"), (.var "r")]))))))))))))))) }

def c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal),
    (let s_1 := defaultCEnv "find_state_left_or_right" [a_v, a_w] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_fn [a_v, a_w] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "find_state_left_or_right" [a_v, a_w] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "convert_op" [(CVal.int 0), (evalUnOp .addr CVal.null), a_v, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_fn [a_v, a_w] h = (evalUnOp .deref (evalUnOp .addr CVal.null)))))

theorem c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_thm : c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_spec := by unfold c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_spec c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4665-4709` (`nm_mpd_qpow`). -/
def c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_fn : CFunc :=
  { name := "nm_mpd_qpow"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4665
    lineEnd := 4709
    params := ["base", "exp", "mod"]
    body := (.seq (.assignLocal "c" (.int 0)) (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "find_state_ternary" [(.var "base"), (.var "exp"), (.var "mod")]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 0), (.unop .addr (.var "a")), (.var "base"), (.var "context")])) (.ret (.unop .deref (.unop .addr (.var "a")))) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 0), (.unop .addr (.var "b")), (.var "exp"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.unop .deref (.unop .addr (.var "b"))))) .nop) (.seq (.ifElse (.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" []))) (.ifElse (.unop .not (.call "convert_op" [(.int 0), (.unop .addr (.var "c")), (.var "mod"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.var "c")))) .nop) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "c")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.exprStmt (.call "mpd_qpow" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "mpd_qpowmod" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.exprStmt (.call "Py_DECREF" [(.var "c")])))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))))))))))) }

def c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal) (a_exp : CVal) (a_mod : CVal),
    (let s_1 := defaultCEnv "find_state_ternary" [a_base, a_exp, a_mod] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_fn [a_base, a_exp, a_mod] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "find_state_ternary" [a_base, a_exp, a_mod] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "convert_op" [(CVal.int 0), (evalUnOp .addr CVal.null), a_base, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_fn [a_base, a_exp, a_mod] h = (evalUnOp .deref (evalUnOp .addr CVal.null)))))

theorem c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_thm : c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_spec := by unfold c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_spec c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:5433-5461` (`_decimal_Decimal_copy_sign_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_fn : CFunc :=
  { name := "_decimal_Decimal_copy_sign_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5433
    lineEnd := 5461
    params := ["self", "cls", "other", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "self"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "other"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "mpd_qcopy_sign" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_other : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_fn [a_self, a_cls, a_other, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_self, s_2.1] s_3.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_fn [a_self, a_cls, a_other, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_thm : c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_spec c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:5624-5666` (`_decimal_Decimal_quantize_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_fn : CFunc :=
  { name := "_decimal_Decimal_quantize_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5624
    lineEnd := 5666
    params := ["self", "cls", "w", "rounding", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.assignLocal "workctx" (.unop .deref (.unop .addr (.field (.var "context") "ctx")))) (.seq (.ifElse (.binop .ne (.var "rounding") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "round" "getround" [(.var "state"), (.var "rounding")]) (.seq (.ifElse (.binop .lt (.var "round") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.unop .not (.call "mpd_qsetround" [(.unop .addr (.var "workctx")), (.var "round")])) (.ret (.call "runtime_error_ptr" [(.str "internal error in dec_mpd_qquantize")])) .nop))) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "self"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "w"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "mpd_qquantize" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "workctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_w : CVal) (a_rounding : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_fn [a_self, a_cls, a_w, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "getround" [s_1.1, a_rounding] s_3.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_rounding (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_fn [a_self, a_cls, a_w, a_rounding, (CVal.ptr o_context)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_thm : c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_spec c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:5670-5726` (`dec_richcompare`). -/
def c_Modules__decimal__decimal_c_dec_richcompare_L5670_fn : CFunc :=
  { name := "dec_richcompare"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5670
    lineEnd := 5726
    params := ["v", "w", "op"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "find_state_left_or_right" [(.var "v"), (.var "w")]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.ifElse (.unop .not (.call "convert_op_cmp" [(.unop .addr (.var "a")), (.unop .addr (.var "b")), (.var "v"), (.var "w"), (.var "op"), (.var "context")])) (.ret (.unop .deref (.unop .addr (.var "b")))) .nop) (.seq (.callAssign "a_issnan" "mpd_issnan" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.callAssign "b_issnan" "mpd_issnan" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.callAssign "r" "mpd_qcmp" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.binop .eq (.var "r") (.int 2147483647)) (.seq (.ifElse (.binop .or (.binop .or (.var "a_issnan") (.var "b_issnan")) (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3)))) (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.ret (.int 0)) .nop) .nop) (.ret (.ite (.binop .eq (.var "op") (.int 3)) (.call "incr_true" []) (.call "incr_false" [])))) .nop) (.seq (.switch (.var "op") [(2, (.assignLocal "r" (.binop .eq (.var "r") (.int 0)))), (3, (.assignLocal "r" (.binop .ne (.var "r") (.int 0)))), (1, (.assignLocal "r" (.binop .le (.var "r") (.int 0)))), (5, (.assignLocal "r" (.binop .ge (.var "r") (.int 0)))), (0, (.assignLocal "r" (.binop .eq (.var "r") (.unop .neg (.int 1))))), (4, (.assignLocal "r" (.binop .eq (.var "r") (.int 1))))] .nop) (.ret (.call "PyBool_FromLong" [(.var "r")]))))))))))))) }

def c_Modules__decimal__decimal_c_dec_richcompare_L5670_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (i_op : Int),
    (let s_1 := defaultCEnv "find_state_left_or_right" [a_v, a_w] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_richcompare_L5670_fn [a_v, a_w, (CVal.int i_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "find_state_left_or_right" [a_v, a_w] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "convert_op_cmp" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), a_v, a_w, (CVal.int i_op), s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_richcompare_L5670_fn [a_v, a_w, (CVal.int i_op)] h = (evalUnOp .deref (evalUnOp .addr CVal.null)))))

theorem c_Modules__decimal__decimal_c_dec_richcompare_L5670_thm : c_Modules__decimal__decimal_c_dec_richcompare_L5670_spec := by unfold c_Modules__decimal__decimal_c_dec_richcompare_L5670_spec c_Modules__decimal__decimal_c_dec_richcompare_L5670_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:6690-6723` (`_decimal_Context_divmod_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_fn : CFunc :=
  { name := "_decimal_Context_divmod_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6690
    lineEnd := 6723
    params := ["context", "x", "y"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "y"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "q" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "q") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "r" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "q")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "mpd_qdivmod" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "q")])) (.ret (.int 0)))) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "q"), (.var "r")])))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_spec : Prop :=
  ∀ (h : CHeap) (o_context : Nat) (a_x : CVal) (a_y : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_fn [(CVal.ptr o_context), a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, (CVal.ptr o_context)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_fn [(CVal.ptr o_context), a_x, a_y] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_thm : c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_spec c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:272-287` (`create_extra`). -/
def c_Modules__elementtree_c_create_extra_L272_fn : CFunc :=
  { name := "create_extra"
    pyFile := "Modules/_elementtree.c"
    lineStart := 272
    lineEnd := 287
    params := ["self", "attrib"]
    body := (.seq (.assignField (.var "self") "extra" (.call "PyMem_Malloc" [(.opaque "sizeof_ElementObjectExtra" [])])) (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.field (.var "self") "extra") "attrib" (.call "__cwp_Py_XNewRef" [(.var "attrib")])) (.seq (.assignField (.field (.var "self") "extra") "length" (.int 0)) (.seq (.assignField (.field (.var "self") "extra") "allocated" (.int 4)) (.seq (.assignField (.field (.var "self") "extra") "children" (.field (.field (.var "self") "extra") "_children")) (.ret (.int 0)))))))) }

def c_Modules__elementtree_c_create_extra_L272_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_attrib : CVal),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_ElementObjectExtra" [])] h; (((evalUnOp .not ((s_1.2.setField o_self "extra" s_1.1).fields o_self "extra"))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_create_extra_L272_fn [(CVal.ptr o_self), a_attrib] h).fields o_self "extra" = s_1.1 ∧ (∀ f' : String, f' ≠ "extra" → (callCFuncHeap c_Modules__elementtree_c_create_extra_L272_fn [(CVal.ptr o_self), a_attrib] h).fields o_self f' = h.fields o_self f') ∧ (callCFuncHeap c_Modules__elementtree_c_create_extra_L272_fn [(CVal.ptr o_self), a_attrib] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_create_extra_L272_fn [(CVal.ptr o_self), a_attrib] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__elementtree_c_create_extra_L272_thm : c_Modules__elementtree_c_create_extra_L272_spec := by unfold c_Modules__elementtree_c_create_extra_L272_spec c_Modules__elementtree_c_create_extra_L272_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:417-469` (`element_init`). -/
def c_Modules__elementtree_c_element_init_L417_fn : CFunc :=
  { name := "element_init"
    pyFile := "Modules/_elementtree.c"
    lineStart := 417
    lineEnd := 469
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "attrib" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "O|O:Element"), (.unop .addr (.var "tag")), (.unop .addr (.var "attrib"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "attrib") (.int 0)) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "attrib")]), (.binop .shl (.int 1) (.int 29))]) (.call "__cwp_PyObject_TypeCheck" [(.var "attrib"), (.unop .addr (.var "PyFrozenDict_Type"))])))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Element() argument 2 must be dict or frozendict, not %T"), (.var "attrib")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "attrib") (.seq (.callAssign "attrib" "_PyDict_CopyAsDict" [(.var "attrib")]) (.seq (.ifElse (.unop .not (.var "attrib")) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.var "kwds") (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "attrib"), (.var "kwds")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.unop .neg (.int 1)))) .nop) .nop))) (.ifElse (.var "kwds") (.seq (.callAssign "attrib" "get_attrib_from_keywords" [(.var "kwds")]) (.ifElse (.unop .not (.var "attrib")) (.ret (.unop .neg (.int 1))) .nop)) .nop)) (.seq (.assignLocal "self_elem" (.var "self")) (.seq (.ifElse (.binop .and (.binop .ne (.var "attrib") (.int 0)) (.unop .not (.call "is_empty_dict" [(.var "attrib")]))) (.ifElse (.binop .lt (.call "create_extra" [(.var "self_elem"), (.var "attrib")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "attrib")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self_elem") "tag")), (.call "__cwp_Py_NewRef" [(.var "tag")])])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self_elem") "text")), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self_elem") "tail")), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.ret (.int 0)))))))))))) }

def c_Modules__elementtree_c_element_init_L417_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "O|O:Element"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_init_L417_fn [(CVal.ptr o_self), a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "O|O:Element"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.int 0), (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not (evalBinOp .or s_3.1 s_4.1)))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_init_L417_fn [(CVal.ptr o_self), a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_init_L417_fn [(CVal.ptr o_self), a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__elementtree_c_element_init_L417_thm : c_Modules__elementtree_c_element_init_L417_spec := by unfold c_Modules__elementtree_c_element_init_L417_spec c_Modules__elementtree_c_element_init_L417_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:472-527` (`element_resize`). -/
def c_Modules__elementtree_c_element_resize_L472_fn : CFunc :=
  { name := "element_resize"
    pyFile := "Modules/_elementtree.c"
    lineStart := 472
    lineEnd := 527
    params := ["self", "extra"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "extra") (.int 0))])) (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.assignLocal "size" (.binop .add (.field (.field (.var "self") "extra") "length") (.var "extra"))) (.seq (.ifElse (.binop .gt (.var "size") (.field (.field (.var "self") "extra") "allocated")) (.seq (.assignLocal "size" (.binop .add (.binop .add (.binop .shr (.var "size") (.int 3)) (.ite (.binop .lt (.var "size") (.int 9)) (.int 3) (.int 6))) (.var "size"))) (.seq (.assignLocal "size" (.ite (.var "size") (.var "size") (.int 1))) (.seq (.ifElse (.binop .gt (.var "size") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_PyObject__" []))) .nop .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "self") "extra") "children") (.field (.field (.var "self") "extra") "_children")) (.seq (.callAssign "children" "PyMem_Realloc" [(.field (.field (.var "self") "extra") "children"), (.binop .mul (.var "size") (.opaque "sizeof_PyObject__" []))]) (.ifElse (.unop .not (.var "children")) .nop .nop)) (.seq (.callAssign "children" "PyMem_Malloc" [(.binop .mul (.var "size") (.opaque "sizeof_PyObject__" []))]) (.seq (.ifElse (.unop .not (.var "children")) .nop .nop) (.exprStmt (.call "memcpy" [(.var "children"), (.field (.field (.var "self") "extra") "children"), (.binop .mul (.field (.field (.var "self") "extra") "length") (.opaque "sizeof_PyObject__" []))]))))) (.seq (.assignField (.field (.var "self") "extra") "children" (.var "children")) (.assignField (.field (.var "self") "extra") "allocated" (.var "size"))))))) .nop) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1))))))))) }

def c_Modules__elementtree_c_element_resize_L472_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_extra : CVal),
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_resize_L472_fn [(CVal.ptr o_self), a_extra] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .add (fieldVal s_1.2 (s_1.2.fields o_self "extra") "length") a_extra) (fieldVal s_1.2 (s_1.2.fields o_self "extra") "allocated"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_resize_L472_fn [(CVal.ptr o_self), a_extra] h = (CVal.int 0)))) ∧
    (((evalUnOp .not (h.fields o_self "extra"))).truthy = false → ((evalBinOp .gt (evalBinOp .add (fieldVal h (h.fields o_self "extra") "length") a_extra) (fieldVal h (h.fields o_self "extra") "allocated"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_resize_L472_fn [(CVal.ptr o_self), a_extra] h = (CVal.int 0)))

theorem c_Modules__elementtree_c_element_resize_L472_thm : c_Modules__elementtree_c_element_resize_L472_spec := by unfold c_Modules__elementtree_c_element_resize_L472_spec c_Modules__elementtree_c_element_resize_L472_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:616-659` (`subelement`). -/
def c_Modules__elementtree_c_subelement_L616_fn : CFunc :=
  { name := "subelement"
    pyFile := "Modules/_elementtree.c"
    lineStart := 616
    lineEnd := 659
    params := ["self", "args", "kwds"]
    body := (.seq (.callAssign "st" "get_elementtree_state" [(.var "self")]) (.seq (.assignLocal "attrib" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "O!O|O!:SubElement"), (.field (.var "st") "Element_Type"), (.unop .addr (.var "parent")), (.unop .addr (.var "tag")), (.unop .addr (.var "PyDict_Type")), (.unop .addr (.var "attrib"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "attrib") (.seq (.callAssign "attrib" "PyDict_Copy" [(.var "attrib")]) (.seq (.ifElse (.unop .not (.var "attrib")) (.ret (.int 0)) .nop) (.ifElse (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.binop .lt (.call "PyDict_Update" [(.var "attrib"), (.var "kwds")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.int 0))) .nop))) (.ifElse (.var "kwds") (.seq (.callAssign "attrib" "get_attrib_from_keywords" [(.var "kwds")]) (.ifElse (.unop .not (.var "attrib")) (.ret (.int 0)) .nop)) .nop)) (.seq (.callAssign "elem" "create_new_element" [(.var "st"), (.var "tag"), (.var "attrib")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "attrib")])) (.seq (.ifElse (.binop .eq (.var "elem") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "element_add_subelement" [(.var "st"), (.var "parent"), (.var "elem")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])) (.ret (.int 0))) .nop) (.ret (.var "elem")))))))))) }

def c_Modules__elementtree_c_subelement_L616_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "get_elementtree_state" [a_self] h; let s_2 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "O!O|O!:SubElement"), (fieldVal s_1.2 s_1.1 "Element_Type"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_subelement_L616_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_elementtree_state" [a_self] h; let s_2 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "O!O|O!:SubElement"), (fieldVal s_1.2 s_1.1 "Element_Type"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "get_attrib_from_keywords" [a_kwds] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((CVal.int 0)).truthy = false → (a_kwds).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_subelement_L616_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_subelement_L616_thm : c_Modules__elementtree_c_subelement_L616_spec := by unfold c_Modules__elementtree_c_subelement_L616_spec c_Modules__elementtree_c_subelement_L616_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:763-797` (`_elementtree_Element___copy___impl`). -/
def c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element___copy___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 763
    lineEnd := 797
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.seq (.callAssign "element" "create_new_element" [(.var "st"), (.field (.var "self") "tag"), (.ite (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "attrib") (.int 0))]) (.seq (.ifElse (.unop .not (.var "element")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.binop .band (.field (.var "self") "text") (.unop .bnot (.int 1)))])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "element") "text")), (.field (.var "self") "text")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.binop .band (.field (.var "self") "tail") (.unop .bnot (.int 1)))])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "element") "tail")), (.field (.var "self") "tail")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.unop .not (.field (.var "element") "extra")) (.unop .not (.field (.field (.var "element") "extra") "length")))])) (.seq (.ifElse (.field (.var "self") "extra") (.seq (.ifElse (.binop .lt (.call "element_resize" [(.var "element"), (.field (.field (.var "self") "extra") "length")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "element")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length")) (.seq (.assignIndex (.field (.field (.var "element") "extra") "children") (.var "i") (.call "__cwp_Py_NewRef" [(.index (.field (.field (.var "self") "extra") "children") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "element") "extra") "length"))])) (.assignField (.field (.var "element") "extra") "length" (.field (.field (.var "self") "extra") "length"))))) .nop) (.ret (.var "element"))))))))))) }

def c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "create_new_element" [s_1.1, (s_1.2.fields o_self "tag"), (if ((s_1.2.fields o_self "extra")).truthy then ((fieldVal s_1.2 (s_1.2.fields o_self "extra") "attrib"), s_1.2) else ((CVal.int 0), s_1.2)).1] (if ((s_1.2.fields o_self "extra")).truthy then ((fieldVal s_1.2 (s_1.2.fields o_self "extra") "attrib"), s_1.2) else ((CVal.int 0), s_1.2)).2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_fn (fuel + 2)) [(CVal.ptr o_self), a_cls] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_thm : c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_spec := by unfold c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_spec c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:811-921` (`_elementtree_Element___deepcopy___impl`). -/
def c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element___deepcopy___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 811
    lineEnd := 921
    params := ["self", "memo"]
    body := (.seq (.assignLocal "element" (.int 0)) (.seq (.ifElse (.call "_Py_EnterRecursiveCall" [(.str " in Element.__deepcopy__")]) (.ret (.int 0)) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "self")]) (.seq (.callAssign "st" "get_elementtree_state_by_type" [(.var "tp")]) (.seq (.callAssign "tag" "deepcopy" [(.var "st"), (.field (.var "self") "tag"), (.var "memo")]) (.seq (.ifElse (.unop .not (.var "tag")) .nop .nop) (.seq (.ifElse (.binop .and (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "attrib")) (.seq (.callAssign "attrib" "deepcopy" [(.var "st"), (.field (.field (.var "self") "extra") "attrib"), (.var "memo")]) (.ifElse (.unop .not (.var "attrib")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) .nop)) (.assignLocal "attrib" (.int 0))) (.seq (.callAssign "element" "create_new_element" [(.var "st"), (.var "tag"), (.var "attrib")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "attrib")])) (.seq (.ifElse (.unop .not (.var "element")) .nop .nop) (.seq (.callAssign "text" "deepcopy" [(.var "st"), (.binop .band (.field (.var "self") "text") (.unop .bnot (.int 1))), (.var "memo")]) (.seq (.ifElse (.unop .not (.var "text")) .nop .nop) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "element") "text")), (.binop .bor (.binop .band (.var "text") (.unop .bnot (.int 1))) (.binop .band (.field (.var "self") "text") (.int 1)))])) (.seq (.callAssign "tail" "deepcopy" [(.var "st"), (.binop .band (.field (.var "self") "tail") (.unop .bnot (.int 1))), (.var "memo")]) (.seq (.ifElse (.unop .not (.var "tail")) .nop .nop) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "element") "tail")), (.binop .bor (.binop .band (.var "tail") (.unop .bnot (.int 1))) (.binop .band (.field (.var "self") "tail") (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.unop .not (.field (.var "element") "extra")) (.unop .not (.field (.field (.var "element") "extra") "length")))])) (.seq (.ifElse (.field (.var "self") "extra") (.seq (.assignLocal "expected_count" (.field (.field (.var "self") "extra") "length")) (.seq (.ifElse (.binop .lt (.call "element_resize" [(.var "element"), (.var "expected_count")]) (.int 0)) (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "element") "extra") "length"))])) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.field (.var "self") "extra") (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length"))) (.seq (.seq (.callAssign "child" "deepcopy" [(.var "st"), (.index (.field (.field (.var "self") "extra") "children") (.var "i")), (.var "memo")]) (.seq (.ifElse (.binop .or (.unop .not (.var "child")) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "child"), (.field (.var "st") "Element_Type")]))) (.seq (.ifElse (.var "child") (.seq (.exprStmt (.call "raise_type_error" [(.var "child")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child")]))) .nop) (.assignField (.field (.var "element") "extra") "length" (.var "i"))) .nop) (.seq (.ifElse (.binop .and (.field (.var "self") "extra") (.binop .ne (.var "expected_count") (.field (.field (.var "self") "extra") "length"))) (.seq (.assignLocal "expected_count" (.field (.field (.var "self") "extra") "length")) (.ifElse (.binop .lt (.call "element_resize" [(.var "element"), (.var "expected_count")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child")])) (.assignField (.field (.var "element") "extra") "length" (.var "i"))) .nop)) .nop) (.assignIndex (.field (.field (.var "element") "extra") "children") (.var "i") (.var "child"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "element") "extra") "length"))])) (.assignField (.field (.var "element") "extra") "length" (.var "i")))))) .nop) (.seq (.callAssign "id" "PyLong_FromSsize_t" [(.var "self")]) (.seq (.ifElse (.unop .not (.var "id")) .nop .nop) (.seq (.callAssign "i" "PyDict_SetItem" [(.var "memo"), (.var "id"), (.var "element")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.seq (.ret (.var "element")) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "element")])) (.ret (.int 0)))))))))))))))))))))))))))))) }

def c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_memo : CVal),
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in Element.__deepcopy__")] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_fn (fuel + 2)) [(CVal.ptr o_self), a_memo] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_thm : c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_spec := by unfold c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_spec c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-add-objects-L6358"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_add_objects"]
    statement := "_ctypes_add_objects satisfies exact postconditions on 5 concrete branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:6358-6403"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_add_objects_L6358_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-c-set-L1045"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["c_set"]
    statement := "c_set satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_ctypes/cfield.c:1045-1088"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_c_set_L1045_spec
    thm := some ``c_Modules__ctypes_cfield_c_c_set_L1045_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-ctypes-get-fielddesc-L1776"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["_ctypes_get_fielddesc"]
    statement := "_ctypes_get_fielddesc satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_ctypes/cfield.c:1776-1835"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_spec
    thm := some ``c_Modules__ctypes_cfield_c__ctypes_get_fielddesc_L1776_thm },
  { id := "c-wp-Modules-datetimemodule-c-parse-isoformat-date-L943"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["parse_isoformat_date"]
    statement := "parse_isoformat_date satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_datetimemodule.c:943-1012"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_parse_isoformat_date_L943_spec
    thm := some ``c_Modules__datetimemodule_c_parse_isoformat_date_L943_thm },
  { id := "c-wp-Modules-datetimemodule-c-make-Zreplacement-L1820"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["make_Zreplacement"]
    statement := "make_Zreplacement satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_datetimemodule.c:1820-1860"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_make_Zreplacement_L1820_spec
    thm := some ``c_Modules__datetimemodule_c_make_Zreplacement_L1820_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-timestamp-L7083"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_timestamp"]
    statement := "datetime_timestamp satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_datetimemodule.c:7083-7118"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_timestamp_L7083_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_timestamp_L7083_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-addstatus-L611"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_addstatus"]
    statement := "dec_addstatus satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:611-639"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_addstatus_L611_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_addstatus_L611_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-IEEEContext-impl-L1641"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_IEEEContext_impl"]
    statement := "_decimal_IEEEContext_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1641-1669"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_IEEEContext_impl_L1641_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-SetCurrentContext-L1892"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_SetCurrentContext"]
    statement := "PyDec_SetCurrentContext satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1892-1929"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1892_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-SetCurrentContext-L1985"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_SetCurrentContext"]
    statement := "PyDec_SetCurrentContext satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1985-2013"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_SetCurrentContext_L1985_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-localcontext-impl-L2073"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_localcontext_impl"]
    statement := "_decimal_localcontext_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2073-2120"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_localcontext_impl_L2073_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromFloatExact-L2596"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromFloatExact"]
    statement := "PyDecType_FromFloatExact satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:2596-2715"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromFloatExact_L2596_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromObjectExact-L3182"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromObjectExact"]
    statement := "PyDecType_FromObjectExact satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:3182-3212"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromObjectExact_L3182_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-FromObject-L3217"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_FromObject"]
    statement := "PyDec_FromObject satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:3217-3262"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_FromObject_L3217_thm },
  { id := "c-wp-Modules-decimal-decimal-c-convert-op-cmp-L3492"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["convert_op_cmp"]
    statement := "convert_op_cmp satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:3492-3562"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_convert_op_cmp_L3492_spec
    thm := some ``c_Modules__decimal__decimal_c_convert_op_cmp_L3492_thm },
  { id := "c-wp-Modules-decimal-decimal-c-pydec-format-L3710"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["pydec_format"]
    statement := "pydec_format satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3710-3744"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_pydec_format_L3710_spec
    thm := some ``c_Modules__decimal__decimal_c_pydec_format_L3710_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-to-integral-value-impl-L4107"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_to_integral_value_impl"]
    statement := "_decimal_Decimal_to_integral_value_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:4107-4142"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_value_impl_L4107_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-to-integral-exact-impl-L4174"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_to_integral_exact_impl"]
    statement := "_decimal_Decimal_to_integral_exact_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:4174-4209"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_to_integral_exact_impl_L4174_thm },
  { id := "c-wp-Modules-decimal-decimal-c-nm-mpd-qdivmod-L4627"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["nm_mpd_qdivmod"]
    statement := "nm_mpd_qdivmod satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:4627-4662"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_spec
    thm := some ``c_Modules__decimal__decimal_c_nm_mpd_qdivmod_L4627_thm },
  { id := "c-wp-Modules-decimal-decimal-c-nm-mpd-qpow-L4665"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["nm_mpd_qpow"]
    statement := "nm_mpd_qpow satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:4665-4709"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_spec
    thm := some ``c_Modules__decimal__decimal_c_nm_mpd_qpow_L4665_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-copy-sign-impl-L5433"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_copy_sign_impl"]
    statement := "_decimal_Decimal_copy_sign_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:5433-5461"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_sign_impl_L5433_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-quantize-impl-L5624"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_quantize_impl"]
    statement := "_decimal_Decimal_quantize_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:5624-5666"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_quantize_impl_L5624_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-richcompare-L5670"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_richcompare"]
    statement := "dec_richcompare satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:5670-5726"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_richcompare_L5670_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_richcompare_L5670_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-divmod-impl-L6690"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_divmod_impl"]
    statement := "_decimal_Context_divmod_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:6690-6723"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_divmod_impl_L6690_thm },
  { id := "c-wp-Modules-elementtree-c-create-extra-L272"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["create_extra"]
    statement := "create_extra satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_elementtree.c:272-287"
    status := .proven
    prop := ``c_Modules__elementtree_c_create_extra_L272_spec
    thm := some ``c_Modules__elementtree_c_create_extra_L272_thm },
  { id := "c-wp-Modules-elementtree-c-element-init-L417"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_init"]
    statement := "element_init satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:417-469"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_init_L417_spec
    thm := some ``c_Modules__elementtree_c_element_init_L417_thm },
  { id := "c-wp-Modules-elementtree-c-element-resize-L472"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_resize"]
    statement := "element_resize satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_elementtree.c:472-527"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_resize_L472_spec
    thm := some ``c_Modules__elementtree_c_element_resize_L472_thm },
  { id := "c-wp-Modules-elementtree-c-subelement-L616"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["subelement"]
    statement := "subelement satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:616-659"
    status := .proven
    prop := ``c_Modules__elementtree_c_subelement_L616_spec
    thm := some ``c_Modules__elementtree_c_subelement_L616_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-copy-impl-L763"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element___copy___impl"]
    statement := "_elementtree_Element___copy___impl satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_elementtree.c:763-797"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element___copy___impl_L763_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-deepcopy-impl-L811"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element___deepcopy___impl"]
    statement := "_elementtree_Element___deepcopy___impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_elementtree.c:811-921"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element___deepcopy___impl_L811_thm }
]

end PyLean.CWP.CWave29c
