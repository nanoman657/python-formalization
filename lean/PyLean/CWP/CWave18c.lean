import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave18c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpretersmodule.c:596-624` (`_make_call`). -/
def c_Modules__interpretersmodule_c__make_call_L596_fn : CFunc :=
  { name := "_make_call"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 596
    lineEnd := 624
    params := ["call", "p_result", "failure"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "call") (.int 0)) (.binop .ne (.field (.var "call") "func") (.int 0)))])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.seq (.assignLocal "func" (.int 0)) (.seq (.assignLocal "args" (.int 0)) (.assignLocal "kwargs" (.int 0)))) (.seq (.ifElse (.binop .lt (.call "_interp_call_unpack" [(.var "call"), (.unop .addr (.var "func")), (.unop .addr (.var "args")), (.unop .addr (.var "kwargs"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "func") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "args") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "kwargs") (.int 0))])) (.seq (.exprStmt (.call "_PyXI_InitFailure" [(.var "failure"), (.var "_PyXI_ERR_OTHER"), (.int 0)])) (.seq (.exprStmt (.call "unwrap_not_shareable" [(.var "tstate"), (.var "failure")])) (.ret (.unop .neg (.int 1)))))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.callAssign "resobj" "PyObject_Call" [(.var "func"), (.var "args"), (.var "kwargs")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "kwargs")])) (.seq (.ifElse (.binop .eq (.var "resobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.var "resobj")) (.ret (.int 0))))))))))))) }

def c_Modules__interpretersmodule_c__make_call_L596_spec : Prop :=
  ∀ (h : CHeap) (o_call : Nat) (a_p_result : CVal) (a_failure : CVal),
    (((evalBinOp .lt (defaultCEnv "_interp_call_unpack" [(CVal.ptr o_call), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__make_call_L596_fn [(CVal.ptr o_call), a_p_result, a_failure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_interp_call_unpack" [(CVal.ptr o_call), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Call" [(CVal.int 0), (CVal.int 0), (CVal.int 0)] (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_interp_call_unpack" [(CVal.ptr o_call), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__make_call_L596_fn [(CVal.ptr o_call), a_p_result, a_failure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_interp_call_unpack" [(CVal.ptr o_call), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Call" [(CVal.int 0), (CVal.int 0), (CVal.int 0)] (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_interp_call_unpack" [(CVal.ptr o_call), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__make_call_L596_fn [(CVal.ptr o_call), a_p_result, a_failure] h = (CVal.int 0)))

theorem c_Modules__interpretersmodule_c__make_call_L596_thm : c_Modules__interpretersmodule_c__make_call_L596_spec := by unfold c_Modules__interpretersmodule_c__make_call_L596_spec c_Modules__interpretersmodule_c__make_call_L596_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:533-539` (`get_statement_from_cache`). -/
def c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_fn : CFunc :=
  { name := "get_statement_from_cache"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 533
    lineEnd := 539
    params := ["self", "operation"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.var "operation")])) (.seq (.assignLocal "cache" (.field (.field (.var "self") "connection") "statement_cache")) (.seq (.assignLocal "nargsf" (.binop .bor (.int 1) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.ret (.call "PyObject_Vectorcall" [(.var "cache"), (.binop .add (.var "args") (.int 1)), (.var "nargsf"), (.int 0)]))))) }

def c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_operation : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_fn [(CVal.ptr o_self), a_operation] h = (defaultCEnv "PyObject_Vectorcall" [(match (h.fields o_self "connection") with | CVal.ptr o => (h.fields o "statement_cache", h) | _ => (CVal.opaque (toString "field:" ++ toString "statement_cache") [(h.fields o_self "connection")], h)).1, (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), a_operation]) (CVal.int 1)), (evalBinOp .bor (CVal.int 1) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] h).1

theorem c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_thm : c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_spec := by unfold c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_spec c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:155-158` (`sre_lower_locale`). -/
def c_Modules__sre_sre_c_sre_lower_locale_L155_fn : CFunc :=
  { name := "sre_lower_locale"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 155
    lineEnd := 158
    params := ["ch"]
    body := (.ret (.ite (.binop .lt (.var "ch") (.int 256)) (.call "sre_tolower" [(.var "ch")]) (.var "ch"))) }

def c_Modules__sre_sre_c_sre_lower_locale_L155_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_lower_locale_L155_fn [a_ch] h = (if ((evalBinOp .lt a_ch (CVal.int 256))).truthy then ((defaultCEnv "sre_tolower" [a_ch] h).1, (defaultCEnv "sre_tolower" [a_ch] h).2) else (a_ch, h)).1

theorem c_Modules__sre_sre_c_sre_lower_locale_L155_thm : c_Modules__sre_sre_c_sre_lower_locale_L155_spec := by unfold c_Modules__sre_sre_c_sre_lower_locale_L155_spec c_Modules__sre_sre_c_sre_lower_locale_L155_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:160-163` (`sre_upper_locale`). -/
def c_Modules__sre_sre_c_sre_upper_locale_L160_fn : CFunc :=
  { name := "sre_upper_locale"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 160
    lineEnd := 163
    params := ["ch"]
    body := (.ret (.ite (.binop .lt (.var "ch") (.int 256)) (.call "sre_toupper" [(.var "ch")]) (.var "ch"))) }

def c_Modules__sre_sre_c_sre_upper_locale_L160_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_upper_locale_L160_fn [a_ch] h = (if ((evalBinOp .lt a_ch (CVal.int 256))).truthy then ((defaultCEnv "sre_toupper" [a_ch] h).1, (defaultCEnv "sre_toupper" [a_ch] h).2) else (a_ch, h)).1

theorem c_Modules__sre_sre_c_sre_upper_locale_L160_thm : c_Modules__sre_sre_c_sre_upper_locale_L160_spec := by unfold c_Modules__sre_sre_c_sre_upper_locale_L160_spec c_Modules__sre_sre_c_sre_upper_locale_L160_fn; c_wp

/-- Mirror of `Modules/_zoneinfo.c:766-774` (`zoneinfo_repr`). -/
def c_Modules__zoneinfo_c_zoneinfo_repr_L766_fn : CFunc :=
  { name := "zoneinfo_repr"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 766
    lineEnd := 774
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "key") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "PyUnicode_FromFormat" [(.str "%T(key=%R)"), (.var "self"), (.field (.var "self") "key")])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "self") "file_repr")]), (.binop .shl (.int 1) (.int 28))])])) (.ret (.call "PyUnicode_FromFormat" [(.str "%T.from_file(%U)"), (.var "self"), (.field (.var "self") "file_repr")]))))) }

def c_Modules__zoneinfo_c_zoneinfo_repr_L766_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .ne (h.fields o_op "key") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_repr_L766_fn [(CVal.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%T(key=%R)"), (CVal.ptr o_op), (h.fields o_op "key")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "key") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_repr_L766_fn [(CVal.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%T.from_file(%U)"), (CVal.ptr o_op), ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "__cwp_Py_TYPE" [(h.fields o_op "file_repr")] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "__cwp_Py_TYPE" [(h.fields o_op "file_repr")] h).2).2.fields o_op "file_repr")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "__cwp_Py_TYPE" [(h.fields o_op "file_repr")] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "__cwp_Py_TYPE" [(h.fields o_op "file_repr")] h).2).2).1))

theorem c_Modules__zoneinfo_c_zoneinfo_repr_L766_thm : c_Modules__zoneinfo_c_zoneinfo_repr_L766_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_repr_L766_spec c_Modules__zoneinfo_c_zoneinfo_repr_L766_fn; c_wp

