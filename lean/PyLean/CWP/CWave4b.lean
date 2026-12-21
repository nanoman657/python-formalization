import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/slots.c:85-88` (`seen_mask`). -/
def c_Python_slots_c_seen_mask_L85_fn : CFunc :=
  { name := "seen_mask"
    pyFile := "Python/slots.c"
    lineStart := 85
    lineEnd := 88
    params := ["id"]
    body := (.ret (.binop .shl (.int 1) (.binop .mod (.var "id") (.binop .mul (.int 8) (.opaque "sizeof_unsigned_int" []))))) }

def c_Python_slots_c_seen_mask_L85_spec : Prop :=
  ∀ (h : CHeap) (a_id : CVal),
    callCFuncRet c_Python_slots_c_seen_mask_L85_fn [a_id] h = (evalBinOp .shl (.int 1) (evalBinOp .mod a_id (evalBinOp .mul (.int 8) (.opaque "sizeof_unsigned_int" []))))

theorem c_Python_slots_c_seen_mask_L85_thm : c_Python_slots_c_seen_mask_L85_spec := by unfold c_Python_slots_c_seen_mask_L85_spec c_Python_slots_c_seen_mask_L85_fn; c_wp

/-- Mirror of `Modules/_zstd/_zstdmodule.c:202-207` (`get_zstd_state`). -/
def c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_fn : CFunc :=
  { name := "get_zstd_state"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 202
    lineEnd := 207
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_thm : c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_spec := by unfold c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_spec c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_fn; c_wp

/-- Mirror of `Modules/_zstd/_zstdmodule.c:741-744` (`_zstd_free`). -/
def c_Modules__zstd__zstdmodule_c__zstd_free_L741_fn : CFunc :=
  { name := "_zstd_free"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 741
    lineEnd := 744
    params := ["module"]
    body := (.exprStmt (.call "_zstd_clear" [(.var "module")])) }

def c_Modules__zstd__zstdmodule_c__zstd_free_L741_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_free_L741_fn [a_module] h).fields = ((defaultCEnv "_zstd_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_free_L741_fn [a_module] h).exc = ((defaultCEnv "_zstd_clear" [a_module] h).2).exc

theorem c_Modules__zstd__zstdmodule_c__zstd_free_L741_thm : c_Modules__zstd__zstdmodule_c__zstd_free_L741_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_free_L741_spec c_Modules__zstd__zstdmodule_c__zstd_free_L741_fn; c_wp

/-- Mirror of `Modules/md5module.c:53-58` (`md5_get_state`). -/
def c_Modules_md5module_c_md5_get_state_L53_fn : CFunc :=
  { name := "md5_get_state"
    pyFile := "Modules/md5module.c"
    lineStart := 53
    lineEnd := 58
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_md5module_c_md5_get_state_L53_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_md5module_c_md5_get_state_L53_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_md5module_c_md5_get_state_L53_thm : c_Modules_md5module_c_md5_get_state_L53_spec := by unfold c_Modules_md5module_c_md5_get_state_L53_spec c_Modules_md5module_c_md5_get_state_L53_fn; c_wp

/-- Mirror of `Modules/md5module.c:219-222` (`MD5_get_block_size`). -/
def c_Modules_md5module_c_MD5_get_block_size_L219_fn : CFunc :=
  { name := "MD5_get_block_size"
    pyFile := "Modules/md5module.c"
    lineStart := 219
    lineEnd := 222
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 64)])) }

def c_Modules_md5module_c_MD5_get_block_size_L219_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_md5module_c_MD5_get_block_size_L219_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 64)] h).1

theorem c_Modules_md5module_c_MD5_get_block_size_L219_thm : c_Modules_md5module_c_MD5_get_block_size_L219_spec := by unfold c_Modules_md5module_c_MD5_get_block_size_L219_spec c_Modules_md5module_c_MD5_get_block_size_L219_fn; c_wp

/-- Mirror of `Modules/md5module.c:225-228` (`MD5_get_name`). -/
def c_Modules_md5module_c_MD5_get_name_L225_fn : CFunc :=
  { name := "MD5_get_name"
    pyFile := "Modules/md5module.c"
    lineStart := 225
    lineEnd := 228
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyUnicode_FromStringAndSize" [(.str "md5"), (.int 3)])) }

def c_Modules_md5module_c_MD5_get_name_L225_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_md5module_c_MD5_get_name_L225_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "md5"), (.int 3)] h).1

theorem c_Modules_md5module_c_MD5_get_name_L225_thm : c_Modules_md5module_c_MD5_get_name_L225_spec := by unfold c_Modules_md5module_c_MD5_get_name_L225_spec c_Modules_md5module_c_MD5_get_name_L225_fn; c_wp

/-- Mirror of `Modules/md5module.c:231-234` (`md5_get_digest_size`). -/
def c_Modules_md5module_c_md5_get_digest_size_L231_fn : CFunc :=
  { name := "md5_get_digest_size"
    pyFile := "Modules/md5module.c"
    lineStart := 231
    lineEnd := 234
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 16)])) }

def c_Modules_md5module_c_md5_get_digest_size_L231_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_md5module_c_md5_get_digest_size_L231_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 16)] h).1

theorem c_Modules_md5module_c_md5_get_digest_size_L231_thm : c_Modules_md5module_c_md5_get_digest_size_L231_spec := by unfold c_Modules_md5module_c_md5_get_digest_size_L231_spec c_Modules_md5module_c_md5_get_digest_size_L231_fn; c_wp

/-- Mirror of `Modules/md5module.c:344-347` (`_md5_free`). -/
def c_Modules_md5module_c__md5_free_L344_fn : CFunc :=
  { name := "_md5_free"
    pyFile := "Modules/md5module.c"
    lineStart := 344
    lineEnd := 347
    params := ["module"]
    body := (.exprStmt (.call "_md5_clear" [(.var "module")])) }

def c_Modules_md5module_c__md5_free_L344_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_md5module_c__md5_free_L344_fn [a_module] h).fields = ((defaultCEnv "_md5_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_md5module_c__md5_free_L344_fn [a_module] h).exc = ((defaultCEnv "_md5_clear" [a_module] h).2).exc

theorem c_Modules_md5module_c__md5_free_L344_thm : c_Modules_md5module_c__md5_free_L344_spec := by unfold c_Modules_md5module_c__md5_free_L344_spec c_Modules_md5module_c__md5_free_L344_fn; c_wp

/-- Mirror of `Modules/sha1module.c:51-56` (`sha1_get_state`). -/
def c_Modules_sha1module_c_sha1_get_state_L51_fn : CFunc :=
  { name := "sha1_get_state"
    pyFile := "Modules/sha1module.c"
    lineStart := 51
    lineEnd := 56
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_sha1module_c_sha1_get_state_L51_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_sha1module_c_sha1_get_state_L51_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_sha1module_c_sha1_get_state_L51_thm : c_Modules_sha1module_c_sha1_get_state_L51_spec := by unfold c_Modules_sha1module_c_sha1_get_state_L51_spec c_Modules_sha1module_c_sha1_get_state_L51_fn; c_wp

/-- Mirror of `Modules/sha1module.c:217-220` (`SHA1_get_block_size`). -/
def c_Modules_sha1module_c_SHA1_get_block_size_L217_fn : CFunc :=
  { name := "SHA1_get_block_size"
    pyFile := "Modules/sha1module.c"
    lineStart := 217
    lineEnd := 220
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 64)])) }

def c_Modules_sha1module_c_SHA1_get_block_size_L217_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha1module_c_SHA1_get_block_size_L217_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 64)] h).1

theorem c_Modules_sha1module_c_SHA1_get_block_size_L217_thm : c_Modules_sha1module_c_SHA1_get_block_size_L217_spec := by unfold c_Modules_sha1module_c_SHA1_get_block_size_L217_spec c_Modules_sha1module_c_SHA1_get_block_size_L217_fn; c_wp

/-- Mirror of `Modules/sha1module.c:223-226` (`SHA1_get_name`). -/
def c_Modules_sha1module_c_SHA1_get_name_L223_fn : CFunc :=
  { name := "SHA1_get_name"
    pyFile := "Modules/sha1module.c"
    lineStart := 223
    lineEnd := 226
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyUnicode_FromStringAndSize" [(.str "sha1"), (.int 4)])) }

def c_Modules_sha1module_c_SHA1_get_name_L223_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha1module_c_SHA1_get_name_L223_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "sha1"), (.int 4)] h).1

theorem c_Modules_sha1module_c_SHA1_get_name_L223_thm : c_Modules_sha1module_c_SHA1_get_name_L223_spec := by unfold c_Modules_sha1module_c_SHA1_get_name_L223_spec c_Modules_sha1module_c_SHA1_get_name_L223_fn; c_wp

/-- Mirror of `Python/perf_jit_trampoline.c:346-353` (`get_current_time_microseconds`). -/
def c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_fn : CFunc :=
  { name := "get_current_time_microseconds"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 346
    lineEnd := 353
    params := []
    body := (.seq (.ifElse (.binop .lt (.call "gettimeofday" [(.unop .addr (.var "tv")), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "__builtin_unreachable" [])) (.ret (.int 0))) .nop) (.ret (.binop .add (.binop .mul (.field (.var "tv") "tv_sec") (.int 1000000)) (.field (.var "tv") "tv_usec")))) }

def c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .lt (defaultCEnv "gettimeofday" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_fn [] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "gettimeofday" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_fn [] h = (evalBinOp .add (evalBinOp .mul (match .null with | CVal.ptr o => (defaultCEnv "gettimeofday" [(evalUnOp .addr .null), (.int 0)] h).2.fields o "tv_sec" | v => CVal.opaque "field:tv_sec" [v]) (.int 1000000)) (match .null with | CVal.ptr o => (defaultCEnv "gettimeofday" [(evalUnOp .addr .null), (.int 0)] h).2.fields o "tv_usec" | v => CVal.opaque "field:tv_usec" [v]))))

theorem c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_thm : c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_spec := by unfold c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_spec c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_fn; c_wp

/-- Mirror of `Python/perf_jit_trampoline.c:768-773` (`_PyPerfJit_WriteNamedCode`). -/
def c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_fn : CFunc :=
  { name := "_PyPerfJit_WriteNamedCode"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 768
    lineEnd := 773
    params := ["code_addr", "code_size", "entry", "filename"]
    body := (.exprStmt (.call "perf_map_jit_write_entry_with_name" [(.int 0), (.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")])) }

def c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_spec : Prop :=
  ∀ (h : CHeap) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    (callCFuncHeap c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_fn [a_code_addr, a_code_size, a_entry, a_filename] h).fields = ((defaultCEnv "perf_map_jit_write_entry_with_name" [(.int 0), a_code_addr, a_code_size, a_entry, a_filename] h).2).fields ∧
    (callCFuncHeap c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_fn [a_code_addr, a_code_size, a_entry, a_filename] h).exc = ((defaultCEnv "perf_map_jit_write_entry_with_name" [(.int 0), a_code_addr, a_code_size, a_entry, a_filename] h).2).exc

theorem c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_thm : c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_spec := by unfold c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_spec c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:204-215` (`frame_cache_anchor_matches`). -/
def c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn : CFunc :=
  { name := "frame_cache_anchor_matches"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 204
    lineEnd := 215
    params := ["unwinder", "thread_state_addr", "anchor"]
    body := (.seq (.assignLocal "live_anchor" (.opaque "init_list" [(.int 0), (.int 0)])) (.seq (.ifElse (.binop .lt (.call "read_last_profiled_anchor" [(.var "unwinder"), (.var "thread_state_addr"), (.unop .addr (.var "live_anchor"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.binop .and (.binop .eq (.field (.var "live_anchor") "frame") (.field (.var "anchor") "frame")) (.binop .eq (.field (.var "live_anchor") "seq") (.field (.var "anchor") "seq")))))) }

def c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (a_thread_state_addr : CVal) (o_anchor : Nat),
    (((evalBinOp .lt (defaultCEnv "read_last_profiled_anchor" [a_unwinder, a_thread_state_addr, (evalUnOp .addr (.opaque "init_list" [(.int 0), (.int 0)]))] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn [a_unwinder, a_thread_state_addr, (.ptr o_anchor)] h).exc = none ∧ callCFuncRet c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn [a_unwinder, a_thread_state_addr, (.ptr o_anchor)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "read_last_profiled_anchor" [a_unwinder, a_thread_state_addr, (evalUnOp .addr (.opaque "init_list" [(.int 0), (.int 0)]))] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn [a_unwinder, a_thread_state_addr, (.ptr o_anchor)] h).fields = ((defaultCEnv "read_last_profiled_anchor" [a_unwinder, a_thread_state_addr, (evalUnOp .addr (.opaque "init_list" [(.int 0), (.int 0)]))] h).2).fields ∧ (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn [a_unwinder, a_thread_state_addr, (.ptr o_anchor)] h).exc = ((defaultCEnv "read_last_profiled_anchor" [a_unwinder, a_thread_state_addr, (evalUnOp .addr (.opaque "init_list" [(.int 0), (.int 0)]))] h).2).exc))

theorem c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_thm : c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_spec := by unfold c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_spec c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn; c_wp

/-- Mirror of `Python/importdl.c:192-211` (`_Py_ext_module_loader_info_init_from_spec`). -/
def c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_fn : CFunc :=
  { name := "_Py_ext_module_loader_info_init_from_spec"
    pyFile := "Python/importdl.c"
    lineStart := 192
    lineEnd := 211
    params := ["p_info", "spec"]
    body := (.seq (.callAssign "name" "PyObject_GetAttrString" [(.var "spec"), (.str "name")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "filename" "PyObject_GetAttrString" [(.var "spec"), (.str "origin")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "origin" (.var "_Py_ext_module_origin_DYNAMIC")) (.seq (.callAssign "err" "_Py_ext_module_loader_info_init" [(.var "p_info"), (.var "name"), (.var "filename"), (.var "origin")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename")])) (.ret (.var "err")))))))))) }

def c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_spec : Prop :=
  ∀ (h : CHeap) (a_p_info : CVal) (a_spec : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_fn [a_p_info, a_spec] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "origin")] (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_fn [a_p_info, a_spec] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "origin")] (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_fn [a_p_info, a_spec] h = (defaultCEnv "_Py_ext_module_loader_info_init" [a_p_info, (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).1, (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "origin")] (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).2).1, .null] (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "origin")] (defaultCEnv "PyObject_GetAttrString" [a_spec, (.str "name")] h).2).2).1))

theorem c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_thm : c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_spec := by unfold c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_spec c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_fn; c_wp

/-- Mirror of `Python/importdl.c:361-373` (`findfuncptr`). -/
def c_Python_importdl_c_findfuncptr_L361_fn : CFunc :=
  { name := "findfuncptr"
    pyFile := "Python/importdl.c"
    lineStart := 361
    lineEnd := 373
    params := ["prefix", "name_buf", "info", "fp"]
    body := (.seq (.callAssign "path_buf" "__cwp_PyBytes_AS_STRING" [(.field (.var "info") "filename_encoded")]) (.ret (.call "_PyImport_FindSharedFuncptr" [(.var "prefix"), (.var "name_buf"), (.var "path_buf"), (.var "fp")]))) }

def c_Python_importdl_c_findfuncptr_L361_spec : Prop :=
  ∀ (h : CHeap) (a_prefix : CVal) (a_name_buf : CVal) (o_info : Nat) (a_fp : CVal),
    callCFuncRet c_Python_importdl_c_findfuncptr_L361_fn [a_prefix, a_name_buf, (.ptr o_info), a_fp] h = (defaultCEnv "_PyImport_FindSharedFuncptr" [a_prefix, a_name_buf, (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_info "filename_encoded")] h).1, a_fp] (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_info "filename_encoded")] h).2).1

theorem c_Python_importdl_c_findfuncptr_L361_thm : c_Python_importdl_c_findfuncptr_L361_spec := by unfold c_Python_importdl_c_findfuncptr_L361_spec c_Python_importdl_c_findfuncptr_L361_fn; c_wp

/-- Mirror of `Python/slots.c:52-56` (`_PySlotIterator_Init`). -/
def c_Python_slots_c__PySlotIterator_Init_L52_fn : CFunc :=
  { name := "_PySlotIterator_Init"
    pyFile := "Python/slots.c"
    lineStart := 52
    lineEnd := 56
    params := ["it", "slots", "result_kind"]
    body := (.exprStmt (.call "init_with_kind" [(.var "it"), (.var "slots"), (.var "result_kind"), (.var "_PySlot_KIND_SLOT")])) }

def c_Python_slots_c__PySlotIterator_Init_L52_spec : Prop :=
  ∀ (h : CHeap) (a_it : CVal) (a_slots : CVal) (a_result_kind : CVal),
    (callCFuncHeap c_Python_slots_c__PySlotIterator_Init_L52_fn [a_it, a_slots, a_result_kind] h).fields = ((defaultCEnv "init_with_kind" [a_it, a_slots, a_result_kind, .null] h).2).fields ∧
    (callCFuncHeap c_Python_slots_c__PySlotIterator_Init_L52_fn [a_it, a_slots, a_result_kind] h).exc = ((defaultCEnv "init_with_kind" [a_it, a_slots, a_result_kind, .null] h).2).exc

theorem c_Python_slots_c__PySlotIterator_Init_L52_thm : c_Python_slots_c__PySlotIterator_Init_L52_spec := by unfold c_Python_slots_c__PySlotIterator_Init_L52_spec c_Python_slots_c__PySlotIterator_Init_L52_fn; c_wp

/-- Mirror of `Python/slots.c:59-63` (`_PySlotIterator_InitLegacy`). -/
def c_Python_slots_c__PySlotIterator_InitLegacy_L59_fn : CFunc :=
  { name := "_PySlotIterator_InitLegacy"
    pyFile := "Python/slots.c"
    lineStart := 59
    lineEnd := 63
    params := ["it", "slots", "kind"]
    body := (.exprStmt (.call "init_with_kind" [(.var "it"), (.var "slots"), (.var "kind"), (.var "kind")])) }

def c_Python_slots_c__PySlotIterator_InitLegacy_L59_spec : Prop :=
  ∀ (h : CHeap) (a_it : CVal) (a_slots : CVal) (a_kind : CVal),
    (callCFuncHeap c_Python_slots_c__PySlotIterator_InitLegacy_L59_fn [a_it, a_slots, a_kind] h).fields = ((defaultCEnv "init_with_kind" [a_it, a_slots, a_kind, a_kind] h).2).fields ∧
    (callCFuncHeap c_Python_slots_c__PySlotIterator_InitLegacy_L59_fn [a_it, a_slots, a_kind] h).exc = ((defaultCEnv "init_with_kind" [a_it, a_slots, a_kind, a_kind] h).2).exc

theorem c_Python_slots_c__PySlotIterator_InitLegacy_L59_thm : c_Python_slots_c__PySlotIterator_InitLegacy_L59_spec := by unfold c_Python_slots_c__PySlotIterator_InitLegacy_L59_spec c_Python_slots_c__PySlotIterator_InitLegacy_L59_fn; c_wp

/-- Mirror of `Python/slots.c:79-82` (`seen_index`). -/
def c_Python_slots_c_seen_index_L79_fn : CFunc :=
  { name := "seen_index"
    pyFile := "Python/slots.c"
    lineStart := 79
    lineEnd := 82
    params := ["id"]
    body := (.ret (.binop .div (.var "id") (.binop .mul (.int 8) (.opaque "sizeof_unsigned_int" [])))) }

def c_Python_slots_c_seen_index_L79_spec : Prop :=
  ∀ (h : CHeap) (a_id : CVal),
    callCFuncRet c_Python_slots_c_seen_index_L79_fn [a_id] h = (evalBinOp .div a_id (evalBinOp .mul (.int 8) (.opaque "sizeof_unsigned_int" [])))

theorem c_Python_slots_c_seen_index_L79_thm : c_Python_slots_c_seen_index_L79_spec := by unfold c_Python_slots_c_seen_index_L79_spec c_Python_slots_c_seen_index_L79_fn; c_wp

/-- Mirror of `Modules/sha1module.c:229-232` (`sha1_get_digest_size`). -/
def c_Modules_sha1module_c_sha1_get_digest_size_L229_fn : CFunc :=
  { name := "sha1_get_digest_size"
    pyFile := "Modules/sha1module.c"
    lineStart := 229
    lineEnd := 232
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 20)])) }

