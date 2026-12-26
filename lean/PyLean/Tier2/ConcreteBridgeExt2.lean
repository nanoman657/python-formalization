import PyLean.Tier2.ConcreteBridgeExt2Host
import PyLean.Tier2.ConcreteBridgeExt2Core
import PyLean.Tier2.ConcreteBridgeExt2Lemmas
import PyLean.Tier2.ConcreteBridgeExt2Witness

/-!
PyLean.Tier2.ConcreteBridgeExt2 — Extended Concrete `ObjModel` Bridge (umbrella module).

Re-exports `HostExt2`, `concreteOMExt2`, non-vacuous `.ok` / `.error` bridge lemmas for
core heap/object ops and 14 `HostExt2`-backed ops, and concrete non-vacuity witnesses.
Does not modify any frozen `ConcreteBridge*` or `LibBridges*` file.
-/

namespace PyLean.Tier2.ConcreteBridgeExt2

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge
open PyLean.Tier2.ConcreteBridgeExt

def ext2Lawful_spec : Prop := ∀ (P : Program) (ext : HostExt2), Lawful (concreteOMExt2 P ext)
theorem ext2Lawful_thm : ext2Lawful_spec := concreteOMExt2_lawful

def ext2GetAttr_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (ctx : Ctx) (rt : Rt) (o : Val) (name : String) (v : Val),
    ConcreteAttrRead2 rt o name v → (concreteOMExt2 P ext).getAttr ctx o name rt = .ok v rt
theorem ext2GetAttr_thm : ext2GetAttr_spec := concreteOMExt2_getAttr_of_read

def ext2GetAttrErr_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (ctx : Ctx) (rt rt' : Rt) (o : Val) (name : String) (ev : Val),
    ConcreteAttrErr rt rt' o name ev → (concreteOMExt2 P ext).getAttr ctx o name rt = .error (.exc ev) rt'
theorem ext2GetAttrErr_thm : ext2GetAttrErr_spec := concreteOMExt2_getAttr_of_err

def ext2GetMethodErr_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (ctx : Ctx) (rt rt' : Rt) (o : Val) (name : String) (ev : Val),
    ConcreteMethodErr rt rt' o name ev → (concreteOMExt2 P ext).getMethod ctx o name rt = .error (.exc ev) rt'
theorem ext2GetMethodErr_thm : ext2GetMethodErr_spec := concreteOMExt2_getMethod_of_err

def ext2GlobalMiss_spec : Prop :=
  ∀ (rt rt' : Rt) (f : Frame) (name : String) (ev : Val),
    ConcreteGlobalMiss rt rt' f name ev →
    ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt →
      loadGlobal e name r = .error (.exc ev) { r with rt := rt' }
theorem ext2GlobalMiss_thm : ext2GlobalMiss_spec := concrete_loadGlobal_of_miss

def ext2Contains_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (ctx : Ctx) (rt : Rt) (c item : Val) (b : Bool),
    ConcreteContains rt c item b → (concreteOMExt2 P ext).contains ctx c item rt = .ok b rt
theorem ext2Contains_thm : ext2Contains_spec := concreteOMExt2_contains_of_mem

def ext2BinOp2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (ctx : Ctx) (rt : Rt) (nb : Nat) (l r res : Val),
    ConcreteBinOp2 rt nb l r res → (concreteOMExt2 P ext).binaryOp ctx nb l r rt = .ok res rt
theorem ext2BinOp2_thm : ext2BinOp2_spec := concreteOMExt2_binaryOp_of_op

def entries : List Entry := [
  { id := "t2-bridge-ext2-lawful"
    pyFile := "Objects/abstract.c"
    pyFns := ["concreteOMExt2_lawful"]
    statement := "concreteOMExt2 preserves every Lawful builtin slot contract for all programs P and HostExt2 tables"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Host.lean"
    status := .proven
    prop := ``ext2Lawful_spec
    thm := some ``ext2Lawful_thm },
  { id := "t2-bridge-ext2-getattr"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericGetAttr"]
    statement := "concreteOMExt2.getAttr resolves dict attrs, __class__, and __dict__ on plain instances and modules"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Core.lean"
    status := .proven
    prop := ``ext2GetAttr_spec
    thm := some ``ext2GetAttr_thm },
  { id := "t2-bridge-ext2-getattr-err"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GenericGetAttr"]
    statement := "concreteOMExt2.getAttr raises AttributeError on missing plain-instance and module attributes"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Core.lean"
    status := .proven
    prop := ``ext2GetAttrErr_spec
    thm := some ``ext2GetAttrErr_thm },
  { id := "t2-bridge-ext2-getmethod-err"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_GetMethodStackRef"]
    statement := "concreteOMExt2.getMethod raises AttributeError on missing plain-instance and module methods"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Core.lean"
    status := .proven
    prop := ``ext2GetMethodErr_spec
    thm := some ``ext2GetMethodErr_thm },
  { id := "t2-bridge-ext2-loadglobal-err"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyDict_LoadGlobal"]
    statement := "loadGlobal raises NameError when key is absent from exact globals and builtins dicts"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Core.lean"
    status := .proven
    prop := ``ext2GlobalMiss_spec
    thm := some ``ext2GlobalMiss_thm },
  { id := "t2-bridge-ext2-contains"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Contains"]
    statement := "concreteOMExt2.contains evaluates str, empty container, and range membership concretely"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Lemmas.lean"
    status := .proven
    prop := ``ext2Contains_spec
    thm := some ``ext2Contains_thm },
  { id := "t2-bridge-ext2-binop2"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_FloorDivide", "PyNumber_Remainder", "PyNumber_TrueDivide"]
    statement := "concreteOMExt2.binaryOp covers all intBinary ops plus float/str/subscript ops"
    source := "lean/PyLean/Tier2/ConcreteBridgeExt2Core.lean"
    status := .proven
    prop := ``ext2BinOp2_spec
    thm := some ``ext2BinOp2_thm }
]

end PyLean.Tier2.ConcreteBridgeExt2