/-- Mirror of `Modules/_zstd/compressor.c:679-712` (`_zstd_ZstdCompressor_flush_impl`). -/
def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn : CFunc :=
  { name := "_zstd_ZstdCompressor_flush_impl"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 679
    lineEnd := 712
    params := ["self", "mode"]
    body := (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "mode argument wrong value, it should be ZstdCompressor.FLUSH_FRAME or ZstdCompre")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.callAssign "ret" "indirect_call" [(.var "self"), (.int 0), (.var "mode")]) (.seq (.ifElse (.var "ret") (.assignField (.var "self") "last_mode" (.var "mode")) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.var "ret"))))))) }

def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_mode : CVal),
    (((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn [(CVal.ptr o_self), a_mode] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn [(CVal.ptr o_self), a_mode] h = (CVal.int 0))) ∧
    (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((defaultCEnv "indirect_call" [(CVal.ptr o_self), (CVal.int 0), a_mode] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h).2).1).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn [(CVal.ptr o_self), a_mode] h = (defaultCEnv "indirect_call" [(CVal.ptr o_self), (CVal.int 0), a_mode] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h).2).1)) ∧
    (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((defaultCEnv "indirect_call" [(CVal.ptr o_self), (CVal.int 0), a_mode] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h).2).1).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn [(CVal.ptr o_self), a_mode] h = (defaultCEnv "indirect_call" [(CVal.ptr o_self), (CVal.int 0), a_mode] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h).2).1))

theorem c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_thm : c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_spec := by unfold c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_spec c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn; c_wp

/-- Mirror of `Modules/cmathmodule.c:412-421` (`cmath_cos_impl`). -/
def c_Modules_cmathmodule_c_cmath_cos_impl_L412_fn : CFunc :=
  { name := "cmath_cos_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 412
    lineEnd := 421
    params := ["module", "z"]
    body := (.seq (.assignField (.var "r") "real" (.unop .neg (.field (.var "z") "imag"))) (.seq (.assignField (.var "r") "imag" (.field (.var "z") "real")) (.seq (.callAssign "r" "cmath_cosh_impl" [(.var "module"), (.var "r")]) (.ret (.var "r"))))) }

def c_Modules_cmathmodule_c_cmath_cos_impl_L412_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    callCFuncRet c_Modules_cmathmodule_c_cmath_cos_impl_L412_fn [a_module, (CVal.ptr o_z)] h = (defaultCEnv "cmath_cosh_impl" [a_module, CVal.null] (match CVal.null with | CVal.ptr o => (match CVal.null with | CVal.ptr o => h.setField o "real" (evalUnOp .neg (h.fields o_z "imag")) | _ => h).setField o "imag" ((match CVal.null with | CVal.ptr o => h.setField o "real" (evalUnOp .neg (h.fields o_z "imag")) | _ => h).fields o_z "real") | _ => (match CVal.null with | CVal.ptr o => h.setField o "real" (evalUnOp .neg (h.fields o_z "imag")) | _ => h))).1

theorem c_Modules_cmathmodule_c_cmath_cos_impl_L412_thm : c_Modules_cmathmodule_c_cmath_cos_impl_L412_spec := by unfold c_Modules_cmathmodule_c_cmath_cos_impl_L412_spec c_Modules_cmathmodule_c_cmath_cos_impl_L412_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1290-1304` (`stack_overflow`). -/
def c_Modules_faulthandler_c_stack_overflow_L1290_fn : CFunc :=
  { name := "stack_overflow"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1290
    lineEnd := 1304
    params := ["min_sp", "max_sp", "depth"]
    body := (.seq (.assignLocal "sp" (.unop .addr (.var "buffer"))) (.seq (.ifElse (.binop .or (.binop .lt (.var "sp") (.var "min_sp")) (.binop .lt (.var "max_sp") (.var "sp"))) (.ret (.var "sp")) .nop) (.seq (.assignIndex (.var "buffer") (.int 0) (.int 1)) (.seq (.assignIndex (.var "buffer") (.int 4095) (.int 0)) (.ret (.call "stack_overflow" [(.var "min_sp"), (.var "max_sp"), (.var "depth")])))))) }

def c_Modules_faulthandler_c_stack_overflow_L1290_spec : Prop :=
  ∀ (h : CHeap) (a_min_sp : CVal) (a_max_sp : CVal) (a_depth : CVal),
    (((evalBinOp .or (evalBinOp .lt (evalUnOp .addr CVal.null) a_min_sp) (evalBinOp .lt a_max_sp (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_stack_overflow_L1290_fn [a_min_sp, a_max_sp, a_depth] h = (evalUnOp .addr CVal.null))) ∧
    (((evalBinOp .or (evalBinOp .lt (evalUnOp .addr CVal.null) a_min_sp) (evalBinOp .lt a_max_sp (evalUnOp .addr CVal.null)))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_stack_overflow_L1290_fn [a_min_sp, a_max_sp, a_depth] h = (defaultCEnv "stack_overflow" [a_min_sp, a_max_sp, a_depth] (match CVal.null, (CVal.int 4095) with | CVal.ptr o, CVal.int i => (match CVal.null, (CVal.int 0) with | CVal.ptr o, CVal.int i => h.setArr o i (CVal.int 1) | _, _ => h).setArr o i (CVal.int 0) | _, _ => (match CVal.null, (CVal.int 0) with | CVal.ptr o, CVal.int i => h.setArr o i (CVal.int 1) | _, _ => h))).1))

theorem c_Modules_faulthandler_c_stack_overflow_L1290_thm : c_Modules_faulthandler_c_stack_overflow_L1290_spec := by unfold c_Modules_faulthandler_c_stack_overflow_L1290_spec c_Modules_faulthandler_c_stack_overflow_L1290_fn; c_wp

/-- Mirror of `Modules/getbuildinfo.c:45-61` (`Py_GetBuildInfo`). -/
def c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_fn : CFunc :=
  { name := "Py_GetBuildInfo"
    pyFile := "Modules/getbuildinfo.c"
    lineStart := 45
    lineEnd := 61
    params := []
    body := (.seq (.ifElse (.var "initialized") (.ret (.var "buildinfo")) .nop) (.seq (.assignLocal "initialized" (.int 1)) (.seq (.callAssign "revision" "_Py_gitversion" []) (.seq (.assignLocal "sep" (.ite (.unop .deref (.var "revision")) (.str ":") (.str ""))) (.seq (.callAssign "gitid" "_Py_gitidentifier" []) (.seq (.ifElse (.unop .not (.unop .deref (.var "gitid"))) (.assignLocal "gitid" (.str "main")) .nop) (.seq (.exprStmt (.call "PyOS_snprintf" [(.var "buildinfo"), (.opaque "sizeof_" []), (.str "%s%s%s, %.20s, %.9s"), (.var "gitid"), (.var "sep"), (.var "revision"), (.str "Dec 21 2026")])) (.ret (.var "buildinfo"))))))))) }

def c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_spec : Prop :=
  ∀ (h : CHeap),
    ((CVal.null).truthy = true → (callCFuncRet c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_fn [] h = CVal.null)) ∧
    ((CVal.null).truthy = false → ((evalUnOp .not (evalUnOp .deref (defaultCEnv "_Py_gitidentifier" [] (if ((evalUnOp .deref (defaultCEnv "_Py_gitversion" [] h).1)).truthy then ((CVal.str ":"), (defaultCEnv "_Py_gitversion" [] h).2) else ((CVal.str ""), (defaultCEnv "_Py_gitversion" [] h).2)).2).1))).truthy = true → (callCFuncRet c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_fn [] h = CVal.null)) ∧
    ((CVal.null).truthy = false → ((evalUnOp .not (evalUnOp .deref (defaultCEnv "_Py_gitidentifier" [] (if ((evalUnOp .deref (defaultCEnv "_Py_gitversion" [] h).1)).truthy then ((CVal.str ":"), (defaultCEnv "_Py_gitversion" [] h).2) else ((CVal.str ""), (defaultCEnv "_Py_gitversion" [] h).2)).2).1))).truthy = false → (callCFuncRet c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_fn [] h = CVal.null))

theorem c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_thm : c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_spec := by unfold c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_spec c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:2115-2118` (`long_add_would_overflow`). -/
def c_Modules_mathmodule_c_long_add_would_overflow_L2115_fn : CFunc :=
  { name := "long_add_would_overflow"
    pyFile := "Modules/mathmodule.c"
    lineStart := 2115
    lineEnd := 2118
    params := ["a", "b"]
    body := (.ret (.ite (.binop .gt (.var "a") (.int 0)) (.binop .gt (.var "b") (.binop .sub (.int 9223372036854775807) (.var "a"))) (.binop .lt (.var "b") (.binop .sub (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "a"))))) }

