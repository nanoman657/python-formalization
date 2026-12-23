import PyLean.Registry
import PyLean.Tier2.TVExt
import PyLean.CWP.CWave10c
import PyLean.CWP.CWave11e
import PyLean.CWP.CWave13d
import PyLean.CWP.CWave15a
import PyLean.CWP.CWave15b
import PyLean.CWP.CWave16d
import PyLean.CWP.CWave3a
import PyLean.CWP.CWave3c
import PyLean.CWP.CWave4e
import PyLean.CWP.CWave5b
import PyLean.CWP.CWave6f
import PyLean.CWP.CWave7g
import PyLean.CWP.CWave9b
import PyLean.CWP.CWave9d

/-! LLVMO2SemCerts1 — Real CPython 3.15.2 Semantic C-to-LLVM-O2 Refinement Certs (`TVExt.checkLLVMO2ExtRefinesC`). -/
namespace PyLean.Tier2.LLVMO2SemCerts1
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.TVExt

def fieldOff : String → Option Nat := fun
  | "PyExc_ExceptionGroup" => some 24
  | "__count" => some 84
  | "__elision" => some 102
  | "__g1_orig_size" => some 64
  | "__g1_start" => some 40
  | "__g_refs" => some 48
  | "__g_signals" => some 72
  | "__g_size" => some 56
  | "__high" => some 36
  | "__kind" => some 96
  | "__list" => some 104
  | "__next" => some 112
  | "__nusers" => some 92
  | "__owner" => some 88
  | "__spins" => some 100
  | "__wrefs" => some 68
  | "_base" => some 0
  | "_bits" => some 0
  | "_co_cached" => some 160
  | "_co_firsttraceable" => some 192
  | "_co_instrumentation_version" => some 168
  | "_co_monitoring" => some 176
  | "_co_unique_id" => some 184
  | "_config_init" => some 0
  | "_cs_mutex" => some 8
  | "_cs_prev" => some 0
  | "_gc_next" => some 0
  | "_gc_prev" => some 8
  | "_ma_watcher_tag" => some 24
  | "_tp_iteritem" => some 416
  | "_whence" => some 44
  | "accumulated" => some 128
  | "alloc" => some 8
  | "allocated" => some 32
  | "allocator" => some 36
  | "arg" => some 1
  | "args" => some 24
  | "array" => some 16
  | "array_raw" => some 24
  | "async_exc" => some 168
  | "async_gen_finalizer" => some 224
  | "async_gen_firstiter" => some 216
  | "b_array" => some 32
  | "b_bitmap" => some 24
  | "base_frame" => some 80
  | "bits" => some 0
  | "buffer" => some 0
  | "c_profilefunc" => some 104
  | "c_profileobj" => some 120
  | "c_tracefunc" => some 112
  | "c_traceobj" => some 128
  | "cache" => some 0
  | "callbacks" => some 136
  | "calloc" => some 16
  | "calls" => some 56
  | "candidates" => some 40
  | "capacity" => some 0
  | "cause" => some 56
  | "co_argcount" => some 52
  | "co_code_adaptive" => some 208
  | "co_consts" => some 24
  | "co_exceptiontable" => some 40
  | "co_executors" => some 152
  | "co_extra" => some 200
  | "co_filename" => some 112
  | "co_firstlineno" => some 68
  | "co_flags" => some 48
  | "co_framesize" => some 76
  | "co_kwonlyargcount" => some 60
  | "co_linetable" => some 136
  | "co_localspluskinds" => some 104
  | "co_localsplusnames" => some 96
  | "co_name" => some 120
  | "co_names" => some 32
  | "co_ncellvars" => some 84
  | "co_nfreevars" => some 88
  | "co_nlocals" => some 80
  | "co_nlocalsplus" => some 72
  | "co_posonlyargcount" => some 56
  | "co_qualname" => some 128
  | "co_stacksize" => some 64
  | "co_version" => some 92
  | "co_weakreflist" => some 144
  | "code" => some 8
  | "coerce_c_locale" => some 20
  | "coerce_c_locale_warn" => some 24
  | "collected" => some 24
  | "collecting" => some 112
  | "collections" => some 16
  | "cond" => some 32
  | "configure_locale" => some 16
  | "context" => some 48
  | "context_ver" => some 240
  | "coroutine_origin_tracking_depth" => some 208
  | "count" => some 20
  | "counter" => some 864
  | "critical_section" => some 200
  | "ctx" => some 0
  | "current_exception" => some 136
  | "current_executor" => some 304
  | "current_frame" => some 72
  | "d_name" => some 24
  | "d_qualname" => some 32
  | "d_type" => some 16
  | "data" => some 8
  | "datastack_cached_chunk" => some 280
  | "datastack_chunk" => some 256
  | "datastack_limit" => some 272
  | "datastack_top" => some 264
  | "debug" => some 4
  | "debugger_script_path" => some 348
  | "deferred_count" => some 24
  | "deferred_memory" => some 32
  | "deferred_page_memory" => some 40
  | "delete_later" => some 192
  | "delete_on_release" => some 872
  | "dev_mode" => some 32
  | "dict" => some 16
  | "dict_global_version" => some 320
  | "dk_kind" => some 10
  | "dk_log2_index_bytes" => some 9
  | "dk_log2_size" => some 8
  | "dk_nentries" => some 24
  | "dk_refcnt" => some 0
  | "dk_usable" => some 16
  | "dk_version" => some 12
  | "dlopenflags" => some 32
  | "duration" => some 48
  | "embedded" => some 2
  | "enabled" => some 0
  | "errnomap" => some 0
  | "error_handler" => some 24
  | "error_registry" => some 16
  | "errors" => some 16
  | "eval_breaker" => some 24
  | "exc_info" => some 144
  | "exc_state" => some 288
  | "exc_value" => some 0
  | "f_builtins" => some 32
  | "f_executable" => some 0
  | "f_funcobj" => some 16
  | "f_globals" => some 24
  | "f_locals" => some 40
  | "first" => some 7256
  | "flags" => some 16
  | "frame" => some 120
  | "frame_obj" => some 48
  | "free" => some 32
  | "freelist" => some 48
  | "freelist_next" => some 56
  | "fs_codec" => some 0
  | "func" => some 0
  | "garbage" => some 128
  | "generation0" => some 168
  | "generation_stats" => some 104
  | "generations" => some 8
  | "gil" => some 16
  | "gil_requested" => some 40
  | "gilstate_counter" => some 160
  | "h_count" => some 32
  | "h_root" => some 16
  | "h_weakreflist" => some 24
  | "has_lazy_submodules" => some 88
  | "hash" => some 24
  | "head" => some 0
  | "header" => some 136
  | "heap_size" => some 56
  | "holds_gil" => some 36
  | "id" => some 248
  | "ids" => some 40
  | "import_func" => some 40
  | "import_level" => some 120
  | "importlib" => some 16
  | "initialized" => some 24
  | "instr_ptr" => some 56
  | "instrumentation_version" => some 0
  | "interp" => some 16
  | "interval" => some 0
  | "is_global" => some 3
  | "isinstance" => some 0
  | "isolated" => some 8
  | "items" => some 8
  | "jit_exit" => some 312
  | "key" => some 0
  | "kind" => some 16
  | "last_holder" => some 8
  | "last_profiled_frame" => some 88
  | "last_profiled_frame_seq" => some 96
  | "lazy_import_func" => some 48
  | "lazy_imports_filter" => some 64
  | "lazy_imports_mode" => some 56
  | "lazy_modules" => some 72
  | "lazy_pending_submodules" => some 80
  | "len" => some 8
  | "length" => some 16
  | "level" => some 16
  | "list_append" => some 16
  | "localsplus" => some 80
  | "lock" => some 96
  | "locked" => some 16
  | "long_lived_pending" => some 160
  | "long_lived_total" => some 152
  | "long_value" => some 16
  | "lv_tag" => some 0
  | "m_copy" => some 32
  | "m_index" => some 24
  | "m_init" => some 16
  | "m_ml" => some 16
  | "m_module" => some 32
  | "m_self" => some 24
  | "m_weakreflist" => some 40
  | "ma_keys" => some 32
  | "ma_used" => some 16
  | "ma_values" => some 40
  | "malloc" => some 8
  | "max" => some 48
  | "maxchar" => some 20
  | "maxloop" => some 52
  | "memerrors_freelist" => some 8
  | "memerrors_numfree" => some 16
  | _ => none