def c_Modules_sha1module_c_sha1_get_digest_size_L229_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha1module_c_sha1_get_digest_size_L229_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 20)] h).1

theorem c_Modules_sha1module_c_sha1_get_digest_size_L229_thm : c_Modules_sha1module_c_sha1_get_digest_size_L229_spec := by unfold c_Modules_sha1module_c_sha1_get_digest_size_L229_spec c_Modules_sha1module_c_sha1_get_digest_size_L229_fn; c_wp

/-- Mirror of `Modules/sha1module.c:341-344` (`_sha1_free`). -/
def c_Modules_sha1module_c__sha1_free_L341_fn : CFunc :=
  { name := "_sha1_free"
    pyFile := "Modules/sha1module.c"
    lineStart := 341
    lineEnd := 344
    params := ["module"]
    body := (.exprStmt (.call "_sha1_clear" [(.var "module")])) }

def c_Modules_sha1module_c__sha1_free_L341_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_sha1module_c__sha1_free_L341_fn [a_module] h).fields = ((defaultCEnv "_sha1_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_sha1module_c__sha1_free_L341_fn [a_module] h).exc = ((defaultCEnv "_sha1_clear" [a_module] h).2).exc

theorem c_Modules_sha1module_c__sha1_free_L341_thm : c_Modules_sha1module_c__sha1_free_L341_spec := by unfold c_Modules_sha1module_c__sha1_free_L341_spec c_Modules_sha1module_c__sha1_free_L341_fn; c_wp

/-- Mirror of `Python/ast_preprocess.c:60-64` (`pop_cf_context`). -/
def c_Python_ast_preprocess_c_pop_cf_context_L60_fn : CFunc :=
  { name := "pop_cf_context"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 60
    lineEnd := 64
    params := ["state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "state") "cf_finally_used") (.int 0))])) (.assignField (.var "state") "cf_finally_used" (.binop .sub (.field (.var "state") "cf_finally_used") (.int 1)))) }

def c_Python_ast_preprocess_c_pop_cf_context_L60_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (callCFuncHeap c_Python_ast_preprocess_c_pop_cf_context_L60_fn [(.ptr o_state)] h).fields o_state "cf_finally_used" = (evalBinOp .sub (h.fields o_state "cf_finally_used") (.int 1)) ∧
    (∀ f' : String, f' ≠ "cf_finally_used" → (callCFuncHeap c_Python_ast_preprocess_c_pop_cf_context_L60_fn [(.ptr o_state)] h).fields o_state f' = h.fields o_state f')

theorem c_Python_ast_preprocess_c_pop_cf_context_L60_thm : c_Python_ast_preprocess_c_pop_cf_context_L60_spec := by unfold c_Python_ast_preprocess_c_pop_cf_context_L60_spec c_Python_ast_preprocess_c_pop_cf_context_L60_fn; c_wp

/-- Mirror of `Python/intrinsics.c:19-23` (`no_intrinsic1`). -/
def c_Python_intrinsics_c_no_intrinsic1_L19_fn : CFunc :=
  { name := "no_intrinsic1"
    pyFile := "Python/intrinsics.c"
    lineStart := 19
    lineEnd := 23
    params := ["tstate", "unused"]
    body := (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "invalid intrinsic function")])) (.ret (.int 0))) }

