import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_localemodule.c:717-741` (`decode_strings`). -/
def c_Modules__localemodule_c_decode_strings_L717_fn (fuel : Nat) : CFunc :=
  { name := "decode_strings"
    pyFile := "Modules/_localemodule.c"
    lineStart := 717
    lineEnd := 741
    params := ["result", "max_count"]
    body := (.seq (.assignLocal "i" (.int 0)) (.seq (.assignLocal "count" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .and (.binop .lt (.var "count") (.var "max_count")) (.index (.var "result") (.var "i"))) (.seq (.assignLocal "i" (.binop .add (.var "i") (.binop .add (.call "strlen" [(.binop .add (.var "result") (.var "i"))]) (.int 1)))) (.assignLocal "count" (.binop .add (.var "count") (.int 1)))))) (.seq (.callAssign "buf" "PyMem_Malloc" [(.var "i")]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "buf"), (.var "result"), (.var "i")])) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.binop .sub (.var "count") (.int 1)) (.seq (.assignLocal "i" (.binop .add (.var "i") (.call "strlen" [(.binop .add (.var "buf") (.var "i"))]))) (.assignIndex (.var "buf") (.binop .add (.var "i") (.int 1)) (.int 59)))) (.seq (.callAssign "pyresult" "PyUnicode_DecodeLocale" [(.var "buf"), (.int 0)]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buf")])) (.ret (.var "pyresult")))))))))))) }

def c_Modules__localemodule_c_decode_strings_L717_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_result : Nat) (a_max_count : CVal),
    (let s_1 := defaultCEnv "strlen" [(evalBinOp .add (CVal.ptr o_result) (CVal.int 0))] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (CVal.int 0) (evalBinOp .add s_1.1 (CVal.int 1)))] s_1.2; (((evalBinOp .and (evalBinOp .lt (CVal.int 0) a_max_count) (h.arr o_result 0))).truthy = true → ((evalBinOp .and (evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_max_count) (indexVal s_1.2 (CVal.ptr o_result) (evalBinOp .add (CVal.int 0) (evalBinOp .add s_1.1 (CVal.int 1)))))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__localemodule_c_decode_strings_L717_fn (fuel + 2)) [(CVal.ptr o_result), a_max_count] h).exc.isSome = true ∧ callCFuncRet (c_Modules__localemodule_c_decode_strings_L717_fn (fuel + 2)) [(CVal.ptr o_result), a_max_count] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(evalBinOp .add (CVal.ptr o_result) (CVal.int 0))] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (CVal.int 0) (evalBinOp .add s_1.1 (CVal.int 1)))] s_1.2; let s_3 := defaultCEnv "memcpy" [s_2.1, (CVal.ptr o_result), (evalBinOp .add (CVal.int 0) (evalBinOp .add s_1.1 (CVal.int 1)))] s_2.2; let s_4 := defaultCEnv "PyUnicode_DecodeLocale" [s_2.1, (CVal.int 0)] s_3.2; (((evalBinOp .and (evalBinOp .lt (CVal.int 0) a_max_count) (h.arr o_result 0))).truthy = true → ((evalBinOp .and (evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_max_count) (indexVal s_1.2 (CVal.ptr o_result) (evalBinOp .add (CVal.int 0) (evalBinOp .add s_1.1 (CVal.int 1)))))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .sub (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 1))).truthy = false → (callCFuncRet (c_Modules__localemodule_c_decode_strings_L717_fn (fuel + 2)) [(CVal.ptr o_result), a_max_count] h = s_4.1)))

theorem c_Modules__localemodule_c_decode_strings_L717_thm : c_Modules__localemodule_c_decode_strings_L717_spec := by unfold c_Modules__localemodule_c_decode_strings_L717_spec c_Modules__localemodule_c_decode_strings_L717_fn; c_wp_loop

/-- Mirror of `Modules/_localemodule.c:755-812` (`_locale_nl_langinfo_impl`). -/
def c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_fn (fuel : Nat) : CFunc :=
  { name := "_locale_nl_langinfo_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 755
    lineEnd := 812
    params := ["module", "item"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.field (.index (.var "langinfo_constants") (.var "i")) "name") (.seq (.ifElse (.binop .eq (.field (.index (.var "langinfo_constants") (.var "i")) "value") (.var "item")) (.seq (.callAssign "result" "nl_langinfo" [(.var "item")]) (.seq (.assignLocal "result" (.ite (.binop .ne (.var "result") (.int 0)) (.var "result") (.str ""))) (.seq (.assignLocal "oldloc" (.int 0)) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.field (.index (.var "langinfo_constants") (.var "i")) "category") (.int 0)) (.unop .deref (.var "result"))) (.binop .or (.binop .or (.binop .eq (.var "item") (.int 131119)) (.binop .eq (.var "item") (.int 131116))) (.unop .not (.call "is_all_ascii" [(.var "result")])))) (.binop .lt (.call "change_locale" [(.field (.index (.var "langinfo_constants") (.var "i")) "category"), (.unop .addr (.var "oldloc"))]) (.int 0))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "item") (.int 131119)) (.unop .deref (.var "result"))) (.callAssign "pyresult" "decode_strings" [(.var "result"), (.int 100)]) (.ifElse (.binop .and (.binop .eq (.var "item") (.int 131116)) (.unop .deref (.var "result"))) (.callAssign "pyresult" "decode_strings" [(.var "result"), (.int 18446744073709551615)]) (.callAssign "pyresult" "PyUnicode_DecodeLocale" [(.var "result"), (.int 0)]))) (.seq (.exprStmt (.call "restore_locale" [(.var "oldloc")])) (.ret (.var "pyresult")))))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "unsupported langinfo constant")])) (.ret (.int 0)))) }

def c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_item : CVal),
    (((fieldVal h (indexVal h CVal.null (CVal.int 0)) "name")).truthy = false → ((callCFuncHeap (c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_fn (fuel + 2)) [a_module, a_item] h).exc.isSome = true ∧ callCFuncRet (c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_fn (fuel + 2)) [a_module, a_item] h = (CVal.int 0)))

theorem c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_thm : c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_spec := by unfold c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_spec c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_fn; c_wp_loop

/-- Mirror of `Modules/_localemodule.c:905-934` (`_locale_bindtextdomain_impl`). -/
def c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn : CFunc :=
  { name := "_locale_bindtextdomain_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 905
    lineEnd := 934
    params := ["module", "domain", "dirname_obj"]
    body := (.seq (.assignLocal "dirname_bytes" (.int 0)) (.seq (.ifElse (.unop .not (.call "strlen" [(.var "domain")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.call "get_locale_state" [(.var "module")]) "Error"), (.str "domain must be a non-empty string")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "dirname_obj") (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.unop .not (.call "PyUnicode_FSConverter" [(.var "dirname_obj"), (.unop .addr (.var "dirname_bytes"))])) (.ret (.int 0)) .nop) (.callAssign "dirname" "PyBytes_AsString" [(.var "dirname_bytes")])) (.seq (.assignLocal "dirname_bytes" (.int 0)) (.assignLocal "dirname" (.int 0)))) (.seq (.callAssign "current_dirname" "bindtextdomain" [(.var "domain"), (.var "dirname")]) (.seq (.ifElse (.binop .eq (.var "current_dirname") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dirname_bytes")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "result" "PyUnicode_DecodeLocale" [(.var "current_dirname"), (.int 0)]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dirname_bytes")])) (.ret (.var "result"))))))))) }

def c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_domain : CVal) (a_dirname_obj : CVal),
    (let s_1 := defaultCEnv "strlen" [a_domain] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h).exc.isSome = true ∧ callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_domain] h; let s_2 := defaultCEnv "PyUnicode_FSConverter" [a_dirname_obj, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne a_dirname_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_domain] h; let s_2 := defaultCEnv "PyUnicode_FSConverter" [a_dirname_obj, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyBytes_AsString" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "bindtextdomain" [a_domain, s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne a_dirname_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_domain] h; let s_2 := defaultCEnv "PyUnicode_FSConverter" [a_dirname_obj, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyBytes_AsString" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "bindtextdomain" [a_domain, s_3.1] s_3.2; let s_5 := defaultCEnv "PyUnicode_DecodeLocale" [s_4.1, (CVal.int 0)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne a_dirname_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "strlen" [a_domain] h; let s_2 := defaultCEnv "bindtextdomain" [a_domain, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne a_dirname_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_domain] h; let s_2 := defaultCEnv "bindtextdomain" [a_domain, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_DecodeLocale" [s_2.1, (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne a_dirname_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn [a_module, a_domain, a_dirname_obj] h = s_3.1)))

theorem c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_thm : c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_spec := by unfold c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_spec c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/threads.c:771-776` (`detach_threads`). -/
def c_Modules__remote_debugging_threads_c_detach_threads_L771_fn (fuel : Nat) : CFunc :=
  { name := "detach_threads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 771
    lineEnd := 776
    params := ["st", "up_to"]
    body := (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "up_to")) (.seq (.exprStmt (.call "ptrace" [(.int 17), (.index (.field (.var "st") "tids") (.var "j")), (.int 0), (.int 0)])) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) }

