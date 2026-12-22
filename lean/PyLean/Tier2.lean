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
import PyLean.Tier2.CevalSimExt
import PyLean.Tier2.ByteMem
import PyLean.Tier2.LayoutFrame
import PyLean.Tier2.LayoutFrameExtra1
import PyLean.Tier2.LayoutFrameExtra2
import PyLean.Tier2.LLVMCore
import PyLean.Tier2.LLVMCerts
import PyLean.Tier2.RefcountGC
import PyLean.Tier2.RefSafeSweep
import PyLean.Tier2.RefSafeCerts1
import PyLean.Tier2.RefSafeCerts2
import PyLean.Tier2.RefSafeCerts3
import PyLean.Tier2.RefSafeCerts4
import PyLean.Tier2.RefSafeCerts5
import PyLean.Tier2.RefSafeCerts6
import PyLean.Tier2.RefSafeCerts7
import PyLean.Tier2.RefSafeCerts8
import PyLean.Tier2.RefSafeCerts9
import PyLean.Tier2.RefSafeCerts10
import PyLean.Tier2.RefSafeCerts11
import PyLean.Tier2.RefSafeCerts12
import PyLean.Tier2.RefSafeCerts13

/-!
PyLean.Tier2 — The O(1) Certified Refinement Stack (`Tier 2-Core-4M` + Wave 2a scaling).

Aggregates all modules covering Gaps 5–8:
  * Gap 5 (`ConcreteBridge`, `LibBridges`): concrete `ObjModel` bridge for real `Lib` functions.
  * Gap 6 (`EnvLink`, `WPLoopInv`, `CLoopUpgrades`): C caller-callee linking & unbounded loops.
  * Gap 7 (`CoreAst`, `CompileValidator`, `CompileCerts`, `CevalSim`, `CevalSimExt`):
    Core AST, compiler translation validation on real `Lib` functions, and
    `_PyEval_EvalFrameDefault` lockstep bisimulation (68 distinct base opcodes).
  * Gap 8 (`ByteMem`, `LayoutFrame`, `LayoutFrameExtra1/2`, `LLVMCore`, `LLVMCerts`,
    `RefcountGC`, `RefSafeSweep`, `RefSafeCerts1..13`): byte-level non-aliasing memory,
    60 real `clang`-dumped CPython 3.15.2 struct layouts, real `clang -O0` LLVM-IR ⊑ `CFunc`
    certificates, and reference-counting + cyclic GC soundness (4,484 `CWave` `CFunc`s).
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
  PyLean.Tier2.CevalSimExt.entries ++
  PyLean.Tier2.ByteMem.entries ++
  PyLean.Tier2.LayoutFrame.entries ++
  PyLean.Tier2.LayoutFrameExtra1.entries ++
  PyLean.Tier2.LayoutFrameExtra2.entries ++
  PyLean.Tier2.LLVMCore.entries ++
  PyLean.Tier2.LLVMCerts.entries ++
  PyLean.Tier2.RefcountGC.entries ++
  PyLean.Tier2.RefSafeSweep.entries ++
  PyLean.Tier2.RefSafeCerts1.entries ++
  PyLean.Tier2.RefSafeCerts2.entries ++
  PyLean.Tier2.RefSafeCerts3.entries ++
  PyLean.Tier2.RefSafeCerts4.entries ++
  PyLean.Tier2.RefSafeCerts5.entries ++
  PyLean.Tier2.RefSafeCerts6.entries ++
  PyLean.Tier2.RefSafeCerts7.entries ++
  PyLean.Tier2.RefSafeCerts8.entries ++
  PyLean.Tier2.RefSafeCerts9.entries ++
  PyLean.Tier2.RefSafeCerts10.entries ++
  PyLean.Tier2.RefSafeCerts11.entries ++
  PyLean.Tier2.RefSafeCerts12.entries ++
  PyLean.Tier2.RefSafeCerts13.entries

end PyLean.Tier2
