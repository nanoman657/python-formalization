import PyLean.Registry
import PyLean.Tier2.TVExt

/-! Arm64Certs1 — Real CPython 3.15.2 AArch64 Translation Validation Certs (`TVExt.checkArm64ExtRefinesO2`). -/
namespace PyLean.Tier2.Arm64Certs1
open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.TVExt

def ir_PyExec_faulthandler : O2Func := { name := "PyExec_faulthandler", pyFile := "Modules/faulthandler.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyExec_faulthandler : A64Func := { name := "PyExec_faulthandler", pyFile := "Modules/faulthandler.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyExec_faulthandler : Prop := checkArm64ExtRefinesO2 ir_PyExec_faulthandler a64_PyExec_faulthandler = true
theorem cert_PyExec_faulthandler : spec_PyExec_faulthandler := by unfold spec_PyExec_faulthandler; decide

def ir_PyFrame_FastToLocalsWithError : O2Func := { name := "PyFrame_FastToLocalsWithError", pyFile := "Objects/frameobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyFrame_FastToLocalsWithError : A64Func := { name := "PyFrame_FastToLocalsWithError", pyFile := "Objects/frameobject.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyFrame_FastToLocalsWithError : Prop := checkArm64ExtRefinesO2 ir_PyFrame_FastToLocalsWithError a64_PyFrame_FastToLocalsWithError = true
theorem cert_PyFrame_FastToLocalsWithError : spec_PyFrame_FastToLocalsWithError := by unfold spec_PyFrame_FastToLocalsWithError; decide

def ir_PyInit__testmultiphase_export_null : O2Func := { name := "PyInit__testmultiphase_export_null", pyFile := "Modules/_testmultiphase.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyInit__testmultiphase_export_null : A64Func := { name := "PyInit__testmultiphase_export_null", pyFile := "Modules/_testmultiphase.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyInit__testmultiphase_export_null : Prop := checkArm64ExtRefinesO2 ir_PyInit__testmultiphase_export_null a64_PyInit__testmultiphase_export_null = true
theorem cert_PyInit__testmultiphase_export_null : spec_PyInit__testmultiphase_export_null := by unfold spec_PyInit__testmultiphase_export_null; decide

def ir_PyInterpreterState_Next : O2Func := { name := "PyInterpreterState_Next", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7264, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_PyInterpreterState_Next : A64Func := { name := "PyInterpreterState_Next", pyFile := "Python/pystate.c", code := [.ldr x0 x0 7264, .ret] }
def spec_PyInterpreterState_Next : Prop := checkArm64ExtRefinesO2 ir_PyInterpreterState_Next a64_PyInterpreterState_Next = true
theorem cert_PyInterpreterState_Next : spec_PyInterpreterState_Next := by unfold spec_PyInterpreterState_Next; decide

def ir_PyInterpreterState_ThreadHead : O2Func := { name := "PyInterpreterState_ThreadHead", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7336, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_PyInterpreterState_ThreadHead : A64Func := { name := "PyInterpreterState_ThreadHead", pyFile := "Python/pystate.c", code := [.ldr x0 x0 7336, .ret] }
def spec_PyInterpreterState_ThreadHead : Prop := checkArm64ExtRefinesO2 ir_PyInterpreterState_ThreadHead a64_PyInterpreterState_ThreadHead = true
theorem cert_PyInterpreterState_ThreadHead : spec_PyInterpreterState_ThreadHead := by unfold spec_PyInterpreterState_ThreadHead; decide

def ir_PyMemoTable_Size : O2Func := { name := "PyMemoTable_Size", pyFile := "Modules/_pickle.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_PyMemoTable_Size : A64Func := { name := "PyMemoTable_Size", pyFile := "Modules/_pickle.c", code := [.ldr x0 x0 8, .ret] }
def spec_PyMemoTable_Size : Prop := checkArm64ExtRefinesO2 ir_PyMemoTable_Size a64_PyMemoTable_Size = true
theorem cert_PyMemoTable_Size : spec_PyMemoTable_Size := by unfold spec_PyMemoTable_Size; decide

def ir_PyModExport__test_from_modexport_null : O2Func := { name := "PyModExport__test_from_modexport_null", pyFile := "Modules/_testmultiphase.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyModExport__test_from_modexport_null : A64Func := { name := "PyModExport__test_from_modexport_null", pyFile := "Modules/_testmultiphase.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyModExport__test_from_modexport_null : Prop := checkArm64ExtRefinesO2 ir_PyModExport__test_from_modexport_null a64_PyModExport__test_from_modexport_null = true
theorem cert_PyModExport__test_from_modexport_null : spec_PyModExport__test_from_modexport_null := by unfold spec_PyModExport__test_from_modexport_null; decide

def ir_PyMonitoring_ExitScope : O2Func := { name := "PyMonitoring_ExitScope", pyFile := "Python/instrumentation.c", params := [], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyMonitoring_ExitScope : A64Func := { name := "PyMonitoring_ExitScope", pyFile := "Python/instrumentation.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyMonitoring_ExitScope : Prop := checkArm64ExtRefinesO2 ir_PyMonitoring_ExitScope a64_PyMonitoring_ExitScope = true
theorem cert_PyMonitoring_ExitScope : spec_PyMonitoring_ExitScope := by unfold spec_PyMonitoring_ExitScope; decide

def ir_PyStackRef_Borrow : O2Func := { name := "PyStackRef_Borrow", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.binop "%2" .or (.reg "%0") (.imm 1#64)], term := .ret (.reg "%2") }] }
def a64_PyStackRef_Borrow : A64Func := { name := "PyStackRef_Borrow", pyFile := "Python/ceval.c", code := [.binop .orr x0 x0 (.imm 1#64) false, .ret] }
def spec_PyStackRef_Borrow : Prop := checkArm64ExtRefinesO2 ir_PyStackRef_Borrow a64_PyStackRef_Borrow = true
theorem cert_PyStackRef_Borrow : spec_PyStackRef_Borrow := by unfold spec_PyStackRef_Borrow; decide

def ir_PyStackRef_IsError : O2Func := { name := "PyStackRef_IsError", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .eq (.reg "%0") (.imm 2#64)], term := .ret (.reg "%2") }] }
def a64_PyStackRef_IsError : A64Func := { name := "PyStackRef_IsError", pyFile := "Python/ceval.c", code := [.cmp x0 (.imm 2#64), .cset x0 .eq, .ret] }
def spec_PyStackRef_IsError : Prop := checkArm64ExtRefinesO2 ir_PyStackRef_IsError a64_PyStackRef_IsError = true
theorem cert_PyStackRef_IsError : spec_PyStackRef_IsError := by unfold spec_PyStackRef_IsError; decide

def ir_PyStackRef_IsValid : O2Func := { name := "PyStackRef_IsValid", pyFile := "Python/ceval.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .ugt (.reg "%0") (.imm 2#64)], term := .ret (.reg "%2") }] }
def a64_PyStackRef_IsValid : A64Func := { name := "PyStackRef_IsValid", pyFile := "Python/ceval.c", code := [.cmp x0 (.imm 2#64), .cset x0 .hi, .ret] }
def spec_PyStackRef_IsValid : Prop := checkArm64ExtRefinesO2 ir_PyStackRef_IsValid a64_PyStackRef_IsValid = true
theorem cert_PyStackRef_IsValid : spec_PyStackRef_IsValid := by unfold spec_PyStackRef_IsValid; decide

def ir_PyThreadState_Next : O2Func := { name := "PyThreadState_Next", pyFile := "Python/pystate.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_PyThreadState_Next : A64Func := { name := "PyThreadState_Next", pyFile := "Python/pystate.c", code := [.ldr x0 x0 8, .ret] }
def spec_PyThreadState_Next : Prop := checkArm64ExtRefinesO2 ir_PyThreadState_Next a64_PyThreadState_Next = true
theorem cert_PyThreadState_Next : spec_PyThreadState_Next := by unfold spec_PyThreadState_Next; decide

def ir_PyType_GetFlags : O2Func := { name := "PyType_GetFlags", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 168, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_PyType_GetFlags : A64Func := { name := "PyType_GetFlags", pyFile := "Objects/typeobject.c", code := [.ldr x0 x0 168, .ret] }
def spec_PyType_GetFlags : Prop := checkArm64ExtRefinesO2 ir_PyType_GetFlags a64_PyType_GetFlags = true
theorem cert_PyType_GetFlags : spec_PyType_GetFlags := by unfold spec_PyType_GetFlags; decide

def ir_PyType_HasFeature : O2Func := { name := "PyType_HasFeature", pyFile := "Objects/abstract.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.gep "%3" "%0" 168, .load "%4" "%3" 0, .binop "%5" .and (.reg "%4") (.reg "%1"), .icmp "%6" .ne (.reg "%5") (.imm 0#64), .zext "%7" (.reg "%6") 1], term := .ret (.reg "%7") }] }
def a64_PyType_HasFeature : A64Func := { name := "PyType_HasFeature", pyFile := "Objects/abstract.c", code := [.ldr ⟨8, by decide⟩ x0 168, .binop .and xzr ⟨8, by decide⟩ (.reg x1) true, .cset x0 .ne, .ret] }
def spec_PyType_HasFeature : Prop := checkArm64ExtRefinesO2 ir_PyType_HasFeature a64_PyType_HasFeature = true
theorem cert_PyType_HasFeature : spec_PyType_HasFeature := by unfold spec_PyType_HasFeature; decide

def ir_PyUnstable_Object_EnableDeferredRefcount : O2Func := { name := "PyUnstable_Object_EnableDeferredRefcount", pyFile := "Objects/object.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64_PyUnstable_Object_EnableDeferredRefcount : A64Func := { name := "PyUnstable_Object_EnableDeferredRefcount", pyFile := "Objects/object.c", code := [.mov x0 (.reg xzr), .ret] }
def spec_PyUnstable_Object_EnableDeferredRefcount : Prop := checkArm64ExtRefinesO2 ir_PyUnstable_Object_EnableDeferredRefcount a64_PyUnstable_Object_EnableDeferredRefcount = true
theorem cert_PyUnstable_Object_EnableDeferredRefcount : spec_PyUnstable_Object_EnableDeferredRefcount := by unfold spec_PyUnstable_Object_EnableDeferredRefcount; decide

def ir_Py_Is : O2Func := { name := "Py_Is", pyFile := "Objects/object.c", params := ["%0", "%1"], blocks := [{ label := "entry", instrs := [.icmp "%3" .eq (.reg "%0") (.reg "%1"), .zext "%4" (.reg "%3") 1], term := .ret (.reg "%4") }] }
def a64_Py_Is : A64Func := { name := "Py_Is", pyFile := "Objects/object.c", code := [.cmp x0 (.reg x1), .cset x0 .eq, .ret] }
def spec_Py_Is : Prop := checkArm64ExtRefinesO2 ir_Py_Is a64_Py_Is = true
theorem cert_Py_Is : spec_Py_Is := by unfold spec_Py_Is; decide

def ir_RingBuf_IsEmpty : O2Func := { name := "RingBuf_IsEmpty", pyFile := "Modules/_queuemodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0, .icmp "%4" .eq (.reg "%3") (.imm 0#64)], term := .ret (.reg "%4") }] }
def a64_RingBuf_IsEmpty : A64Func := { name := "RingBuf_IsEmpty", pyFile := "Modules/_queuemodule.c", code := [.ldr ⟨8, by decide⟩ x0 32, .cmp ⟨8, by decide⟩ (.imm 0#64), .cset x0 .eq, .ret] }
def spec_RingBuf_IsEmpty : Prop := checkArm64ExtRefinesO2 ir_RingBuf_IsEmpty a64_RingBuf_IsEmpty = true
theorem cert_RingBuf_IsEmpty : spec_RingBuf_IsEmpty := by unfold spec_RingBuf_IsEmpty; decide

def ir_RingBuf_Len : O2Func := { name := "RingBuf_Len", pyFile := "Modules/_queuemodule.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64_RingBuf_Len : A64Func := { name := "RingBuf_Len", pyFile := "Modules/_queuemodule.c", code := [.ldr x0 x0 32, .ret] }
def spec_RingBuf_Len : Prop := checkArm64ExtRefinesO2 ir_RingBuf_Len a64_RingBuf_Len = true
theorem cert_RingBuf_Len : spec_RingBuf_Len := by unfold spec_RingBuf_Len; decide

def ir__BlocksOutputBuffer_GetDataSize : O2Func := { name := "_BlocksOutputBuffer_GetDataSize", pyFile := "Modules/_bz2module.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__BlocksOutputBuffer_GetDataSize : A64Func := { name := "_BlocksOutputBuffer_GetDataSize", pyFile := "Modules/_bz2module.c", code := [.ldr x0 x0 8, .ret] }
def spec__BlocksOutputBuffer_GetDataSize : Prop := checkArm64ExtRefinesO2 ir__BlocksOutputBuffer_GetDataSize a64__BlocksOutputBuffer_GetDataSize = true
theorem cert__BlocksOutputBuffer_GetDataSize : spec__BlocksOutputBuffer_GetDataSize := by unfold spec__BlocksOutputBuffer_GetDataSize; decide

def ir__PyBytesWriter_GetSize : O2Func := { name := "_PyBytesWriter_GetSize", pyFile := "Objects/bytesobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 264, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyBytesWriter_GetSize : A64Func := { name := "_PyBytesWriter_GetSize", pyFile := "Objects/bytesobject.c", code := [.ldr x0 x0 264, .ret] }
def spec__PyBytesWriter_GetSize : Prop := checkArm64ExtRefinesO2 ir__PyBytesWriter_GetSize a64__PyBytesWriter_GetSize = true
theorem cert__PyBytesWriter_GetSize : spec__PyBytesWriter_GetSize := by unfold spec__PyBytesWriter_GetSize; decide

def ir__PyBytes_GET_CACHED_HASH : O2Func := { name := "_PyBytes_GET_CACHED_HASH", pyFile := "Objects/bytearrayobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 24, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyBytes_GET_CACHED_HASH : A64Func := { name := "_PyBytes_GET_CACHED_HASH", pyFile := "Objects/bytearrayobject.c", code := [.ldr x0 x0 24, .ret] }
def spec__PyBytes_GET_CACHED_HASH : Prop := checkArm64ExtRefinesO2 ir__PyBytes_GET_CACHED_HASH a64__PyBytes_GET_CACHED_HASH = true
theorem cert__PyBytes_GET_CACHED_HASH : spec__PyBytes_GET_CACHED_HASH := by unfold spec__PyBytes_GET_CACHED_HASH; decide

def ir__PyCfgBuilder_CheckSize : O2Func := { name := "_PyCfgBuilder_CheckSize", pyFile := "Python/flowgraph.c", params := ["%0"], blocks := [{ label := "entry", instrs := [], term := .ret (.imm 0#64) }] }
def a64__PyCfgBuilder_CheckSize : A64Func := { name := "_PyCfgBuilder_CheckSize", pyFile := "Python/flowgraph.c", code := [.mov x0 (.reg xzr), .ret] }
def spec__PyCfgBuilder_CheckSize : Prop := checkArm64ExtRefinesO2 ir__PyCfgBuilder_CheckSize a64__PyCfgBuilder_CheckSize = true
theorem cert__PyCfgBuilder_CheckSize : spec__PyCfgBuilder_CheckSize := by unfold spec__PyCfgBuilder_CheckSize; decide

def ir__PyCompile_FutureFeatures : O2Func := { name := "_PyCompile_FutureFeatures", pyFile := "Python/compile.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyCompile_FutureFeatures : A64Func := { name := "_PyCompile_FutureFeatures", pyFile := "Python/compile.c", code := [.ldr x0 x0 16, .ret] }
def spec__PyCompile_FutureFeatures : Prop := checkArm64ExtRefinesO2 ir__PyCompile_FutureFeatures a64__PyCompile_FutureFeatures = true
theorem cert__PyCompile_FutureFeatures : spec__PyCompile_FutureFeatures := by unfold spec__PyCompile_FutureFeatures; decide

def ir__PyCompile_OptimizationLevel : O2Func := { name := "_PyCompile_OptimizationLevel", pyFile := "Python/compile.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 44, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyCompile_OptimizationLevel : A64Func := { name := "_PyCompile_OptimizationLevel", pyFile := "Python/compile.c", code := [.ldr x0 x0 44, .ret] }
def spec__PyCompile_OptimizationLevel : Prop := checkArm64ExtRefinesO2 ir__PyCompile_OptimizationLevel a64__PyCompile_OptimizationLevel = true
theorem cert__PyCompile_OptimizationLevel : spec__PyCompile_OptimizationLevel := by unfold spec__PyCompile_OptimizationLevel; decide

def ir__PyCompile_Symtable : O2Func := { name := "_PyCompile_Symtable", pyFile := "Python/compile.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 8, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyCompile_Symtable : A64Func := { name := "_PyCompile_Symtable", pyFile := "Python/compile.c", code := [.ldr x0 x0 8, .ret] }
def spec__PyCompile_Symtable : Prop := checkArm64ExtRefinesO2 ir__PyCompile_Symtable a64__PyCompile_Symtable = true
theorem cert__PyCompile_Symtable : spec__PyCompile_Symtable := by unfold spec__PyCompile_Symtable; decide

def ir__PyFileIO_closed : O2Func := { name := "_PyFileIO_closed", pyFile := "Modules/_io/fileio.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 16, .load "%3" "%2" 0, .binop "%4" .lshr (.reg "%3") (.imm 31#64)], term := .ret (.reg "%4") }] }
def a64__PyFileIO_closed : A64Func := { name := "_PyFileIO_closed", pyFile := "Modules/_io/fileio.c", code := [.ldr ⟨8, by decide⟩ x0 16, .binop .lsr x0 ⟨8, by decide⟩ (.imm 31#64) false, .ret] }
def spec__PyFileIO_closed : Prop := checkArm64ExtRefinesO2 ir__PyFileIO_closed a64__PyFileIO_closed = true
theorem cert__PyFileIO_closed : spec__PyFileIO_closed := by unfold spec__PyFileIO_closed; decide

def ir__PyFunction_GetVersionForCurrentState : O2Func := { name := "_PyFunction_GetVersionForCurrentState", pyFile := "Objects/funcobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 144, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyFunction_GetVersionForCurrentState : A64Func := { name := "_PyFunction_GetVersionForCurrentState", pyFile := "Objects/funcobject.c", code := [.ldr x0 x0 144, .ret] }
def spec__PyFunction_GetVersionForCurrentState : Prop := checkArm64ExtRefinesO2 ir__PyFunction_GetVersionForCurrentState a64__PyFunction_GetVersionForCurrentState = true
theorem cert__PyFunction_GetVersionForCurrentState : spec__PyFunction_GetVersionForCurrentState := by unfold spec__PyFunction_GetVersionForCurrentState; decide

def ir__PyFunction_IsVersionValid : O2Func := { name := "_PyFunction_IsVersionValid", pyFile := "Objects/typeobject.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.icmp "%2" .ugt (.reg "%0") (.imm 1#64), .zext "%3" (.reg "%2") 1], term := .ret (.reg "%3") }] }
def a64__PyFunction_IsVersionValid : A64Func := { name := "_PyFunction_IsVersionValid", pyFile := "Objects/typeobject.c", code := [.cmp x0 (.imm 1#64), .cset x0 .hi, .ret] }
def spec__PyFunction_IsVersionValid : Prop := checkArm64ExtRefinesO2 ir__PyFunction_IsVersionValid a64__PyFunction_IsVersionValid = true
theorem cert__PyFunction_IsVersionValid : spec__PyFunction_IsVersionValid := by unfold spec__PyFunction_IsVersionValid; decide

def ir__PyHamt_Len : O2Func := { name := "_PyHamt_Len", pyFile := "Python/hamt.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 32, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyHamt_Len : A64Func := { name := "_PyHamt_Len", pyFile := "Python/hamt.c", code := [.ldr x0 x0 32, .ret] }
def spec__PyHamt_Len : Prop := checkArm64ExtRefinesO2 ir__PyHamt_Len a64__PyHamt_Len = true
theorem cert__PyHamt_Len : spec__PyHamt_Len := by unfold spec__PyHamt_Len; decide

def ir__PyImport_GetDLOpenFlags : O2Func := { name := "_PyImport_GetDLOpenFlags", pyFile := "Python/import.c", params := ["%0"], blocks := [{ label := "entry", instrs := [.gep "%2" "%0" 7624, .load "%3" "%2" 0], term := .ret (.reg "%3") }] }
def a64__PyImport_GetDLOpenFlags : A64Func := { name := "_PyImport_GetDLOpenFlags", pyFile := "Python/import.c", code := [.ldr x0 x0 7624, .ret] }
def spec__PyImport_GetDLOpenFlags : Prop := checkArm64ExtRefinesO2 ir__PyImport_GetDLOpenFlags a64__PyImport_GetDLOpenFlags = true
theorem cert__PyImport_GetDLOpenFlags : spec__PyImport_GetDLOpenFlags := by unfold spec__PyImport_GetDLOpenFlags; decide

def entries : List Entry := [
  { id := "tier2-arm64-tv-PyExec_faulthandler", pyFile := "Modules/faulthandler.c", pyFns := ["PyExec_faulthandler"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyExec_faulthandler, thm := some ``cert_PyExec_faulthandler },
  { id := "tier2-arm64-tv-PyFrame_FastToLocalsWithError", pyFile := "Objects/frameobject.c", pyFns := ["PyFrame_FastToLocalsWithError"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyFrame_FastToLocalsWithError, thm := some ``cert_PyFrame_FastToLocalsWithError },
  { id := "tier2-arm64-tv-PyInit__testmultiphase_export_null", pyFile := "Modules/_testmultiphase.c", pyFns := ["PyInit__testmultiphase_export_null"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyInit__testmultiphase_export_null, thm := some ``cert_PyInit__testmultiphase_export_null },
  { id := "tier2-arm64-tv-PyInterpreterState_Next", pyFile := "Python/pystate.c", pyFns := ["PyInterpreterState_Next"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyInterpreterState_Next, thm := some ``cert_PyInterpreterState_Next },
  { id := "tier2-arm64-tv-PyInterpreterState_ThreadHead", pyFile := "Python/pystate.c", pyFns := ["PyInterpreterState_ThreadHead"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyInterpreterState_ThreadHead, thm := some ``cert_PyInterpreterState_ThreadHead },
  { id := "tier2-arm64-tv-PyMemoTable_Size", pyFile := "Modules/_pickle.c", pyFns := ["PyMemoTable_Size"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyMemoTable_Size, thm := some ``cert_PyMemoTable_Size },
  { id := "tier2-arm64-tv-PyModExport__test_from_modexport_null", pyFile := "Modules/_testmultiphase.c", pyFns := ["PyModExport__test_from_modexport_null"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyModExport__test_from_modexport_null, thm := some ``cert_PyModExport__test_from_modexport_null },
  { id := "tier2-arm64-tv-PyMonitoring_ExitScope", pyFile := "Python/instrumentation.c", pyFns := ["PyMonitoring_ExitScope"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyMonitoring_ExitScope, thm := some ``cert_PyMonitoring_ExitScope },
  { id := "tier2-arm64-tv-PyStackRef_Borrow", pyFile := "Python/ceval.c", pyFns := ["PyStackRef_Borrow"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyStackRef_Borrow, thm := some ``cert_PyStackRef_Borrow },
  { id := "tier2-arm64-tv-PyStackRef_IsError", pyFile := "Python/ceval.c", pyFns := ["PyStackRef_IsError"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyStackRef_IsError, thm := some ``cert_PyStackRef_IsError },
  { id := "tier2-arm64-tv-PyStackRef_IsValid", pyFile := "Python/ceval.c", pyFns := ["PyStackRef_IsValid"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyStackRef_IsValid, thm := some ``cert_PyStackRef_IsValid },
  { id := "tier2-arm64-tv-PyThreadState_Next", pyFile := "Python/pystate.c", pyFns := ["PyThreadState_Next"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyThreadState_Next, thm := some ``cert_PyThreadState_Next },
  { id := "tier2-arm64-tv-PyType_GetFlags", pyFile := "Objects/typeobject.c", pyFns := ["PyType_GetFlags"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyType_GetFlags, thm := some ``cert_PyType_GetFlags },
  { id := "tier2-arm64-tv-PyType_HasFeature", pyFile := "Objects/abstract.c", pyFns := ["PyType_HasFeature"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyType_HasFeature, thm := some ``cert_PyType_HasFeature },
  { id := "tier2-arm64-tv-PyUnstable_Object_EnableDeferredRefcount", pyFile := "Objects/object.c", pyFns := ["PyUnstable_Object_EnableDeferredRefcount"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_PyUnstable_Object_EnableDeferredRefcount, thm := some ``cert_PyUnstable_Object_EnableDeferredRefcount },
  { id := "tier2-arm64-tv-Py_Is", pyFile := "Objects/object.c", pyFns := ["Py_Is"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_Py_Is, thm := some ``cert_Py_Is },
  { id := "tier2-arm64-tv-RingBuf_IsEmpty", pyFile := "Modules/_queuemodule.c", pyFns := ["RingBuf_IsEmpty"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_RingBuf_IsEmpty, thm := some ``cert_RingBuf_IsEmpty },
  { id := "tier2-arm64-tv-RingBuf_Len", pyFile := "Modules/_queuemodule.c", pyFns := ["RingBuf_Len"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec_RingBuf_Len, thm := some ``cert_RingBuf_Len },
  { id := "tier2-arm64-tv-_BlocksOutputBuffer_GetDataSize", pyFile := "Modules/_bz2module.c", pyFns := ["_BlocksOutputBuffer_GetDataSize"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__BlocksOutputBuffer_GetDataSize, thm := some ``cert__BlocksOutputBuffer_GetDataSize },
  { id := "tier2-arm64-tv-_PyBytesWriter_GetSize", pyFile := "Objects/bytesobject.c", pyFns := ["_PyBytesWriter_GetSize"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyBytesWriter_GetSize, thm := some ``cert__PyBytesWriter_GetSize },
  { id := "tier2-arm64-tv-_PyBytes_GET_CACHED_HASH", pyFile := "Objects/bytearrayobject.c", pyFns := ["_PyBytes_GET_CACHED_HASH"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyBytes_GET_CACHED_HASH, thm := some ``cert__PyBytes_GET_CACHED_HASH },
  { id := "tier2-arm64-tv-_PyCfgBuilder_CheckSize", pyFile := "Python/flowgraph.c", pyFns := ["_PyCfgBuilder_CheckSize"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyCfgBuilder_CheckSize, thm := some ``cert__PyCfgBuilder_CheckSize },
  { id := "tier2-arm64-tv-_PyCompile_FutureFeatures", pyFile := "Python/compile.c", pyFns := ["_PyCompile_FutureFeatures"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyCompile_FutureFeatures, thm := some ``cert__PyCompile_FutureFeatures },
  { id := "tier2-arm64-tv-_PyCompile_OptimizationLevel", pyFile := "Python/compile.c", pyFns := ["_PyCompile_OptimizationLevel"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyCompile_OptimizationLevel, thm := some ``cert__PyCompile_OptimizationLevel },
  { id := "tier2-arm64-tv-_PyCompile_Symtable", pyFile := "Python/compile.c", pyFns := ["_PyCompile_Symtable"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyCompile_Symtable, thm := some ``cert__PyCompile_Symtable },
  { id := "tier2-arm64-tv-_PyFileIO_closed", pyFile := "Modules/_io/fileio.c", pyFns := ["_PyFileIO_closed"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyFileIO_closed, thm := some ``cert__PyFileIO_closed },
  { id := "tier2-arm64-tv-_PyFunction_GetVersionForCurrentState", pyFile := "Objects/funcobject.c", pyFns := ["_PyFunction_GetVersionForCurrentState"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyFunction_GetVersionForCurrentState, thm := some ``cert__PyFunction_GetVersionForCurrentState },
  { id := "tier2-arm64-tv-_PyFunction_IsVersionValid", pyFile := "Objects/typeobject.c", pyFns := ["_PyFunction_IsVersionValid"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyFunction_IsVersionValid, thm := some ``cert__PyFunction_IsVersionValid },
  { id := "tier2-arm64-tv-_PyHamt_Len", pyFile := "Python/hamt.c", pyFns := ["_PyHamt_Len"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyHamt_Len, thm := some ``cert__PyHamt_Len },
  { id := "tier2-arm64-tv-_PyImport_GetDLOpenFlags", pyFile := "Python/import.c", pyFns := ["_PyImport_GetDLOpenFlags"], statement := "Real CPython -O2 AArch64 code refines LLVM-O2 IR via kernel TVExt.checkArm64ExtRefinesO2.", source := "Scope 3 real clang -O2 AArch64 TV", status := .proven, prop := ``spec__PyImport_GetDLOpenFlags, thm := some ``cert__PyImport_GetDLOpenFlags }
]
end PyLean.Tier2.Arm64Certs1