def c_Modules__remote_debugging_threads_c_detach_threads_L771_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (a_up_to : CVal),
    (((evalBinOp .lt (CVal.int 0) a_up_to)).truthy = false → ((callCFuncHeap (c_Modules__remote_debugging_threads_c_detach_threads_L771_fn (fuel + 2)) [(CVal.ptr o_st), a_up_to] h) = h)) ∧
    (let s_1 := defaultCEnv "ptrace" [(CVal.int 17), (indexVal h (h.fields o_st "tids") (CVal.int 0)), (CVal.int 0), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) a_up_to)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_up_to)).truthy = false → ((callCFuncHeap (c_Modules__remote_debugging_threads_c_detach_threads_L771_fn (fuel + 2)) [(CVal.ptr o_st), a_up_to] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__remote_debugging_threads_c_detach_threads_L771_fn (fuel + 2)) [(CVal.ptr o_st), a_up_to] h).exc = (s_1.2).exc)))

theorem c_Modules__remote_debugging_threads_c_detach_threads_L771_thm : c_Modules__remote_debugging_threads_c_detach_threads_L771_spec := by unfold c_Modules__remote_debugging_threads_c_detach_threads_L771_spec c_Modules__remote_debugging_threads_c_detach_threads_L771_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/compressor.c:311-325` (`_zstd_load_c_dict`). -/
def c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_fn : CFunc :=
  { name := "_zstd_load_c_dict"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 311
    lineEnd := 325
    params := ["self", "dict"]
    body := (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.assignLocal "type" (.int 1)) (.seq (.callAssign "zd" "_Py_parse_zstd_dict" [(.var "mod_state"), (.var "dict"), (.unop .addr (.var "type"))]) (.seq (.ifElse (.binop .eq (.var "zd") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "zd") "lock"))])) (.seq (.callAssign "ret" "_zstd_load_impl" [(.var "self"), (.var "zd"), (.var "mod_state"), (.var "type")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "zd") "lock"))])) (.ret (.var "ret"))))))))) }

def c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_dict : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_parse_zstd_dict" [s_2.1, a_dict, (evalUnOp .addr (CVal.int 1))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_fn [a_self, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_parse_zstd_dict" [s_2.1, a_dict, (evalUnOp .addr (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal s_3.2 s_3.1 "lock"))] s_3.2; let s_5 := defaultCEnv "_zstd_load_impl" [a_self, s_3.1, s_2.1, (CVal.int 1)] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_fn [a_self, a_dict] h = s_5.1)))

theorem c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_thm : c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_spec := by unfold c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_spec c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/compressor.c:619-662` (`_zstd_ZstdCompressor_compress_impl`). -/
def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn : CFunc :=
  { name := "_zstd_ZstdCompressor_compress_impl"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 619
    lineEnd := 662
    params := ["self", "data", "mode"]
    body := (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "mode argument wrong value, it should be one of ZstdCompressor.CONTINUE, ZstdComp")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.callAssign "ret" "compress_mt_continue_lock_held" [(.var "self"), (.var "data")]) (.callAssign "ret" "indirect_call" [(.var "self"), (.var "data"), (.var "mode")])) (.seq (.ifElse (.var "ret") (.assignField (.var "self") "last_mode" (.var "mode")) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.var "ret"))))))) }

def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_data : CVal) (a_mode : CVal),
    (((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn [(CVal.ptr o_self), a_data, a_mode] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn [(CVal.ptr o_self), a_data, a_mode] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "indirect_call" [(CVal.ptr o_self), a_data, a_mode] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn [(CVal.ptr o_self), a_data, a_mode] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "indirect_call" [(CVal.ptr o_self), a_data, a_mode] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn [(CVal.ptr o_self), a_data, a_mode] h = s_2.1)))

theorem c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_thm : c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_spec := by unfold c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_spec c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/compressor.c:736-765` (`_zstd_ZstdCompressor_set_pledged_input_size_impl`). -/
def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn : CFunc :=
  { name := "_zstd_ZstdCompressor_set_pledged_input_size_impl"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 736
    lineEnd := 765
    params := ["self", "size"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "set_pledged_input_size() method must be called when last_mode == FLUSH_FRAME")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.int 0)))) .nop) (.seq (.callAssign "zstd_ret" "ZSTD_CCtx_setPledgedSrcSize" [(.opaque "RecoveryExpr" []), (.var "size")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.ifElse (.call "ZSTD_isError" [(.var "zstd_ret")]) (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.exprStmt (.call "set_zstd_error" [(.var "mod_state"), (.int 2), (.var "zstd_ret")])) (.ret (.int 0)))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_size : CVal),
    (((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn [(CVal.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn [(CVal.ptr o_self), a_size] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "ZSTD_CCtx_setPledgedSrcSize" [(CVal.opaque "RecoveryExpr" []), a_size] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "lock"))] s_2.2; let s_4 := defaultCEnv "ZSTD_isError" [s_2.1] s_3.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn [(CVal.ptr o_self), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "ZSTD_CCtx_setPledgedSrcSize" [(CVal.opaque "RecoveryExpr" []), a_size] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "lock"))] s_2.2; let s_4 := defaultCEnv "ZSTD_isError" [s_2.1] s_3.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn [(CVal.ptr o_self), a_size] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_thm : c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_spec := by unfold c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_spec c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:98-109` (`newSHA3object`). -/
def c_Modules_sha3module_c_newSHA3object_L98_fn : CFunc :=
  { name := "newSHA3object"
    pyFile := "Modules/sha3module.c"
    lineStart := 98
    lineEnd := 109
    params := ["type"]
    body := (.seq (.callAssign "newobj" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "newobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "newobj") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "newobj") "hash_state" (.int 0)) (.seq (.assignField (.var "newobj") "digest_size" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "newobj")])) (.ret (.var "newobj")))))))) }

def c_Modules_sha3module_c_newSHA3object_L98_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c_newSHA3object_L98_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha3module_c_newSHA3object_L98_fn [a_type] h = s_1.1)))

theorem c_Modules_sha3module_c_newSHA3object_L98_thm : c_Modules_sha3module_c_newSHA3object_L98_spec := by unfold c_Modules_sha3module_c_newSHA3object_L98_spec c_Modules_sha3module_c_newSHA3object_L98_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:112-128` (`sha3_update`). -/
def c_Modules_sha3module_c_sha3_update_L112_fn (fuel : Nat) : CFunc :=
  { name := "sha3_update"
    pyFile := "Modules/sha3module.c"
    lineStart := 112
    lineEnd := 128
    params := ["state", "buf", "len"]
    body := (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_update" [(.var "state"), (.var "buf"), (.int 4294967295)])) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))) (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295)))))) (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_update" [(.var "state"), (.var "buf"), (.var "len")]))) }

def c_Modules_sha3module_c_sha3_update_L112_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_update" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha3module_c_sha3_update_L112_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_sha3module_c_sha3_update_L112_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_update" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_update" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha3module_c_sha3_update_L112_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_sha3module_c_sha3_update_L112_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_2.2).exc)))

theorem c_Modules_sha3module_c_sha3_update_L112_thm : c_Modules_sha3module_c_sha3_update_L112_spec := by unfold c_Modules_sha3module_c_sha3_update_L112_spec c_Modules_sha3module_c_sha3_update_L112_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:254-271` (`_sha3_sha3_224_copy_impl`). -/
def c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_fn : CFunc :=
  { name := "_sha3_sha3_224_copy_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 254
    lineEnd := 271
    params := ["self", "cls"]
    body := (.seq (.ifElse (.binop .eq (.call "newSHA3object" [(.var "cls")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.assignField (.var "newobj") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_copy" [(.field (.var "self") "hash_state")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .eq (.field (.var "newobj") "hash_state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newobj")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.assignField (.var "newobj") "digest_size" (.field (.var "self") "digest_size")) (.seq (.assignField (.var "newobj") "block_size" (.field (.var "self") "block_size")) (.ret (.var "newobj"))))))))) }

def c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "newSHA3object" [a_cls] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "newSHA3object" [a_cls] h; let s_2 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_1.2.fields o_self "mutex"))] s_1.2; let s_3 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_copy" [(s_2.2.fields o_self "hash_state")] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_3.2 CVal.null "hash_state" s_3.1).fields o_self "mutex"))] (setFieldVal s_3.2 CVal.null "hash_state" s_3.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 CVal.null "hash_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_fn [(CVal.ptr o_self), a_cls] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "newSHA3object" [a_cls] h; let s_2 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_1.2.fields o_self "mutex"))] s_1.2; let s_3 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_copy" [(s_2.2.fields o_self "hash_state")] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((setFieldVal s_3.2 CVal.null "hash_state" s_3.1).fields o_self "mutex"))] (setFieldVal s_3.2 CVal.null "hash_state" s_3.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 CVal.null "hash_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_fn [(CVal.ptr o_self), a_cls] h = CVal.null)))