def ir_PyExec_faulthandler : O2Func := { name := "PyExec_faulthandler", pyFile := "Modules/faulthandler.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec_PyExec_faulthandler : Prop := checkLLVMO2ExtRefinesC fieldOff ir_PyExec_faulthandler PyLean.CWP.CWave6f.c_Modules_faulthandler_c_PyExec_faulthandler_L1403_fn = true
theorem cert_PyExec_faulthandler : spec_PyExec_faulthandler := by unfold spec_PyExec_faulthandler; decide

def ir_PyFrame_FastToLocalsWithError : O2Func := { name := "PyFrame_FastToLocalsWithError", pyFile := "Objects/frameobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec_PyFrame_FastToLocalsWithError : Prop := checkLLVMO2ExtRefinesC fieldOff ir_PyFrame_FastToLocalsWithError PyLean.CWP.CWave9b.c_Objects_frameobject_c_PyFrame_FastToLocalsWithError_L2349_fn = true
theorem cert_PyFrame_FastToLocalsWithError : spec_PyFrame_FastToLocalsWithError := by unfold spec_PyFrame_FastToLocalsWithError; decide

def ir_PyImport_GetMagicNumber : O2Func := { name := "PyImport_GetMagicNumber", pyFile := "Python/import.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 168627794#64) }] }
def spec_PyImport_GetMagicNumber : Prop := checkLLVMO2ExtRefinesC fieldOff ir_PyImport_GetMagicNumber PyLean.CWP.CWave15a.c_Python_import_c_PyImport_GetMagicNumber_L2761_fn = true
theorem cert_PyImport_GetMagicNumber : spec_PyImport_GetMagicNumber := by unfold spec_PyImport_GetMagicNumber; decide

def ir_PyMonitoring_ExitScope : O2Func := { name := "PyMonitoring_ExitScope", pyFile := "Python/instrumentation.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec_PyMonitoring_ExitScope : Prop := checkLLVMO2ExtRefinesC fieldOff ir_PyMonitoring_ExitScope PyLean.CWP.CWave13d.c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_fn = true
theorem cert_PyMonitoring_ExitScope : spec_PyMonitoring_ExitScope := by unfold spec_PyMonitoring_ExitScope; decide

def ir_Py_Is : O2Func := { name := "Py_Is", pyFile := "Objects/object.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def spec_Py_Is : Prop := checkLLVMO2ExtRefinesC fieldOff ir_Py_Is PyLean.CWP.CWave7g.c_Objects_object_c_Py_Is_L3384_fn = true
theorem cert_Py_Is : spec_Py_Is := by unfold spec_Py_Is; decide

def ir__PyHamt_Len : O2Func := { name := "_PyHamt_Len", pyFile := "Python/hamt.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def spec__PyHamt_Len : Prop := checkLLVMO2ExtRefinesC fieldOff ir__PyHamt_Len PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_Len_L2388_fn = true
theorem cert__PyHamt_Len : spec__PyHamt_Len := by unfold spec__PyHamt_Len; decide

def ir__PyJitUnwind_GdbRegisterCode : O2Func := { name := "_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", params := ["%0", "%1", "%2", "%3"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec__PyJitUnwind_GdbRegisterCode : Prop := checkLLVMO2ExtRefinesC fieldOff ir__PyJitUnwind_GdbRegisterCode PyLean.CWP.CWave4e.c_Python_jit_unwind_c__PyJitUnwind_GdbRegisterCode_L934_fn = true
theorem cert__PyJitUnwind_GdbRegisterCode : spec__PyJitUnwind_GdbRegisterCode := by unfold spec__PyJitUnwind_GdbRegisterCode; decide

def ir__Py_GetBuiltWithAssert : O2Func := { name := "_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def spec__Py_GetBuiltWithAssert : Prop := checkLLVMO2ExtRefinesC fieldOff ir__Py_GetBuiltWithAssert PyLean.CWP.CWave3a.c_Modules_getbuildinfo_c__Py_GetBuiltWithAssert_L87_fn = true
theorem cert__Py_GetBuiltWithAssert : spec__Py_GetBuiltWithAssert := by unfold spec__Py_GetBuiltWithAssert; decide

def ir__Py_hashtable_compare_direct : O2Func := { name := "_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def spec__Py_hashtable_compare_direct : Prop := checkLLVMO2ExtRefinesC fieldOff ir__Py_hashtable_compare_direct PyLean.CWP.CWave5b.c_Python_hashtable_c__Py_hashtable_compare_direct_L100_fn = true
theorem cert__Py_hashtable_compare_direct : spec__Py_hashtable_compare_direct := by unfold spec__Py_hashtable_compare_direct; decide

def ir_error_external_entity_ref_handler : O2Func := { name := "error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", params := ["%0", "%1", "%2", "%3", "%4"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec_error_external_entity_ref_handler : Prop := checkLLVMO2ExtRefinesC fieldOff ir_error_external_entity_ref_handler PyLean.CWP.CWave9d.c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_fn = true
theorem cert_error_external_entity_ref_handler : spec_error_external_entity_ref_handler := by unfold spec_error_external_entity_ref_handler; decide

def ir_gc_get_refs : O2Func := { name := "gc_get_refs", pyFile := "Python/gc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0, .binop "%4" .lshr (.reg "%3") (.imm 2#64)], term := .ret (.reg "%4") }] }
def spec_gc_get_refs : Prop := checkLLVMO2ExtRefinesC fieldOff ir_gc_get_refs PyLean.CWP.CWave11e.c_Python_gc_c_gc_get_refs_L71_fn = true
theorem cert_gc_get_refs : spec_gc_get_refs := by unfold spec_gc_get_refs; decide

def ir_is_prerelease_version : O2Func := { name := "is_prerelease_version", pyFile := "Python/remote_debugging.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 240#64), .icmp "%3" .ne (.reg "%2") (.imm 240#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def spec_is_prerelease_version : Prop := checkLLVMO2ExtRefinesC fieldOff ir_is_prerelease_version PyLean.CWP.CWave3c.c_Python_remote_debugging_c_is_prerelease_version_L35_fn = true
theorem cert_is_prerelease_version : spec_is_prerelease_version := by unfold spec_is_prerelease_version; decide

def ir_lazy_submodule_matches : O2Func := { name := "lazy_submodule_matches", pyFile := "Python/import.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def spec_lazy_submodule_matches : Prop := checkLLVMO2ExtRefinesC fieldOff ir_lazy_submodule_matches PyLean.CWP.CWave15b.c_Python_import_c_lazy_submodule_matches_L4374_fn = true
theorem cert_lazy_submodule_matches : spec_lazy_submodule_matches := by unfold spec_lazy_submodule_matches; decide

def ir_none_bool : O2Func := { name := "none_bool", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def spec_none_bool : Prop := checkLLVMO2ExtRefinesC fieldOff ir_none_bool PyLean.CWP.CWave7g.c_Objects_object_c_none_bool_L2307_fn = true
theorem cert_none_bool : spec_none_bool := by unfold spec_none_bool; decide

def ir_none_hash : O2Func := { name := "none_hash", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 4238894112#64) }] }
def spec_none_hash : Prop := checkLLVMO2ExtRefinesC fieldOff ir_none_hash PyLean.CWP.CWave7g.c_Objects_object_c_none_hash_L2312_fn = true
theorem cert_none_hash : spec_none_hash := by unfold spec_none_hash; decide

def ir_scalar_utf8_start_char : O2Func := { name := "scalar_utf8_start_char", pyFile := "Objects/tmpuxmxi3c4.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .xor (.reg "%0") (.imm 18446744073709551615#64), .binop "%3" .lshr (.reg "%2") (.imm 7#64), .binop "%4" .lshr (.reg "%0") (.imm 6#64), .binop "%5" .or (.reg "%3") (.reg "%4"), .binop "%6" .and (.reg "%5") (.imm 1#64)], term := .ret (.reg "%6") }] }
def spec_scalar_utf8_start_char : Prop := checkLLVMO2ExtRefinesC fieldOff ir_scalar_utf8_start_char PyLean.CWP.CWave16d.c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_fn = true
theorem cert_scalar_utf8_start_char : spec_scalar_utf8_start_char := by unfold spec_scalar_utf8_start_char; decide

def ir_vector_utf8_start_chars : O2Func := { name := "vector_utf8_start_chars", pyFile := "Objects/tmpuxmxi3c4.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .xor (.reg "%0") (.imm 18446744073709551615#64), .binop "%3" .lshr (.reg "%2") (.imm 7#64), .binop "%4" .lshr (.reg "%0") (.imm 6#64), .binop "%5" .or (.reg "%3") (.reg "%4"), .binop "%6" .and (.reg "%5") (.imm 72340172838076673#64)], term := .ret (.reg "%6") }] }
def spec_vector_utf8_start_chars : Prop := checkLLVMO2ExtRefinesC fieldOff ir_vector_utf8_start_chars PyLean.CWP.CWave16d.c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_fn = true
theorem cert_vector_utf8_start_chars : spec_vector_utf8_start_chars := by unfold spec_vector_utf8_start_chars; decide

def entries : List Entry := [
  { id := "tier2-o2sem-PyExec_faulthandler", pyFile := "Modules/faulthandler.c", pyFns := ["PyExec_faulthandler"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_PyExec_faulthandler, thm := some ``cert_PyExec_faulthandler },
  { id := "tier2-o2sem-PyFrame_FastToLocalsWithError", pyFile := "Objects/frameobject.c", pyFns := ["PyFrame_FastToLocalsWithError"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_PyFrame_FastToLocalsWithError, thm := some ``cert_PyFrame_FastToLocalsWithError },
  { id := "tier2-o2sem-PyImport_GetMagicNumber", pyFile := "Python/import.c", pyFns := ["PyImport_GetMagicNumber"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_PyImport_GetMagicNumber, thm := some ``cert_PyImport_GetMagicNumber },
  { id := "tier2-o2sem-PyMonitoring_ExitScope", pyFile := "Python/instrumentation.c", pyFns := ["PyMonitoring_ExitScope"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_PyMonitoring_ExitScope, thm := some ``cert_PyMonitoring_ExitScope },
  { id := "tier2-o2sem-Py_Is", pyFile := "Objects/object.c", pyFns := ["Py_Is"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_Py_Is, thm := some ``cert_Py_Is },
  { id := "tier2-o2sem-_PyHamt_Len", pyFile := "Python/hamt.c", pyFns := ["_PyHamt_Len"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec__PyHamt_Len, thm := some ``cert__PyHamt_Len },
  { id := "tier2-o2sem-_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", pyFns := ["_PyJitUnwind_GdbRegisterCode"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec__PyJitUnwind_GdbRegisterCode, thm := some ``cert__PyJitUnwind_GdbRegisterCode },
  { id := "tier2-o2sem-_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", pyFns := ["_Py_GetBuiltWithAssert"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec__Py_GetBuiltWithAssert, thm := some ``cert__Py_GetBuiltWithAssert },
  { id := "tier2-o2sem-_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", pyFns := ["_Py_hashtable_compare_direct"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec__Py_hashtable_compare_direct, thm := some ``cert__Py_hashtable_compare_direct },
  { id := "tier2-o2sem-error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", pyFns := ["error_external_entity_ref_handler"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_error_external_entity_ref_handler, thm := some ``cert_error_external_entity_ref_handler },
  { id := "tier2-o2sem-gc_get_refs", pyFile := "Python/gc.c", pyFns := ["gc_get_refs"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_gc_get_refs, thm := some ``cert_gc_get_refs },
  { id := "tier2-o2sem-is_prerelease_version", pyFile := "Python/remote_debugging.c", pyFns := ["is_prerelease_version"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_is_prerelease_version, thm := some ``cert_is_prerelease_version },
  { id := "tier2-o2sem-lazy_submodule_matches", pyFile := "Python/import.c", pyFns := ["lazy_submodule_matches"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_lazy_submodule_matches, thm := some ``cert_lazy_submodule_matches },
  { id := "tier2-o2sem-none_bool", pyFile := "Objects/object.c", pyFns := ["none_bool"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_none_bool, thm := some ``cert_none_bool },
  { id := "tier2-o2sem-none_hash", pyFile := "Objects/object.c", pyFns := ["none_hash"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_none_hash, thm := some ``cert_none_hash },
  { id := "tier2-o2sem-scalar_utf8_start_char", pyFile := "Objects/tmpuxmxi3c4.c", pyFns := ["scalar_utf8_start_char"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_scalar_utf8_start_char, thm := some ``cert_scalar_utf8_start_char },
  { id := "tier2-o2sem-vector_utf8_start_chars", pyFile := "Objects/tmpuxmxi3c4.c", pyFns := ["vector_utf8_start_chars"], statement := "Real CPython -O2 LLVM-IR refines CWave CFunc via kernel TVExt.checkLLVMO2ExtRefinesC.", source := "Scope 2 real clang -O2 semantic refinement", status := .proven, prop := ``spec_vector_utf8_start_chars, thm := some ``cert_vector_utf8_start_chars }
]
end PyLean.Tier2.LLVMO2SemCerts1