def c_Modules_mathmodule_c_long_add_would_overflow_L2115_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    callCFuncRet c_Modules_mathmodule_c_long_add_would_overflow_L2115_fn [a_a, a_b] h = (if ((evalBinOp .gt a_a (CVal.int 0))).truthy then ((evalBinOp .gt a_b (evalBinOp .sub (CVal.int 9223372036854775807) a_a)), h) else ((evalBinOp .lt a_b (evalBinOp .sub (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1)) a_a)), h)).1

theorem c_Modules_mathmodule_c_long_add_would_overflow_L2115_thm : c_Modules_mathmodule_c_long_add_would_overflow_L2115_spec := by unfold c_Modules_mathmodule_c_long_add_would_overflow_L2115_spec c_Modules_mathmodule_c_long_add_would_overflow_L2115_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:237-241` (`have_handler`). -/
def c_Modules_pyexpat_c_have_handler_L237_fn : CFunc :=
  { name := "have_handler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 237
    lineEnd := 241
    params := ["self", "type"]
    body := (.seq (.assignLocal "handler" (.index (.field (.var "self") "handlers") (.var "type"))) (.ret (.binop .ne (.var "handler") (.int 0)))) }

def c_Modules_pyexpat_c_have_handler_L237_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (i_type : Int),
    callCFuncRet c_Modules_pyexpat_c_have_handler_L237_fn [(CVal.ptr o_self), (CVal.int i_type)] h = (evalBinOp .ne (match (h.fields o_self "handlers"), (CVal.int i_type) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_self "handlers"), (CVal.int i_type)], h)).1 (CVal.int 0))

theorem c_Modules_pyexpat_c_have_handler_L237_thm : c_Modules_pyexpat_c_have_handler_L237_spec := by unfold c_Modules_pyexpat_c_have_handler_L237_spec c_Modules_pyexpat_c_have_handler_L237_fn; c_wp

/-- Mirror of `Modules/timemodule.c:1770-1778` (`get_zone`). -/
def c_Modules_timemodule_c_get_zone_L1770_fn : CFunc :=
  { name := "get_zone"
    pyFile := "Modules/timemodule.c"
    lineStart := 1770
    lineEnd := 1778
    params := ["zone", "n", "p"]
    body := (.exprStmt (.call "strncpy" [(.var "zone"), (.ite (.field (.var "p") "tm_zone") (.field (.var "p") "tm_zone") (.str "   ")), (.var "n")])) }

def c_Modules_timemodule_c_get_zone_L1770_spec : Prop :=
  ∀ (h : CHeap) (a_zone : CVal) (a_n : CVal) (o_p : Nat),
    (callCFuncHeap c_Modules_timemodule_c_get_zone_L1770_fn [a_zone, a_n, (CVal.ptr o_p)] h).fields = ((defaultCEnv "strncpy" [a_zone, (if ((h.fields o_p "tm_zone")).truthy then ((h.fields o_p "tm_zone"), h) else ((CVal.str "   "), h)).1, a_n] (if ((h.fields o_p "tm_zone")).truthy then ((h.fields o_p "tm_zone"), h) else ((CVal.str "   "), h)).2).2).fields ∧
    (callCFuncHeap c_Modules_timemodule_c_get_zone_L1770_fn [a_zone, a_n, (CVal.ptr o_p)] h).exc = ((defaultCEnv "strncpy" [a_zone, (if ((h.fields o_p "tm_zone")).truthy then ((h.fields o_p "tm_zone"), h) else ((CVal.str "   "), h)).1, a_n] (if ((h.fields o_p "tm_zone")).truthy then ((h.fields o_p "tm_zone"), h) else ((CVal.str "   "), h)).2).2).exc

theorem c_Modules_timemodule_c_get_zone_L1770_thm : c_Modules_timemodule_c_get_zone_L1770_spec := by unfold c_Modules_timemodule_c_get_zone_L1770_spec c_Modules_timemodule_c_get_zone_L1770_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:358-365` (`_PyLazyImport_IsResolving`). -/
def c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_fn : CFunc :=
  { name := "_PyLazyImport_IsResolving"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 358
    lineEnd := 365
    params := ["tstate", "op"]
    body := (.seq (.assignLocal "ts" (.var "tstate")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "active" (.ite (.binop .eq (.field (.var "ts") "lazy_imports") (.int 0)) (.int 0) (.call "PySet_Contains" [(.field (.var "ts") "lazy_imports"), (.var "op")]))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "active")))))) }

def c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_op : CVal),
    callCFuncRet c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_fn [(CVal.ptr o_tstate), a_op] h = (if ((evalBinOp .eq (h.fields o_tstate "lazy_imports") (CVal.int 0))).truthy then ((CVal.int 0), h) else ((defaultCEnv "PySet_Contains" [(h.fields o_tstate "lazy_imports"), a_op] h).1, (defaultCEnv "PySet_Contains" [(h.fields o_tstate "lazy_imports"), a_op] h).2)).1

theorem c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_thm : c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_spec := by unfold c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_spec c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_fn; c_wp

/-- Mirror of `Objects/boolobject.c:21-24` (`PyBool_FromLong`). -/
def c_Objects_boolobject_c_PyBool_FromLong_L21_fn : CFunc :=
  { name := "PyBool_FromLong"
    pyFile := "Objects/boolobject.c"
    lineStart := 21
    lineEnd := 24
    params := ["ok"]
    body := (.ret (.ite (.var "ok") (.unop .addr (.bool true)) (.unop .addr (.bool false)))) }

def c_Objects_boolobject_c_PyBool_FromLong_L21_spec : Prop :=
  ∀ (h : CHeap) (a_ok : CVal),
    callCFuncRet c_Objects_boolobject_c_PyBool_FromLong_L21_fn [a_ok] h = (if (a_ok).truthy then ((evalUnOp .addr (CVal.bool true)), h) else ((evalUnOp .addr (CVal.bool false)), h)).1

theorem c_Objects_boolobject_c_PyBool_FromLong_L21_thm : c_Objects_boolobject_c_PyBool_FromLong_L21_spec := by unfold c_Objects_boolobject_c_PyBool_FromLong_L21_spec c_Objects_boolobject_c_PyBool_FromLong_L21_fn; c_wp

/-- Mirror of `Objects/genobject.c:918-923` (`gen_getrunning`). -/
def c_Objects_genobject_c_gen_getrunning_L918_fn : CFunc :=
  { name := "gen_getrunning"
    pyFile := "Objects/genobject.c"
    lineStart := 918
    lineEnd := 923
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.ret (.ite (.binop .eq (.var "frame_state") (.var "FRAME_EXECUTING")) (.unop .addr (.bool true)) (.unop .addr (.bool false)))))) }