theorem c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_thm : c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_spec := by unfold c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_spec c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:281-291` (`_sha3_sha3_224_digest_impl`). -/
def c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_fn : CFunc :=
  { name := "_sha3_sha3_224_digest_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 281
    lineEnd := 291
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.field (.var "self") "digest_size")]))))) }

def c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_digest" [(s_1.2.fields o_self "hash_state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (s_3.2.fields o_self "digest_size")] s_3.2; (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_thm : c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_spec := by unfold c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_spec c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:301-309` (`_sha3_sha3_224_hexdigest_impl`). -/
def c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_fn : CFunc :=
  { name := "_sha3_sha3_224_hexdigest_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 301
    lineEnd := 309
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.field (.var "self") "digest_size")]))))) }

def c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_digest" [(s_1.2.fields o_self "hash_state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_strhex" [CVal.null, (s_3.2.fields o_self "digest_size")] s_3.2; (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_thm : c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_spec := by unfold c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_spec c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:322-333` (`_sha3_sha3_224_update_impl`). -/
def c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_fn : CFunc :=
  { name := "_sha3_sha3_224_update_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 322
    lineEnd := 333
    params := ["self", "data"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "data"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "sha3_update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "sha3_update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_data : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_fn [(CVal.ptr o_self), a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_fn [(CVal.ptr o_self), a_data] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_fn [(CVal.ptr o_self), a_data] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_thm : c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_spec := by unfold c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_spec c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:505-533` (`_sha3_shake_128_digest_impl`). -/
def c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn : CFunc :=
  { name := "_sha3_shake_128_digest_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 505
    lineEnd := 533
    params := ["self", "length"]
    body := (.seq (.ifElse (.binop .lt (.call "sha3_shake_check_digest_length" [(.var "length")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "writer" "PyBytesWriter_Create" [(.var "length")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "buffer" "PyBytesWriter_GetData" [(.var "writer")]) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_squeeze" [(.field (.var "self") "hash_state"), (.var "buffer"), (.var "length")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytesWriter_Finish" [(.var "writer")]))))))))))) }

def c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn [(CVal.ptr o_self), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn [(CVal.ptr o_self), a_length] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "PyBytesWriter_Create" [a_length] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn [(CVal.ptr o_self), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "PyBytesWriter_Create" [a_length] s_1.2; let s_3 := defaultCEnv "PyBytesWriter_GetData" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_squeeze" [(s_4.2.fields o_self "hash_state"), s_3.1, a_length] s_4.2; let s_6 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_5.2.fields o_self "mutex"))] s_5.2; let s_7 := defaultCEnv "PyBytesWriter_Finish" [s_2.1] s_6.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn [(CVal.ptr o_self), a_length] h = s_7.1)))

theorem c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_thm : c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_spec := by unfold c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_spec c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:545-570` (`_sha3_shake_128_hexdigest_impl`). -/
def c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn : CFunc :=
  { name := "_sha3_shake_128_hexdigest_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 545
    lineEnd := 570
    params := ["self", "length"]
    body := (.seq (.ifElse (.binop .lt (.call "sha3_shake_check_digest_length" [(.var "length")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 7)])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "buffer" "PyMem_Malloc" [(.var "length")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_squeeze" [(.field (.var "self") "hash_state"), (.var "buffer"), (.var "length")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "digest" "_Py_strhex" [(.var "buffer"), (.var "length")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buffer")])) (.ret (.var "digest")))))))))))) }

