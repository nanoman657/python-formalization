import PyLean.Registry
import PyLean.Tier2.TVExt

/-! X86Certs4 — Real CPython 3.15.2 x86-64 Translation Validation Certs (`TVExt.checkX86ExtRefinesO2`). -/
namespace PyLean.Tier2.X86Certs4
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.X86Core
open PyLean.Tier2.TVExt

def ir_probe_symlinkat : O2Func := { name := "probe_symlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_symlinkat : X86Func := { name := "probe_symlinkat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_symlinkat : Prop := checkX86ExtRefinesO2 ir_probe_symlinkat x86_probe_symlinkat = true
theorem cert_probe_symlinkat : spec_probe_symlinkat := by unfold spec_probe_symlinkat; decide

def ir_probe_unlinkat : O2Func := { name := "probe_unlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_unlinkat : X86Func := { name := "probe_unlinkat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_unlinkat : Prop := checkX86ExtRefinesO2 ir_probe_unlinkat x86_probe_unlinkat = true
theorem cert_probe_unlinkat : spec_probe_unlinkat := by unfold spec_probe_unlinkat; decide

def ir_probe_utimensat : O2Func := { name := "probe_utimensat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def x86_probe_utimensat : X86Func := { name := "probe_utimensat", pyFile := "Modules/posixmodule.c", code := [.mov .rax (.imm 1#64), .ret] }
def spec_probe_utimensat : Prop := checkX86ExtRefinesO2 ir_probe_utimensat x86_probe_utimensat = true
theorem cert_probe_utimensat : spec_probe_utimensat := by unfold spec_probe_utimensat; decide

def ir_read_obj : O2Func := { name := "read_obj", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def x86_read_obj : X86Func := { name := "read_obj", pyFile := "Python/ceval.c", code := [.mov .rax (.mem (.baseOff .rdi (0))), .ret] }
def spec_read_obj : Prop := checkX86ExtRefinesO2 ir_read_obj x86_read_obj = true
theorem cert_read_obj : spec_read_obj := by unfold spec_read_obj; decide

def ir_read_u32 : O2Func := { name := "read_u32", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def x86_read_u32 : X86Func := { name := "read_u32", pyFile := "Python/ceval.c", code := [.mov .rax (.mem (.baseOff .rdi (0))), .ret] }
def spec_read_u32 : Prop := checkX86ExtRefinesO2 ir_read_u32 x86_read_u32 = true
theorem cert_read_u32 : spec_read_u32 := by unfold spec_read_u32; decide

def ir_rwmutex_reader_count : O2Func := { name := "rwmutex_reader_count", pyFile := "Python/lock.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .lshr (.reg "%0") (.imm 2#64)], term := .ret (.reg "%2") }] }
def x86_rwmutex_reader_count : X86Func := { name := "rwmutex_reader_count", pyFile := "Python/lock.c", code := [.mov .rax (.reg .rdi), .binop .shr .rax (.imm 2#64), .ret] }
def spec_rwmutex_reader_count : Prop := checkX86ExtRefinesO2 ir_rwmutex_reader_count x86_rwmutex_reader_count = true
theorem cert_rwmutex_reader_count : spec_rwmutex_reader_count := by unfold spec_rwmutex_reader_count; decide

def ir_scalar_utf8_start_char : O2Func := { name := "scalar_utf8_start_char", pyFile := "Objects/tmpuxmxi3c4.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .xor (.reg "%0") (.imm 18446744073709551615#64), .binop "%3" .lshr (.reg "%2") (.imm 7#64), .binop "%4" .lshr (.reg "%0") (.imm 6#64), .binop "%5" .or (.reg "%3") (.reg "%4"), .binop "%6" .and (.reg "%5") (.imm 1#64)], term := .ret (.reg "%6") }] }
def x86_scalar_utf8_start_char : X86Func := { name := "scalar_utf8_start_char", pyFile := "Objects/tmpuxmxi3c4.c", code := [.mov .rax (.reg .rdi), .unop .not .rax, .binop .shr .rax (.imm 7#64), .binop .shr .rdi (.imm 6#64), .binop .or .rax (.reg .rdi), .binop .and .rax (.imm 1#64), .ret] }
def spec_scalar_utf8_start_char : Prop := checkX86ExtRefinesO2 ir_scalar_utf8_start_char x86_scalar_utf8_start_char = true
theorem cert_scalar_utf8_start_char : spec_scalar_utf8_start_char := by unfold spec_scalar_utf8_start_char; decide

def ir_shared_keys_usable_size : O2Func := { name := "shared_keys_usable_size", pyFile := "Objects/dictobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .gep "%4" "%0" 24, .load "%5" "%4" 0, .binop "%6" .add (.reg "%5") (.reg "%3")], term := .ret (.reg "%6") }] }
def x86_shared_keys_usable_size : X86Func := { name := "shared_keys_usable_size", pyFile := "Objects/dictobject.c", code := [.mov .rax (.mem (.baseOff .rdi (24))), .binop .add .rax (.mem (.baseOff .rdi (16))), .ret] }
def spec_shared_keys_usable_size : Prop := checkX86ExtRefinesO2 ir_shared_keys_usable_size x86_shared_keys_usable_size = true
theorem cert_shared_keys_usable_size : spec_shared_keys_usable_size := by unfold spec_shared_keys_usable_size; decide

def ir_valid_index : O2Func := { name := "valid_index", pyFile := "Objects/listobject.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .ult (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def x86_valid_index : X86Func := { name := "valid_index", pyFile := "Objects/listobject.c", code := [.binop .xor .rax (.reg .rax), .cmp .rdi (.reg .rsi), .setcc .ult .rax, .ret] }
def spec_valid_index : Prop := checkX86ExtRefinesO2 ir_valid_index x86_valid_index = true
theorem cert_valid_index : spec_valid_index := by unfold spec_valid_index; decide

def ir_vector_utf8_start_chars : O2Func := { name := "vector_utf8_start_chars", pyFile := "Objects/tmpuxmxi3c4.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .xor (.reg "%0") (.imm 18446744073709551615#64), .binop "%3" .lshr (.reg "%2") (.imm 7#64), .binop "%4" .lshr (.reg "%0") (.imm 6#64), .binop "%5" .or (.reg "%3") (.reg "%4"), .binop "%6" .and (.reg "%5") (.imm 72340172838076673#64)], term := .ret (.reg "%6") }] }
def x86_vector_utf8_start_chars : X86Func := { name := "vector_utf8_start_chars", pyFile := "Objects/tmpuxmxi3c4.c", code := [.mov .rcx (.reg .rdi), .unop .not .rcx, .binop .shr .rcx (.imm 7#64), .binop .shr .rdi (.imm 6#64), .binop .or .rcx (.reg .rdi), .mov .rax (.imm 72340172838076673#64), .binop .and .rax (.reg .rcx), .ret] }
def spec_vector_utf8_start_chars : Prop := checkX86ExtRefinesO2 ir_vector_utf8_start_chars x86_vector_utf8_start_chars = true
theorem cert_vector_utf8_start_chars : spec_vector_utf8_start_chars := by unfold spec_vector_utf8_start_chars; decide

def entries : List Entry := [
  { id := "tier2-x86-tv-probe_symlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_symlinkat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_symlinkat, thm := some ``cert_probe_symlinkat },
  { id := "tier2-x86-tv-probe_unlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_unlinkat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_unlinkat, thm := some ``cert_probe_unlinkat },
  { id := "tier2-x86-tv-probe_utimensat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_utimensat"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_probe_utimensat, thm := some ``cert_probe_utimensat },
  { id := "tier2-x86-tv-read_obj", pyFile := "Python/ceval.c", pyFns := ["read_obj"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_read_obj, thm := some ``cert_read_obj },
  { id := "tier2-x86-tv-read_u32", pyFile := "Python/ceval.c", pyFns := ["read_u32"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_read_u32, thm := some ``cert_read_u32 },
  { id := "tier2-x86-tv-rwmutex_reader_count", pyFile := "Python/lock.c", pyFns := ["rwmutex_reader_count"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_rwmutex_reader_count, thm := some ``cert_rwmutex_reader_count },
  { id := "tier2-x86-tv-scalar_utf8_start_char", pyFile := "Objects/tmpuxmxi3c4.c", pyFns := ["scalar_utf8_start_char"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_scalar_utf8_start_char, thm := some ``cert_scalar_utf8_start_char },
  { id := "tier2-x86-tv-shared_keys_usable_size", pyFile := "Objects/dictobject.c", pyFns := ["shared_keys_usable_size"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_shared_keys_usable_size, thm := some ``cert_shared_keys_usable_size },
  { id := "tier2-x86-tv-valid_index", pyFile := "Objects/listobject.c", pyFns := ["valid_index"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_valid_index, thm := some ``cert_valid_index },
  { id := "tier2-x86-tv-vector_utf8_start_chars", pyFile := "Objects/tmpuxmxi3c4.c", pyFns := ["vector_utf8_start_chars"], statement := "Real CPython -O2 x86-64 code refines LLVM-O2 IR via kernel TVExt.checkX86ExtRefinesO2.", source := "Scope 3 real clang -O2 x86-64 TV", status := .proven, prop := ``spec_vector_utf8_start_chars, thm := some ``cert_vector_utf8_start_chars }
]
end PyLean.Tier2.X86Certs4