def c_Objects_genobject_c_gen_getrunning_L918_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_getrunning_L918_fn [(CVal.ptr o_self), a__unused_ignored] h = (if ((evalBinOp .eq (h.fields o_self "gi_frame_state") CVal.null)).truthy then ((evalUnOp .addr (CVal.bool true)), h) else ((evalUnOp .addr (CVal.bool false)), h)).1

theorem c_Objects_genobject_c_gen_getrunning_L918_thm : c_Objects_genobject_c_gen_getrunning_L918_spec := by unfold c_Objects_genobject_c_gen_getrunning_L918_spec c_Objects_genobject_c_gen_getrunning_L918_fn; c_wp

/-- Mirror of `Objects/genobject.c:926-931` (`gen_getsuspended`). -/
def c_Objects_genobject_c_gen_getsuspended_L926_fn : CFunc :=
  { name := "gen_getsuspended"
    pyFile := "Objects/genobject.c"
    lineStart := 926
    lineEnd := 931
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.ret (.ite (.binop .and (.binop .ge (.var "frame_state") (.var "FRAME_SUSPENDED")) (.binop .le (.var "frame_state") (.var "FRAME_SUSPENDED_YIELD_FROM_LOCKED"))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))))) }

def c_Objects_genobject_c_gen_getsuspended_L926_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_getsuspended_L926_fn [(CVal.ptr o_self), a__unused_ignored] h = (if ((evalBinOp .and (evalBinOp .ge (h.fields o_self "gi_frame_state") CVal.null) (evalBinOp .le (h.fields o_self "gi_frame_state") CVal.null))).truthy then ((evalUnOp .addr (CVal.bool true)), h) else ((evalUnOp .addr (CVal.bool false)), h)).1

theorem c_Objects_genobject_c_gen_getsuspended_L926_thm : c_Objects_genobject_c_gen_getsuspended_L926_spec := by unfold c_Objects_genobject_c_gen_getsuspended_L926_spec c_Objects_genobject_c_gen_getsuspended_L926_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:109-113` (`_PyPegen_seq_last_item`). -/
def c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_fn : CFunc :=
  { name := "_PyPegen_seq_last_item"
    pyFile := "Parser/action_helpers.c"
    lineStart := 109
    lineEnd := 113
    params := ["seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.ret (.index (.field (.var "seq") "elements") (.binop .sub (.var "len") (.int 1))))) }

def c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat),
    (callCFuncHeap c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_fn [(CVal.ptr o_seq)] h).fields = ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2).fields ∧
    (callCFuncHeap c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_fn [(CVal.ptr o_seq)] h).exc = ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2).exc

theorem c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_thm : c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_spec c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:116-119` (`_PyPegen_seq_first_item`). -/
def c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_fn : CFunc :=
  { name := "_PyPegen_seq_first_item"
    pyFile := "Parser/action_helpers.c"
    lineStart := 116
    lineEnd := 119
    params := ["seq"]
    body := (.ret (.index (.field (.var "seq") "elements") (.int 0))) }

def c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat),
    callCFuncRet c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_fn [(CVal.ptr o_seq)] h = (match (h.fields o_seq "elements"), (CVal.int 0) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_seq "elements"), (CVal.int 0)], h)).1

theorem c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_thm : c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_spec c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_fn; c_wp

/-- Mirror of `Python/ast_preprocess.c:37-41` (`get_cf_finally_top`). -/
def c_Python_ast_preprocess_c_get_cf_finally_top_L37_fn : CFunc :=
  { name := "get_cf_finally_top"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 37
    lineEnd := 41
    params := ["state"]
    body := (.seq (.assignLocal "idx" (.field (.var "state") "cf_finally_used")) (.ret (.binop .add (.field (.field (.var "state") "cf_finally") "array") (.var "idx")))) }

def c_Python_ast_preprocess_c_get_cf_finally_top_L37_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    callCFuncRet c_Python_ast_preprocess_c_get_cf_finally_top_L37_fn [(CVal.ptr o_state)] h = (evalBinOp .add (match (h.fields o_state "cf_finally") with | CVal.ptr o => (h.fields o "array", h) | _ => (CVal.opaque (toString "field:" ++ toString "array") [(h.fields o_state "cf_finally")], h)).1 (h.fields o_state "cf_finally_used"))

theorem c_Python_ast_preprocess_c_get_cf_finally_top_L37_thm : c_Python_ast_preprocess_c_get_cf_finally_top_L37_spec := by unfold c_Python_ast_preprocess_c_get_cf_finally_top_L37_spec c_Python_ast_preprocess_c_get_cf_finally_top_L37_fn; c_wp

/-- Mirror of `Objects/methodobject.c:208-214` (`meth_get__text_signature__`). -/
def c_Objects_methodobject_c_meth_get__text_signature___L208_fn : CFunc :=
  { name := "meth_get__text_signature__"
    pyFile := "Objects/methodobject.c"
    lineStart := 208
    lineEnd := 214
    params := ["self", "closure"]
    body := (.seq (.assignLocal "m" (.var "self")) (.ret (.call "_PyType_GetTextSignatureFromInternalDoc" [(.field (.field (.var "m") "m_ml") "ml_name"), (.field (.field (.var "m") "m_ml") "ml_doc"), (.field (.field (.var "m") "m_ml") "ml_flags")]))) }

