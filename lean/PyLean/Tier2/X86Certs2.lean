import PyLean.Registry
import PyLean.Tier2.TVExt

/-! X86Certs2 — Real CPython 3.15.2 x86-64 Translation Validation Certs (`TVExt.checkX86ExtRefinesO2`). -/
namespace PyLean.Tier2.X86Certs2
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.X86Core
open PyLean.Tier2.TVExt

def ir__PyInterpreterState_IsReady : O2Func := { name := "_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7308, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86__PyInterpreterState_IsReady : X86Func := { name := "_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", code := [.mov .rax (.mem (.baseOff .rdi (7308))), .ret] }
def spec__PyInterpreterState_IsReady : Prop := checkX86ExtRefinesO2 ir__PyInterpreterState_IsReady x86__PyInterpreterState_IsReady = true
theorem cert__PyInterpreterState_IsReady : spec__PyInterpreterState_IsReady := by unfold spec__PyInterpreterState_IsReady; decide

def ir__PyInterpreterState_RequiresIDRef : O2Func := { name := "_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7288, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86__PyInterpreterState_RequiresIDRef : X86Func := { name := "_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", code := [.mov .rax (.mem (.baseOff .rdi (7288))), .ret] }
def spec__PyInterpreterState_RequiresIDRef : Prop := checkX86ExtRefinesO2 ir__PyInterpreterState_RequiresIDRef x86__PyInterpreterState_RequiresIDRef = true
theorem cert__PyInterpreterState_RequiresIDRef : spec__PyInterpreterState_RequiresIDRef := by unfold spec__PyInterpreterState_RequiresIDRef; decide

def ir__PyJitUnwind_GdbRegisterCode : O2Func := { name := "_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", params := ["%0", "%1", "%2", "%3"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def x86__PyJitUnwind_GdbRegisterCode : X86Func := { name := "_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", code := [.binop .xor .rax (.reg .rax), .ret] }
def spec__PyJitUnwind_GdbRegisterCode : Prop := checkX86ExtRefinesO2 ir__PyJitUnwind_GdbRegisterCode x86__PyJitUnwind_GdbRegisterCode = true
theorem cert__PyJitUnwind_GdbRegisterCode : spec__PyJitUnwind_GdbRegisterCode := by unfold spec__PyJitUnwind_GdbRegisterCode; decide

def ir__PyLong_IsNegative : O2Func := { name := "_PyLong_IsNegative", pyFile := "Objects/abstract.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .binop "%4" .and (.reg "%3") (.imm 3#64), .icmp "%5" .eq (.reg "%4") (.imm 2#64)], term := .ret (.reg "%5") }] }
def x86__PyLong_IsNegative : X86Func := { name := "_PyLong_IsNegative", pyFile := "Objects/abstract.c", code := [.mov .rax (.mem (.baseOff .rdi (16))), .binop .and .rax (.imm 3#64), .cmp .rax (.imm 2#64), .setcc .eq .rax, .ret] }
def spec__PyLong_IsNegative : Prop := checkX86ExtRefinesO2 ir__PyLong_IsNegative x86__PyLong_IsNegative = true
theorem cert__PyLong_IsNegative : spec__PyLong_IsNegative := by unfold spec__PyLong_IsNegative; decide

def ir__PyLong_IsZero : O2Func := { name := "_PyLong_IsZero", pyFile := "Objects/longobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .binop "%4" .and (.reg "%3") (.imm 3#64), .icmp "%5" .eq (.reg "%4") (.imm 1#64)], term := .ret (.reg "%5") }] }
def x86__PyLong_IsZero : X86Func := { name := "_PyLong_IsZero", pyFile := "Objects/longobject.c", code := [.mov .rax (.mem (.baseOff .rdi (16))), .binop .and .rax (.imm 3#64), .cmp .rax (.imm 1#64), .setcc .eq .rax, .ret] }
def spec__PyLong_IsZero : Prop := checkX86ExtRefinesO2 ir__PyLong_IsZero x86__PyLong_IsZero = true
theorem cert__PyLong_IsZero : spec__PyLong_IsZero := by unfold spec__PyLong_IsZero; decide

def ir__PyLong_SameSign : O2Func := { name := "_PyLong_SameSign", pyFile := "Objects/longobject.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 16, .load "%4" "%3" 0, .gep "%5" "%1" 16, .load "%6" "%5" 0, .binop "%7" .xor (.reg "%6") (.reg "%4"), .binop "%8" .and (.reg "%7") (.imm 3#64), .icmp "%9" .eq (.reg "%8") (.imm 0#64), .zext "%10" (.reg "%9") 1], term := .ret (.reg "%10") }] }
def x86__PyLong_SameSign : X86Func := { name := "_PyLong_SameSign", pyFile := "Objects/longobject.c", code := [.mov .rcx (.mem (.baseOff .rsi (16))), .binop .xor .rcx (.mem (.baseOff .rdi (16))), .binop .xor .rax (.reg .rax), .test .rcx (.imm 3#64), .setcc .eq .rax, .ret] }
def spec__PyLong_SameSign : Prop := checkX86ExtRefinesO2 ir__PyLong_SameSign x86__PyLong_SameSign = true
theorem cert__PyLong_SameSign : spec__PyLong_SameSign := by unfold spec__PyLong_SameSign; decide

def ir__PyObject_SIZE : O2Func := { name := "_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86__PyObject_SIZE : X86Func := { name := "_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", code := [.mov .rax (.mem (.baseOff .rdi (32))), .ret] }
def spec__PyObject_SIZE : Prop := checkX86ExtRefinesO2 ir__PyObject_SIZE x86__PyObject_SIZE = true
theorem cert__PyObject_SIZE : spec__PyObject_SIZE := by unfold spec__PyObject_SIZE; decide

def ir__PyThreadState_PopCStackRefSteal : O2Func := { name := "_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def x86__PyThreadState_PopCStackRefSteal : X86Func := { name := "_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", code := [.mov .rax (.mem (.baseOff .rdi (0))), .ret] }
def spec__PyThreadState_PopCStackRefSteal : Prop := checkX86ExtRefinesO2 ir__PyThreadState_PopCStackRefSteal x86__PyThreadState_PopCStackRefSteal = true
theorem cert__PyThreadState_PopCStackRefSteal : spec__PyThreadState_PopCStackRefSteal := by unfold spec__PyThreadState_PopCStackRefSteal; decide

def ir__PyXI_GetFailureCode : O2Func := { name := "_PyXI_GetFailureCode", pyFile := "Python/crossinterp.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 0#64)], term := .condBr "%2" "5" "3" }, { label := "3", instrs := [.load "%4" "%0" 0], term := .br "5" }, { label := "5", instrs := [.phi "%6" [("3", (.reg "%4")), ("1", (.imm 0#64))]], term := .ret (.reg "%6") }] }
def x86__PyXI_GetFailureCode : X86Func := { name := "_PyXI_GetFailureCode", pyFile := "Python/crossinterp.c", code := [.test .rdi (.reg .rdi), .jcc .eq 4, .mov .rax (.mem (.baseOff .rdi (0))), .ret, .binop .xor .rax (.reg .rax), .ret] }
def spec__PyXI_GetFailureCode : Prop := checkX86ExtRefinesO2 ir__PyXI_GetFailureCode x86__PyXI_GetFailureCode = true
theorem cert__PyXI_GetFailureCode : spec__PyXI_GetFailureCode := by unfold spec__PyXI_GetFailureCode; decide

def ir__Py_GetBuiltWithAssert : O2Func := { name := "_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86__Py_GetBuiltWithAssert : X86Func := { name := "_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec__Py_GetBuiltWithAssert : Prop := checkX86ExtRefinesO2 ir__Py_GetBuiltWithAssert x86__Py_GetBuiltWithAssert = true
theorem cert__Py_GetBuiltWithAssert : spec__Py_GetBuiltWithAssert := by unfold spec__Py_GetBuiltWithAssert; decide

def ir__Py_TYPE_impl : O2Func := { name := "_Py_TYPE_impl", pyFile := "Objects/abstract.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86__Py_TYPE_impl : X86Func := { name := "_Py_TYPE_impl", pyFile := "Objects/abstract.c", code := [.mov .rax (.mem (.baseOff .rdi (8))), .ret] }
def spec__Py_TYPE_impl : Prop := checkX86ExtRefinesO2 ir__Py_TYPE_impl x86__Py_TYPE_impl = true
theorem cert__Py_TYPE_impl : spec__Py_TYPE_impl := by unfold spec__Py_TYPE_impl; decide

def ir__Py_hashtable_compare_direct : O2Func := { name := "_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86__Py_hashtable_compare_direct : X86Func := { name := "_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", code := [.binop .xor .rax (.reg .rax), .cmp .rdi (.reg .rsi), .setcc .eq .rax, .ret] }
def spec__Py_hashtable_compare_direct : Prop := checkX86ExtRefinesO2 ir__Py_hashtable_compare_direct x86__Py_hashtable_compare_direct = true
theorem cert__Py_hashtable_compare_direct : spec__Py_hashtable_compare_direct := by unfold spec__Py_hashtable_compare_direct; decide

def ir__Py_hashtable_len : O2Func := { name := "_Py_hashtable_len", pyFile := "Python/hashtable.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def x86__Py_hashtable_len : X86Func := { name := "_Py_hashtable_len", pyFile := "Python/hashtable.c", code := [.mov .rax (.mem (.baseOff .rdi (0))), .ret] }
def spec__Py_hashtable_len : Prop := checkX86ExtRefinesO2 ir__Py_hashtable_len x86__Py_hashtable_len = true
theorem cert__Py_hashtable_len : spec__Py_hashtable_len := by unfold spec__Py_hashtable_len; decide

def ir__align_up : O2Func := { name := "_align_up", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 15#64), .binop "%3" .and (.reg "%2") (.imm 18446744073709551600#64)], term := .ret (.reg "%3") }] }
def x86__align_up : X86Func := { name := "_align_up", pyFile := "Objects/typeobject.c", code := [.lea .rax (.baseOff .rdi (15)), .binop .and .rax (.imm 18446744073709551600#64), .ret] }
def spec__align_up : Prop := checkX86ExtRefinesO2 ir__align_up x86__align_up = true
theorem cert__align_up : spec__align_up := by unfold spec__align_up; decide

def ir__shuffle_bits : O2Func := { name := "_shuffle_bits", pyFile := "Objects/dictobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .shl (.reg "%0") (.imm 16#64), .binop "%3" .xor (.reg "%2") (.reg "%0"), .binop "%4" .xor (.reg "%3") (.imm 89869747#64), .binop "%5" .mul (.reg "%4") (.imm 3644798167#64)], term := .ret (.reg "%5") }] }
def x86__shuffle_bits : X86Func := { name := "_shuffle_bits", pyFile := "Objects/dictobject.c", code := [.mov .rcx (.reg .rdi), .binop .shl .rcx (.imm 16#64), .binop .xor .rcx (.reg .rdi), .binop .xor .rcx (.imm 89869747#64), .mov .rax (.imm 3644798167#64), .binop .imul .rax (.reg .rcx), .ret] }
def spec__shuffle_bits : Prop := checkX86ExtRefinesO2 ir__shuffle_bits x86__shuffle_bits = true
theorem cert__shuffle_bits : spec__shuffle_bits := by unfold spec__shuffle_bits; decide

def ir__waiting_get_itemid : O2Func := { name := "_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86__waiting_get_itemid : X86Func := { name := "_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", code := [.mov .rax (.mem (.baseOff .rdi (16))), .ret] }
def spec__waiting_get_itemid : Prop := checkX86ExtRefinesO2 ir__waiting_get_itemid x86__waiting_get_itemid = true
theorem cert__waiting_get_itemid : spec__waiting_get_itemid := by unfold spec__waiting_get_itemid; decide

def ir_advance_backoff_counter : O2Func := { name := "advance_backoff_counter", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 18446744073709551608#64)], term := .ret (.reg "%2") }] }
def x86_advance_backoff_counter : X86Func := { name := "advance_backoff_counter", pyFile := "Python/ceval.c", code := [.lea .rax (.baseOff .rdi (-8)), .ret] }
def spec_advance_backoff_counter : Prop := checkX86ExtRefinesO2 ir_advance_backoff_counter x86_advance_backoff_counter = true
theorem cert_advance_backoff_counter : spec_advance_backoff_counter := by unfold spec_advance_backoff_counter; decide

def ir_backoff_counter_triggers : O2Func := { name := "backoff_counter_triggers", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .ult (.reg "%0") (.imm 7#64)], term := .ret (.reg "%2") }] }
def x86_backoff_counter_triggers : X86Func := { name := "backoff_counter_triggers", pyFile := "Python/ceval.c", code := [.cmp .rdi (.imm 7#64), .setcc .ult .rax, .ret] }
def spec_backoff_counter_triggers : Prop := checkX86ExtRefinesO2 ir_backoff_counter_triggers x86_backoff_counter_triggers = true
theorem cert_backoff_counter_triggers : spec_backoff_counter_triggers := by unfold spec_backoff_counter_triggers; decide

def ir_calcsize_impl : O2Func := { name := "calcsize_impl", pyFile := "Modules/_struct.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_calcsize_impl : X86Func := { name := "calcsize_impl", pyFile := "Modules/_struct.c", code := [.mov .rax (.mem (.baseOff .rdi (16))), .ret] }
def spec_calcsize_impl : Prop := checkX86ExtRefinesO2 ir_calcsize_impl x86_calcsize_impl = true
theorem cert_calcsize_impl : spec_calcsize_impl := by unfold spec_calcsize_impl; decide

def ir_contextvar_tp_hash : O2Func := { name := "contextvar_tp_hash", pyFile := "Python/context.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 56, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_contextvar_tp_hash : X86Func := { name := "contextvar_tp_hash", pyFile := "Python/context.c", code := [.mov .rax (.mem (.baseOff .rdi (56))), .ret] }
def spec_contextvar_tp_hash : Prop := checkX86ExtRefinesO2 ir_contextvar_tp_hash x86_contextvar_tp_hash = true
theorem cert_contextvar_tp_hash : spec_contextvar_tp_hash := by unfold spec_contextvar_tp_hash; decide

def ir_createfunc_null : O2Func := { name := "createfunc_null", pyFile := "Modules/_testmultiphase.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def x86_createfunc_null : X86Func := { name := "createfunc_null", pyFile := "Modules/_testmultiphase.c", code := [.binop .xor .rax (.reg .rax), .ret] }
def spec_createfunc_null : Prop := checkX86ExtRefinesO2 ir_createfunc_null x86_createfunc_null = true
theorem cert_createfunc_null : spec_createfunc_null := by unfold spec_createfunc_null; decide

def ir_deque_len : O2Func := { name := "deque_len", pyFile := "Modules/_collectionsmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_deque_len : X86Func := { name := "deque_len", pyFile := "Modules/_collectionsmodule.c", code := [.mov .rax (.mem (.baseOff .rdi (16))), .ret] }
def spec_deque_len : Prop := checkX86ExtRefinesO2 ir_deque_len x86_deque_len = true
theorem cert_deque_len : spec_deque_len := by unfold spec_deque_len; decide

def ir_disable_fips_property : O2Func := { name := "disable_fips_property", pyFile := "Modules/_hashopenssl.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 1#64), .zext "%3" (.reg "%2") 1], term := .ret (.reg "%3") }] }
def x86_disable_fips_property : X86Func := { name := "disable_fips_property", pyFile := "Modules/_hashopenssl.c", code := [.binop .xor .rax (.reg .rax), .cmp .rdi (.imm 1#64), .setcc .eq .rax, .ret] }
def spec_disable_fips_property : Prop := checkX86ExtRefinesO2 ir_disable_fips_property x86_disable_fips_property = true
theorem cert_disable_fips_property : spec_disable_fips_property := by unfold spec_disable_fips_property; decide

def ir_error_external_entity_ref_handler : O2Func := { name := "error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", params := ["%0", "%1", "%2", "%3", "%4"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def x86_error_external_entity_ref_handler : X86Func := { name := "error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", code := [.binop .xor .rax (.reg .rax), .ret] }
def spec_error_external_entity_ref_handler : Prop := checkX86ExtRefinesO2 ir_error_external_entity_ref_handler x86_error_external_entity_ref_handler = true
theorem cert_error_external_entity_ref_handler : spec_error_external_entity_ref_handler := by unfold spec_error_external_entity_ref_handler; decide

def ir_gc_get_refs : O2Func := { name := "gc_get_refs", pyFile := "Python/gc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0, .binop "%4" .lshr (.reg "%3") (.imm 2#64)], term := .ret (.reg "%4") }] }
def x86_gc_get_refs : X86Func := { name := "gc_get_refs", pyFile := "Python/gc.c", code := [.mov .rax (.mem (.baseOff .rdi (8))), .binop .shr .rax (.imm 2#64), .ret] }
def spec_gc_get_refs : Prop := checkX86ExtRefinesO2 ir_gc_get_refs x86_gc_get_refs = true
theorem cert_gc_get_refs : spec_gc_get_refs := by unfold spec_gc_get_refs; decide

def ir_get_cache_version : O2Func := { name := "get_cache_version", pyFile := "Modules/_abc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 40, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_cache_version : X86Func := { name := "get_cache_version", pyFile := "Modules/_abc.c", code := [.mov .rax (.mem (.baseOff .rdi (40))), .ret] }
def spec_get_cache_version : Prop := checkX86ExtRefinesO2 ir_get_cache_version x86_get_cache_version = true
theorem cert_get_cache_version : spec_get_cache_version := by unfold spec_get_cache_version; decide

def ir_get_exports : O2Func := { name := "get_exports", pyFile := "Objects/memoryobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 48, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_exports : X86Func := { name := "get_exports", pyFile := "Objects/memoryobject.c", code := [.mov .rax (.mem (.baseOff .rdi (48))), .ret] }
def spec_get_exports : Prop := checkX86ExtRefinesO2 ir_get_exports x86_get_exports = true
theorem cert_get_exports : spec_get_exports := by unfold spec_get_exports; decide

def ir_get_gmtoff : O2Func := { name := "get_gmtoff", pyFile := "Modules/timemodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 40, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_gmtoff : X86Func := { name := "get_gmtoff", pyFile := "Modules/timemodule.c", code := [.mov .rax (.mem (.baseOff .rdi (40))), .ret] }
def spec_get_gmtoff : Prop := checkX86ExtRefinesO2 ir_get_gmtoff x86_get_gmtoff = true
theorem cert_get_gmtoff : spec_get_gmtoff := by unfold spec_get_gmtoff; decide

def ir_get_interned_dict : O2Func := { name := "get_interned_dict", pyFile := "Objects/tmpuxmxi3c4.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 224896, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_interned_dict : X86Func := { name := "get_interned_dict", pyFile := "Objects/tmpuxmxi3c4.c", code := [.mov .rax (.mem (.baseOff .rdi (224896))), .ret] }
def spec_get_interned_dict : Prop := checkX86ExtRefinesO2 ir_get_interned_dict x86_get_interned_dict = true
theorem cert_get_interned_dict : spec_get_interned_dict := by unfold spec_get_interned_dict; decide

def ir_get_invalidation_counter : O2Func := { name := "get_invalidation_counter", pyFile := "Modules/_abc.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def x86_get_invalidation_counter : X86Func := { name := "get_invalidation_counter", pyFile := "Modules/_abc.c", code := [.mov .rax (.mem (.baseOff .rdi (8))), .ret] }
def spec_get_invalidation_counter : Prop := checkX86ExtRefinesO2 ir_get_invalidation_counter x86_get_invalidation_counter = true
theorem cert_get_invalidation_counter : spec_get_invalidation_counter := by unfold spec_get_invalidation_counter; decide

def entries : List Entry := [
  { id := "tier2-x86-tv-_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", pyFns := ["_PyInterpreterState_IsReady"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyInterpreterState_IsReady, thm := some ``cert__PyInterpreterState_IsReady },
  { id := "tier2-x86-tv-_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", pyFns := ["_PyInterpreterState_RequiresIDRef"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyInterpreterState_RequiresIDRef, thm := some ``cert__PyInterpreterState_RequiresIDRef },
  { id := "tier2-x86-tv-_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", pyFns := ["_PyJitUnwind_GdbRegisterCode"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyJitUnwind_GdbRegisterCode, thm := some ``cert__PyJitUnwind_GdbRegisterCode },
  { id := "tier2-x86-tv-_PyLong_IsNegative", pyFile := "Objects/abstract.c", pyFns := ["_PyLong_IsNegative"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyLong_IsNegative, thm := some ``cert__PyLong_IsNegative },
  { id := "tier2-x86-tv-_PyLong_IsZero", pyFile := "Objects/longobject.c", pyFns := ["_PyLong_IsZero"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyLong_IsZero, thm := some ``cert__PyLong_IsZero },
  { id := "tier2-x86-tv-_PyLong_SameSign", pyFile := "Objects/longobject.c", pyFns := ["_PyLong_SameSign"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyLong_SameSign, thm := some ``cert__PyLong_SameSign },
  { id := "tier2-x86-tv-_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", pyFns := ["_PyObject_SIZE"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyObject_SIZE, thm := some ``cert__PyObject_SIZE },
  { id := "tier2-x86-tv-_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", pyFns := ["_PyThreadState_PopCStackRefSteal"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyThreadState_PopCStackRefSteal, thm := some ``cert__PyThreadState_PopCStackRefSteal },
  { id := "tier2-x86-tv-_PyXI_GetFailureCode", pyFile := "Python/crossinterp.c", pyFns := ["_PyXI_GetFailureCode"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__PyXI_GetFailureCode, thm := some ``cert__PyXI_GetFailureCode },
  { id := "tier2-x86-tv-_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", pyFns := ["_Py_GetBuiltWithAssert"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__Py_GetBuiltWithAssert, thm := some ``cert__Py_GetBuiltWithAssert },
  { id := "tier2-x86-tv-_Py_TYPE_impl", pyFile := "Objects/abstract.c", pyFns := ["_Py_TYPE_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__Py_TYPE_impl, thm := some ``cert__Py_TYPE_impl },
  { id := "tier2-x86-tv-_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", pyFns := ["_Py_hashtable_compare_direct"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__Py_hashtable_compare_direct, thm := some ``cert__Py_hashtable_compare_direct },
  { id := "tier2-x86-tv-_Py_hashtable_len", pyFile := "Python/hashtable.c", pyFns := ["_Py_hashtable_len"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__Py_hashtable_len, thm := some ``cert__Py_hashtable_len },
  { id := "tier2-x86-tv-_align_up", pyFile := "Objects/typeobject.c", pyFns := ["_align_up"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__align_up, thm := some ``cert__align_up },
  { id := "tier2-x86-tv-_shuffle_bits", pyFile := "Objects/dictobject.c", pyFns := ["_shuffle_bits"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__shuffle_bits, thm := some ``cert__shuffle_bits },
  { id := "tier2-x86-tv-_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", pyFns := ["_waiting_get_itemid"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec__waiting_get_itemid, thm := some ``cert__waiting_get_itemid },
  { id := "tier2-x86-tv-advance_backoff_counter", pyFile := "Python/ceval.c", pyFns := ["advance_backoff_counter"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_advance_backoff_counter, thm := some ``cert_advance_backoff_counter },
  { id := "tier2-x86-tv-backoff_counter_triggers", pyFile := "Python/ceval.c", pyFns := ["backoff_counter_triggers"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_backoff_counter_triggers, thm := some ``cert_backoff_counter_triggers },
  { id := "tier2-x86-tv-calcsize_impl", pyFile := "Modules/_struct.c", pyFns := ["calcsize_impl"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_calcsize_impl, thm := some ``cert_calcsize_impl },
  { id := "tier2-x86-tv-contextvar_tp_hash", pyFile := "Python/context.c", pyFns := ["contextvar_tp_hash"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_contextvar_tp_hash, thm := some ``cert_contextvar_tp_hash },
  { id := "tier2-x86-tv-createfunc_null", pyFile := "Modules/_testmultiphase.c", pyFns := ["createfunc_null"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_createfunc_null, thm := some ``cert_createfunc_null },
  { id := "tier2-x86-tv-deque_len", pyFile := "Modules/_collectionsmodule.c", pyFns := ["deque_len"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_deque_len, thm := some ``cert_deque_len },
  { id := "tier2-x86-tv-disable_fips_property", pyFile := "Modules/_hashopenssl.c", pyFns := ["disable_fips_property"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_disable_fips_property, thm := some ``cert_disable_fips_property },
  { id := "tier2-x86-tv-error_external_entity_ref_handler", pyFile := "Modules/pyexpat.c", pyFns := ["error_external_entity_ref_handler"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_error_external_entity_ref_handler, thm := some ``cert_error_external_entity_ref_handler },
  { id := "tier2-x86-tv-gc_get_refs", pyFile := "Python/gc.c", pyFns := ["gc_get_refs"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_gc_get_refs, thm := some ``cert_gc_get_refs },
  { id := "tier2-x86-tv-get_cache_version", pyFile := "Modules/_abc.c", pyFns := ["get_cache_version"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_cache_version, thm := some ``cert_get_cache_version },
  { id := "tier2-x86-tv-get_exports", pyFile := "Objects/memoryobject.c", pyFns := ["get_exports"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_exports, thm := some ``cert_get_exports },
  { id := "tier2-x86-tv-get_gmtoff", pyFile := "Modules/timemodule.c", pyFns := ["get_gmtoff"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_gmtoff, thm := some ``cert_get_gmtoff },
  { id := "tier2-x86-tv-get_interned_dict", pyFile := "Objects/tmpuxmxi3c4.c", pyFns := ["get_interned_dict"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_interned_dict, thm := some ``cert_get_interned_dict },
  { id := "tier2-x86-tv-get_invalidation_counter", pyFile := "Modules/_abc.c", pyFns := ["get_invalidation_counter"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_get_invalidation_counter, thm := some ``cert_get_invalidation_counter }
]
end PyLean.Tier2.X86Certs2