def c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn [(CVal.ptr o_self), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn [(CVal.ptr o_self), a_length] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "PyMem_Malloc" [a_length] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn [(CVal.ptr o_self), a_length] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "sha3_shake_check_digest_length" [a_length] h; let s_2 := defaultCEnv "PyMem_Malloc" [a_length] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_squeeze" [(s_3.2.fields o_self "hash_state"), s_2.1, a_length] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_4.2.fields o_self "mutex"))] s_4.2; let s_6 := defaultCEnv "_Py_strhex" [s_2.1, a_length] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn [(CVal.ptr o_self), a_length] h = s_6.1)))

theorem c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_thm : c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_spec := by unfold c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_spec c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:258-272` (`countchar`). -/
def c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel : Nat) : CFunc :=
  { name := "countchar"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 258
    lineEnd := 272
    params := ["target", "target_len", "c", "maxcount"]
    body := (.seq (.assignLocal "start" (.var "target")) (.seq (.assignLocal "end" (.binop .add (.var "target") (.opaque "RecoveryExpr" []))) (.whileLoop fuel (.binop .ne (.call "memchr" [(.var "start"), (.var "c"), (.binop .sub (.var "end") (.var "start"))]) (.int 0)) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.assignLocal "start" (.binop .add (.var "start") (.int 1))))))) }

def c_Objects_stringlib_transmogrify_h_countchar_L258_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_target : CVal) (a_target_len : CVal) (a_c : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "memchr" [a_target, a_c, (evalBinOp .sub (evalBinOp .add a_target (CVal.opaque "RecoveryExpr" [])) a_target)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "memchr" [a_target, a_c, (evalBinOp .sub (evalBinOp .add a_target (CVal.opaque "RecoveryExpr" [])) a_target)] h; let s_2 := defaultCEnv "memchr" [(evalBinOp .add a_target (CVal.int 1)), a_c, (evalBinOp .sub (evalBinOp .add a_target (CVal.opaque "RecoveryExpr" [])) (evalBinOp .add a_target (CVal.int 1)))] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "memchr" [a_target, a_c, (evalBinOp .sub (evalBinOp .add a_target (CVal.opaque "RecoveryExpr" [])) a_target)] h; let s_2 := defaultCEnv "memchr" [(evalBinOp .add a_target (CVal.int 1)), a_c, (evalBinOp .sub (evalBinOp .add a_target (CVal.opaque "RecoveryExpr" [])) (evalBinOp .add a_target (CVal.int 1)))] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_countchar_L258_fn (fuel + 2)) [a_target, a_target_len, a_c, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_countchar_L258_thm : c_Objects_stringlib_transmogrify_h_countchar_L258_spec := by unfold c_Objects_stringlib_transmogrify_h_countchar_L258_spec c_Objects_stringlib_transmogrify_h_countchar_L258_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:279-345` (`stringlib_replace_interleave`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn : CFunc :=
  { name := "stringlib_replace_interleave"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 279
    lineEnd := 345
    params := ["self", "to_s", "to_len", "maxcount"]
    body := (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.ifElse (.binop .gt (.opaque "RecoveryExpr" []) (.int 1)) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" [])))) (.seq (.assignIndex (.var "result_s") (.int 0) (.index (.var "to_s") (.int 0))) (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" []))))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_to_s : Nat) (a_to_len : CVal) (a_maxcount : CVal),
    (((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn [a_self, (CVal.ptr o_to_s), a_to_len, a_maxcount] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, (CVal.ptr o_to_s), (CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .gt (CVal.opaque "RecoveryExpr" []) (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn [a_self, (CVal.ptr o_to_s), a_to_len, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn [a_self, (CVal.ptr o_to_s), a_to_len, a_maxcount] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .gt (CVal.opaque "RecoveryExpr" []) (CVal.int 1))).truthy = false → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn [a_self, (CVal.ptr o_to_s), a_to_len, a_maxcount] h).fields = ((setIndexVal s_1.2 CVal.null (CVal.int 0) (s_1.2.arr o_to_s 0))).fields ∧ (callCFuncHeap c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn [a_self, (CVal.ptr o_to_s), a_to_len, a_maxcount] h).exc = ((setIndexVal s_1.2 CVal.null (CVal.int 0) (s_1.2.arr o_to_s 0))).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:350-389` (`stringlib_replace_delete_single_character`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_delete_single_character"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 350
    lineEnd := 389
    params := ["self", "from_c", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.var "self_s")) (.seq (.whileLoop fuel (.opaque "RecoveryExpr" []) (.seq (.callAssign "next" "memchr" [(.var "start"), (.var "from_c"), (.binop .sub (.var "end") (.var "start"))]) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "next") (.var "start"))])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.binop .sub (.var "next") (.var "start")))) (.assignLocal "start" (.binop .add (.var "next") (.int 1)))))))) (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "end") (.var "start"))]))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_c : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn (fuel + 2)) [a_self, a_from_c, a_maxcount] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, s_1.1, (evalBinOp .sub CVal.null s_1.1)] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn (fuel + 2)) [a_self, a_from_c, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn (fuel + 2)) [a_self, a_from_c, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:394-442` (`stringlib_replace_delete_substring`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_delete_substring"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 394
    lineEnd := 442
    params := ["self", "from_s", "from_len", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.var "self_s")) (.seq (.whileLoop fuel (.opaque "RecoveryExpr" []) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "next") (.var "start"))])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.binop .sub (.var "next") (.var "start")))) (.assignLocal "start" (.binop .add (.var "next") (.opaque "RecoveryExpr" []))))))) (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "end") (.var "start"))]))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_s : CVal) (a_from_len : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_maxcount] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, s_1.1, (evalBinOp .sub CVal.null s_1.1)] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:446-489` (`stringlib_replace_single_character_in_place`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_single_character_in_place"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 446
    lineEnd := 489
    params := ["self", "from_c", "to_c", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.binop .add (.var "result_s") (.binop .sub (.var "next") (.var "self_s")))) (.seq (.exprStmt (.var "to_c")) (.seq (.assignLocal "start" (.binop .add (.var "start") (.int 1))) (.whileLoop fuel (.binop .gt (.binop .sub (.opaque "RecoveryExpr" []) (.int 1)) (.int 0)) (.seq (.callAssign "next" "memchr" [(.var "start"), (.var "from_c"), (.binop .sub (.var "end") (.var "start"))]) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) .nop .nop) (.seq (.exprStmt (.var "to_c")) (.assignLocal "start" (.binop .add (.var "next") (.int 1))))))))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_c : CVal) (a_to_c : CVal) (a_maxcount : CVal),
    (((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn (fuel + 2)) [a_self, a_from_c, a_to_c, a_maxcount] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; (((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .gt (evalBinOp .sub (CVal.opaque "RecoveryExpr" []) (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn (fuel + 2)) [a_self, a_from_c, a_to_c, a_maxcount] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn (fuel + 2)) [a_self, a_from_c, a_to_c, a_maxcount] h).exc = (s_1.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:493-541` (`stringlib_replace_substring_in_place`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_substring_in_place"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 493
    lineEnd := 541
    params := ["self", "from_s", "from_len", "to_s", "to_len", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "start"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.seq (.assignLocal "start" (.binop .add (.var "start") (.opaque "RecoveryExpr" []))) (.whileLoop fuel (.binop .gt (.binop .sub (.opaque "RecoveryExpr" []) (.int 1)) (.int 0)) (.ifElse (.opaque "RecoveryExpr" []) .nop .nop))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_s : CVal) (a_from_len : CVal) (a_to_s : CVal) (a_to_len : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, a_to_s, (CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .gt (evalBinOp .sub (CVal.opaque "RecoveryExpr" []) (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:545-605` (`stringlib_replace_single_character`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_single_character"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 545
    lineEnd := 605
    params := ["self", "from_c", "to_s", "to_len", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.var "self_s")) (.seq (.whileLoop fuel (.opaque "RecoveryExpr" []) (.seq (.callAssign "next" "memchr" [(.var "start"), (.var "from_c"), (.binop .sub (.var "end") (.var "start"))]) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.var "next") (.var "start")) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" []))) (.assignLocal "start" (.binop .add (.var "start") (.int 1))))) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "next") (.var "start"))])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.binop .sub (.var "next") (.var "start")))) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" []))) (.assignLocal "start" (.binop .add (.var "next") (.int 1))))))))))) (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "end") (.var "start"))])))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_c : CVal) (a_to_s : CVal) (a_to_len : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn (fuel + 2)) [a_self, a_from_c, a_to_s, a_to_len, a_maxcount] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, s_1.1, (evalBinOp .sub CVal.null s_1.1)] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn (fuel + 2)) [a_self, a_from_c, a_to_s, a_to_len, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn (fuel + 2)) [a_self, a_from_c, a_to_s, a_to_len, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/transmogrify.h:609-674` (`stringlib_replace_substring`). -/
def c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_substring"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 609
    lineEnd := 674
    params := ["self", "from_s", "from_len", "to_s", "to_len", "maxcount"]
    body := (.seq (.callAssign "self_s" "STRINGLIB_STR" [(.opaque "RecoveryExpr" [])]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.var "self_s")) (.seq (.whileLoop fuel (.opaque "RecoveryExpr" []) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.ifElse (.binop .eq (.var "next") (.var "start")) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" []))) (.assignLocal "start" (.binop .add (.var "start") (.opaque "RecoveryExpr" []))))) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "next") (.var "start"))])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.binop .sub (.var "next") (.var "start")))) (.seq (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "to_s"), (.opaque "RecoveryExpr" [])])) (.seq (.assignLocal "result_s" (.binop .add (.var "result_s") (.opaque "RecoveryExpr" []))) (.assignLocal "start" (.binop .add (.var "next") (.opaque "RecoveryExpr" [])))))))))) (.exprStmt (.call "memcpy" [(.var "result_s"), (.var "start"), (.binop .sub (.var "end") (.var "start"))])))))))) }

def c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_from_s : CVal) (a_from_len : CVal) (a_to_s : CVal) (a_to_len : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "STRINGLIB_STR" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "memcpy" [CVal.null, s_1.1, (evalBinOp .sub CVal.null s_1.1)] s_1.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn (fuel + 2)) [a_self, a_from_s, a_from_len, a_to_s, a_to_len, a_maxcount] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_thm : c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_spec := by unfold c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_spec c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:100-111` (`tok_backup`). -/
def c_Parser_lexer_lexer_c_tok_backup_L100_fn : CFunc :=
  { name := "tok_backup"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 100
    lineEnd := 111
    params := ["tok", "c"]
    body := (.ifElse (.binop .ne (.var "c") (.unop .neg (.int 1))) (.seq (.ifElse (.binop .lt (.binop .sub (.field (.var "tok") "cur") (.int 1)) (.field (.var "tok") "buf")) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "tokenizer beginning of buffer")])) .nop) (.seq (.ifElse (.binop .ne (.unop .deref (.field (.var "tok") "cur")) (.binop .band (.var "c") (.int 255))) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "tok_backup: wrong character")])) .nop) (.assignField (.var "tok") "col_offset" (.binop .sub (.field (.var "tok") "col_offset") (.int 1))))) .nop) }

def c_Parser_lexer_lexer_c_tok_backup_L100_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_c : CVal),
    (let s_1 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "tokenizer beginning of buffer")] h; let s_2 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "tok_backup: wrong character")] s_1.2; (((evalBinOp .ne a_c (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_tok "cur") (CVal.int 1)) (h.fields o_tok "buf"))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (s_1.2.fields o_tok "cur")) (evalBinOp .band a_c (CVal.int 255)))).truthy = true → ((callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).fields = ((s_2.2.setField o_tok "col_offset" (evalBinOp .sub (s_2.2.fields o_tok "col_offset") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).exc = ((s_2.2.setField o_tok "col_offset" (evalBinOp .sub (s_2.2.fields o_tok "col_offset") (CVal.int 1)))).exc))) ∧
    (let s_1 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "tokenizer beginning of buffer")] h; (((evalBinOp .ne a_c (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_tok "cur") (CVal.int 1)) (h.fields o_tok "buf"))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (s_1.2.fields o_tok "cur")) (evalBinOp .band a_c (CVal.int 255)))).truthy = false → ((callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).fields = ((s_1.2.setField o_tok "col_offset" (evalBinOp .sub (s_1.2.fields o_tok "col_offset") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).exc = ((s_1.2.setField o_tok "col_offset" (evalBinOp .sub (s_1.2.fields o_tok "col_offset") (CVal.int 1)))).exc))) ∧
    (let s_1 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "tok_backup: wrong character")] h; (((evalBinOp .ne a_c (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_tok "cur") (CVal.int 1)) (h.fields o_tok "buf"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (h.fields o_tok "cur")) (evalBinOp .band a_c (CVal.int 255)))).truthy = true → ((callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).fields = ((s_1.2.setField o_tok "col_offset" (evalBinOp .sub (s_1.2.fields o_tok "col_offset") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).exc = ((s_1.2.setField o_tok "col_offset" (evalBinOp .sub (s_1.2.fields o_tok "col_offset") (CVal.int 1)))).exc))) ∧
    (((evalBinOp .ne a_c (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_tok "cur") (CVal.int 1)) (h.fields o_tok "buf"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (h.fields o_tok "cur")) (evalBinOp .band a_c (CVal.int 255)))).truthy = false → ((callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).fields o_tok "col_offset" = (evalBinOp .sub (h.fields o_tok "col_offset") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "col_offset" → (callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h).fields o_tok f' = h.fields o_tok f'))) ∧
    (((evalBinOp .ne a_c (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Parser_lexer_lexer_c_tok_backup_L100_fn [(CVal.ptr o_tok), a_c] h) = h))

theorem c_Parser_lexer_lexer_c_tok_backup_L100_thm : c_Parser_lexer_lexer_c_tok_backup_L100_spec := by unfold c_Parser_lexer_lexer_c_tok_backup_L100_spec c_Parser_lexer_lexer_c_tok_backup_L100_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:240-260` (`lookahead`). -/
def c_Parser_lexer_lexer_c_lookahead_L240_fn (fuel : Nat) : CFunc :=
  { name := "lookahead"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 240
    lineEnd := 260
    params := ["tok", "test"]
    body := (.seq (.assignLocal "s" (.var "test")) (.seq (.assignLocal "res" (.int 0)) (.whileLoop fuel (.int 1) (.seq (.callAssign "c" "tok_nextc" [(.var "tok")]) (.seq (.ifElse (.binop .eq (.unop .deref (.var "s")) (.int 0)) (.assignLocal "res" (.unop .not (.binop .or (.binop .or (.binop .or (.binop .or (.binop .and (.binop .ge (.var "c") (.int 97)) (.binop .le (.var "c") (.int 122))) (.binop .and (.binop .ge (.var "c") (.int 65)) (.binop .le (.var "c") (.int 90)))) (.binop .and (.binop .ge (.var "c") (.int 48)) (.binop .le (.var "c") (.int 57)))) (.binop .eq (.var "c") (.int 95))) (.binop .ge (.var "c") (.int 128))))) (.ifElse (.binop .eq (.var "c") (.unop .deref (.var "s"))) (.assignLocal "s" (.binop .add (.var "s") (.int 1))) .nop)) (.seq (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c")])) (.seq (.whileLoop fuel (.binop .ne (.var "s") (.var "test")) (.exprStmt (.call "tok_backup" [(.var "tok"), (.unop .deref (.binop .sub (.var "s") (.int 1)))]))) (.ret (.var "res"))))))))) }

def c_Parser_lexer_lexer_c_lookahead_L240_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tok : CVal) (a_test : CVal),
    (let s_1 := defaultCEnv "tok_nextc" [a_tok] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_test) (CVal.int 0))).truthy = true → ((evalBinOp .ne a_test a_test)).truthy = false → (callCFuncRet (c_Parser_lexer_lexer_c_lookahead_L240_fn (fuel + 2)) [a_tok, a_test] h = (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ge s_1.1 (CVal.int 97)) (evalBinOp .le s_1.1 (CVal.int 122))) (evalBinOp .and (evalBinOp .ge s_1.1 (CVal.int 65)) (evalBinOp .le s_1.1 (CVal.int 90)))) (evalBinOp .and (evalBinOp .ge s_1.1 (CVal.int 48)) (evalBinOp .le s_1.1 (CVal.int 57)))) (evalBinOp .eq s_1.1 (CVal.int 95))) (evalBinOp .ge s_1.1 (CVal.int 128))))))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [a_tok] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_test) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .deref a_test))).truthy = true → ((evalBinOp .ne (evalBinOp .add a_test (CVal.int 1)) a_test)).truthy = false → (callCFuncRet (c_Parser_lexer_lexer_c_lookahead_L240_fn (fuel + 2)) [a_tok, a_test] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [a_tok] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_test) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .deref a_test))).truthy = false → ((evalBinOp .ne a_test a_test)).truthy = false → (callCFuncRet (c_Parser_lexer_lexer_c_lookahead_L240_fn (fuel + 2)) [a_tok, a_test] h = (CVal.int 0))))