def c_Objects_methodobject_c_meth_get__text_signature___L208_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_methodobject_c_meth_get__text_signature___L208_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "_PyType_GetTextSignatureFromInternalDoc" [(match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_name") [(h.fields o_self "m_ml")], h)).1, (match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_doc", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_doc") [(h.fields o_self "m_ml")], h)).1, (match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_flags", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_flags") [(h.fields o_self "m_ml")], h)).1] h).1

theorem c_Objects_methodobject_c_meth_get__text_signature___L208_thm : c_Objects_methodobject_c_meth_get__text_signature___L208_spec := by unfold c_Objects_methodobject_c_meth_get__text_signature___L208_spec c_Objects_methodobject_c_meth_get__text_signature___L208_fn; c_wp

/-- Mirror of `Objects/methodobject.c:217-221` (`meth_get__doc__`). -/
def c_Objects_methodobject_c_meth_get__doc___L217_fn : CFunc :=
  { name := "meth_get__doc__"
    pyFile := "Objects/methodobject.c"
    lineStart := 217
    lineEnd := 221
    params := ["self", "closure"]
    body := (.seq (.assignLocal "m" (.var "self")) (.ret (.call "_PyType_GetDocFromInternalDoc" [(.field (.field (.var "m") "m_ml") "ml_name"), (.field (.field (.var "m") "m_ml") "ml_doc")]))) }

def c_Objects_methodobject_c_meth_get__doc___L217_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_methodobject_c_meth_get__doc___L217_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "_PyType_GetDocFromInternalDoc" [(match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_name") [(h.fields o_self "m_ml")], h)).1, (match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_doc", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_doc") [(h.fields o_self "m_ml")], h)).1] h).1

theorem c_Objects_methodobject_c_meth_get__doc___L217_thm : c_Objects_methodobject_c_meth_get__doc___L217_spec := by unfold c_Objects_methodobject_c_meth_get__doc___L217_spec c_Objects_methodobject_c_meth_get__doc___L217_fn; c_wp

/-- Mirror of `Objects/methodobject.c:224-228` (`meth_get__name__`). -/
def c_Objects_methodobject_c_meth_get__name___L224_fn : CFunc :=
  { name := "meth_get__name__"
    pyFile := "Objects/methodobject.c"
    lineStart := 224
    lineEnd := 228
    params := ["self", "closure"]
    body := (.seq (.assignLocal "m" (.var "self")) (.ret (.call "PyUnicode_FromString" [(.field (.field (.var "m") "m_ml") "ml_name")]))) }

def c_Objects_methodobject_c_meth_get__name___L224_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_methodobject_c_meth_get__name___L224_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyUnicode_FromString" [(match (h.fields o_self "m_ml") with | CVal.ptr o => (h.fields o "ml_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_name") [(h.fields o_self "m_ml")], h)).1] h).1

theorem c_Objects_methodobject_c_meth_get__name___L224_thm : c_Objects_methodobject_c_meth_get__name___L224_spec := by unfold c_Objects_methodobject_c_meth_get__name___L224_spec c_Objects_methodobject_c_meth_get__name___L224_fn; c_wp

/-- Mirror of `Objects/object.c:2268-2271` (`PyObject_Dir`). -/
def c_Objects_object_c_PyObject_Dir_L2268_fn : CFunc :=
  { name := "PyObject_Dir"
    pyFile := "Objects/object.c"
    lineStart := 2268
    lineEnd := 2271
    params := ["obj"]
    body := (.ret (.ite (.binop .eq (.var "obj") (.int 0)) (.call "_dir_locals" []) (.call "_dir_object" [(.var "obj")]))) }

def c_Objects_object_c_PyObject_Dir_L2268_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_object_c_PyObject_Dir_L2268_fn [a_obj] h = (if ((evalBinOp .eq a_obj (CVal.int 0))).truthy then ((defaultCEnv "_dir_locals" [] h).1, (defaultCEnv "_dir_locals" [] h).2) else ((defaultCEnv "_dir_object" [a_obj] h).1, (defaultCEnv "_dir_object" [a_obj] h).2)).1

theorem c_Objects_object_c_PyObject_Dir_L2268_thm : c_Objects_object_c_PyObject_Dir_L2268_spec := by unfold c_Objects_object_c_PyObject_Dir_L2268_spec c_Objects_object_c_PyObject_Dir_L2268_fn; c_wp

/-- Mirror of `Objects/stringlib/transmogrify.h:222-248` (`stringlib_zfill_impl`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn : CFunc :=
  { name := "stringlib_zfill_impl"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 222
    lineEnd := 248
    params := ["self", "width"]
    body := (.seq (.ifElse (.binop .ge (.call "STRINGLIB_LEN" [(.opaque "RecoveryExpr" [])]) (.opaque "RecoveryExpr" [])) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.ifElse (.opaque "RecoveryExpr" []) .nop .nop))) }

def c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_width : CVal),
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).1 (CVal.opaque "RecoveryExpr" []))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h = (defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] (defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).2).1)) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).1 (CVal.opaque "RecoveryExpr" []))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h = (CVal.int 0))) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).1 (CVal.opaque "RecoveryExpr" []))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h).fields = ((defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).2).fields ∧ (callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h).exc = ((defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).2).exc)) ∧
    (((evalBinOp .ge (defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).1 (CVal.opaque "RecoveryExpr" []))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h).fields = ((defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).2).fields ∧ (callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn [a_self, a_width] h).exc = ((defaultCEnv "STRINGLIB_LEN" [(CVal.opaque "RecoveryExpr" [])] h).2).exc))

theorem c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_thm : c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_spec c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_fn; c_wp

/-- Mirror of `Objects/stringlib/unicode_format.h:1156-1194` (`fieldnameiter_next`). -/
def c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn : CFunc :=
  { name := "fieldnameiter_next"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 1156
    lineEnd := 1194
    params := ["op"]
    body := (.seq (.assignLocal "it" (.opaque "RecoveryExpr" [])) (.ifElse (.binop .or (.binop .eq (.var "result") (.int 0)) (.binop .eq (.var "result") (.int 1))) (.ret (.int 0)) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.ret (.var "result")))))) }

def c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn [a_op] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn [a_op] h = CVal.null)) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn [a_op] h = CVal.null)) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn [a_op] h = CVal.null)) ∧
    (((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (CVal.int 1)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn [a_op] h = CVal.null))

theorem c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_thm : c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_spec := by unfold c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_spec c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_fn; c_wp

/-- Mirror of `Python/ceval.c:2633-2640` (`_PyEval_GetBuiltins`). -/
def c_Python_ceval_c__PyEval_GetBuiltins_L2633_fn : CFunc :=
  { name := "_PyEval_GetBuiltins"
    pyFile := "Python/ceval.c"
    lineStart := 2633
    lineEnd := 2640
    params := ["tstate"]
    body := (.seq (.callAssign "frame" "_PyThreadState_GetFrame" [(.var "tstate")]) (.seq (.ifElse (.binop .ne (.var "frame") (.int 0)) (.ret (.field (.var "frame") "f_builtins")) .nop) (.ret (.field (.field (.var "tstate") "interp") "builtins")))) }

def c_Python_ceval_c__PyEval_GetBuiltins_L2633_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_GetBuiltins_L2633_fn [(CVal.ptr o_tstate)] h = (match (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).1 with | CVal.ptr o => ((defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2.fields o "f_builtins", (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "f_builtins") [(defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).1], (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2)).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_GetBuiltins_L2633_fn [(CVal.ptr o_tstate)] h = (match ((defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp") with | CVal.ptr o => ((defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2.fields o "builtins", (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "builtins") [((defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")], (defaultCEnv "_PyThreadState_GetFrame" [(CVal.ptr o_tstate)] h).2)).1))

theorem c_Python_ceval_c__PyEval_GetBuiltins_L2633_thm : c_Python_ceval_c__PyEval_GetBuiltins_L2633_spec := by unfold c_Python_ceval_c__PyEval_GetBuiltins_L2633_spec c_Python_ceval_c__PyEval_GetBuiltins_L2633_fn; c_wp

/-- Mirror of `Python/fileutils.c:350-353` (`_Py_ResetForceASCII`). -/
def c_Python_fileutils_c__Py_ResetForceASCII_L350_fn : CFunc :=
  { name := "_Py_ResetForceASCII"
    pyFile := "Python/fileutils.c"
    lineStart := 350
    lineEnd := 353
    params := []
    body := (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.unop .neg (.int 1))) }

def c_Python_fileutils_c__Py_ResetForceASCII_L350_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_fileutils_c__Py_ResetForceASCII_L350_fn [] h).fields = ((match (match CVal.null with | CVal.ptr o => (h.fields o "fileutils", h) | _ => (CVal.opaque (toString "field:" ++ toString "fileutils") [CVal.null], h)).1 with | CVal.ptr o => h.setField o "force_ascii" (evalUnOp .neg (CVal.int 1)) | _ => h)).fields ∧
    (callCFuncHeap c_Python_fileutils_c__Py_ResetForceASCII_L350_fn [] h).exc = ((match (match CVal.null with | CVal.ptr o => (h.fields o "fileutils", h) | _ => (CVal.opaque (toString "field:" ++ toString "fileutils") [CVal.null], h)).1 with | CVal.ptr o => h.setField o "force_ascii" (evalUnOp .neg (CVal.int 1)) | _ => h)).exc

theorem c_Python_fileutils_c__Py_ResetForceASCII_L350_thm : c_Python_fileutils_c__Py_ResetForceASCII_L350_spec := by unfold c_Python_fileutils_c__Py_ResetForceASCII_L350_spec c_Python_fileutils_c__Py_ResetForceASCII_L350_fn; c_wp