def c_Python_intrinsics_c_no_intrinsic1_L19_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_unused : CVal),
    callCFuncRet c_Python_intrinsics_c_no_intrinsic1_L19_fn [a_tstate, a_unused] h = (.int 0)

theorem c_Python_intrinsics_c_no_intrinsic1_L19_thm : c_Python_intrinsics_c_no_intrinsic1_L19_spec := by unfold c_Python_intrinsics_c_no_intrinsic1_L19_spec c_Python_intrinsics_c_no_intrinsic1_L19_fn; c_wp

/-- Mirror of `Python/intrinsics.c:122-138` (`import_star`). -/
def c_Python_intrinsics_c_import_star_L122_fn : CFunc :=
  { name := "import_star"
    pyFile := "Python/intrinsics.c"
    lineStart := 122
    lineEnd := 138
    params := ["tstate", "from"]
    body := (.seq (.assignLocal "frame" (.field (.var "tstate") "current_frame")) (.seq (.callAssign "locals" "_PyFrame_GetLocals" [(.var "frame")]) (.seq (.ifElse (.binop .eq (.var "locals") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "no locals found during 'import *'")])) (.ret (.int 0))) .nop) (.seq (.callAssign "err" "import_all_from" [(.var "tstate"), (.var "locals"), (.var "from")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "locals")])) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))) }

