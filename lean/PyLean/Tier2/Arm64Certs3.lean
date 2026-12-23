import PyLean.Registry
import PyLean.Tier2.TVExt

/-! Arm64Certs3 — Real CPython 3.15.2 AArch64 Translation Validation Certs (`TVExt.checkArm64ExtRefinesO2`). -/
namespace PyLean.Tier2.Arm64Certs3
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.TVExt

def ir_deque_len : O2Func := { name := "deque_len", pyFile := "Modules/_collectionsmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_deque_len : A64Func := { name := "deque_len", pyFile := "Modules/_collectionsmodule.c", code := [.ldr x0 x0 16, .ret] }
def spec_deque_len : Prop := checkArm64ExtRefinesO2 ir_deque_len a64_deque_len = true
theorem cert_deque_len : spec_deque_len := by unfold spec_deque_len; decide

def ir_disable_fips_property : O2Func := { name := "disable_fips_property", pyFile := "Modules/_hashopenssl.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 1#64), .zext "%3" (.reg "%2") 1], term := .ret (.reg "%3") }] }
def a64_disable_fips_property : A64Func := { name := "disable_fips_property", pyFile := "Modules/_hashopenssl.c", code := [.cmp x0 (.imm 1#64), .cset x0 .eq, .ret] }
def spec_disable_fips_property : Prop := checkArm64ExtRefinesO2 ir_disable_fips_property a64_disable_fips_property = true
theorem cert_disable_fips_property : spec_disable_fips_property := by unfold spec_disable_fips_property; decide

def ir_error_external_entity_ref_handler : O2Func := { name := "error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", params := ["%0", "%1", "%2", "%3", "%4"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_error_external_entity_ref_handler : A64Func := { name := "error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_error_external_entity_ref_handler : Prop := checkArm64ExtRefinesO2 ir_error_external_entity_ref_handler a64_error_external_entity_ref_handler = true
theorem cert_error_external_entity_ref_handler : spec_error_external_entity_ref_handler := by unfold spec_error_external_entity_ref_handler; decide

def ir_execfunc_err : O2Func := { name := "execfunc_err", pyFile := "Modules/_testmultiphase.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 18446744073709551615#64) }] }
def a64_execfunc_err : A64Func := { name := "execfunc_err", pyFile := "Modules/_testmultiphase.c", code := [.mov x0 (.imm 18446744073709551615#64), .ret] }
def spec_execfunc_err : Prop := checkArm64ExtRefinesO2 ir_execfunc_err a64_execfunc_err = true
theorem cert_execfunc_err : spec_execfunc_err := by unfold spec_execfunc_err; decide

def ir_future_is_alive : O2Func := { name := "future_is_alive", pyFile := "Modules/_asynciomodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .icmp "%4" .ne (.reg "%3") (.imm 0#64), .zext "%5" (.reg "%4") 1], term := .ret (.reg "%5") }] }
def a64_future_is_alive : A64Func := { name := "future_is_alive", pyFile := "Modules/_asynciomodule.c", code := [.ldr ⟨8, by decide⟩ x0 16, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .ne, .ret] }
def spec_future_is_alive : Prop := checkArm64ExtRefinesO2 ir_future_is_alive a64_future_is_alive = true
theorem cert_future_is_alive : spec_future_is_alive := by unfold spec_future_is_alive; decide

def ir_gc_get_refs : O2Func := { name := "gc_get_refs", pyFile := "Python/gc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0, .binop "%4" .lshr (.reg "%3") (.imm 2#64)], term := .ret (.reg "%4") }] }
def a64_gc_get_refs : A64Func := { name := "gc_get_refs", pyFile := "Python/gc.c", code := [.ldr ⟨8, by decide⟩ x0 8, .binop .lsr x0 ⟨8, by decide⟩ (.imm 2#64) false, .ret] }
def spec_gc_get_refs : Prop := checkArm64ExtRefinesO2 ir_gc_get_refs a64_gc_get_refs = true
theorem cert_gc_get_refs : spec_gc_get_refs := by unfold spec_gc_get_refs; decide

def ir_get_cache_version : O2Func := { name := "get_cache_version", pyFile := "Modules/_abc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 40, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_get_cache_version : A64Func := { name := "get_cache_version", pyFile := "Modules/_abc.c", code := [.ldr x0 x0 40, .ret] }
def spec_get_cache_version : Prop := checkArm64ExtRefinesO2 ir_get_cache_version a64_get_cache_version = true
theorem cert_get_cache_version : spec_get_cache_version := by unfold spec_get_cache_version; decide

def ir_get_exports : O2Func := { name := "get_exports", pyFile := "Objects/memoryobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 48, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_get_exports : A64Func := { name := "get_exports", pyFile := "Objects/memoryobject.c", code := [.ldr x0 x0 48, .ret] }
def spec_get_exports : Prop := checkArm64ExtRefinesO2 ir_get_exports a64_get_exports = true
theorem cert_get_exports : spec_get_exports := by unfold spec_get_exports; decide

def ir_get_gmtoff : O2Func := { name := "get_gmtoff", pyFile := "Modules/timemodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 40, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_get_gmtoff : A64Func := { name := "get_gmtoff", pyFile := "Modules/timemodule.c", code := [.ldr x0 x0 40, .ret] }
def spec_get_gmtoff : Prop := checkArm64ExtRefinesO2 ir_get_gmtoff a64_get_gmtoff = true
theorem cert_get_gmtoff : spec_get_gmtoff := by unfold spec_get_gmtoff; decide

def ir_get_invalidation_counter : O2Func := { name := "get_invalidation_counter", pyFile := "Modules/_abc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_get_invalidation_counter : A64Func := { name := "get_invalidation_counter", pyFile := "Modules/_abc.c", code := [.ldr x0 x0 8, .ret] }
def spec_get_invalidation_counter : Prop := checkArm64ExtRefinesO2 ir_get_invalidation_counter a64_get_invalidation_counter = true
theorem cert_get_invalidation_counter : spec_get_invalidation_counter := by unfold spec_get_invalidation_counter; decide

def ir_get_nmemb : O2Func := { name := "get_nmemb", pyFile := "Modules/_testbuffer.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 24, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_get_nmemb : A64Func := { name := "get_nmemb", pyFile := "Modules/_testbuffer.c", code := [.ldr x0 x0 24, .ret] }
def spec_get_nmemb : Prop := checkArm64ExtRefinesO2 ir_get_nmemb a64_get_nmemb = true
theorem cert_get_nmemb : spec_get_nmemb := by unfold spec_get_nmemb; decide

def ir_hashtable_hash_traceback : O2Func := { name := "hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def a64_hashtable_hash_traceback : A64Func := { name := "hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", code := [.ldr x0 x0 0, .ret] }
def spec_hashtable_hash_traceback : Prop := checkArm64ExtRefinesO2 ir_hashtable_hash_traceback a64_hashtable_hash_traceback = true
theorem cert_hashtable_hash_traceback : spec_hashtable_hash_traceback := by unfold spec_hashtable_hash_traceback; decide

def ir_is_medium_int : O2Func := { name := "is_medium_int", pyFile := "Objects/longobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 1073741823#64), .icmp "%3" .ult (.reg "%2") (.imm 2147483647#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_is_medium_int : A64Func := { name := "is_medium_int", pyFile := "Objects/longobject.c", code := [.mov ⟨8, by decide⟩ (.imm 1073741823#64), .mov ⟨9, by decide⟩ (.imm 2147483647#64), .binop .add ⟨8, by decide⟩ x0 (.reg ⟨8, by decide⟩) false, .cmp ⟨8, by decide⟩ (.reg ⟨9, by decide⟩), .cset x0 .cc, .ret] }
def spec_is_medium_int : Prop := checkArm64ExtRefinesO2 ir_is_medium_int a64_is_medium_int = true
theorem cert_is_medium_int : spec_is_medium_int := by unfold spec_is_medium_int; decide

def ir_lazy_submodule_matches : O2Func := { name := "lazy_submodule_matches", pyFile := "Python/import.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_lazy_submodule_matches : A64Func := { name := "lazy_submodule_matches", pyFile := "Python/import.c", code := [.cmp x0 (.reg x1), .cset x0 .eq, .ret] }
def spec_lazy_submodule_matches : Prop := checkArm64ExtRefinesO2 ir_lazy_submodule_matches a64_lazy_submodule_matches = true
theorem cert_lazy_submodule_matches : spec_lazy_submodule_matches := by unfold spec_lazy_submodule_matches; decide

def ir_llist_empty : O2Func := { name := "llist_empty", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0, .icmp "%3" .eq (.reg "%2") (.reg "%0"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_llist_empty : A64Func := { name := "llist_empty", pyFile := "Python/pystate.c", code := [.ldr ⟨8, by decide⟩ x0 0, .cmp ⟨8, by decide⟩ (.reg x0), .cset x0 .eq, .ret] }
def spec_llist_empty : Prop := checkArm64ExtRefinesO2 ir_llist_empty a64_llist_empty = true
theorem cert_llist_empty : spec_llist_empty := by unfold spec_llist_empty; decide

def ir_lookup_tp_bases : O2Func := { name := "lookup_tp_bases", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 336, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_lookup_tp_bases : A64Func := { name := "lookup_tp_bases", pyFile := "Objects/typeobject.c", code := [.ldr x0 x0 336, .ret] }
def spec_lookup_tp_bases : Prop := checkArm64ExtRefinesO2 ir_lookup_tp_bases a64_lookup_tp_bases = true
theorem cert_lookup_tp_bases : spec_lookup_tp_bases := by unfold spec_lookup_tp_bases; decide

def ir_lookup_tp_mro : O2Func := { name := "lookup_tp_mro", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 344, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_lookup_tp_mro : A64Func := { name := "lookup_tp_mro", pyFile := "Objects/typeobject.c", code := [.ldr x0 x0 344, .ret] }
def spec_lookup_tp_mro : Prop := checkArm64ExtRefinesO2 ir_lookup_tp_mro a64_lookup_tp_mro = true
theorem cert_lookup_tp_mro : spec_lookup_tp_mro := by unfold spec_lookup_tp_mro; decide

def ir_major_minor_check : O2Func := { name := "major_minor_check", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 1#64), .icmp "%3" .ult (.reg "%2") (.imm 4294967297#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_major_minor_check : A64Func := { name := "major_minor_check", pyFile := "Modules/posixmodule.c", code := [.mov ⟨8, by decide⟩ (.imm 4294967297#64), .binop .add ⟨9, by decide⟩ x0 (.imm 1#64) false, .cmp ⟨9, by decide⟩ (.reg ⟨8, by decide⟩), .cset x0 .cc, .ret] }
def spec_major_minor_check : Prop := checkArm64ExtRefinesO2 ir_major_minor_check a64_major_minor_check = true
theorem cert_major_minor_check : spec_major_minor_check := by unfold spec_major_minor_check; decide

def ir_managed_static_type_index_is_set : O2Func := { name := "managed_static_type_index_is_set", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 360, .load "%3" "%2" 0, .icmp "%4" .ne (.reg "%3") (.imm 0#64), .zext "%5" (.reg "%4") 1], term := .ret (.reg "%5") }] }
def a64_managed_static_type_index_is_set : A64Func := { name := "managed_static_type_index_is_set", pyFile := "Objects/typeobject.c", code := [.ldr ⟨8, by decide⟩ x0 360, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .ne, .ret] }
def spec_managed_static_type_index_is_set : Prop := checkArm64ExtRefinesO2 ir_managed_static_type_index_is_set a64_managed_static_type_index_is_set = true
theorem cert_managed_static_type_index_is_set : spec_managed_static_type_index_is_set := by unfold spec_managed_static_type_index_is_set; decide

def ir_my_int_sum_impl : O2Func := { name := "my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.binop "%3" .add (.reg "%1") (.reg "%0")], term := .ret (.reg "%3") }] }
def a64_my_int_sum_impl : A64Func := { name := "my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", code := [.binop .add x0 x1 (.reg x0) false, .ret] }
def spec_my_int_sum_impl : Prop := checkArm64ExtRefinesO2 ir_my_int_sum_impl a64_my_int_sum_impl = true
theorem cert_my_int_sum_impl : spec_my_int_sum_impl := by unfold spec_my_int_sum_impl; decide

def ir_none_bool : O2Func := { name := "none_bool", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_none_bool : A64Func := { name := "none_bool", pyFile := "Objects/object.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_none_bool : Prop := checkArm64ExtRefinesO2 ir_none_bool a64_none_bool = true
theorem cert_none_bool : spec_none_bool := by unfold spec_none_bool; decide

def ir_os_WCOREDUMP_impl : O2Func := { name := "os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 128#64)], term := .ret (.reg "%2") }] }
def a64_os_WCOREDUMP_impl : A64Func := { name := "os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", code := [.binop .and x0 x0 (.imm 128#64) false, .ret] }
def spec_os_WCOREDUMP_impl : Prop := checkArm64ExtRefinesO2 ir_os_WCOREDUMP_impl a64_os_WCOREDUMP_impl = true
theorem cert_os_WCOREDUMP_impl : spec_os_WCOREDUMP_impl := by unfold spec_os_WCOREDUMP_impl; decide

def ir_os_WIFCONTINUED_impl : O2Func := { name := "os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 65535#64), .zext "%3" (.reg "%2") 1], term := .ret (.reg "%3") }] }
def a64_os_WIFCONTINUED_impl : A64Func := { name := "os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", code := [.mov ⟨8, by decide⟩ (.imm 65535#64), .cmp x0 (.reg ⟨8, by decide⟩), .cset x0 .eq, .ret] }
def spec_os_WIFCONTINUED_impl : Prop := checkArm64ExtRefinesO2 ir_os_WIFCONTINUED_impl a64_os_WIFCONTINUED_impl = true
theorem cert_os_WIFCONTINUED_impl : spec_os_WIFCONTINUED_impl := by unfold spec_os_WIFCONTINUED_impl; decide

def ir_os_WIFEXITED_impl : O2Func := { name := "os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 127#64), .icmp "%3" .eq (.reg "%2") (.imm 0#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_os_WIFEXITED_impl : A64Func := { name := "os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", code := [.binop .and xzr x0 (.imm 127#64) true, .cset x0 .eq, .ret] }
def spec_os_WIFEXITED_impl : Prop := checkArm64ExtRefinesO2 ir_os_WIFEXITED_impl a64_os_WIFEXITED_impl = true
theorem cert_os_WIFEXITED_impl : spec_os_WIFEXITED_impl := by unfold spec_os_WIFEXITED_impl; decide

def ir_os_WIFSTOPPED_impl : O2Func := { name := "os_WIFSTOPPED_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 255#64), .icmp "%3" .eq (.reg "%2") (.imm 127#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_os_WIFSTOPPED_impl : A64Func := { name := "os_WIFSTOPPED_impl", pyFile := "Modules/posixmodule.c", code := [.binop .and ⟨8, by decide⟩ x0 (.imm 255#64) false, .cmp ⟨8, by decide⟩ (.imm 127#64), .cset x0 .eq, .ret] }
def spec_os_WIFSTOPPED_impl : Prop := checkArm64ExtRefinesO2 ir_os_WIFSTOPPED_impl a64_os_WIFSTOPPED_impl = true
theorem cert_os_WIFSTOPPED_impl : spec_os_WIFSTOPPED_impl := by unfold spec_os_WIFSTOPPED_impl; decide

def ir_os_WTERMSIG_impl : O2Func := { name := "os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 127#64)], term := .ret (.reg "%2") }] }
def a64_os_WTERMSIG_impl : A64Func := { name := "os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", code := [.binop .and x0 x0 (.imm 127#64) false, .ret] }
def spec_os_WTERMSIG_impl : Prop := checkArm64ExtRefinesO2 ir_os_WTERMSIG_impl a64_os_WTERMSIG_impl = true
theorem cert_os_WTERMSIG_impl : spec_os_WTERMSIG_impl := by unfold spec_os_WTERMSIG_impl; decide

def ir_pause_backoff_counter : O2Func := { name := "pause_backoff_counter", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .or (.reg "%0") (.imm 8#64)], term := .ret (.reg "%2") }] }
def a64_pause_backoff_counter : A64Func := { name := "pause_backoff_counter", pyFile := "Python/ceval.c", code := [.binop .orr x0 x0 (.imm 8#64) false, .ret] }
def spec_pause_backoff_counter : Prop := checkArm64ExtRefinesO2 ir_pause_backoff_counter a64_pause_backoff_counter = true
theorem cert_pause_backoff_counter : spec_pause_backoff_counter := by unfold spec_pause_backoff_counter; decide

def ir_pop_value : O2Func := { name := "pop_value", pyFile := "Objects/frameobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .ashr (.reg "%0") (.imm 3#64)], term := .ret (.reg "%2") }] }
def a64_pop_value : A64Func := { name := "pop_value", pyFile := "Objects/frameobject.c", code := [.binop .asr x0 x0 (.imm 3#64) false, .ret] }
def spec_pop_value : Prop := checkArm64ExtRefinesO2 ir_pop_value a64_pop_value = true
theorem cert_pop_value : spec_pop_value := by unfold spec_pop_value; decide

def ir_probe_faccessat : O2Func := { name := "probe_faccessat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_faccessat : A64Func := { name := "probe_faccessat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_faccessat : Prop := checkArm64ExtRefinesO2 ir_probe_faccessat a64_probe_faccessat = true
theorem cert_probe_faccessat : spec_probe_faccessat := by unfold spec_probe_faccessat; decide

def ir_probe_fchmodat : O2Func := { name := "probe_fchmodat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_fchmodat : A64Func := { name := "probe_fchmodat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_fchmodat : Prop := checkArm64ExtRefinesO2 ir_probe_fchmodat a64_probe_fchmodat = true
theorem cert_probe_fchmodat : spec_probe_fchmodat := by unfold spec_probe_fchmodat; decide

def entries : List Entry := [
  { id := "tier2-arm64-tv-deque_len", pyFile := "Modules/_collectionsmodule.c", pyFns := ["deque_len"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_deque_len, thm := some ``cert_deque_len },
  { id := "tier2-arm64-tv-disable_fips_property", pyFile := "Modules/_hashopenssl.c", pyFns := ["disable_fips_property"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_disable_fips_property, thm := some ``cert_disable_fips_property },
  { id := "tier2-arm64-tv-error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", pyFns := ["error_external_entity_ref_handler"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_error_external_entity_ref_handler, thm := some ``cert_error_external_entity_ref_handler },
  { id := "tier2-arm64-tv-execfunc_err", pyFile := "Modules/_testmultiphase.c", pyFns := ["execfunc_err"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_execfunc_err, thm := some ``cert_execfunc_err },
  { id := "tier2-arm64-tv-future_is_alive", pyFile := "Modules/_asynciomodule.c", pyFns := ["future_is_alive"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_future_is_alive, thm := some ``cert_future_is_alive },
  { id := "tier2-arm64-tv-gc_get_refs", pyFile := "Python/gc.c", pyFns := ["gc_get_refs"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_gc_get_refs, thm := some ``cert_gc_get_refs },
  { id := "tier2-arm64-tv-get_cache_version", pyFile := "Modules/_abc.c", pyFns := ["get_cache_version"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_get_cache_version, thm := some ``cert_get_cache_version },
  { id := "tier2-arm64-tv-get_exports", pyFile := "Objects/memoryobject.c", pyFns := ["get_exports"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_get_exports, thm := some ``cert_get_exports },
  { id := "tier2-arm64-tv-get_gmtoff", pyFile := "Modules/timemodule.c", pyFns := ["get_gmtoff"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_get_gmtoff, thm := some ``cert_get_gmtoff },
  { id := "tier2-arm64-tv-get_invalidation_counter", pyFile := "Modules/_abc.c", pyFns := ["get_invalidation_counter"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_get_invalidation_counter, thm := some ``cert_get_invalidation_counter },
  { id := "tier2-arm64-tv-get_nmemb", pyFile := "Modules/_testbuffer.c", pyFns := ["get_nmemb"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_get_nmemb, thm := some ``cert_get_nmemb },
  { id := "tier2-arm64-tv-hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", pyFns := ["hashtable_hash_traceback"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_hashtable_hash_traceback, thm := some ``cert_hashtable_hash_traceback },
  { id := "tier2-arm64-tv-is_medium_int", pyFile := "Objects/longobject.c", pyFns := ["is_medium_int"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_is_medium_int, thm := some ``cert_is_medium_int },
  { id := "tier2-arm64-tv-lazy_submodule_matches", pyFile := "Python/import.c", pyFns := ["lazy_submodule_matches"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_lazy_submodule_matches, thm := some ``cert_lazy_submodule_matches },
  { id := "tier2-arm64-tv-llist_empty", pyFile := "Python/pystate.c", pyFns := ["llist_empty"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_llist_empty, thm := some ``cert_llist_empty },
  { id := "tier2-arm64-tv-lookup_tp_bases", pyFile := "Objects/typeobject.c", pyFns := ["lookup_tp_bases"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_lookup_tp_bases, thm := some ``cert_lookup_tp_bases },
  { id := "tier2-arm64-tv-lookup_tp_mro", pyFile := "Objects/typeobject.c", pyFns := ["lookup_tp_mro"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_lookup_tp_mro, thm := some ``cert_lookup_tp_mro },
  { id := "tier2-arm64-tv-major_minor_check", pyFile := "Modules/posixmodule.c", pyFns := ["major_minor_check"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_major_minor_check, thm := some ``cert_major_minor_check },
  { id := "tier2-arm64-tv-managed_static_type_index_is_set", pyFile := "Objects/typeobject.c", pyFns := ["managed_static_type_index_is_set"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_managed_static_type_index_is_set, thm := some ``cert_managed_static_type_index_is_set },
  { id := "tier2-arm64-tv-my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", pyFns := ["my_int_sum_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_my_int_sum_impl, thm := some ``cert_my_int_sum_impl },
  { id := "tier2-arm64-tv-none_bool", pyFile := "Objects/object.c", pyFns := ["none_bool"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_none_bool, thm := some ``cert_none_bool },
  { id := "tier2-arm64-tv-os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WCOREDUMP_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_os_WCOREDUMP_impl, thm := some ``cert_os_WCOREDUMP_impl },
  { id := "tier2-arm64-tv-os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WIFCONTINUED_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_os_WIFCONTINUED_impl, thm := some ``cert_os_WIFCONTINUED_impl },
  { id := "tier2-arm64-tv-os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WIFEXITED_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_os_WIFEXITED_impl, thm := some ``cert_os_WIFEXITED_impl },
  { id := "tier2-arm64-tv-os_WIFSTOPPED_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WIFSTOPPED_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_os_WIFSTOPPED_impl, thm := some ``cert_os_WIFSTOPPED_impl },
  { id := "tier2-arm64-tv-os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WTERMSIG_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_os_WTERMSIG_impl, thm := some ``cert_os_WTERMSIG_impl },
  { id := "tier2-arm64-tv-pause_backoff_counter", pyFile := "Python/ceval.c", pyFns := ["pause_backoff_counter"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_pause_backoff_counter, thm := some ``cert_pause_backoff_counter },
  { id := "tier2-arm64-tv-pop_value", pyFile := "Objects/frameobject.c", pyFns := ["pop_value"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_pop_value, thm := some ``cert_pop_value },
  { id := "tier2-arm64-tv-probe_faccessat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_faccessat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_faccessat, thm := some ``cert_probe_faccessat },
  { id := "tier2-arm64-tv-probe_fchmodat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fchmodat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_fchmodat, thm := some ``cert_probe_fchmodat }
]
end PyLean.Tier2.Arm64Certs3