/-- Mirror of `Python/fileutils.c:423-426` (`_Py_ResetForceASCII`). -/
def c_Python_fileutils_c__Py_ResetForceASCII_L423_fn : CFunc :=
  { name := "_Py_ResetForceASCII"
    pyFile := "Python/fileutils.c"
    lineStart := 423
    lineEnd := 426
    params := []
    body := (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.unop .neg (.int 1))) }

def c_Python_fileutils_c__Py_ResetForceASCII_L423_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_fileutils_c__Py_ResetForceASCII_L423_fn [] h).fields = ((match (match CVal.null with | CVal.ptr o => (h.fields o "fileutils", h) | _ => (CVal.opaque (toString "field:" ++ toString "fileutils") [CVal.null], h)).1 with | CVal.ptr o => h.setField o "force_ascii" (evalUnOp .neg (CVal.int 1)) | _ => h)).fields ∧
    (callCFuncHeap c_Python_fileutils_c__Py_ResetForceASCII_L423_fn [] h).exc = ((match (match CVal.null with | CVal.ptr o => (h.fields o "fileutils", h) | _ => (CVal.opaque (toString "field:" ++ toString "fileutils") [CVal.null], h)).1 with | CVal.ptr o => h.setField o "force_ascii" (evalUnOp .neg (CVal.int 1)) | _ => h)).exc

theorem c_Python_fileutils_c__Py_ResetForceASCII_L423_thm : c_Python_fileutils_c__Py_ResetForceASCII_L423_spec := by unfold c_Python_fileutils_c__Py_ResetForceASCII_L423_spec c_Python_fileutils_c__Py_ResetForceASCII_L423_fn; c_wp

/-- Mirror of `Python/gc.c:680-683` (`has_legacy_finalizer`). -/
def c_Python_gc_c_has_legacy_finalizer_L680_fn : CFunc :=
  { name := "has_legacy_finalizer"
    pyFile := "Python/gc.c"
    lineStart := 680
    lineEnd := 683
    params := ["op"]
    body := (.ret (.binop .ne (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_del") (.int 0))) }

def c_Python_gc_c_has_legacy_finalizer_L680_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Python_gc_c_has_legacy_finalizer_L680_fn [(CVal.ptr o_op)] h = (evalBinOp .ne (match (h.fields o_op "__type__") with | CVal.ptr o => (h.fields o "tp_del", h) | _ => (CVal.opaque (toString "field:" ++ toString "tp_del") [(h.fields o_op "__type__")], h)).1 (CVal.int 0))

theorem c_Python_gc_c_has_legacy_finalizer_L680_thm : c_Python_gc_c_has_legacy_finalizer_L680_spec := by unfold c_Python_gc_c_has_legacy_finalizer_L680_spec c_Python_gc_c_has_legacy_finalizer_L680_fn; c_wp

/-- Mirror of `Python/hamt.c:2501-2509` (`hamt_baseiter_tp_len`). -/
def c_Python_hamt_c_hamt_baseiter_tp_len_L2501_fn : CFunc :=
  { name := "hamt_baseiter_tp_len"
    pyFile := "Python/hamt.c"
    lineStart := 2501
    lineEnd := 2509
    params := ["op"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "it") "hi_obj") (.int 0)) (.ret (.int 0)) .nop) (.ret (.field (.field (.var "it") "hi_obj") "h_count")))) }

def c_Python_hamt_c_hamt_baseiter_tp_len_L2501_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "hi_obj") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_baseiter_tp_len_L2501_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_op "hi_obj") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_baseiter_tp_len_L2501_fn [(CVal.ptr o_op)] h = (match (h.fields o_op "hi_obj") with | CVal.ptr o => (h.fields o "h_count", h) | _ => (CVal.opaque (toString "field:" ++ toString "h_count") [(h.fields o_op "hi_obj")], h)).1))

theorem c_Python_hamt_c_hamt_baseiter_tp_len_L2501_thm : c_Python_hamt_c_hamt_baseiter_tp_len_L2501_spec := by unfold c_Python_hamt_c_hamt_baseiter_tp_len_L2501_spec c_Python_hamt_c_hamt_baseiter_tp_len_L2501_fn; c_wp

/-- Mirror of `Python/importdl.c:154-176` (`_Py_ext_module_loader_info_init_for_builtin`). -/
def c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_fn : CFunc :=
  { name := "_Py_ext_module_loader_info_init_for_builtin"
    pyFile := "Python/importdl.c"
    lineStart := 154
    lineEnd := 176
    params := ["info", "name"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "PyUnicode_GetLength" [(.var "name")]) (.int 0))])) (.seq (.callAssign "name_encoded" "PyUnicode_AsEncodedString" [(.var "name"), (.str "ascii"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "name_encoded") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.int 0))))))) }

def c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_spec : Prop :=
  ∀ (h : CHeap) (a_info : CVal) (o_name : Nat),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsEncodedString" [(CVal.ptr o_name), (CVal.str "ascii"), (CVal.int 0)] (defaultCEnv "PyUnicode_GetLength" [(CVal.ptr o_name)] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_fn [a_info, (CVal.ptr o_name)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_AsEncodedString" [(CVal.ptr o_name), (CVal.str "ascii"), (CVal.int 0)] (defaultCEnv "PyUnicode_GetLength" [(CVal.ptr o_name)] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_fn [a_info, (CVal.ptr o_name)] h = (CVal.int 0)))