def c_Python_intrinsics_c_import_star_L122_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_from : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_intrinsics_c_import_star_L122_fn [(.ptr o_tstate), a_from] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "import_all_from" [(.ptr o_tstate), (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).1, a_from] (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_intrinsics_c_import_star_L122_fn [(.ptr o_tstate), a_from] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "import_all_from" [(.ptr o_tstate), (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).1, a_from] (defaultCEnv "_PyFrame_GetLocals" [(h.fields o_tstate "current_frame")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_intrinsics_c_import_star_L122_fn [(.ptr o_tstate), a_from] h = (.opaque "Py_None" [])))

theorem c_Python_intrinsics_c_import_star_L122_thm : c_Python_intrinsics_c_import_star_L122_spec := by unfold c_Python_intrinsics_c_import_star_L122_spec c_Python_intrinsics_c_import_star_L122_fn; c_wp

/-- Mirror of `Python/intrinsics.c:185-188` (`unary_pos`). -/
def c_Python_intrinsics_c_unary_pos_L185_fn : CFunc :=
  { name := "unary_pos"
    pyFile := "Python/intrinsics.c"
    lineStart := 185
    lineEnd := 188
    params := ["unused", "value"]
    body := (.ret (.call "PyNumber_Positive" [(.var "value")])) }

def c_Python_intrinsics_c_unary_pos_L185_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (a_value : CVal),
    callCFuncRet c_Python_intrinsics_c_unary_pos_L185_fn [a_unused, a_value] h = (defaultCEnv "PyNumber_Positive" [a_value] h).1

theorem c_Python_intrinsics_c_unary_pos_L185_thm : c_Python_intrinsics_c_unary_pos_L185_spec := by unfold c_Python_intrinsics_c_unary_pos_L185_spec c_Python_intrinsics_c_unary_pos_L185_fn; c_wp

/-- Mirror of `Python/intrinsics.c:191-195` (`list_to_tuple`). -/
def c_Python_intrinsics_c_list_to_tuple_L191_fn : CFunc :=
  { name := "list_to_tuple"
    pyFile := "Python/intrinsics.c"
    lineStart := 191
    lineEnd := 195
    params := ["unused", "v"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 25))])])) (.ret (.call "PyTuple_FromArray" [(.field (.var "v") "ob_item"), (.call "__cwp_Py_SIZE" [(.var "v")])]))) }

