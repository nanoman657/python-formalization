import PyLean.Registry
import PyLean.Tier2.TVExt

/-! Arm64Certs2 — Real CPython 3.15.2 AArch64 Translation Validation Certs (`TVExt.checkArm64ExtRefinesO2`). -/
namespace PyLean.Tier2.Arm64Certs2
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.TVExt

def ir__PyImport_GetModules : O2Func := { name := "_PyImport_GetModules", pyFile := "Python/import.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7592, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyImport_GetModules : A64Func := { name := "_PyImport_GetModules", pyFile := "Python/import.c", code := [.ldr x0 x0 7592, .ret] }
def spec__PyImport_GetModules : Prop := checkArm64ExtRefinesO2 ir__PyImport_GetModules a64__PyImport_GetModules = true
theorem cert__PyImport_GetModules : spec__PyImport_GetModules := by unfold spec__PyImport_GetModules; decide

def ir__PyImport_IsDefaultImportFunc : O2Func := { name := "_PyImport_IsDefaultImportFunc", pyFile := "Python/import.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 7632, .load "%4" "%3" 0, .icmp "%5" .eq (.reg "%4") (.reg "%1"), .zext "%6" (.reg "%5") 1], term := .ret (.reg "%6") }] }
def a64__PyImport_IsDefaultImportFunc : A64Func := { name := "_PyImport_IsDefaultImportFunc", pyFile := "Python/import.c", code := [.ldr ⟨8, by decide⟩ x0 7632, .cmp ⟨8, by decide⟩ (.reg x1), .cset x0 .eq, .ret] }
def spec__PyImport_IsDefaultImportFunc : Prop := checkArm64ExtRefinesO2 ir__PyImport_IsDefaultImportFunc a64__PyImport_IsDefaultImportFunc = true
theorem cert__PyImport_IsDefaultImportFunc : spec__PyImport_IsDefaultImportFunc := by unfold spec__PyImport_IsDefaultImportFunc; decide

def ir__PyImport_IsDefaultLazyImportFunc : O2Func := { name := "_PyImport_IsDefaultLazyImportFunc", pyFile := "Python/import.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 7640, .load "%4" "%3" 0, .icmp "%5" .eq (.reg "%4") (.reg "%1"), .zext "%6" (.reg "%5") 1], term := .ret (.reg "%6") }] }
def a64__PyImport_IsDefaultLazyImportFunc : A64Func := { name := "_PyImport_IsDefaultLazyImportFunc", pyFile := "Python/import.c", code := [.ldr ⟨8, by decide⟩ x0 7640, .cmp ⟨8, by decide⟩ (.reg x1), .cset x0 .eq, .ret] }
def spec__PyImport_IsDefaultLazyImportFunc : Prop := checkArm64ExtRefinesO2 ir__PyImport_IsDefaultLazyImportFunc a64__PyImport_IsDefaultLazyImportFunc = true
theorem cert__PyImport_IsDefaultLazyImportFunc : spec__PyImport_IsDefaultLazyImportFunc := by unfold spec__PyImport_IsDefaultLazyImportFunc; decide

def ir__PyImport_IsInitialized : O2Func := { name := "_PyImport_IsInitialized", pyFile := "Python/import.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7592, .load "%3" "%2" 0, .icmp "%4" .ne (.reg "%3") (.imm 0#64), .zext "%5" (.reg "%4") 1], term := .ret (.reg "%5") }] }
def a64__PyImport_IsInitialized : A64Func := { name := "_PyImport_IsInitialized", pyFile := "Python/import.c", code := [.ldr ⟨8, by decide⟩ x0 7592, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .ne, .ret] }
def spec__PyImport_IsInitialized : Prop := checkArm64ExtRefinesO2 ir__PyImport_IsInitialized a64__PyImport_IsInitialized = true
theorem cert__PyImport_IsInitialized : spec__PyImport_IsInitialized := by unfold spec__PyImport_IsInitialized; decide

def ir__PyInterpreterState_HasFeature : O2Func := { name := "_PyInterpreterState_HasFeature", pyFile := "Python/pystate.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 8440, .load "%4" "%3" 0, .binop "%5" .and (.reg "%4") (.reg "%1"), .icmp "%6" .ne (.reg "%5") (.imm 0#64), .zext "%7" (.reg "%6") 1], term := .ret (.reg "%7") }] }
def a64__PyInterpreterState_HasFeature : A64Func := { name := "_PyInterpreterState_HasFeature", pyFile := "Python/pystate.c", code := [.ldr ⟨8, by decide⟩ x0 8440, .binop .and xzr ⟨8, by decide⟩ (.reg x1) true, .cset x0 .ne, .ret] }
def spec__PyInterpreterState_HasFeature : Prop := checkArm64ExtRefinesO2 ir__PyInterpreterState_HasFeature a64__PyInterpreterState_HasFeature = true
theorem cert__PyInterpreterState_HasFeature : spec__PyInterpreterState_HasFeature := by unfold spec__PyInterpreterState_HasFeature; decide

def ir__PyInterpreterState_IsReady : O2Func := { name := "_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7308, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyInterpreterState_IsReady : A64Func := { name := "_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", code := [.ldr x0 x0 7308, .ret] }
def spec__PyInterpreterState_IsReady : Prop := checkArm64ExtRefinesO2 ir__PyInterpreterState_IsReady a64__PyInterpreterState_IsReady = true
theorem cert__PyInterpreterState_IsReady : spec__PyInterpreterState_IsReady := by unfold spec__PyInterpreterState_IsReady; decide

def ir__PyInterpreterState_RequiresIDRef : O2Func := { name := "_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7288, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyInterpreterState_RequiresIDRef : A64Func := { name := "_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", code := [.ldr x0 x0 7288, .ret] }
def spec__PyInterpreterState_RequiresIDRef : Prop := checkArm64ExtRefinesO2 ir__PyInterpreterState_RequiresIDRef a64__PyInterpreterState_RequiresIDRef = true
theorem cert__PyInterpreterState_RequiresIDRef : spec__PyInterpreterState_RequiresIDRef := by unfold spec__PyInterpreterState_RequiresIDRef; decide

def ir__PyJitUnwind_GdbRegisterCode : O2Func := { name := "_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", params := ["%0", "%1", "%2", "%3"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64__PyJitUnwind_GdbRegisterCode : A64Func := { name := "_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", code := [.mov x0 (.reg xzr), .ret] }
def spec__PyJitUnwind_GdbRegisterCode : Prop := checkArm64ExtRefinesO2 ir__PyJitUnwind_GdbRegisterCode a64__PyJitUnwind_GdbRegisterCode = true
theorem cert__PyJitUnwind_GdbRegisterCode : spec__PyJitUnwind_GdbRegisterCode := by unfold spec__PyJitUnwind_GdbRegisterCode; decide

def ir__PyLong_IsNegative : O2Func := { name := "_PyLong_IsNegative", pyFile := "Objects/abstract.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .binop "%4" .and (.reg "%3") (.imm 3#64), .icmp "%5" .eq (.reg "%4") (.imm 2#64)], term := .ret (.reg "%5") }] }
def a64__PyLong_IsNegative : A64Func := { name := "_PyLong_IsNegative", pyFile := "Objects/abstract.c", code := [.ldr ⟨8, by decide⟩ x0 16, .binop .and ⟨8, by decide⟩ ⟨8, by decide⟩ (.imm 3#64) false, .cmp ⟨8, by decide⟩ (.imm 2#64), .cset x0 .eq, .ret] }
def spec__PyLong_IsNegative : Prop := checkArm64ExtRefinesO2 ir__PyLong_IsNegative a64__PyLong_IsNegative = true
theorem cert__PyLong_IsNegative : spec__PyLong_IsNegative := by unfold spec__PyLong_IsNegative; decide

def ir__PyLong_IsZero : O2Func := { name := "_PyLong_IsZero", pyFile := "Objects/longobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .binop "%4" .and (.reg "%3") (.imm 3#64), .icmp "%5" .eq (.reg "%4") (.imm 1#64)], term := .ret (.reg "%5") }] }
def a64__PyLong_IsZero : A64Func := { name := "_PyLong_IsZero", pyFile := "Objects/longobject.c", code := [.ldr ⟨8, by decide⟩ x0 16, .binop .and ⟨8, by decide⟩ ⟨8, by decide⟩ (.imm 3#64) false, .cmp ⟨8, by decide⟩ (.imm 1#64), .cset x0 .eq, .ret] }
def spec__PyLong_IsZero : Prop := checkArm64ExtRefinesO2 ir__PyLong_IsZero a64__PyLong_IsZero = true
theorem cert__PyLong_IsZero : spec__PyLong_IsZero := by unfold spec__PyLong_IsZero; decide

def ir__PyLong_SameSign : O2Func := { name := "_PyLong_SameSign", pyFile := "Objects/longobject.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 16, .load "%4" "%3" 0, .gep "%5" "%1" 16, .load "%6" "%5" 0, .binop "%7" .xor (.reg "%6") (.reg "%4"), .binop "%8" .and (.reg "%7") (.imm 3#64), .icmp "%9" .eq (.reg "%8") (.imm 0#64), .zext "%10" (.reg "%9") 1], term := .ret (.reg "%10") }] }
def a64__PyLong_SameSign : A64Func := { name := "_PyLong_SameSign", pyFile := "Objects/longobject.c", code := [.ldr ⟨8, by decide⟩ x0 16, .ldr ⟨9, by decide⟩ x1 16, .binop .eor ⟨8, by decide⟩ ⟨9, by decide⟩ (.reg ⟨8, by decide⟩) false, .binop .and xzr ⟨8, by decide⟩ (.imm 3#64) true, .cset x0 .eq, .ret] }
def spec__PyLong_SameSign : Prop := checkArm64ExtRefinesO2 ir__PyLong_SameSign a64__PyLong_SameSign = true
theorem cert__PyLong_SameSign : spec__PyLong_SameSign := by unfold spec__PyLong_SameSign; decide

def ir__PyObject_SIZE : O2Func := { name := "_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyObject_SIZE : A64Func := { name := "_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", code := [.ldr x0 x0 32, .ret] }
def spec__PyObject_SIZE : Prop := checkArm64ExtRefinesO2 ir__PyObject_SIZE a64__PyObject_SIZE = true
theorem cert__PyObject_SIZE : spec__PyObject_SIZE := by unfold spec__PyObject_SIZE; decide

def ir__PyThreadState_PopCStackRefSteal : O2Func := { name := "_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def a64__PyThreadState_PopCStackRefSteal : A64Func := { name := "_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", code := [.ldr x0 x0 0, .ret] }
def spec__PyThreadState_PopCStackRefSteal : Prop := checkArm64ExtRefinesO2 ir__PyThreadState_PopCStackRefSteal a64__PyThreadState_PopCStackRefSteal = true
theorem cert__PyThreadState_PopCStackRefSteal : spec__PyThreadState_PopCStackRefSteal := by unfold spec__PyThreadState_PopCStackRefSteal; decide

def ir__PyType_SUPPORTS_WEAKREFS : O2Func := { name := "_PyType_SUPPORTS_WEAKREFS", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 208, .load "%3" "%2" 0, .icmp "%4" .ne (.reg "%3") (.imm 0#64), .zext "%5" (.reg "%4") 1], term := .ret (.reg "%5") }] }
def a64__PyType_SUPPORTS_WEAKREFS : A64Func := { name := "_PyType_SUPPORTS_WEAKREFS", pyFile := "Objects/typeobject.c", code := [.ldr ⟨8, by decide⟩ x0 208, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .ne, .ret] }
def spec__PyType_SUPPORTS_WEAKREFS : Prop := checkArm64ExtRefinesO2 ir__PyType_SUPPORTS_WEAKREFS a64__PyType_SUPPORTS_WEAKREFS = true
theorem cert__PyType_SUPPORTS_WEAKREFS : spec__PyType_SUPPORTS_WEAKREFS := by unfold spec__PyType_SUPPORTS_WEAKREFS; decide

def ir__PyVectorcall_NARGS : O2Func := { name := "_PyVectorcall_NARGS", pyFile := "Objects/boolobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .and (.reg "%0") (.imm 9223372036854775807#64)], term := .ret (.reg "%2") }] }
def a64__PyVectorcall_NARGS : A64Func := { name := "_PyVectorcall_NARGS", pyFile := "Objects/boolobject.c", code := [.binop .and x0 x0 (.imm 9223372036854775807#64) false, .ret] }
def spec__PyVectorcall_NARGS : Prop := checkArm64ExtRefinesO2 ir__PyVectorcall_NARGS a64__PyVectorcall_NARGS = true
theorem cert__PyVectorcall_NARGS : spec__PyVectorcall_NARGS := by unfold spec__PyVectorcall_NARGS; decide

def ir__Py_GetBuiltWithAssert : O2Func := { name := "_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 1#64) }] }
def a64__Py_GetBuiltWithAssert : A64Func := { name := "_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", code := [.mov x0 (.imm 1#64), .ret] }
def spec__Py_GetBuiltWithAssert : Prop := checkArm64ExtRefinesO2 ir__Py_GetBuiltWithAssert a64__Py_GetBuiltWithAssert = true
theorem cert__Py_GetBuiltWithAssert : spec__Py_GetBuiltWithAssert := by unfold spec__Py_GetBuiltWithAssert; decide

def ir__Py_TYPE_impl : O2Func := { name := "_Py_TYPE_impl", pyFile := "Objects/abstract.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__Py_TYPE_impl : A64Func := { name := "_Py_TYPE_impl", pyFile := "Objects/abstract.c", code := [.ldr x0 x0 8, .ret] }
def spec__Py_TYPE_impl : Prop := checkArm64ExtRefinesO2 ir__Py_TYPE_impl a64__Py_TYPE_impl = true
theorem cert__Py_TYPE_impl : spec__Py_TYPE_impl := by unfold spec__Py_TYPE_impl; decide

def ir__Py_hashtable_compare_direct : O2Func := { name := "_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64__Py_hashtable_compare_direct : A64Func := { name := "_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", code := [.cmp x0 (.reg x1), .cset x0 .eq, .ret] }
def spec__Py_hashtable_compare_direct : Prop := checkArm64ExtRefinesO2 ir__Py_hashtable_compare_direct a64__Py_hashtable_compare_direct = true
theorem cert__Py_hashtable_compare_direct : spec__Py_hashtable_compare_direct := by unfold spec__Py_hashtable_compare_direct; decide

def ir__Py_hashtable_len : O2Func := { name := "_Py_hashtable_len", pyFile := "Python/hashtable.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0], term := .ret (.reg "%2") }] }
def a64__Py_hashtable_len : A64Func := { name := "_Py_hashtable_len", pyFile := "Python/hashtable.c", code := [.ldr x0 x0 0, .ret] }
def spec__Py_hashtable_len : Prop := checkArm64ExtRefinesO2 ir__Py_hashtable_len a64__Py_hashtable_len = true
theorem cert__Py_hashtable_len : spec__Py_hashtable_len := by unfold spec__Py_hashtable_len; decide

def ir__Py_isabs : O2Func := { name := "_Py_isabs", pyFile := "Python/fileutils.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0, .icmp "%3" .eq (.reg "%2") (.imm 47#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64__Py_isabs : A64Func := { name := "_Py_isabs", pyFile := "Python/fileutils.c", code := [.ldr ⟨8, by decide⟩ x0 0, .cmp ⟨8, by decide⟩ (.imm 47#64), .cset x0 .eq, .ret] }
def spec__Py_isabs : Prop := checkArm64ExtRefinesO2 ir__Py_isabs a64__Py_isabs = true
theorem cert__Py_isabs : spec__Py_isabs := by unfold spec__Py_isabs; decide

def ir__align_up : O2Func := { name := "_align_up", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .add (.reg "%0") (.imm 15#64), .binop "%3" .and (.reg "%2") (.imm 18446744073709551600#64)], term := .ret (.reg "%3") }] }
def a64__align_up : A64Func := { name := "_align_up", pyFile := "Objects/typeobject.c", code := [.binop .add ⟨8, by decide⟩ x0 (.imm 15#64) false, .binop .and x0 ⟨8, by decide⟩ (.imm 18446744073709551600#64) false, .ret] }
def spec__align_up : Prop := checkArm64ExtRefinesO2 ir__align_up a64__align_up = true
theorem cert__align_up : spec__align_up := by unfold spec__align_up; decide

def ir__queue_SimpleQueue___sizeof___impl : O2Func := { name := "_queue_SimpleQueue___sizeof___impl", pyFile := "Modules/_queuemodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 48, .load "%3" "%2" 0, .binop "%4" .shl (.reg "%3") (.imm 3#64), .binop "%5" .add (.reg "%4") (.imm 72#64)], term := .ret (.reg "%5") }] }
def a64__queue_SimpleQueue___sizeof___impl : A64Func := { name := "_queue_SimpleQueue___sizeof___impl", pyFile := "Modules/_queuemodule.c", code := [.ldr ⟨8, by decide⟩ x0 48, .binop .lsl ⟨8, by decide⟩ ⟨8, by decide⟩ (.imm 3#64) false, .binop .add x0 ⟨8, by decide⟩ (.imm 72#64) false, .ret] }
def spec__queue_SimpleQueue___sizeof___impl : Prop := checkArm64ExtRefinesO2 ir__queue_SimpleQueue___sizeof___impl a64__queue_SimpleQueue___sizeof___impl = true
theorem cert__queue_SimpleQueue___sizeof___impl : spec__queue_SimpleQueue___sizeof___impl := by unfold spec__queue_SimpleQueue___sizeof___impl; decide

def ir__session_is_active : O2Func := { name := "_session_is_active", pyFile := "Python/crossinterp.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0, .icmp "%3" .eq (.reg "%2") (.imm 1#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64__session_is_active : A64Func := { name := "_session_is_active", pyFile := "Python/crossinterp.c", code := [.ldr ⟨8, by decide⟩ x0 0, .cmp ⟨8, by decide⟩ (.imm 1#64), .cset x0 .eq, .ret] }
def spec__session_is_active : Prop := checkArm64ExtRefinesO2 ir__session_is_active a64__session_is_active = true
theorem cert__session_is_active : spec__session_is_active := by unfold spec__session_is_active; decide

def ir__sharednsitem_is_initialized : O2Func := { name := "_sharednsitem_is_initialized", pyFile := "Python/crossinterp.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.load "%2" "%0" 0, .icmp "%3" .ne (.reg "%2") (.imm 0#64), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64__sharednsitem_is_initialized : A64Func := { name := "_sharednsitem_is_initialized", pyFile := "Python/crossinterp.c", code := [.ldr ⟨8, by decide⟩ x0 0, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .ne, .ret] }
def spec__sharednsitem_is_initialized : Prop := checkArm64ExtRefinesO2 ir__sharednsitem_is_initialized a64__sharednsitem_is_initialized = true
theorem cert__sharednsitem_is_initialized : spec__sharednsitem_is_initialized := by unfold spec__sharednsitem_is_initialized; decide

def ir__waiting_get_itemid : O2Func := { name := "_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__waiting_get_itemid : A64Func := { name := "_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", code := [.ldr x0 x0 16, .ret] }
def spec__waiting_get_itemid : Prop := checkArm64ExtRefinesO2 ir__waiting_get_itemid a64__waiting_get_itemid = true
theorem cert__waiting_get_itemid : spec__waiting_get_itemid := by unfold spec__waiting_get_itemid; decide

def ir_at_end : O2Func := { name := "at_end", pyFile := "Objects/codeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 24, .load "%3" "%2" 0, .gep "%4" "%0" 32, .load "%5" "%4" 0, .icmp "%6" .uge (.reg "%3") (.reg "%5"), .zext "%7" (.reg "%6") 1], term := .ret (.reg "%7") }] }
def a64_at_end : A64Func := { name := "at_end", pyFile := "Objects/codeobject.c", code := [.ldp ⟨8, by decide⟩ ⟨9, by decide⟩ x0 24, .cmp ⟨8, by decide⟩ (.reg ⟨9, by decide⟩), .cset x0 .cs, .ret] }
def spec_at_end : Prop := checkArm64ExtRefinesO2 ir_at_end a64_at_end = true
theorem cert_at_end : spec_at_end := by unfold spec_at_end; decide

def ir_calcsize_impl : O2Func := { name := "calcsize_impl", pyFile := "Modules/_struct.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_calcsize_impl : A64Func := { name := "calcsize_impl", pyFile := "Modules/_struct.c", code := [.ldr x0 x0 16, .ret] }
def spec_calcsize_impl : Prop := checkArm64ExtRefinesO2 ir_calcsize_impl a64_calcsize_impl = true
theorem cert_calcsize_impl : spec_calcsize_impl := by unfold spec_calcsize_impl; decide

def ir_code_extra_size : O2Func := { name := "code_extra_size", pyFile := "Objects/codeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .shl (.reg "%0") (.imm 3#64), .binop "%3" .add (.reg "%2") (.imm 8#64)], term := .ret (.reg "%3") }] }
def a64_code_extra_size : A64Func := { name := "code_extra_size", pyFile := "Objects/codeobject.c", code := [.binop .lsl ⟨8, by decide⟩ x0 (.imm 3#64) false, .binop .add x0 ⟨8, by decide⟩ (.imm 8#64) false, .ret] }
def spec_code_extra_size : Prop := checkArm64ExtRefinesO2 ir_code_extra_size a64_code_extra_size = true
theorem cert_code_extra_size : spec_code_extra_size := by unfold spec_code_extra_size; decide

def ir_contextvar_tp_hash : O2Func := { name := "contextvar_tp_hash", pyFile := "Python/context.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 56, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_contextvar_tp_hash : A64Func := { name := "contextvar_tp_hash", pyFile := "Python/context.c", code := [.ldr x0 x0 56, .ret] }
def spec_contextvar_tp_hash : Prop := checkArm64ExtRefinesO2 ir_contextvar_tp_hash a64_contextvar_tp_hash = true
theorem cert_contextvar_tp_hash : spec_contextvar_tp_hash := by unfold spec_contextvar_tp_hash; decide

def ir_createfunc_null : O2Func := { name := "createfunc_null", pyFile := "Modules/_testmultiphase.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_createfunc_null : A64Func := { name := "createfunc_null", pyFile := "Modules/_testmultiphase.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_createfunc_null : Prop := checkArm64ExtRefinesO2 ir_createfunc_null a64_createfunc_null = true
theorem cert_createfunc_null : spec_createfunc_null := by unfold spec_createfunc_null; decide

def entries : List Entry := [
  { id := "tier2-arm64-tv-_PyImport_GetModules", pyFile := "Python/import.c", pyFns := ["_PyImport_GetModules"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyImport_GetModules, thm := some ``cert__PyImport_GetModules },
  { id := "tier2-arm64-tv-_PyImport_IsDefaultImportFunc", pyFile := "Python/import.c", pyFns := ["_PyImport_IsDefaultImportFunc"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyImport_IsDefaultImportFunc, thm := some ``cert__PyImport_IsDefaultImportFunc },
  { id := "tier2-arm64-tv-_PyImport_IsDefaultLazyImportFunc", pyFile := "Python/import.c", pyFns := ["_PyImport_IsDefaultLazyImportFunc"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyImport_IsDefaultLazyImportFunc, thm := some ``cert__PyImport_IsDefaultLazyImportFunc },
  { id := "tier2-arm64-tv-_PyImport_IsInitialized", pyFile := "Python/import.c", pyFns := ["_PyImport_IsInitialized"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyImport_IsInitialized, thm := some ``cert__PyImport_IsInitialized },
  { id := "tier2-arm64-tv-_PyInterpreterState_HasFeature", pyFile := "Python/pystate.c", pyFns := ["_PyInterpreterState_HasFeature"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyInterpreterState_HasFeature, thm := some ``cert__PyInterpreterState_HasFeature },
  { id := "tier2-arm64-tv-_PyInterpreterState_IsReady", pyFile := "Python/pystate.c", pyFns := ["_PyInterpreterState_IsReady"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyInterpreterState_IsReady, thm := some ``cert__PyInterpreterState_IsReady },
  { id := "tier2-arm64-tv-_PyInterpreterState_RequiresIDRef", pyFile := "Python/pystate.c", pyFns := ["_PyInterpreterState_RequiresIDRef"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyInterpreterState_RequiresIDRef, thm := some ``cert__PyInterpreterState_RequiresIDRef },
  { id := "tier2-arm64-tv-_PyJitUnwind_GdbRegisterCode", pyFile := "Python/jit_unwind.c", pyFns := ["_PyJitUnwind_GdbRegisterCode"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyJitUnwind_GdbRegisterCode, thm := some ``cert__PyJitUnwind_GdbRegisterCode },
  { id := "tier2-arm64-tv-_PyLong_IsNegative", pyFile := "Objects/abstract.c", pyFns := ["_PyLong_IsNegative"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyLong_IsNegative, thm := some ``cert__PyLong_IsNegative },
  { id := "tier2-arm64-tv-_PyLong_IsZero", pyFile := "Objects/longobject.c", pyFns := ["_PyLong_IsZero"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyLong_IsZero, thm := some ``cert__PyLong_IsZero },
  { id := "tier2-arm64-tv-_PyLong_SameSign", pyFile := "Objects/longobject.c", pyFns := ["_PyLong_SameSign"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyLong_SameSign, thm := some ``cert__PyLong_SameSign },
  { id := "tier2-arm64-tv-_PyObject_SIZE", pyFile := "Objects/bytearrayobject.c", pyFns := ["_PyObject_SIZE"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyObject_SIZE, thm := some ``cert__PyObject_SIZE },
  { id := "tier2-arm64-tv-_PyThreadState_PopCStackRefSteal", pyFile := "Objects/typeobject.c", pyFns := ["_PyThreadState_PopCStackRefSteal"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyThreadState_PopCStackRefSteal, thm := some ``cert__PyThreadState_PopCStackRefSteal },
  { id := "tier2-arm64-tv-_PyType_SUPPORTS_WEAKREFS", pyFile := "Objects/typeobject.c", pyFns := ["_PyType_SUPPORTS_WEAKREFS"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyType_SUPPORTS_WEAKREFS, thm := some ``cert__PyType_SUPPORTS_WEAKREFS },
  { id := "tier2-arm64-tv-_PyVectorcall_NARGS", pyFile := "Objects/boolobject.c", pyFns := ["_PyVectorcall_NARGS"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyVectorcall_NARGS, thm := some ``cert__PyVectorcall_NARGS },
  { id := "tier2-arm64-tv-_Py_GetBuiltWithAssert", pyFile := "Modules/getbuildinfo.c", pyFns := ["_Py_GetBuiltWithAssert"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__Py_GetBuiltWithAssert, thm := some ``cert__Py_GetBuiltWithAssert },
  { id := "tier2-arm64-tv-_Py_TYPE_impl", pyFile := "Objects/abstract.c", pyFns := ["_Py_TYPE_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__Py_TYPE_impl, thm := some ``cert__Py_TYPE_impl },
  { id := "tier2-arm64-tv-_Py_hashtable_compare_direct", pyFile := "Python/hashtable.c", pyFns := ["_Py_hashtable_compare_direct"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__Py_hashtable_compare_direct, thm := some ``cert__Py_hashtable_compare_direct },
  { id := "tier2-arm64-tv-_Py_hashtable_len", pyFile := "Python/hashtable.c", pyFns := ["_Py_hashtable_len"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__Py_hashtable_len, thm := some ``cert__Py_hashtable_len },
  { id := "tier2-arm64-tv-_Py_isabs", pyFile := "Python/fileutils.c", pyFns := ["_Py_isabs"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__Py_isabs, thm := some ``cert__Py_isabs },
  { id := "tier2-arm64-tv-_align_up", pyFile := "Objects/typeobject.c", pyFns := ["_align_up"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__align_up, thm := some ``cert__align_up },
  { id := "tier2-arm64-tv-_queue_SimpleQueue___sizeof___impl", pyFile := "Modules/_queuemodule.c", pyFns := ["_queue_SimpleQueue___sizeof___impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__queue_SimpleQueue___sizeof___impl, thm := some ``cert__queue_SimpleQueue___sizeof___impl },
  { id := "tier2-arm64-tv-_session_is_active", pyFile := "Python/crossinterp.c", pyFns := ["_session_is_active"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__session_is_active, thm := some ``cert__session_is_active },
  { id := "tier2-arm64-tv-_sharednsitem_is_initialized", pyFile := "Python/crossinterp.c", pyFns := ["_sharednsitem_is_initialized"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__sharednsitem_is_initialized, thm := some ``cert__sharednsitem_is_initialized },
  { id := "tier2-arm64-tv-_waiting_get_itemid", pyFile := "Modules/_interpchannelsmodule.c", pyFns := ["_waiting_get_itemid"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__waiting_get_itemid, thm := some ``cert__waiting_get_itemid },
  { id := "tier2-arm64-tv-at_end", pyFile := "Objects/codeobject.c", pyFns := ["at_end"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_at_end, thm := some ``cert_at_end },
  { id := "tier2-arm64-tv-calcsize_impl", pyFile := "Modules/_struct.c", pyFns := ["calcsize_impl"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_calcsize_impl, thm := some ``cert_calcsize_impl },
  { id := "tier2-arm64-tv-code_extra_size", pyFile := "Objects/codeobject.c", pyFns := ["code_extra_size"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_code_extra_size, thm := some ``cert_code_extra_size },
  { id := "tier2-arm64-tv-contextvar_tp_hash", pyFile := "Python/context.c", pyFns := ["contextvar_tp_hash"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_contextvar_tp_hash, thm := some ``cert_contextvar_tp_hash },
  { id := "tier2-arm64-tv-createfunc_null", pyFile := "Modules/_testmultiphase.c", pyFns := ["createfunc_null"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_createfunc_null, thm := some ``cert_createfunc_null }
]
end PyLean.Tier2.Arm64Certs2
