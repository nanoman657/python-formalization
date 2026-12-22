import PyLean.Registry
import PyLean.Tier2.ConcreteBridge
import PyLean.Tier2.LibBridges
import PyLean.Tier2.EnvLink
import PyLean.Tier2.WPLoopInv
import PyLean.Tier2.CLoopUpgrades
import PyLean.Tier2.CoreAst
import PyLean.Tier2.CompileValidator
import PyLean.Tier2.CompileCerts
import PyLean.Tier2.CevalSim
import PyLean.Tier2.ByteMem
import PyLean.Tier2.LayoutFrame
import PyLean.Tier2.LLVMCore
import PyLean.Tier2.LLVMCerts
import PyLean.Tier2.RefcountGC

/-!
PyLean.Tier2 — The O(1) Certified Refinement Stack (`Tier 2-Core-4M`).

Aggregates all 14 modules covering Gaps 5–8:
  * Gap 5 (`ConcreteBridge`, `LibBridges`): concrete `ObjModel` bridge for real `Lib` functions.
  * Gap 6 (`EnvLink`, `WPLoopInv`, `CLoopUpgrades`): C caller-callee linking & unbounded loops.
  * Gap 7 (`CoreAst`, `CompileValidator`, `CompileCerts`, `CevalSim`): Core AST, compiler
    translation validation on real `Lib` functions, and `_PyEval_EvalFrameDefault` bisimulation.
  * Gap 8 (`ByteMem`, `LayoutFrame`, `LLVMCore`, `LLVMCerts`, `RefcountGC`): byte-level
    non-aliasing memory, real `clang`-dumped CPython 3.15.2 struct layouts, real `clang -O0`
    LLVM-IR ⊑ `CFunc` certificates, and reference-counting + cyclic GC soundness.
-/

namespace PyLean.Tier2

open PyLean.Registry

def entries : List Entry :=
  PyLean.Tier2.ConcreteBridge.entries ++
  PyLean.Tier2.LibBridges.entries ++
  PyLean.Tier2.EnvLink.entries ++
  PyLean.Tier2.WPLoopInv.entries ++
  PyLean.Tier2.CLoopUpgrades.entries ++
  PyLean.Tier2.CoreAst.entries ++
  PyLean.Tier2.CompileValidator.entries ++
  PyLean.Tier2.CompileCerts.entries ++
  PyLean.Tier2.CevalSim.entries ++
  PyLean.Tier2.ByteMem.entries ++
  PyLean.Tier2.LayoutFrame.entries ++
  PyLean.Tier2.LLVMCore.entries ++
  PyLean.Tier2.LLVMCerts.entries ++
  PyLean.Tier2.RefcountGC.entries

end PyLean.Tier2