def c_Python_intrinsics_c_list_to_tuple_L191_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (o_v : Nat),
    callCFuncRet c_Python_intrinsics_c_list_to_tuple_L191_fn [a_unused, (.ptr o_v)] h = (defaultCEnv "PyTuple_FromArray" [(h.fields o_v "ob_item"), (h.fields o_v "__size__")] h).1

theorem c_Python_intrinsics_c_list_to_tuple_L191_thm : c_Python_intrinsics_c_list_to_tuple_L191_spec := by unfold c_Python_intrinsics_c_list_to_tuple_L191_spec c_Python_intrinsics_c_list_to_tuple_L191_fn; c_wp

/-- Mirror of `Python/intrinsics.c:198-202` (`make_typevar`). -/
def c_Python_intrinsics_c_make_typevar_L198_fn : CFunc :=
  { name := "make_typevar"
    pyFile := "Python/intrinsics.c"
    lineStart := 198
    lineEnd := 202
    params := ["_unused_ignored", "v"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 28))])])) (.ret (.call "_Py_make_typevar" [(.var "v"), (.int 0), (.int 0)]))) }

def c_Python_intrinsics_c_make_typevar_L198_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (o_v : Nat),
    callCFuncRet c_Python_intrinsics_c_make_typevar_L198_fn [a__unused_ignored, (.ptr o_v)] h = (defaultCEnv "_Py_make_typevar" [(.ptr o_v), (.int 0), (.int 0)] h).1

theorem c_Python_intrinsics_c_make_typevar_L198_thm : c_Python_intrinsics_c_make_typevar_L198_spec := by unfold c_Python_intrinsics_c_make_typevar_L198_spec c_Python_intrinsics_c_make_typevar_L198_fn; c_wp

/-- Mirror of `Python/intrinsics.c:228-232` (`no_intrinsic2`). -/
def c_Python_intrinsics_c_no_intrinsic2_L228_fn : CFunc :=
  { name := "no_intrinsic2"
    pyFile := "Python/intrinsics.c"
    lineStart := 228
    lineEnd := 232
    params := ["tstate", "unused1", "unused2"]
    body := (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "invalid intrinsic function")])) (.ret (.int 0))) }

def c_Python_intrinsics_c_no_intrinsic2_L228_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_unused1 : CVal) (a_unused2 : CVal),
    callCFuncRet c_Python_intrinsics_c_no_intrinsic2_L228_fn [a_tstate, a_unused1, a_unused2] h = (.int 0)

theorem c_Python_intrinsics_c_no_intrinsic2_L228_thm : c_Python_intrinsics_c_no_intrinsic2_L228_spec := by unfold c_Python_intrinsics_c_no_intrinsic2_L228_spec c_Python_intrinsics_c_no_intrinsic2_L228_fn; c_wp

/-- Mirror of `Python/intrinsics.c:235-239` (`prep_reraise_star`). -/
def c_Python_intrinsics_c_prep_reraise_star_L235_fn : CFunc :=
  { name := "prep_reraise_star"
    pyFile := "Python/intrinsics.c"
    lineStart := 235
    lineEnd := 239
    params := ["unused", "orig", "excs"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "excs")]), (.binop .shl (.int 1) (.int 25))])])) (.ret (.call "_PyExc_PrepReraiseStar" [(.var "orig"), (.var "excs")]))) }

def c_Python_intrinsics_c_prep_reraise_star_L235_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (a_orig : CVal) (o_excs : Nat),
    callCFuncRet c_Python_intrinsics_c_prep_reraise_star_L235_fn [a_unused, a_orig, (.ptr o_excs)] h = (defaultCEnv "_PyExc_PrepReraiseStar" [a_orig, (.ptr o_excs)] h).1

theorem c_Python_intrinsics_c_prep_reraise_star_L235_thm : c_Python_intrinsics_c_prep_reraise_star_L235_spec := by unfold c_Python_intrinsics_c_prep_reraise_star_L235_spec c_Python_intrinsics_c_prep_reraise_star_L235_fn; c_wp

/-- Mirror of `Python/intrinsics.c:242-247` (`make_typevar_with_bound`). -/
def c_Python_intrinsics_c_make_typevar_with_bound_L242_fn : CFunc :=
  { name := "make_typevar_with_bound"
    pyFile := "Python/intrinsics.c"
    lineStart := 242
    lineEnd := 247
    params := ["_unused_ignored", "name", "evaluate_bound"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])])) (.ret (.call "_Py_make_typevar" [(.var "name"), (.var "evaluate_bound"), (.int 0)]))) }

def c_Python_intrinsics_c_make_typevar_with_bound_L242_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (o_name : Nat) (a_evaluate_bound : CVal),
    callCFuncRet c_Python_intrinsics_c_make_typevar_with_bound_L242_fn [a__unused_ignored, (.ptr o_name), a_evaluate_bound] h = (defaultCEnv "_Py_make_typevar" [(.ptr o_name), a_evaluate_bound, (.int 0)] h).1

