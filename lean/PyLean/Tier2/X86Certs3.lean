import PyLean.Registry
import PyLean.Tier2.TVExt

/-! X86Certs3 — Real CPython 3.15.2 x86-64 Translation Validation Certs (`TVExt.checkX86ExtRefinesO2`). -/
namespace PyLean.Tier2.X86Certs3
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.X86Core
open PyLean.Tier2.TVExt

def ir_get_nmemb : O2Func := { name := "get_nmemb", pyFile := "Modules/_testbuffer.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 24, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_nmemb : X86Func := { name := "get_nmemb", pyFile := "Modules/_testbuffer.c", code := [.mov .rax (.mem (.baseOff .rdi (24))), .ret] }
def spec_get_nmemb : Prop := checkX86ExtRefinesO2 ir_get_nmemb x86_get_nmemb = true
theorem cert_get_nmemb : spec_get_nmemb := by unfold spec_get_nmemb; decide

def ir_hashtable_hash_traceback : O2Func := { name := "hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def x86_hashtable_hash_traceback : X86Func := { name := "hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", code := [.mov .rax (.mem (.baseOff .rdi (0))), .ret] }
def spec_hashtable_hash_traceback : Prop := checkX86ExtRefinesO2 ir_hashtable_hash_traceback x86_hashtable_hash_traceback = true
theorem cert_hashtable_hash_traceback : spec_hashtable_hash_traceback := by unfold spec_hashtable_hash_traceback; decide

def ir_is_medium_int : O2Func := { name := "is_medium_int", pyFile := "Objects/longobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 1073741823#64), .icmp "%3" .ult (.reg "%2") (.imm 2147483647#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86_is_medium_int : X86Func := { name := "is_medium_int", pyFile := "Objects/longobject.c", code := [.binop .add .rdi (.imm 1073741823#64), .binop .xor .rax (.reg .rax), .cmp .rdi (.imm 2147483647#64), .setcc .ult .rax, .ret] }
def spec_is_medium_int : Prop := checkX86ExtRefinesO2 ir_is_medium_int x86_is_medium_int = true
theorem cert_is_medium_int : spec_is_medium_int := by unfold spec_is_medium_int; decide

def ir_lazy_submodule_matches : O2Func := { name := "lazy_submodule_matches", pyFile := "Python/import.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86_lazy_submodule_matches : X86Func := { name := "lazy_submodule_matches", pyFile := "Python/import.c", code := [.binop .xor .rax (.reg .rax), .cmp .rdi (.reg .rsi), .setcc .eq .rax, .ret] }
def spec_lazy_submodule_matches : Prop := checkX86ExtRefinesO2 ir_lazy_submodule_matches x86_lazy_submodule_matches = true
theorem cert_lazy_submodule_matches : spec_lazy_submodule_matches := by unfold spec_lazy_submodule_matches; decide

def ir_lookup_tp_bases : O2Func := { name := "lookup_tp_bases", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 336, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_lookup_tp_bases : X86Func := { name := "lookup_tp_bases", pyFile := "Objects/typeobject.c", code := [.mov .rax (.mem (.baseOff .rdi (336))), .ret] }
def spec_lookup_tp_bases : Prop := checkX86ExtRefinesO2 ir_lookup_tp_bases x86_lookup_tp_bases = true
theorem cert_lookup_tp_bases : spec_lookup_tp_bases := by unfold spec_lookup_tp_bases; decide

def ir_lookup_tp_mro : O2Func := { name := "lookup_tp_mro", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 344, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_lookup_tp_mro : X86Func := { name := "lookup_tp_mro", pyFile := "Objects/typeobject.c", code := [.mov .rax (.mem (.baseOff .rdi (344))), .ret] }
def spec_lookup_tp_mro : Prop := checkX86ExtRefinesO2 ir_lookup_tp_mro x86_lookup_tp_mro = true
theorem cert_lookup_tp_mro : spec_lookup_tp_mro := by unfold spec_lookup_tp_mro; decide

def ir_major_minor_check : O2Func := { name := "major_minor_check", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 1#64), .icmp "%3" .ult (.reg "%2") (.imm 4294967297#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86_major_minor_check : X86Func := { name := "major_minor_check", pyFile := "Modules/posixmodule.c", code := [.unop .inc .rdi, .mov .rcx (.imm 4294967297#64), .binop .xor .rax (.reg .rax), .cmp .rdi (.reg .rcx), .setcc .ult .rax, .ret] }
def spec_major_minor_check : Prop := checkX86ExtRefinesO2 ir_major_minor_check x86_major_minor_check = true
theorem cert_major_minor_check : spec_major_minor_check := by unfold spec_major_minor_check; decide

def ir_my_int_sum_impl : O2Func := { name := "my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.binop "%3" .add (.reg "%1") (.reg "%0")], term := .ret (.reg "%3") }] }
def x86_my_int_sum_impl : X86Func := { name := "my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", code := [.lea .rax (.baseIdx .rdi .rsi 1 (0)), .ret] }
def spec_my_int_sum_impl : Prop := checkX86ExtRefinesO2 ir_my_int_sum_impl x86_my_int_sum_impl = true
theorem cert_my_int_sum_impl : spec_my_int_sum_impl := by unfold spec_my_int_sum_impl; decide

def ir_none_bool : O2Func := { name := "none_bool", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def x86_none_bool : X86Func := { name := "none_bool", pyFile := "Objects/object.c", code := [.binop .xor .rax (.reg .rax), .ret] }
def spec_none_bool : Prop := checkX86ExtRefinesO2 ir_none_bool x86_none_bool = true
theorem cert_none_bool : spec_none_bool := by unfold spec_none_bool; decide

def ir_none_hash : O2Func := { name := "none_hash", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 4238894112#64) }] }
def x86_none_hash : X86Func := { name := "none_hash", pyFile := "Objects/object.c", code := [.mov .rax (.imm 4238894112#64), .ret] }
def spec_none_hash : Prop := checkX86ExtRefinesO2 ir_none_hash x86_none_hash = true
theorem cert_none_hash : spec_none_hash := by unfold spec_none_hash; decide

def ir_os_WCOREDUMP_impl : O2Func := { name := "os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 128#64)], term := .ret (.reg "%2") }] }
def x86_os_WCOREDUMP_impl : X86Func := { name := "os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.reg .rdi), .binop .and .rax (.imm 128#64), .ret] }
def spec_os_WCOREDUMP_impl : Prop := checkX86ExtRefinesO2 ir_os_WCOREDUMP_impl x86_os_WCOREDUMP_impl = true
theorem cert_os_WCOREDUMP_impl : spec_os_WCOREDUMP_impl := by unfold spec_os_WCOREDUMP_impl; decide

def ir_os_WIFCONTINUED_impl : O2Func := { name := "os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 65535#64), .zext "%3" (.reg "%2") 1], term := .ret (.reg "%3") }] }
def x86_os_WIFCONTINUED_impl : X86Func := { name := "os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", code := [.binop .xor .rax (.reg .rax), .cmp .rdi (.imm 65535#64), .setcc .eq .rax, .ret] }
def spec_os_WIFCONTINUED_impl : Prop := checkX86ExtRefinesO2 ir_os_WIFCONTINUED_impl x86_os_WIFCONTINUED_impl = true
theorem cert_os_WIFCONTINUED_impl : spec_os_WIFCONTINUED_impl := by unfold spec_os_WIFCONTINUED_impl; decide

def ir_os_WIFEXITED_impl : O2Func := { name := "os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 127#64), .icmp "%3" .eq (.reg "%2") (.imm 0#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86_os_WIFEXITED_impl : X86Func := { name := "os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", code := [.binop .xor .rax (.reg .rax), .test .rdi (.imm 127#64), .setcc .eq .rax, .ret] }
def spec_os_WIFEXITED_impl : Prop := checkX86ExtRefinesO2 ir_os_WIFEXITED_impl x86_os_WIFEXITED_impl = true
theorem cert_os_WIFEXITED_impl : spec_os_WIFEXITED_impl := by unfold spec_os_WIFEXITED_impl; decide

def ir_os_WTERMSIG_impl : O2Func := { name := "os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 127#64)], term := .ret (.reg "%2") }] }
def x86_os_WTERMSIG_impl : X86Func := { name := "os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.reg .rdi), .binop .and .rax (.imm 127#64), .ret] }
def spec_os_WTERMSIG_impl : Prop := checkX86ExtRefinesO2 ir_os_WTERMSIG_impl x86_os_WTERMSIG_impl = true
theorem cert_os_WTERMSIG_impl : spec_os_WTERMSIG_impl := by unfold spec_os_WTERMSIG_impl; decide

def ir_pause_backoff_counter : O2Func := { name := "pause_backoff_counter", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .or (.reg "%0") (.imm 8#64)], term := .ret (.reg "%2") }] }
def x86_pause_backoff_counter : X86Func := { name := "pause_backoff_counter", pyFile := "Python/ceval.c", code := [.mov .rax (.reg .rdi), .binop .or .rax (.imm 8#64), .ret] }
def spec_pause_backoff_counter : Prop := checkX86ExtRefinesO2 ir_pause_backoff_counter x86_pause_backoff_counter = true
theorem cert_pause_backoff_counter : spec_pause_backoff_counter := by unfold spec_pause_backoff_counter; decide

def ir_pop_value : O2Func := { name := "pop_value", pyFile := "Objects/frameobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .ashr (.reg "%0") (.imm 3#64)], term := .ret (.reg "%2") }] }
def x86_pop_value : X86Func := { name := "pop_value", pyFile := "Objects/frameobject.c", code := [.mov .rax (.reg .rdi), .binop .sar .rax (.imm 3#64), .ret] }
def spec_pop_value : Prop := checkX86ExtRefinesO2 ir_pop_value x86_pop_value = true
theorem cert_pop_value : spec_pop_value := by unfold spec_pop_value; decide

def ir_probe_faccessat : O2Func := { name := "probe_faccessat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_faccessat : X86Func := { name := "probe_faccessat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_faccessat : Prop := checkX86ExtRefinesO2 ir_probe_faccessat x86_probe_faccessat = true
theorem cert_probe_faccessat : spec_probe_faccessat := by unfold spec_probe_faccessat; decide

def ir_probe_fchmodat : O2Func := { name := "probe_fchmodat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_fchmodat : X86Func := { name := "probe_fchmodat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_fchmodat : Prop := checkX86ExtRefinesO2 ir_probe_fchmodat x86_probe_fchmodat = true
theorem cert_probe_fchmodat : spec_probe_fchmodat := by unfold spec_probe_fchmodat; decide

def ir_probe_fchownat : O2Func := { name := "probe_fchownat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_fchownat : X86Func := { name := "probe_fchownat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_fchownat : Prop := checkX86ExtRefinesO2 ir_probe_fchownat x86_probe_fchownat = true
theorem cert_probe_fchownat : spec_probe_fchownat := by unfold spec_probe_fchownat; decide

def ir_probe_fdopendir : O2Func := { name := "probe_fdopendir", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_fdopendir : X86Func := { name := "probe_fdopendir", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_fdopendir : Prop := checkX86ExtRefinesO2 ir_probe_fdopendir x86_probe_fdopendir = true
theorem cert_probe_fdopendir : spec_probe_fdopendir := by unfold spec_probe_fdopendir; decide

def ir_probe_fstatat : O2Func := { name := "probe_fstatat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_fstatat : X86Func := { name := "probe_fstatat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_fstatat : Prop := checkX86ExtRefinesO2 ir_probe_fstatat x86_probe_fstatat = true
theorem cert_probe_fstatat : spec_probe_fstatat := by unfold spec_probe_fstatat; decide

def ir_probe_futimens : O2Func := { name := "probe_futimens", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_futimens : X86Func := { name := "probe_futimens", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_futimens : Prop := checkX86ExtRefinesO2 ir_probe_futimens x86_probe_futimens = true
theorem cert_probe_futimens : spec_probe_futimens := by unfold spec_probe_futimens; decide

def ir_probe_linkat : O2Func := { name := "probe_linkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_linkat : X86Func := { name := "probe_linkat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_linkat : Prop := checkX86ExtRefinesO2 ir_probe_linkat x86_probe_linkat = true
theorem cert_probe_linkat : spec_probe_linkat := by unfold spec_probe_linkat; decide

def ir_probe_mkdirat : O2Func := { name := "probe_mkdirat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_mkdirat : X86Func := { name := "probe_mkdirat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_mkdirat : Prop := checkX86ExtRefinesO2 ir_probe_mkdirat x86_probe_mkdirat = true
theorem cert_probe_mkdirat : spec_probe_mkdirat := by unfold spec_probe_mkdirat; decide

def ir_probe_mkfifoat : O2Func := { name := "probe_mkfifoat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_mkfifoat : X86Func := { name := "probe_mkfifoat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_mkfifoat : Prop := checkX86ExtRefinesO2 ir_probe_mkfifoat x86_probe_mkfifoat = true
theorem cert_probe_mkfifoat : spec_probe_mkfifoat := by unfold spec_probe_mkfifoat; decide

def ir_probe_mknodat : O2Func := { name := "probe_mknodat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_mknodat : X86Func := { name := "probe_mknodat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_mknodat : Prop := checkX86ExtRefinesO2 ir_probe_mknodat x86_probe_mknodat = true
theorem cert_probe_mknodat : spec_probe_mknodat := by unfold spec_probe_mknodat; decide

def ir_probe_openat : O2Func := { name := "probe_openat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_openat : X86Func := { name := "probe_openat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_openat : Prop := checkX86ExtRefinesO2 ir_probe_openat x86_probe_openat = true
theorem cert_probe_openat : spec_probe_openat := by unfold spec_probe_openat; decide

def ir_probe_ptsname_r : O2Func := { name := "probe_ptsname_r", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_ptsname_r : X86Func := { name := "probe_ptsname_r", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_ptsname_r : Prop := checkX86ExtRefinesO2 ir_probe_ptsname_r x86_probe_ptsname_r = true
theorem cert_probe_ptsname_r : spec_probe_ptsname_r := by unfold spec_probe_ptsname_r; decide

def ir_probe_readlinkat : O2Func := { name := "probe_readlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_readlinkat : X86Func := { name := "probe_readlinkat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_readlinkat : Prop := checkX86ExtRefinesO2 ir_probe_readlinkat x86_probe_readlinkat = true
theorem cert_probe_readlinkat : spec_probe_readlinkat := by unfold spec_probe_readlinkat; decide

def ir_probe_renameat : O2Func := { name := "probe_renameat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_renameat : X86Func := { name := "probe_renameat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_renameat : Prop := checkX86ExtRefinesO2 ir_probe_renameat x86_probe_renameat = true
theorem cert_probe_renameat : spec_probe_renameat := by unfold spec_probe_renameat; decide

def entries : List Entry := [
  { id := "tier2-x86-tv-get_nmemb", pyFile := "Modules/_testbuffer.c", pyFns := ["get_nmemb"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_nmemb, thm := some ``cert_get_nmemb },
  { id := "tier2-x86-tv-hashtable_hash_traceback", pyFile := "Python/tracemalloc.c", pyFns := ["hashtable_hash_traceback"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_hashtable_hash_traceback, thm := some ``cert_hashtable_hash_traceback },
  { id := "tier2-x86-tv-is_medium_int", pyFile := "Objects/longobject.c", pyFns := ["is_medium_int"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_is_medium_int, thm := some ``cert_is_medium_int },
  { id := "tier2-x86-tv-lazy_submodule_matches", pyFile := "Python/import.c", pyFns := ["lazy_submodule_matches"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_lazy_submodule_matches, thm := some ``cert_lazy_submodule_matches },
  { id := "tier2-x86-tv-lookup_tp_bases", pyFile := "Objects/typeobject.c", pyFns := ["lookup_tp_bases"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_lookup_tp_bases, thm := some ``cert_lookup_tp_bases },
  { id := "tier2-x86-tv-lookup_tp_mro", pyFile := "Objects/typeobject.c", pyFns := ["lookup_tp_mro"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_lookup_tp_mro, thm := some ``cert_lookup_tp_mro },
  { id := "tier2-x86-tv-major_minor_check", pyFile := "Modules/posixmodule.c", pyFns := ["major_minor_check"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_major_minor_check, thm := some ``cert_major_minor_check },
  { id := "tier2-x86-tv-my_int_sum_impl", pyFile := "Modules/_testclinic_limited.c", pyFns := ["my_int_sum_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_my_int_sum_impl, thm := some ``cert_my_int_sum_impl },
  { id := "tier2-x86-tv-none_bool", pyFile := "Objects/object.c", pyFns := ["none_bool"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_none_bool, thm := some ``cert_none_bool },
  { id := "tier2-x86-tv-none_hash", pyFile := "Objects/object.c", pyFns := ["none_hash"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_none_hash, thm := some ``cert_none_hash },
  { id := "tier2-x86-tv-os_WCOREDUMP_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WCOREDUMP_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_os_WCOREDUMP_impl, thm := some ``cert_os_WCOREDUMP_impl },
  { id := "tier2-x86-tv-os_WIFCONTINUED_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WIFCONTINUED_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_os_WIFCONTINUED_impl, thm := some ``cert_os_WIFCONTINUED_impl },
  { id := "tier2-x86-tv-os_WIFEXITED_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WIFEXITED_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_os_WIFEXITED_impl, thm := some ``cert_os_WIFEXITED_impl },
  { id := "tier2-x86-tv-os_WTERMSIG_impl", pyFile := "Modules/posixmodule.c", pyFns := ["os_WTERMSIG_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_os_WTERMSIG_impl, thm := some ``cert_os_WTERMSIG_impl },
  { id := "tier2-x86-tv-pause_backoff_counter", pyFile := "Python/ceval.c", pyFns := ["pause_backoff_counter"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_pause_backoff_counter, thm := some ``cert_pause_backoff_counter },
  { id := "tier2-x86-tv-pop_value", pyFile := "Objects/frameobject.c", pyFns := ["pop_value"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_pop_value, thm := some ``cert_pop_value },
  { id := "tier2-x86-tv-probe_faccessat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_faccessat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_faccessat, thm := some ``cert_probe_faccessat },
  { id := "tier2-x86-tv-probe_fchmodat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fchmodat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_fchmodat, thm := some ``cert_probe_fchmodat },
  { id := "tier2-x86-tv-probe_fchownat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fchownat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_fchownat, thm := some ``cert_probe_fchownat },
  { id := "tier2-x86-tv-probe_fdopendir", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fdopendir"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_fdopendir, thm := some ``cert_probe_fdopendir },
  { id := "tier2-x86-tv-probe_fstatat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fstatat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_fstatat, thm := some ``cert_probe_fstatat },
  { id := "tier2-x86-tv-probe_futimens", pyFile := "Modules/posixmodule.c", pyFns := ["probe_futimens"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_futimens, thm := some ``cert_probe_futimens },
  { id := "tier2-x86-tv-probe_linkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_linkat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_linkat, thm := some ``cert_probe_linkat },
  { id := "tier2-x86-tv-probe_mkdirat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mkdirat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_mkdirat, thm := some ``cert_probe_mkdirat },
  { id := "tier2-x86-tv-probe_mkfifoat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mkfifoat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_mkfifoat, thm := some ``cert_probe_mkfifoat },
  { id := "tier2-x86-tv-probe_mknodat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mknodat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_mknodat, thm := some ``cert_probe_mknodat },
  { id := "tier2-x86-tv-probe_openat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_openat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_openat, thm := some ``cert_probe_openat },
  { id := "tier2-x86-tv-probe_ptsname_r", pyFile := "Modules/posixmodule.c", pyFns := ["probe_ptsname_r"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_ptsname_r, thm := some ``cert_probe_ptsname_r },
  { id := "tier2-x86-tv-probe_readlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_readlinkat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_readlinkat, thm := some ``cert_probe_readlinkat },
  { id := "tier2-x86-tv-probe_renameat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_renameat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_renameat, thm := some ``cert_probe_renameat }
]
end PyLean.Tier2.X86Certs3