theorem c_Parser_lexer_lexer_c_lookahead_L240_thm : c_Parser_lexer_lexer_c_lookahead_L240_spec := by unfold c_Parser_lexer_lexer_c_lookahead_L240_spec c_Parser_lexer_lexer_c_lookahead_L240_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:371-390` (`tok_decimal_tail`). -/
def c_Parser_lexer_lexer_c_tok_decimal_tail_L371_fn (fuel : Nat) : CFunc :=
  { name := "tok_decimal_tail"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 371
    lineEnd := 390
    params := ["tok"]
    body := (.seq (.whileLoop fuel (.int 1) (.seq (.seq (.callAssign "c" "tok_nextc" [(.var "tok")]) (.whileLoop fuel (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.var "c") (.int 255))) (.int 4)) (.callAssign "c" "tok_nextc" [(.var "tok")]))) (.seq (.ifElse (.binop .ne (.var "c") (.int 95)) .nop .nop) (.seq (.callAssign "c" "tok_nextc" [(.var "tok")]) (.ifElse (.unop .not (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.var "c") (.int 255))) (.int 4))) (.seq (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c")])) (.seq (.exprStmt (.call "_PyTokenizer_syntaxerror" [(.var "tok"), (.str "invalid decimal literal")])) (.ret (.int 0)))) .nop))))) (.ret (.var "c"))) }

def c_Parser_lexer_lexer_c_tok_decimal_tail_L371_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tok : CVal),
    (let s_1 := defaultCEnv "tok_nextc" [a_tok] h; let s_2 := defaultCEnv "tok_nextc" [a_tok] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .band (indexVal s_1.2 CVal.null (evalBinOp .band s_1.1 (CVal.int 255))) (CVal.int 4))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 95))).truthy = true → ((evalUnOp .not (evalBinOp .band (indexVal s_2.2 CVal.null (evalBinOp .band s_2.1 (CVal.int 255))) (CVal.int 4)))).truthy = true → (callCFuncRet (c_Parser_lexer_lexer_c_tok_decimal_tail_L371_fn (fuel + 2)) [a_tok] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [a_tok] h; let s_2 := defaultCEnv "tok_nextc" [a_tok] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .band (indexVal s_1.2 CVal.null (evalBinOp .band s_1.1 (CVal.int 255))) (CVal.int 4))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 95))).truthy = false → ((evalUnOp .not (evalBinOp .band (indexVal s_2.2 CVal.null (evalBinOp .band s_2.1 (CVal.int 255))) (CVal.int 4)))).truthy = true → (callCFuncRet (c_Parser_lexer_lexer_c_tok_decimal_tail_L371_fn (fuel + 2)) [a_tok] h = (CVal.int 0))))

theorem c_Parser_lexer_lexer_c_tok_decimal_tail_L371_thm : c_Parser_lexer_lexer_c_tok_decimal_tail_L371_spec := by unfold c_Parser_lexer_lexer_c_tok_decimal_tail_L371_spec c_Parser_lexer_lexer_c_tok_decimal_tail_L371_fn; c_wp_loop

/-- Mirror of `Parser/lexer/lexer.c:393-411` (`tok_continuation_line`). -/
def c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn : CFunc :=
  { name := "tok_continuation_line"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 393
    lineEnd := 411
    params := ["tok"]
    body := (.seq (.callAssign "c" "tok_nextc" [(.var "tok")]) (.seq (.ifElse (.binop .eq (.var "c") (.int 13)) (.callAssign "c" "tok_nextc" [(.var "tok")]) .nop) (.seq (.ifElse (.binop .ne (.var "c") (.int 10)) (.seq (.assignField (.var "tok") "done" (.int 25)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "c" "tok_nextc" [(.var "tok")]) (.seq (.ifElse (.binop .eq (.var "c") (.unop .neg (.int 1))) (.seq (.assignField (.var "tok") "done" (.int 11)) (.seq (.assignField (.var "tok") "cur" (.field (.var "tok") "inp")) (.ret (.unop .neg (.int 1))))) (.exprStmt (.call "tok_backup" [(.var "tok"), (.var "c")]))) (.ret (.var "c"))))))) }

def c_Parser_lexer_lexer_c_tok_continuation_line_L393_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; let s_2 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 10))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; let s_2 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_1.2; let s_3 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 10))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; let s_2 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_1.2; let s_3 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 10))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 10))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; let s_2 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 10))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] h; let s_2 := defaultCEnv "tok_nextc" [(CVal.ptr o_tok)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 13))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 10))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn [(CVal.ptr o_tok)] h = s_2.1)))

theorem c_Parser_lexer_lexer_c_tok_continuation_line_L393_thm : c_Parser_lexer_lexer_c_tok_continuation_line_L393_spec := by unfold c_Parser_lexer_lexer_c_tok_continuation_line_L393_spec c_Parser_lexer_lexer_c_tok_continuation_line_L393_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/helpers.c:577-610` (`_PyTokenizer_ensure_utf8`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn (fuel : Nat) : CFunc :=
  { name := "_PyTokenizer_ensure_utf8"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 577
    lineEnd := 610
    params := ["line", "tok", "lineno"]
    body := (.seq (.assignLocal "badchar" (.int 0)) (.seq (.assignLocal "line_start" (.var "line")) (.seq (.seq (.assignLocal "c" (.var "line")) (.whileLoop fuel (.unop .deref (.var "c")) (.seq (.seq (.ifElse (.unop .not (.call "valid_utf8" [(.var "c")])) (.assignLocal "badchar" (.var "c")) .nop) (.ifElse (.binop .eq (.unop .deref (.var "c")) (.int 10)) (.seq (.assignLocal "lineno" (.binop .add (.var "lineno") (.int 1))) (.assignLocal "line_start" (.binop .add (.var "c") (.int 1)))) .nop)) (.assignLocal "c" (.binop .add (.var "c") (.var "length")))))) (.seq (.ifElse (.var "badchar") (.seq (.assignField (.var "tok") "lineno" (.var "lineno")) (.seq (.assignField (.var "tok") "line_start" (.var "line_start")) (.seq (.assignField (.var "tok") "cur" (.var "badchar")) (.seq (.exprStmt (.call "_PyTokenizer_syntaxerror_known_range" [(.var "tok"), (.binop .add (.binop .sub (.var "badchar") (.var "line_start")) (.int 1)), (.binop .add (.binop .sub (.var "badchar") (.var "line_start")) (.int 1)), (.str "Non-UTF-8 code starting with '\\\\x%.2x'%s%V on line %i, but no encoding declared;"), (.unop .deref (.var "badchar")), (.ite (.field (.var "tok") "filename") (.str " in file ") (.str "")), (.field (.var "tok") "filename")])) (.ret (.int 0)))))) .nop) (.ret (.int 1)))))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_line : CVal) (o_tok : Nat) (a_lineno : CVal),
    (((evalUnOp .deref a_line)).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn (fuel + 2)) [a_line, (CVal.ptr o_tok), a_lineno] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "valid_utf8" [a_line] h; (((evalUnOp .deref a_line)).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_line) (CVal.int 10))).truthy = true → ((evalUnOp .deref (evalBinOp .add a_line CVal.null))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn (fuel + 2)) [a_line, (CVal.ptr o_tok), a_lineno] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "valid_utf8" [a_line] h; (((evalUnOp .deref a_line)).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_line) (CVal.int 10))).truthy = false → ((evalUnOp .deref (evalBinOp .add a_line CVal.null))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn (fuel + 2)) [a_line, (CVal.ptr o_tok), a_lineno] h = (CVal.int 1))))

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_spec c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:42-55` (`frame_cache_find`). -/
def c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_fn (fuel : Nat) : CFunc :=
  { name := "frame_cache_find"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 42
    lineEnd := 55
    params := ["unwinder", "thread_id"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.field (.var "unwinder") "frame_cache")) (.binop .eq (.var "thread_id") (.int 0))) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.field (.index (.field (.var "unwinder") "frame_cache") (.var "i")) "thread_id") (.var "thread_id")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.index (.field (.var "unwinder") "frame_cache") (.var "i"))))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unwinder : Nat) (a_thread_id : CVal),
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_thread_id (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_thread_id] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_thread_id (CVal.int 0)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 32))).truthy = true → ((evalBinOp .eq (fieldVal h (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)) "thread_id") a_thread_id)).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_thread_id] h = (evalUnOp .addr (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)))))

theorem c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_thm : c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_spec := by unfold c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_spec c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:58-70` (`frame_cache_find_by_tstate`). -/
def c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_fn (fuel : Nat) : CFunc :=
  { name := "frame_cache_find_by_tstate"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 58
    lineEnd := 70
    params := ["unwinder", "tstate_addr"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.field (.var "unwinder") "frame_cache")) (.binop .eq (.var "tstate_addr") (.int 0))) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.ifElse (.binop .eq (.field (.index (.field (.var "unwinder") "frame_cache") (.var "i")) "thread_state_addr") (.var "tstate_addr")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.index (.field (.var "unwinder") "frame_cache") (.var "i"))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unwinder : Nat) (a_tstate_addr : CVal),
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_tstate_addr (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_tstate_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_tstate_addr (CVal.int 0)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 32))).truthy = true → ((evalBinOp .eq (fieldVal h (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)) "thread_state_addr") a_tstate_addr)).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_tstate_addr] h = (evalUnOp .addr (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)))))