theorem c_Python_intrinsics_c_make_typevar_with_bound_L242_thm : c_Python_intrinsics_c_make_typevar_with_bound_L242_spec := by unfold c_Python_intrinsics_c_make_typevar_with_bound_L242_spec c_Python_intrinsics_c_make_typevar_with_bound_L242_fn; c_wp

/-- Mirror of `Python/intrinsics.c:250-255` (`make_typevar_with_constraints`). -/
def c_Python_intrinsics_c_make_typevar_with_constraints_L250_fn : CFunc :=
  { name := "make_typevar_with_constraints"
    pyFile := "Python/intrinsics.c"
    lineStart := 250
    lineEnd := 255
    params := ["_unused_ignored", "name", "evaluate_constraints"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])])) (.ret (.call "_Py_make_typevar" [(.var "name"), (.int 0), (.var "evaluate_constraints")]))) }

def c_Python_intrinsics_c_make_typevar_with_constraints_L250_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (o_name : Nat) (a_evaluate_constraints : CVal),
    callCFuncRet c_Python_intrinsics_c_make_typevar_with_constraints_L250_fn [a__unused_ignored, (.ptr o_name), a_evaluate_constraints] h = (defaultCEnv "_Py_make_typevar" [(.ptr o_name), (.int 0), a_evaluate_constraints] h).1

theorem c_Python_intrinsics_c_make_typevar_with_constraints_L250_thm : c_Python_intrinsics_c_make_typevar_with_constraints_L250_spec := by unfold c_Python_intrinsics_c_make_typevar_with_constraints_L250_spec c_Python_intrinsics_c_make_typevar_with_constraints_L250_fn; c_wp

/-- Mirror of `Python/intrinsics.c:270-276` (`_PyCompile_GetUnaryIntrinsicName`). -/
def c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_fn : CFunc :=
  { name := "_PyCompile_GetUnaryIntrinsicName"
    pyFile := "Python/intrinsics.c"
    lineStart := 270
    lineEnd := 276
    params := ["index"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .gt (.var "index") (.int 11))) (.ret (.int 0)) .nop) (.ret (.call "PyUnicode_FromString" [(.field (.index (.var "_PyIntrinsics_UnaryFunctions") (.var "index")) "name")]))) }

def c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_spec : Prop :=
  ∀ (h : CHeap) (i_index : Int),
    (((evalBinOp .or (evalBinOp .lt (.int i_index) (.int 0)) (evalBinOp .gt (.int i_index) (.int 11)))).truthy = true → (callCFuncRet c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_fn [(.int i_index)] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt (.int i_index) (.int 0)) (evalBinOp .gt (.int i_index) (.int 11)))).truthy = false → (callCFuncRet c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_fn [(.int i_index)] h = (defaultCEnv "PyUnicode_FromString" [(match (match .null, (.int i_index) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "name" | v => CVal.opaque "field:name" [v])] h).1))

theorem c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_thm : c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_spec := by unfold c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_spec c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_fn; c_wp

/-- Mirror of `Python/intrinsics.c:279-285` (`_PyCompile_GetBinaryIntrinsicName`). -/
def c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_fn : CFunc :=
  { name := "_PyCompile_GetBinaryIntrinsicName"
    pyFile := "Python/intrinsics.c"
    lineStart := 279
    lineEnd := 285
    params := ["index"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .gt (.var "index") (.int 5))) (.ret (.int 0)) .nop) (.ret (.call "PyUnicode_FromString" [(.field (.index (.var "_PyIntrinsics_BinaryFunctions") (.var "index")) "name")]))) }

def c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_spec : Prop :=
  ∀ (h : CHeap) (i_index : Int),
    (((evalBinOp .or (evalBinOp .lt (.int i_index) (.int 0)) (evalBinOp .gt (.int i_index) (.int 5)))).truthy = true → (callCFuncRet c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_fn [(.int i_index)] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt (.int i_index) (.int 0)) (evalBinOp .gt (.int i_index) (.int 5)))).truthy = false → (callCFuncRet c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_fn [(.int i_index)] h = (defaultCEnv "PyUnicode_FromString" [(match (match .null, (.int i_index) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "name" | v => CVal.opaque "field:name" [v])] h).1))

theorem c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_thm : c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_spec := by unfold c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_spec c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_fn; c_wp

/-- Mirror of `Python/pyhash.c:133-140` (`Py_HashPointer`). -/
def c_Python_pyhash_c_Py_HashPointer_L133_fn : CFunc :=
  { name := "Py_HashPointer"
    pyFile := "Python/pyhash.c"
    lineStart := 133
    lineEnd := 140
    params := ["ptr"]
    body := (.seq (.callAssign "hash" "_Py_HashPointerRaw" [(.var "ptr")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.assignLocal "hash" (.unop .neg (.int 2))) .nop) (.ret (.var "hash")))) }

def c_Python_pyhash_c_Py_HashPointer_L133_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_HashPointerRaw" [a_ptr] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_pyhash_c_Py_HashPointer_L133_fn [a_ptr] h = (evalUnOp .neg (.int 2)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_HashPointerRaw" [a_ptr] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_pyhash_c_Py_HashPointer_L133_fn [a_ptr] h = (defaultCEnv "_Py_HashPointerRaw" [a_ptr] h).1))

theorem c_Python_pyhash_c_Py_HashPointer_L133_thm : c_Python_pyhash_c_Py_HashPointer_L133_spec := by unfold c_Python_pyhash_c_Py_HashPointer_L133_spec c_Python_pyhash_c_Py_HashPointer_L133_fn; c_wp

/-- Mirror of `Python/pyhash.c:143-146` (`PyObject_GenericHash`). -/
def c_Python_pyhash_c_PyObject_GenericHash_L143_fn : CFunc :=
  { name := "PyObject_GenericHash"
    pyFile := "Python/pyhash.c"
    lineStart := 143
    lineEnd := 146
    params := ["obj"]
    body := (.ret (.call "Py_HashPointer" [(.var "obj")])) }

def c_Python_pyhash_c_PyObject_GenericHash_L143_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Python_pyhash_c_PyObject_GenericHash_L143_fn [a_obj] h = (defaultCEnv "Py_HashPointer" [a_obj] h).1

