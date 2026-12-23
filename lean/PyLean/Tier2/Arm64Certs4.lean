import PyLean.Registry
import PyLean.Tier2.TVExt

/-! Arm64Certs4 — Real CPython 3.15.2 AArch64 Translation Validation Certs (`TVExt.checkArm64ExtRefinesO2`). -/
namespace PyLean.Tier2.Arm64Certs4
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.TVExt

def ir_probe_fchownat : O2Func := { name := "probe_fchownat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_fchownat : A64Func := { name := "probe_fchownat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_fchownat : Prop := checkArm64ExtRefinesO2 ir_probe_fchownat a64_probe_fchownat = true
theorem cert_probe_fchownat : spec_probe_fchownat := by unfold spec_probe_fchownat; decide

def ir_probe_fdopendir : O2Func := { name := "probe_fdopendir", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_fdopendir : A64Func := { name := "probe_fdopendir", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_fdopendir : Prop := checkArm64ExtRefinesO2 ir_probe_fdopendir a64_probe_fdopendir = true
theorem cert_probe_fdopendir : spec_probe_fdopendir := by unfold spec_probe_fdopendir; decide

def ir_probe_fstatat : O2Func := { name := "probe_fstatat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_fstatat : A64Func := { name := "probe_fstatat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_fstatat : Prop := checkArm64ExtRefinesO2 ir_probe_fstatat a64_probe_fstatat = true
theorem cert_probe_fstatat : spec_probe_fstatat := by unfold spec_probe_fstatat; decide

def ir_probe_futimens : O2Func := { name := "probe_futimens", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_futimens : A64Func := { name := "probe_futimens", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_futimens : Prop := checkArm64ExtRefinesO2 ir_probe_futimens a64_probe_futimens = true
theorem cert_probe_futimens : spec_probe_futimens := by unfold spec_probe_futimens; decide

def ir_probe_linkat : O2Func := { name := "probe_linkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_linkat : A64Func := { name := "probe_linkat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_linkat : Prop := checkArm64ExtRefinesO2 ir_probe_linkat a64_probe_linkat = true
theorem cert_probe_linkat : spec_probe_linkat := by unfold spec_probe_linkat; decide

def ir_probe_mkdirat : O2Func := { name := "probe_mkdirat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_mkdirat : A64Func := { name := "probe_mkdirat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_mkdirat : Prop := checkArm64ExtRefinesO2 ir_probe_mkdirat a64_probe_mkdirat = true
theorem cert_probe_mkdirat : spec_probe_mkdirat := by unfold spec_probe_mkdirat; decide

def ir_probe_mkfifoat : O2Func := { name := "probe_mkfifoat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_mkfifoat : A64Func := { name := "probe_mkfifoat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_mkfifoat : Prop := checkArm64ExtRefinesO2 ir_probe_mkfifoat a64_probe_mkfifoat = true
theorem cert_probe_mkfifoat : spec_probe_mkfifoat := by unfold spec_probe_mkfifoat; decide

def ir_probe_mknodat : O2Func := { name := "probe_mknodat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_mknodat : A64Func := { name := "probe_mknodat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_mknodat : Prop := checkArm64ExtRefinesO2 ir_probe_mknodat a64_probe_mknodat = true
theorem cert_probe_mknodat : spec_probe_mknodat := by unfold spec_probe_mknodat; decide

def ir_probe_openat : O2Func := { name := "probe_openat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_openat : A64Func := { name := "probe_openat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_openat : Prop := checkArm64ExtRefinesO2 ir_probe_openat a64_probe_openat = true
theorem cert_probe_openat : spec_probe_openat := by unfold spec_probe_openat; decide

def ir_probe_ptsname_r : O2Func := { name := "probe_ptsname_r", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_ptsname_r : A64Func := { name := "probe_ptsname_r", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_ptsname_r : Prop := checkArm64ExtRefinesO2 ir_probe_ptsname_r a64_probe_ptsname_r = true
theorem cert_probe_ptsname_r : spec_probe_ptsname_r := by unfold spec_probe_ptsname_r; decide

def ir_probe_readlinkat : O2Func := { name := "probe_readlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_readlinkat : A64Func := { name := "probe_readlinkat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_readlinkat : Prop := checkArm64ExtRefinesO2 ir_probe_readlinkat a64_probe_readlinkat = true
theorem cert_probe_readlinkat : spec_probe_readlinkat := by unfold spec_probe_readlinkat; decide

def ir_probe_renameat : O2Func := { name := "probe_renameat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_renameat : A64Func := { name := "probe_renameat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_renameat : Prop := checkArm64ExtRefinesO2 ir_probe_renameat a64_probe_renameat = true
theorem cert_probe_renameat : spec_probe_renameat := by unfold spec_probe_renameat; decide

def ir_probe_symlinkat : O2Func := { name := "probe_symlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_symlinkat : A64Func := { name := "probe_symlinkat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_symlinkat : Prop := checkArm64ExtRefinesO2 ir_probe_symlinkat a64_probe_symlinkat = true
theorem cert_probe_symlinkat : spec_probe_symlinkat := by unfold spec_probe_symlinkat; decide

def ir_probe_unlinkat : O2Func := { name := "probe_unlinkat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_unlinkat : A64Func := { name := "probe_unlinkat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_unlinkat : Prop := checkArm64ExtRefinesO2 ir_probe_unlinkat a64_probe_unlinkat = true
theorem cert_probe_unlinkat : spec_probe_unlinkat := by unfold spec_probe_unlinkat; decide

def ir_probe_utimensat : O2Func := { name := "probe_utimensat", pyFile := "Modules/posixmodule.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64_probe_utimensat : A64Func := { name := "probe_utimensat", pyFile := "Modules/posixmodule.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec_probe_utimensat : Prop := checkArm64ExtRefinesO2 ir_probe_utimensat a64_probe_utimensat = true
theorem cert_probe_utimensat : spec_probe_utimensat := by unfold spec_probe_utimensat; decide

def ir_read_obj : O2Func := { name := "read_obj", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def a64_read_obj : A64Func := { name := "read_obj", pyFile := "Python/ceval.c", code := [.ldr x0 x0 0, .ret] }
def spec_read_obj : Prop := checkArm64ExtRefinesO2 ir_read_obj a64_read_obj = true
theorem cert_read_obj : spec_read_obj := by unfold spec_read_obj; decide

def ir_read_u32 : O2Func := { name := "read_u32", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def a64_read_u32 : A64Func := { name := "read_u32", pyFile := "Python/ceval.c", code := [.ldr x0 x0 0, .ret] }
def spec_read_u32 : Prop := checkArm64ExtRefinesO2 ir_read_u32 a64_read_u32 = true
theorem cert_read_u32 : spec_read_u32 := by unfold spec_read_u32; decide

def ir_rwmutex_reader_count : O2Func := { name := "rwmutex_reader_count", pyFile := "Python/lock.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .lshr (.reg "%0") (.imm 2#64)], term := .ret (.reg "%2") }] }
def a64_rwmutex_reader_count : A64Func := { name := "rwmutex_reader_count", pyFile := "Python/lock.c", code := [.binop .lsr x0 x0 (.imm 2#64) false, .ret] }
def spec_rwmutex_reader_count : Prop := checkArm64ExtRefinesO2 ir_rwmutex_reader_count a64_rwmutex_reader_count = true
theorem cert_rwmutex_reader_count : spec_rwmutex_reader_count := by unfold spec_rwmutex_reader_count; decide

def ir_shared_keys_usable_size : O2Func := { name := "shared_keys_usable_size", pyFile := "Objects/dictobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .gep "%4" "%0" 24, .load "%5" "%4" 0, .binop "%6" .add (.reg "%5") (.reg "%3")], term := .ret (.reg "%6") }] }
def a64_shared_keys_usable_size : A64Func := { name := "shared_keys_usable_size", pyFile := "Objects/dictobject.c", code := [.ldp ⟨8, by decide⟩ ⟨9, by decide⟩ x0 16, .binop .add x0 ⟨9, by decide⟩ (.reg ⟨8, by decide⟩) false, .ret] }
def spec_shared_keys_usable_size : Prop := checkArm64ExtRefinesO2 ir_shared_keys_usable_size a64_shared_keys_usable_size = true
theorem cert_shared_keys_usable_size : spec_shared_keys_usable_size := by unfold spec_shared_keys_usable_size; decide

def ir_valid_index : O2Func := { name := "valid_index", pyFile := "Objects/listobject.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .ult (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_valid_index : A64Func := { name := "valid_index", pyFile := "Objects/listobject.c", code := [.cmp x0 (.reg x1), .cset x0 .cc, .ret] }
def spec_valid_index : Prop := checkArm64ExtRefinesO2 ir_valid_index a64_valid_index = true
theorem cert_valid_index : spec_valid_index := by unfold spec_valid_index; decide

def entries : List Entry := [
  { id := "tier2-arm64-tv-probe_fchownat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fchownat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_fchownat, thm := some ``cert_probe_fchownat },
  { id := "tier2-arm64-tv-probe_fdopendir", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fdopendir"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_fdopendir, thm := some ``cert_probe_fdopendir },
  { id := "tier2-arm64-tv-probe_fstatat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_fstatat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_fstatat, thm := some ``cert_probe_fstatat },
  { id := "tier2-arm64-tv-probe_futimens", pyFile := "Modules/posixmodule.c", pyFns := ["probe_futimens"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_futimens, thm := some ``cert_probe_futimens },
  { id := "tier2-arm64-tv-probe_linkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_linkat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_linkat, thm := some ``cert_probe_linkat },
  { id := "tier2-arm64-tv-probe_mkdirat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mkdirat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_mkdirat, thm := some ``cert_probe_mkdirat },
  { id := "tier2-arm64-tv-probe_mkfifoat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mkfifoat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_mkfifoat, thm := some ``cert_probe_mkfifoat },
  { id := "tier2-arm64-tv-probe_mknodat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_mknodat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_mknodat, thm := some ``cert_probe_mknodat },
  { id := "tier2-arm64-tv-probe_openat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_openat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_openat, thm := some ``cert_probe_openat },
  { id := "tier2-arm64-tv-probe_ptsname_r", pyFile := "Modules/posixmodule.c", pyFns := ["probe_ptsname_r"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_ptsname_r, thm := some ``cert_probe_ptsname_r },
  { id := "tier2-arm64-tv-probe_readlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_readlinkat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_readlinkat, thm := some ``cert_probe_readlinkat },
  { id := "tier2-arm64-tv-probe_renameat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_renameat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_renameat, thm := some ``cert_probe_renameat },
  { id := "tier2-arm64-tv-probe_symlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_symlinkat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_symlinkat, thm := some ``cert_probe_symlinkat },
  { id := "tier2-arm64-tv-probe_unlinkat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_unlinkat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_unlinkat, thm := some ``cert_probe_unlinkat },
  { id := "tier2-arm64-tv-probe_utimensat", pyFile := "Modules/posixmodule.c", pyFns := ["probe_utimensat"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_probe_utimensat, thm := some ``cert_probe_utimensat },
  { id := "tier2-arm64-tv-read_obj", pyFile := "Python/ceval.c", pyFns := ["read_obj"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_read_obj, thm := some ``cert_read_obj },
  { id := "tier2-arm64-tv-read_u32", pyFile := "Python/ceval.c", pyFns := ["read_u32"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_read_u32, thm := some ``cert_read_u32 },
  { id := "tier2-arm64-tv-rwmutex_reader_count", pyFile := "Python/lock.c", pyFns := ["rwmutex_reader_count"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_rwmutex_reader_count, thm := some ``cert_rwmutex_reader_count },
  { id := "tier2-arm64-tv-shared_keys_usable_size", pyFile := "Objects/dictobject.c", pyFns := ["shared_keys_usable_size"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_shared_keys_usable_size, thm := some ``cert_shared_keys_usable_size },
  { id := "tier2-arm64-tv-valid_index", pyFile := "Objects/listobject.c", pyFns := ["valid_index"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_valid_index, thm := some ``cert_valid_index }
]
end PyLean.Tier2.Arm64Certs4