theorem c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_thm : c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_spec := by unfold c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_spec c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:75-94` (`frame_cache_alloc_slot`). -/
def c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_fn (fuel : Nat) : CFunc :=
  { name := "frame_cache_alloc_slot"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 75
    lineEnd := 94
    params := ["unwinder", "thread_id"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.field (.var "unwinder") "frame_cache")) (.binop .eq (.var "thread_id") (.int 0))) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.ifElse (.binop .eq (.field (.index (.field (.var "unwinder") "frame_cache") (.var "i")) "thread_id") (.var "thread_id")) (.ret (.unop .addr (.index (.field (.var "unwinder") "frame_cache") (.var "i")))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 32)) (.seq (.ifElse (.binop .eq (.field (.index (.field (.var "unwinder") "frame_cache") (.var "i")) "thread_id") (.int 0)) (.ret (.unop .addr (.index (.field (.var "unwinder") "frame_cache") (.var "i")))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unwinder : Nat) (a_thread_id : CVal),
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_thread_id (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_thread_id] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (h.fields o_unwinder "frame_cache")) (evalBinOp .eq a_thread_id (CVal.int 0)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 32))).truthy = true → ((evalBinOp .eq (fieldVal h (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)) "thread_id") a_thread_id)).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_fn (fuel + 2)) [(CVal.ptr o_unwinder), a_thread_id] h = (evalUnOp .addr (indexVal h (h.fields o_unwinder "frame_cache") (CVal.int 0)))))

theorem c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_thm : c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_spec := by unfold c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_spec c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:158-185` (`read_last_profiled_anchor`). -/
def c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn : CFunc :=
  { name := "read_last_profiled_anchor"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 158
    lineEnd := 185
    params := ["unwinder", "thread_state_addr", "anchor"]
    body := (.seq (.assignLocal "frame_offset" (.field (.field (.field (.var "unwinder") "debug_offsets") "thread_state") "last_profiled_frame")) (.seq (.assignLocal "seq_offset" (.field (.field (.field (.var "unwinder") "debug_offsets") "thread_state") "last_profiled_frame_seq")) (.seq (.ifElse (.binop .eq (.var "seq_offset") (.binop .add (.var "frame_offset") (.opaque "sizeof_uintptr_t" []))) (.seq (.ifElse (.binop .lt (.call "_Py_RemoteDebug_ReadRemoteMemory" [(.unop .addr (.field (.var "unwinder") "handle")), (.binop .add (.var "thread_state_addr") (.var "frame_offset")), (.opaque "sizeof_" []), (.var "live_anchor")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "anchor") "frame" (.index (.var "live_anchor") (.int 0))) (.seq (.assignField (.var "anchor") "seq" (.index (.var "live_anchor") (.int 1))) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .lt (.call "read_ptr" [(.var "unwinder"), (.binop .add (.var "thread_state_addr") (.var "frame_offset")), (.unop .addr (.field (.var "anchor") "frame"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "read_ptr" [(.var "unwinder"), (.binop .add (.var "thread_state_addr") (.var "seq_offset")), (.unop .addr (.field (.var "anchor") "seq"))])))))) }

def c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_spec : Prop :=
  ∀ (h : CHeap) (o_unwinder : Nat) (a_thread_state_addr : CVal) (o_anchor : Nat),
    (let s_1 := defaultCEnv "_Py_RemoteDebug_ReadRemoteMemory" [(evalUnOp .addr (h.fields o_unwinder "handle")), (evalBinOp .add a_thread_state_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame")), (CVal.opaque "sizeof_" []), CVal.null] h; (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame_seq") (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame") (CVal.opaque "sizeof_uintptr_t" [])))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_RemoteDebug_ReadRemoteMemory" [(evalUnOp .addr (h.fields o_unwinder "handle")), (evalBinOp .add a_thread_state_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame")), (CVal.opaque "sizeof_" []), CVal.null] h; (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame_seq") (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame") (CVal.opaque "sizeof_uintptr_t" [])))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h).fields o_anchor "frame" = (indexVal s_1.2 CVal.null (CVal.int 0)) ∧ (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h).fields o_anchor "seq" = (indexVal (s_1.2.setField o_anchor "frame" (indexVal s_1.2 CVal.null (CVal.int 0))) CVal.null (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "frame" → f' ≠ "seq" → (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h).fields o_anchor f' = h.fields o_anchor f') ∧ callCFuncRet c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), (evalBinOp .add a_thread_state_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame")), (evalUnOp .addr (h.fields o_anchor "frame"))] h; (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame_seq") (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame") (CVal.opaque "sizeof_uintptr_t" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), (evalBinOp .add a_thread_state_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame")), (evalUnOp .addr (h.fields o_anchor "frame"))] h; let s_2 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), (evalBinOp .add a_thread_state_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame_seq")), (evalUnOp .addr (s_1.2.fields o_anchor "seq"))] s_1.2; (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame_seq") (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame") (CVal.opaque "sizeof_uintptr_t" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn [(CVal.ptr o_unwinder), a_thread_state_addr, (CVal.ptr o_anchor)] h = s_2.1)))

theorem c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_thm : c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_spec := by unfold c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_spec c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:188-201` (`find_cached_frame_addr`). -/
def c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn (fuel : Nat) : CFunc :=
  { name := "find_cached_frame_addr"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 188
    lineEnd := 201
    params := ["entry", "frame_addr", "real_pops"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "entry") "num_addrs")) (.seq (.seq (.ifElse (.binop .eq (.index (.field (.var "entry") "addrs") (.var "i")) (.var "frame_addr")) (.ret (.var "i")) .nop) (.ifElse (.binop .ne (.index (.field (.var "entry") "addrs") (.var "i")) (.int 0)) .nop .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1))))) }

def c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entry : Nat) (a_frame_addr : CVal) (a_real_pops : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_entry "num_addrs"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn (fuel + 2)) [(CVal.ptr o_entry), a_frame_addr, a_real_pops] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_entry "num_addrs"))).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_entry "addrs") (CVal.int 0)) a_frame_addr)).truthy = true → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn (fuel + 2)) [(CVal.ptr o_entry), a_frame_addr, a_real_pops] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_entry "num_addrs"))).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_entry "addrs") (CVal.int 0)) a_frame_addr)).truthy = false → ((evalBinOp .ne (indexVal h (h.fields o_entry "addrs") (CVal.int 0)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_entry "num_addrs"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn (fuel + 2)) [(CVal.ptr o_entry), a_frame_addr, a_real_pops] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_entry "num_addrs"))).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_entry "addrs") (CVal.int 0)) a_frame_addr)).truthy = false → ((evalBinOp .ne (indexVal h (h.fields o_entry "addrs") (CVal.int 0)) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_entry "num_addrs"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn (fuel + 2)) [(CVal.ptr o_entry), a_frame_addr, a_real_pops] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_thm : c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_spec := by unfold c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_spec c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/subprocess.c:32-42` (`pid_array_init`). -/
def c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn : CFunc :=
  { name := "pid_array_init"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    lineStart := 32
    lineEnd := 42
    params := ["arr"]
    body := (.seq (.assignField (.var "arr") "capacity" (.int 64)) (.seq (.assignField (.var "arr") "count" (.int 0)) (.seq (.assignField (.var "arr") "pids" (.call "PyMem_Malloc" [(.binop .mul (.field (.var "arr") "capacity") (.opaque "sizeof_pid_t" []))])) (.seq (.ifElse (.binop .eq (.field (.var "arr") "pids") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))) }

def c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_spec : Prop :=
  ∀ (h : CHeap) (o_arr : Nat),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (((h.setField o_arr "capacity" (CVal.int 64)).setField o_arr "count" (CVal.int 0)).fields o_arr "capacity") (CVal.opaque "sizeof_pid_t" []))] ((h.setField o_arr "capacity" (CVal.int 64)).setField o_arr "count" (CVal.int 0)); (((evalBinOp .eq ((s_1.2.setField o_arr "pids" s_1.1).fields o_arr "pids") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "capacity" = (CVal.int 64) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "count" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "pids" = s_1.1 ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "count" → f' ≠ "pids" → (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr f' = h.fields o_arr f') ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (((h.setField o_arr "capacity" (CVal.int 64)).setField o_arr "count" (CVal.int 0)).fields o_arr "capacity") (CVal.opaque "sizeof_pid_t" []))] ((h.setField o_arr "capacity" (CVal.int 64)).setField o_arr "count" (CVal.int 0)); (((evalBinOp .eq ((s_1.2.setField o_arr "pids" s_1.1).fields o_arr "pids") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "capacity" = (CVal.int 64) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "count" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr "pids" = s_1.1 ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "count" → f' ≠ "pids" → (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h).fields o_arr f' = h.fields o_arr f') ∧ callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn [(CVal.ptr o_arr)] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_thm : c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_spec := by unfold c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_spec c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/subprocess.c:56-80` (`pid_array_append`). -/
def c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn : CFunc :=
  { name := "pid_array_append"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    lineStart := 56
    lineEnd := 80
    params := ["arr", "pid"]
    body := (.seq (.ifElse (.binop .ge (.field (.var "arr") "count") (.field (.var "arr") "capacity")) (.seq (.ifElse (.binop .gt (.field (.var "arr") "capacity") (.binop .div (.int 18446744073709551615) (.int 2))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "PID array capacity overflow")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "new_capacity" (.binop .mul (.field (.var "arr") "capacity") (.int 2))) (.seq (.ifElse (.binop .gt (.var "new_capacity") (.binop .div (.int 18446744073709551615) (.opaque "sizeof_pid_t" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "PID array size overflow")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "new_pids" "PyMem_Realloc" [(.field (.var "arr") "pids"), (.binop .mul (.var "new_capacity") (.opaque "sizeof_pid_t" []))]) (.seq (.ifElse (.binop .eq (.var "new_pids") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "arr") "pids" (.var "new_pids")) (.assignField (.var "arr") "capacity" (.var "new_capacity")))))))) .nop) (.seq (.assignIndex (.field (.var "arr") "pids") (.binop .add (.field (.var "arr") "count") (.int 1)) (.var "pid")) (.ret (.int 0)))) }

def c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_spec : Prop :=
  ∀ (h : CHeap) (o_arr : Nat) (a_pid : CVal),
    (((evalBinOp .ge (h.fields o_arr "count") (h.fields o_arr "capacity"))).truthy = true → ((evalBinOp .gt (h.fields o_arr "capacity") (evalBinOp .div (CVal.int 18446744073709551615) (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ge (h.fields o_arr "count") (h.fields o_arr "capacity"))).truthy = true → ((evalBinOp .gt (h.fields o_arr "capacity") (evalBinOp .div (CVal.int 18446744073709551615) (CVal.int 2)))).truthy = false → ((evalBinOp .gt (evalBinOp .mul (h.fields o_arr "capacity") (CVal.int 2)) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_pid_t" [])))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_arr "pids"), (evalBinOp .mul (evalBinOp .mul (h.fields o_arr "capacity") (CVal.int 2)) (CVal.opaque "sizeof_pid_t" []))] h; (((evalBinOp .ge (h.fields o_arr "count") (h.fields o_arr "capacity"))).truthy = true → ((evalBinOp .gt (h.fields o_arr "capacity") (evalBinOp .div (CVal.int 18446744073709551615) (CVal.int 2)))).truthy = false → ((evalBinOp .gt (evalBinOp .mul (h.fields o_arr "capacity") (CVal.int 2)) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_pid_t" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_arr "pids"), (evalBinOp .mul (evalBinOp .mul (h.fields o_arr "capacity") (CVal.int 2)) (CVal.opaque "sizeof_pid_t" []))] h; (((evalBinOp .ge (h.fields o_arr "count") (h.fields o_arr "capacity"))).truthy = true → ((evalBinOp .gt (h.fields o_arr "capacity") (evalBinOp .div (CVal.int 18446744073709551615) (CVal.int 2)))).truthy = false → ((evalBinOp .gt (evalBinOp .mul (h.fields o_arr "capacity") (CVal.int 2)) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_pid_t" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h = (CVal.int 0)))) ∧
    (((evalBinOp .ge (h.fields o_arr "count") (h.fields o_arr "capacity"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn [(CVal.ptr o_arr), a_pid] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_thm : c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_spec := by unfold c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_spec c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-localemodule-c-decode-strings-L717"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["decode_strings"]
    statement := "decode_strings satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_localemodule.c:717-741"
    status := .proven
    prop := ``c_Modules__localemodule_c_decode_strings_L717_spec
    thm := some ``c_Modules__localemodule_c_decode_strings_L717_thm },
  { id := "c-wp-Modules-localemodule-c-locale-nl-langinfo-impl-L755"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_nl_langinfo_impl"]
    statement := "_locale_nl_langinfo_impl satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_localemodule.c:755-812"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_spec
    thm := some ``c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_thm },
  { id := "c-wp-Modules-localemodule-c-locale-bindtextdomain-impl-L905"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_bindtextdomain_impl"]
    statement := "_locale_bindtextdomain_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_localemodule.c:905-934"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_spec
    thm := some ``c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-detach-threads-L771"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["detach_threads"]
    statement := "detach_threads satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_remote_debugging/threads.c:771-776"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c_detach_threads_L771_spec
    thm := some ``c_Modules__remote_debugging_threads_c_detach_threads_L771_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-load-c-dict-L311"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_load_c_dict"]
    statement := "_zstd_load_c_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zstd/compressor.c:311-325"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_load_c_dict_L311_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-ZstdCompressor-compress-impl-L619"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_ZstdCompressor_compress_impl"]
    statement := "_zstd_ZstdCompressor_compress_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_zstd/compressor.c:619-662"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-ZstdCompressor-set-pledged-input-s-302f34-L736"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_ZstdCompressor_set_pledged_input_size_impl"]
    statement := "_zstd_ZstdCompressor_set_pledged_input_size_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_zstd/compressor.c:736-765"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_thm },
  { id := "c-wp-Modules-sha3module-c-newSHA3object-L98"
    pyFile := "Modules/sha3module.c"
    pyFns := ["newSHA3object"]
    statement := "newSHA3object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha3module.c:98-109"
    status := .proven
    prop := ``c_Modules_sha3module_c_newSHA3object_L98_spec
    thm := some ``c_Modules_sha3module_c_newSHA3object_L98_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-update-L112"
    pyFile := "Modules/sha3module.c"
    pyFns := ["sha3_update"]
    statement := "sha3_update satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/sha3module.c:112-128"
    status := .proven
    prop := ``c_Modules_sha3module_c_sha3_update_L112_spec
    thm := some ``c_Modules_sha3module_c_sha3_update_L112_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-sha3-224-copy-impl-L254"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_sha3_224_copy_impl"]
    statement := "_sha3_sha3_224_copy_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha3module.c:254-271"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_spec
    thm := some ``c_Modules_sha3module_c__sha3_sha3_224_copy_impl_L254_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-sha3-224-digest-impl-L281"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_sha3_224_digest_impl"]
    statement := "_sha3_sha3_224_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:281-291"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_spec
    thm := some ``c_Modules_sha3module_c__sha3_sha3_224_digest_impl_L281_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-sha3-224-hexdigest-impl-L301"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_sha3_224_hexdigest_impl"]
    statement := "_sha3_sha3_224_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:301-309"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_spec
    thm := some ``c_Modules_sha3module_c__sha3_sha3_224_hexdigest_impl_L301_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-sha3-224-update-impl-L322"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_sha3_224_update_impl"]
    statement := "_sha3_sha3_224_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha3module.c:322-333"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_spec
    thm := some ``c_Modules_sha3module_c__sha3_sha3_224_update_impl_L322_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-shake-128-digest-impl-L505"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_shake_128_digest_impl"]
    statement := "_sha3_shake_128_digest_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/sha3module.c:505-533"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_spec
    thm := some ``c_Modules_sha3module_c__sha3_shake_128_digest_impl_L505_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-shake-128-hexdigest-impl-L545"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_shake_128_hexdigest_impl"]
    statement := "_sha3_shake_128_hexdigest_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/sha3module.c:545-570"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_spec
    thm := some ``c_Modules_sha3module_c__sha3_shake_128_hexdigest_impl_L545_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-countchar-L258"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["countchar"]
    statement := "countchar satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:258-272"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_countchar_L258_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_countchar_L258_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-interleave-L279"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_interleave"]
    statement := "stringlib_replace_interleave satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:279-345"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_interleave_L279_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-delete-single-cc84fe-L350"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_delete_single_character"]
    statement := "stringlib_replace_delete_single_character satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:350-389"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-delete-substring-L394"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_delete_substring"]
    statement := "stringlib_replace_delete_substring satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:394-442"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-single-charact-34f094-L446"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_single_character_in_place"]
    statement := "stringlib_replace_single_character_in_place satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:446-489"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-substring-in-place-L493"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_substring_in_place"]
    statement := "stringlib_replace_substring_in_place satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:493-541"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-single-character-L545"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_single_character"]
    statement := "stringlib_replace_single_character satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:545-605"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-stringlib-replace-substring-L609"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["stringlib_replace_substring"]
    statement := "stringlib_replace_substring satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/transmogrify.h:609-674"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_thm },
  { id := "c-wp-Parser-lexer-lexer-c-tok-backup-L100"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["tok_backup"]
    statement := "tok_backup satisfies exact postconditions on all 5 branch path(s)"
    source := "Parser/lexer/lexer.c:100-111"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_tok_backup_L100_spec
    thm := some ``c_Parser_lexer_lexer_c_tok_backup_L100_thm },
  { id := "c-wp-Parser-lexer-lexer-c-lookahead-L240"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["lookahead"]
    statement := "lookahead satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/lexer/lexer.c:240-260"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_lookahead_L240_spec
    thm := some ``c_Parser_lexer_lexer_c_lookahead_L240_thm },
  { id := "c-wp-Parser-lexer-lexer-c-tok-decimal-tail-L371"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["tok_decimal_tail"]
    statement := "tok_decimal_tail satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/lexer/lexer.c:371-390"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_tok_decimal_tail_L371_spec
    thm := some ``c_Parser_lexer_lexer_c_tok_decimal_tail_L371_thm },
  { id := "c-wp-Parser-lexer-lexer-c-tok-continuation-line-L393"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["tok_continuation_line"]
    statement := "tok_continuation_line satisfies exact postconditions on all 6 branch path(s)"
    source := "Parser/lexer/lexer.c:393-411"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_tok_continuation_line_L393_spec
    thm := some ``c_Parser_lexer_lexer_c_tok_continuation_line_L393_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-ensure-utf8-L577"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_ensure_utf8"]
    statement := "_PyTokenizer_ensure_utf8 satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/tokenizer/helpers.c:577-610"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-frame-cache-find-L42"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["frame_cache_find"]
    statement := "frame_cache_find satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:42-55"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-frame-cache-find-by-tstate-L58"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["frame_cache_find_by_tstate"]
    statement := "frame_cache_find_by_tstate satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:58-70"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-frame-cache-alloc-slot-L75"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["frame_cache_alloc_slot"]
    statement := "frame_cache_alloc_slot satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:75-94"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-read-last-profiled-anchor-L158"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["read_last_profiled_anchor"]
    statement := "read_last_profiled_anchor satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:158-185"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_read_last_profiled_anchor_L158_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-find-cached-frame-addr-L188"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["find_cached_frame_addr"]
    statement := "find_cached_frame_addr satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:188-201"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_thm },
  { id := "c-wp-Modules-remote-debugging-subprocess-c-pid-array-init-L32"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    pyFns := ["pid_array_init"]
    statement := "pid_array_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/subprocess.c:32-42"
    status := .proven
    prop := ``c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_spec
    thm := some ``c_Modules__remote_debugging_subprocess_c_pid_array_init_L32_thm },
  { id := "c-wp-Modules-remote-debugging-subprocess-c-pid-array-append-L56"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    pyFns := ["pid_array_append"]
    statement := "pid_array_append satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_remote_debugging/subprocess.c:56-80"
    status := .proven
    prop := ``c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_spec
    thm := some ``c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_thm }
]

end PyLean.CWP.CWave27g