theorem c_Python_pyhash_c_PyObject_GenericHash_L143_thm : c_Python_pyhash_c_PyObject_GenericHash_L143_spec := by unfold c_Python_pyhash_c_PyObject_GenericHash_L143_spec c_Python_pyhash_c_PyObject_GenericHash_L143_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-slots-c-seen-mask-L85"
    pyFile := "Python/slots.c"
    pyFns := ["seen_mask"]
    statement := "seen_mask satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/slots.c:85-88"
    status := .proven
    prop := ``c_Python_slots_c_seen_mask_L85_spec
    thm := some ``c_Python_slots_c_seen_mask_L85_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-get-zstd-state-L202"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["get_zstd_state"]
    statement := "get_zstd_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/_zstdmodule.c:202-207"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_spec
    thm := some ``c_Modules__zstd__zstdmodule_c_get_zstd_state_L202_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-free-L741"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_free"]
    statement := "_zstd_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_zstd/_zstdmodule.c:741-744"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_free_L741_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_free_L741_thm },
  { id := "c-wp-Modules-md5module-c-md5-get-state-L53"
    pyFile := "Modules/md5module.c"
    pyFns := ["md5_get_state"]
    statement := "md5_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:53-58"
    status := .proven
    prop := ``c_Modules_md5module_c_md5_get_state_L53_spec
    thm := some ``c_Modules_md5module_c_md5_get_state_L53_thm },
  { id := "c-wp-Modules-md5module-c-MD5-get-block-size-L219"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5_get_block_size"]
    statement := "MD5_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:219-222"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5_get_block_size_L219_spec
    thm := some ``c_Modules_md5module_c_MD5_get_block_size_L219_thm },
  { id := "c-wp-Modules-md5module-c-MD5-get-name-L225"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5_get_name"]
    statement := "MD5_get_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:225-228"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5_get_name_L225_spec
    thm := some ``c_Modules_md5module_c_MD5_get_name_L225_thm },
  { id := "c-wp-Modules-md5module-c-md5-get-digest-size-L231"
    pyFile := "Modules/md5module.c"
    pyFns := ["md5_get_digest_size"]
    statement := "md5_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:231-234"
    status := .proven
    prop := ``c_Modules_md5module_c_md5_get_digest_size_L231_spec
    thm := some ``c_Modules_md5module_c_md5_get_digest_size_L231_thm },
  { id := "c-wp-Modules-md5module-c-md5-free-L344"
    pyFile := "Modules/md5module.c"
    pyFns := ["_md5_free"]
    statement := "_md5_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/md5module.c:344-347"
    status := .proven
    prop := ``c_Modules_md5module_c__md5_free_L344_spec
    thm := some ``c_Modules_md5module_c__md5_free_L344_thm },
  { id := "c-wp-Modules-sha1module-c-sha1-get-state-L51"
    pyFile := "Modules/sha1module.c"
    pyFns := ["sha1_get_state"]
    statement := "sha1_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:51-56"
    status := .proven
    prop := ``c_Modules_sha1module_c_sha1_get_state_L51_spec
    thm := some ``c_Modules_sha1module_c_sha1_get_state_L51_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1-get-block-size-L217"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1_get_block_size"]
    statement := "SHA1_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:217-220"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1_get_block_size_L217_spec
    thm := some ``c_Modules_sha1module_c_SHA1_get_block_size_L217_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1-get-name-L223"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1_get_name"]
    statement := "SHA1_get_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:223-226"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1_get_name_L223_spec
    thm := some ``c_Modules_sha1module_c_SHA1_get_name_L223_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-get-current-time-microseconds-L346"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["get_current_time_microseconds"]
    statement := "get_current_time_microseconds satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/perf_jit_trampoline.c:346-353"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_spec
    thm := some ``c_Python_perf_jit_trampoline_c_get_current_time_microseconds_L346_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-PyPerfJit-WriteNamedCode-L768"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["_PyPerfJit_WriteNamedCode"]
    statement := "_PyPerfJit_WriteNamedCode satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/perf_jit_trampoline.c:768-773"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_spec
    thm := some ``c_Python_perf_jit_trampoline_c__PyPerfJit_WriteNamedCode_L768_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-frame-cache-anchor-matches-L204"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["frame_cache_anchor_matches"]
    statement := "frame_cache_anchor_matches satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:204-215"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_thm },
  { id := "c-wp-Python-importdl-c-Py-ext-module-loader-info-init-from-spec-L192"
    pyFile := "Python/importdl.c"
    pyFns := ["_Py_ext_module_loader_info_init_from_spec"]
    statement := "_Py_ext_module_loader_info_init_from_spec satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/importdl.c:192-211"
    status := .proven
    prop := ``c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_spec
    thm := some ``c_Python_importdl_c__Py_ext_module_loader_info_init_from_spec_L192_thm },
  { id := "c-wp-Python-importdl-c-findfuncptr-L361"
    pyFile := "Python/importdl.c"
    pyFns := ["findfuncptr"]
    statement := "findfuncptr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/importdl.c:361-373"
    status := .proven
    prop := ``c_Python_importdl_c_findfuncptr_L361_spec
    thm := some ``c_Python_importdl_c_findfuncptr_L361_thm },
  { id := "c-wp-Python-slots-c-PySlotIterator-Init-L52"
    pyFile := "Python/slots.c"
    pyFns := ["_PySlotIterator_Init"]
    statement := "_PySlotIterator_Init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/slots.c:52-56"
    status := .proven
    prop := ``c_Python_slots_c__PySlotIterator_Init_L52_spec
    thm := some ``c_Python_slots_c__PySlotIterator_Init_L52_thm },
  { id := "c-wp-Python-slots-c-PySlotIterator-InitLegacy-L59"
    pyFile := "Python/slots.c"
    pyFns := ["_PySlotIterator_InitLegacy"]
    statement := "_PySlotIterator_InitLegacy satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/slots.c:59-63"
    status := .proven
    prop := ``c_Python_slots_c__PySlotIterator_InitLegacy_L59_spec
    thm := some ``c_Python_slots_c__PySlotIterator_InitLegacy_L59_thm },
  { id := "c-wp-Python-slots-c-seen-index-L79"
    pyFile := "Python/slots.c"
    pyFns := ["seen_index"]
    statement := "seen_index satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/slots.c:79-82"
    status := .proven
    prop := ``c_Python_slots_c_seen_index_L79_spec
    thm := some ``c_Python_slots_c_seen_index_L79_thm },
  { id := "c-wp-Modules-sha1module-c-sha1-get-digest-size-L229"
    pyFile := "Modules/sha1module.c"
    pyFns := ["sha1_get_digest_size"]
    statement := "sha1_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:229-232"
    status := .proven
    prop := ``c_Modules_sha1module_c_sha1_get_digest_size_L229_spec
    thm := some ``c_Modules_sha1module_c_sha1_get_digest_size_L229_thm },
  { id := "c-wp-Modules-sha1module-c-sha1-free-L341"
    pyFile := "Modules/sha1module.c"
    pyFns := ["_sha1_free"]
    statement := "_sha1_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/sha1module.c:341-344"
    status := .proven
    prop := ``c_Modules_sha1module_c__sha1_free_L341_spec
    thm := some ``c_Modules_sha1module_c__sha1_free_L341_thm },
  { id := "c-wp-Python-ast-preprocess-c-pop-cf-context-L60"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["pop_cf_context"]
    statement := "pop_cf_context satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ast_preprocess.c:60-64"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_pop_cf_context_L60_spec
    thm := some ``c_Python_ast_preprocess_c_pop_cf_context_L60_thm },
  { id := "c-wp-Python-intrinsics-c-no-intrinsic1-L19"
    pyFile := "Python/intrinsics.c"
    pyFns := ["no_intrinsic1"]
    statement := "no_intrinsic1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:19-23"
    status := .proven
    prop := ``c_Python_intrinsics_c_no_intrinsic1_L19_spec
    thm := some ``c_Python_intrinsics_c_no_intrinsic1_L19_thm },
  { id := "c-wp-Python-intrinsics-c-import-star-L122"
    pyFile := "Python/intrinsics.c"
    pyFns := ["import_star"]
    statement := "import_star satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/intrinsics.c:122-138"
    status := .proven
    prop := ``c_Python_intrinsics_c_import_star_L122_spec
    thm := some ``c_Python_intrinsics_c_import_star_L122_thm },
  { id := "c-wp-Python-intrinsics-c-unary-pos-L185"
    pyFile := "Python/intrinsics.c"
    pyFns := ["unary_pos"]
    statement := "unary_pos satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:185-188"
    status := .proven
    prop := ``c_Python_intrinsics_c_unary_pos_L185_spec
    thm := some ``c_Python_intrinsics_c_unary_pos_L185_thm },
  { id := "c-wp-Python-intrinsics-c-list-to-tuple-L191"
    pyFile := "Python/intrinsics.c"
    pyFns := ["list_to_tuple"]
    statement := "list_to_tuple satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:191-195"
    status := .proven
    prop := ``c_Python_intrinsics_c_list_to_tuple_L191_spec
    thm := some ``c_Python_intrinsics_c_list_to_tuple_L191_thm },
  { id := "c-wp-Python-intrinsics-c-make-typevar-L198"
    pyFile := "Python/intrinsics.c"
    pyFns := ["make_typevar"]
    statement := "make_typevar satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:198-202"
    status := .proven
    prop := ``c_Python_intrinsics_c_make_typevar_L198_spec
    thm := some ``c_Python_intrinsics_c_make_typevar_L198_thm },
  { id := "c-wp-Python-intrinsics-c-no-intrinsic2-L228"
    pyFile := "Python/intrinsics.c"
    pyFns := ["no_intrinsic2"]
    statement := "no_intrinsic2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:228-232"
    status := .proven
    prop := ``c_Python_intrinsics_c_no_intrinsic2_L228_spec
    thm := some ``c_Python_intrinsics_c_no_intrinsic2_L228_thm },
  { id := "c-wp-Python-intrinsics-c-prep-reraise-star-L235"
    pyFile := "Python/intrinsics.c"
    pyFns := ["prep_reraise_star"]
    statement := "prep_reraise_star satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:235-239"
    status := .proven
    prop := ``c_Python_intrinsics_c_prep_reraise_star_L235_spec
    thm := some ``c_Python_intrinsics_c_prep_reraise_star_L235_thm },
  { id := "c-wp-Python-intrinsics-c-make-typevar-with-bound-L242"
    pyFile := "Python/intrinsics.c"
    pyFns := ["make_typevar_with_bound"]
    statement := "make_typevar_with_bound satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:242-247"
    status := .proven
    prop := ``c_Python_intrinsics_c_make_typevar_with_bound_L242_spec
    thm := some ``c_Python_intrinsics_c_make_typevar_with_bound_L242_thm },
  { id := "c-wp-Python-intrinsics-c-make-typevar-with-constraints-L250"
    pyFile := "Python/intrinsics.c"
    pyFns := ["make_typevar_with_constraints"]
    statement := "make_typevar_with_constraints satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/intrinsics.c:250-255"
    status := .proven
    prop := ``c_Python_intrinsics_c_make_typevar_with_constraints_L250_spec
    thm := some ``c_Python_intrinsics_c_make_typevar_with_constraints_L250_thm },
  { id := "c-wp-Python-intrinsics-c-PyCompile-GetUnaryIntrinsicName-L270"
    pyFile := "Python/intrinsics.c"
    pyFns := ["_PyCompile_GetUnaryIntrinsicName"]
    statement := "_PyCompile_GetUnaryIntrinsicName satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/intrinsics.c:270-276"
    status := .proven
    prop := ``c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_spec
    thm := some ``c_Python_intrinsics_c__PyCompile_GetUnaryIntrinsicName_L270_thm },
  { id := "c-wp-Python-intrinsics-c-PyCompile-GetBinaryIntrinsicName-L279"
    pyFile := "Python/intrinsics.c"
    pyFns := ["_PyCompile_GetBinaryIntrinsicName"]
    statement := "_PyCompile_GetBinaryIntrinsicName satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/intrinsics.c:279-285"
    status := .proven
    prop := ``c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_spec
    thm := some ``c_Python_intrinsics_c__PyCompile_GetBinaryIntrinsicName_L279_thm },
  { id := "c-wp-Python-pyhash-c-Py-HashPointer-L133"
    pyFile := "Python/pyhash.c"
    pyFns := ["Py_HashPointer"]
    statement := "Py_HashPointer satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pyhash.c:133-140"
    status := .proven
    prop := ``c_Python_pyhash_c_Py_HashPointer_L133_spec
    thm := some ``c_Python_pyhash_c_Py_HashPointer_L133_thm },
  { id := "c-wp-Python-pyhash-c-PyObject-GenericHash-L143"
    pyFile := "Python/pyhash.c"
    pyFns := ["PyObject_GenericHash"]
    statement := "PyObject_GenericHash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyhash.c:143-146"
    status := .proven
    prop := ``c_Python_pyhash_c_PyObject_GenericHash_L143_spec
    thm := some ``c_Python_pyhash_c_PyObject_GenericHash_L143_thm }
]

end PyLean.CWP.CWave4b