theorem c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_thm : c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_spec := by unfold c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_spec c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:158-162` (`_PyInstructionSequence_GetInstruction`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_fn : CFunc :=
  { name := "_PyInstructionSequence_GetInstruction"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 158
    lineEnd := 162
    params := ["seq", "pos"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "pos") (.int 0)) (.binop .lt (.var "pos") (.field (.var "seq") "s_used")))])) (.ret (.index (.field (.var "seq") "s_instrs") (.var "pos")))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat) (i_pos : Int),
    callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_fn [(CVal.ptr o_seq), (CVal.int i_pos)] h = (match (h.fields o_seq "s_instrs"), (CVal.int i_pos) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_seq "s_instrs"), (CVal.int i_pos)], h)).1

theorem c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_thm : c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_spec c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_fn; c_wp

/-- Mirror of `Python/pathconfig.c:276-285` (`Py_GetPath`). -/
def c_Python_pathconfig_c_Py_GetPath_L276_fn : CFunc :=
  { name := "Py_GetPath"
    pyFile := "Python/pathconfig.c"
    lineStart := 276
    lineEnd := 285
    params := []
    body := (.seq (.ifElse (.field (.var "_Py_path_config") "module_search_path") (.ret (.field (.var "_Py_path_config") "module_search_path")) .nop) (.ret (.field (.var "_Py_path_config") "calculated_module_search_path"))) }

def c_Python_pathconfig_c_Py_GetPath_L276_spec : Prop :=
  ∀ (h : CHeap),
    (((match CVal.null with | CVal.ptr o => (h.fields o "module_search_path", h) | _ => (CVal.opaque (toString "field:" ++ toString "module_search_path") [CVal.null], h)).1).truthy = true → (callCFuncRet c_Python_pathconfig_c_Py_GetPath_L276_fn [] h = (match CVal.null with | CVal.ptr o => (h.fields o "module_search_path", h) | _ => (CVal.opaque (toString "field:" ++ toString "module_search_path") [CVal.null], h)).1)) ∧
    (((match CVal.null with | CVal.ptr o => (h.fields o "module_search_path", h) | _ => (CVal.opaque (toString "field:" ++ toString "module_search_path") [CVal.null], h)).1).truthy = false → (callCFuncRet c_Python_pathconfig_c_Py_GetPath_L276_fn [] h = (match CVal.null with | CVal.ptr o => (h.fields o "calculated_module_search_path", h) | _ => (CVal.opaque (toString "field:" ++ toString "calculated_module_search_path") [CVal.null], h)).1))

theorem c_Python_pathconfig_c_Py_GetPath_L276_thm : c_Python_pathconfig_c_Py_GetPath_L276_spec := by unfold c_Python_pathconfig_c_Py_GetPath_L276_spec c_Python_pathconfig_c_Py_GetPath_L276_fn; c_wp

/-- Mirror of `Python/slots.c:91-96` (`_PySlotIterator_SawSlot`). -/
def c_Python_slots_c__PySlotIterator_SawSlot_L91_fn : CFunc :=
  { name := "_PySlotIterator_SawSlot"
    pyFile := "Python/slots.c"
    lineStart := 91
    lineEnd := 96
    params := ["it", "id"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "id") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "id") (.int 111))])) (.ret (.binop .band (.index (.field (.var "it") "seen") (.call "seen_index" [(.var "id")])) (.call "seen_mask" [(.var "id")]))))) }

def c_Python_slots_c__PySlotIterator_SawSlot_L91_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat) (a_id : CVal),
    callCFuncRet c_Python_slots_c__PySlotIterator_SawSlot_L91_fn [(CVal.ptr o_it), a_id] h = (evalBinOp .band (match (h.fields o_it "seen"), (defaultCEnv "seen_index" [a_id] h).1 with | CVal.ptr o, CVal.int i => ((defaultCEnv "seen_index" [a_id] h).2.arr o i, (defaultCEnv "seen_index" [a_id] h).2) | _, _ => (CVal.opaque "index" [(h.fields o_it "seen"), (defaultCEnv "seen_index" [a_id] h).1], (defaultCEnv "seen_index" [a_id] h).2)).1 (defaultCEnv "seen_mask" [a_id] (defaultCEnv "seen_index" [a_id] h).2).1)

theorem c_Python_slots_c__PySlotIterator_SawSlot_L91_thm : c_Python_slots_c__PySlotIterator_SawSlot_L91_spec := by unfold c_Python_slots_c__PySlotIterator_SawSlot_L91_spec c_Python_slots_c__PySlotIterator_SawSlot_L91_fn; c_wp

/-- Mirror of `Python/structmember.c:25-33` (`_PyMember_GetOffset`). -/
def c_Python_structmember_c__PyMember_GetOffset_L25_fn : CFunc :=
  { name := "_PyMember_GetOffset"
    pyFile := "Python/structmember.c"
    lineStart := 25
    lineEnd := 33
    params := ["obj", "mp"]
    body := (.seq (.assignLocal "addr" (.binop .add (.var "obj") (.field (.var "mp") "offset"))) (.seq (.ifElse (.binop .band (.field (.var "mp") "flags") (.binop .shl (.int 1) (.int 4))) (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "obj")]) (.assignLocal "addr" (.binop .add (.var "addr") (.binop .band (.binop .add (.binop .mul (.call "__cwp_Py_SIZE" [(.var "obj")]) (.field (.var "type") "tp_itemsize")) (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1))))))) .nop) (.ret (.var "addr")))) }

def c_Python_structmember_c__PyMember_GetOffset_L25_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (o_mp : Nat),
    (((evalBinOp .band (h.fields o_mp "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = true → (callCFuncRet c_Python_structmember_c__PyMember_GetOffset_L25_fn [(CVal.ptr o_obj), (CVal.ptr o_mp)] h = (evalBinOp .add (evalBinOp .add (CVal.ptr o_obj) (h.fields o_mp "offset")) (evalBinOp .band (evalBinOp .add (evalBinOp .mul (h.fields o_obj "__size__") (match (h.fields o_obj "__type__") with | CVal.ptr o => (h.fields o "tp_itemsize", h) | _ => (CVal.opaque (toString "field:" ++ toString "tp_itemsize") [(h.fields o_obj "__type__")], h)).1) (evalBinOp .sub (CVal.int 8) (CVal.int 1))) (evalUnOp .bnot (evalBinOp .sub (CVal.int 8) (CVal.int 1))))))) ∧
    (((evalBinOp .band (h.fields o_mp "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → (callCFuncRet c_Python_structmember_c__PyMember_GetOffset_L25_fn [(CVal.ptr o_obj), (CVal.ptr o_mp)] h = (evalBinOp .add (CVal.ptr o_obj) (h.fields o_mp "offset"))))

theorem c_Python_structmember_c__PyMember_GetOffset_L25_thm : c_Python_structmember_c__PyMember_GetOffset_L25_spec := by unfold c_Python_structmember_c__PyMember_GetOffset_L25_spec c_Python_structmember_c__PyMember_GetOffset_L25_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-interpretersmodule-c-make-call-L596"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_make_call"]
    statement := "_make_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:596-624"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__make_call_L596_spec
    thm := some ``c_Modules__interpretersmodule_c__make_call_L596_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-get-statement-from-cache-L533"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["get_statement_from_cache"]
    statement := "get_statement_from_cache satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:533-539"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_spec
    thm := some ``c_Modules__sqlite_cursor_c_get_statement_from_cache_L533_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-lower-locale-L155"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_lower_locale"]
    statement := "sre_lower_locale satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:155-158"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_lower_locale_L155_spec
    thm := some ``c_Modules__sre_sre_c_sre_lower_locale_L155_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-upper-locale-L160"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_upper_locale"]
    statement := "sre_upper_locale satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:160-163"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_upper_locale_L160_spec
    thm := some ``c_Modules__sre_sre_c_sre_upper_locale_L160_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-repr-L766"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_repr"]
    statement := "zoneinfo_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zoneinfo.c:766-774"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_repr_L766_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_repr_L766_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-ZstdCompressor-flush-impl-L679"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_ZstdCompressor_flush_impl"]
    statement := "_zstd_ZstdCompressor_flush_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_zstd/compressor.c:679-712"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-cos-impl-L412"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_cos_impl"]
    statement := "cmath_cos_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:412-421"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_cos_impl_L412_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_cos_impl_L412_thm },
  { id := "c-wp-Modules-faulthandler-c-stack-overflow-L1290"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["stack_overflow"]
    statement := "stack_overflow satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:1290-1304"
    status := .proven
    prop := ``c_Modules_faulthandler_c_stack_overflow_L1290_spec
    thm := some ``c_Modules_faulthandler_c_stack_overflow_L1290_thm },
  { id := "c-wp-Modules-getbuildinfo-c-Py-GetBuildInfo-L45"
    pyFile := "Modules/getbuildinfo.c"
    pyFns := ["Py_GetBuildInfo"]
    statement := "Py_GetBuildInfo satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getbuildinfo.c:45-61"
    status := .proven
    prop := ``c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_spec
    thm := some ``c_Modules_getbuildinfo_c_Py_GetBuildInfo_L45_thm },
  { id := "c-wp-Modules-mathmodule-c-long-add-would-overflow-L2115"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["long_add_would_overflow"]
    statement := "long_add_would_overflow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:2115-2118"
    status := .proven
    prop := ``c_Modules_mathmodule_c_long_add_would_overflow_L2115_spec
    thm := some ``c_Modules_mathmodule_c_long_add_would_overflow_L2115_thm },
  { id := "c-wp-Modules-pyexpat-c-have-handler-L237"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["have_handler"]
    statement := "have_handler satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:237-241"
    status := .proven
    prop := ``c_Modules_pyexpat_c_have_handler_L237_spec
    thm := some ``c_Modules_pyexpat_c_have_handler_L237_thm },
  { id := "c-wp-Modules-timemodule-c-get-zone-L1770"
    pyFile := "Modules/timemodule.c"
    pyFns := ["get_zone"]
    statement := "get_zone satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/timemodule.c:1770-1778"
    status := .proven
    prop := ``c_Modules_timemodule_c_get_zone_L1770_spec
    thm := some ``c_Modules_timemodule_c_get_zone_L1770_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyLazyImport-IsResolving-L358"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyLazyImport_IsResolving"]
    statement := "_PyLazyImport_IsResolving satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/lazyimportobject.c:358-365"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_spec
    thm := some ``c_Objects_lazyimportobject_c__PyLazyImport_IsResolving_L358_thm },
  { id := "c-wp-Objects-boolobject-c-PyBool-FromLong-L21"
    pyFile := "Objects/boolobject.c"
    pyFns := ["PyBool_FromLong"]
    statement := "PyBool_FromLong satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/boolobject.c:21-24"
    status := .proven
    prop := ``c_Objects_boolobject_c_PyBool_FromLong_L21_spec
    thm := some ``c_Objects_boolobject_c_PyBool_FromLong_L21_thm },
  { id := "c-wp-Objects-genobject-c-gen-getrunning-L918"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getrunning"]
    statement := "gen_getrunning satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:918-923"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getrunning_L918_spec
    thm := some ``c_Objects_genobject_c_gen_getrunning_L918_thm },
  { id := "c-wp-Objects-genobject-c-gen-getsuspended-L926"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getsuspended"]
    statement := "gen_getsuspended satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:926-931"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getsuspended_L926_spec
    thm := some ``c_Objects_genobject_c_gen_getsuspended_L926_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-last-item-L109"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_last_item"]
    statement := "_PyPegen_seq_last_item satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Parser/action_helpers.c:109-113"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_last_item_L109_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-first-item-L116"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_first_item"]
    statement := "_PyPegen_seq_first_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/action_helpers.c:116-119"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_first_item_L116_thm },
  { id := "c-wp-Python-ast-preprocess-c-get-cf-finally-top-L37"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["get_cf_finally_top"]
    statement := "get_cf_finally_top satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ast_preprocess.c:37-41"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_get_cf_finally_top_L37_spec
    thm := some ``c_Python_ast_preprocess_c_get_cf_finally_top_L37_thm },
  { id := "c-wp-Objects-methodobject-c-meth-get-text-signature-L208"
    pyFile := "Objects/methodobject.c"
    pyFns := ["meth_get__text_signature__"]
    statement := "meth_get__text_signature__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/methodobject.c:208-214"
    status := .proven
    prop := ``c_Objects_methodobject_c_meth_get__text_signature___L208_spec
    thm := some ``c_Objects_methodobject_c_meth_get__text_signature___L208_thm },
  { id := "c-wp-Objects-methodobject-c-meth-get-doc-L217"
    pyFile := "Objects/methodobject.c"
    pyFns := ["meth_get__doc__"]
    statement := "meth_get__doc__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/methodobject.c:217-221"
    status := .proven
    prop := ``c_Objects_methodobject_c_meth_get__doc___L217_spec
    thm := some ``c_Objects_methodobject_c_meth_get__doc___L217_thm },
  { id := "c-wp-Objects-methodobject-c-meth-get-name-L224"
    pyFile := "Objects/methodobject.c"
    pyFns := ["meth_get__name__"]
    statement := "meth_get__name__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/methodobject.c:224-228"
    status := .proven
    prop := ``c_Objects_methodobject_c_meth_get__name___L224_spec
    thm := some ``c_Objects_methodobject_c_meth_get__name___L224_thm },
  { id := "c-wp-Objects-object-c-PyObject-Dir-L2268"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Dir"]
    statement := "PyObject_Dir satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:2268-2271"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Dir_L2268_spec
    thm := some ``c_Objects_object_c_PyObject_Dir_L2268_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-zfill-impl-L222"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_zfill_impl"]
    statement := "stringlib_zfill_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:222-248"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_zfill_impl_L222_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-fieldnameiter-next-L1156"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["fieldnameiter_next"]
    statement := "fieldnameiter_next satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:1156-1194"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_fieldnameiter_next_L1156_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetBuiltins-L2633"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetBuiltins"]
    statement := "_PyEval_GetBuiltins satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2633-2640"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetBuiltins_L2633_spec
    thm := some ``c_Python_ceval_c__PyEval_GetBuiltins_L2633_thm },
  { id := "c-wp-Python-fileutils-c-Py-ResetForceASCII-L350"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_ResetForceASCII"]
    statement := "_Py_ResetForceASCII satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/fileutils.c:350-353"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_ResetForceASCII_L350_spec
    thm := some ``c_Python_fileutils_c__Py_ResetForceASCII_L350_thm },
  { id := "c-wp-Python-fileutils-c-Py-ResetForceASCII-L423"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_ResetForceASCII"]
    statement := "_Py_ResetForceASCII satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/fileutils.c:423-426"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_ResetForceASCII_L423_spec
    thm := some ``c_Python_fileutils_c__Py_ResetForceASCII_L423_thm },
  { id := "c-wp-Python-gc-c-has-legacy-finalizer-L680"
    pyFile := "Python/gc.c"
    pyFns := ["has_legacy_finalizer"]
    statement := "has_legacy_finalizer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:680-683"
    status := .proven
    prop := ``c_Python_gc_c_has_legacy_finalizer_L680_spec
    thm := some ``c_Python_gc_c_has_legacy_finalizer_L680_thm },
  { id := "c-wp-Python-hamt-c-hamt-baseiter-tp-len-L2501"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_baseiter_tp_len"]
    statement := "hamt_baseiter_tp_len satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:2501-2509"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_baseiter_tp_len_L2501_spec
    thm := some ``c_Python_hamt_c_hamt_baseiter_tp_len_L2501_thm },
  { id := "c-wp-Python-importdl-c-Py-ext-module-loader-info-init-for-builtin-L154"
    pyFile := "Python/importdl.c"
    pyFns := ["_Py_ext_module_loader_info_init_for_builtin"]
    statement := "_Py_ext_module_loader_info_init_for_builtin satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/importdl.c:154-176"
    status := .proven
    prop := ``c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_spec
    thm := some ``c_Python_importdl_c__Py_ext_module_loader_info_init_for_builtin_L154_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-GetInstruction-L158"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_GetInstruction"]
    statement := "_PyInstructionSequence_GetInstruction satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instruction_sequence.c:158-162"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_GetInstruction_L158_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetPath-L276"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetPath"]
    statement := "Py_GetPath satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pathconfig.c:276-285"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetPath_L276_spec
    thm := some ``c_Python_pathconfig_c_Py_GetPath_L276_thm },
  { id := "c-wp-Python-slots-c-PySlotIterator-SawSlot-L91"
    pyFile := "Python/slots.c"
    pyFns := ["_PySlotIterator_SawSlot"]
    statement := "_PySlotIterator_SawSlot satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/slots.c:91-96"
    status := .proven
    prop := ``c_Python_slots_c__PySlotIterator_SawSlot_L91_spec
    thm := some ``c_Python_slots_c__PySlotIterator_SawSlot_L91_thm },
  { id := "c-wp-Python-structmember-c-PyMember-GetOffset-L25"
    pyFile := "Python/structmember.c"
    pyFns := ["_PyMember_GetOffset"]
    statement := "_PyMember_GetOffset satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/structmember.c:25-33"
    status := .proven
    prop := ``c_Python_structmember_c__PyMember_GetOffset_L25_spec
    thm := some ``c_Python_structmember_c__PyMember_GetOffset_L25_thm }
]

end PyLean.CWP.CWave18c
