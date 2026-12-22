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
import PyLean.Tier2.CLoopScale
import PyLean.Tier2.CLoopCerts1
import PyLean.Tier2.CLoopCerts2
import PyLean.Tier2.CLoopCerts3
import PyLean.Tier2.CLoopCerts4
import PyLean.Tier2.CLinkCerts1
import PyLean.Tier2.CLinkCerts2
import PyLean.Tier2.CLinkCerts3
import PyLean.Tier2.CLinkCerts4
import PyLean.Tier2.CLinkCerts5
import PyLean.Tier2.CLinkCerts6
import PyLean.Tier2.CLinkCerts7
import PyLean.Tier2.CLinkCerts8
import PyLean.Tier2.CLinkCerts9
import PyLean.Tier2.CLinkCerts10
import PyLean.Tier2.CompileValidatorCFG
import PyLean.Tier2.CompileCertsCFG1
import PyLean.Tier2.CompileCertsCFG2
import PyLean.Tier2.CompileCertsCFG3
import PyLean.Tier2.CompileCertsCFG4
import PyLean.Tier2.CompileCertsCFG5
import PyLean.Tier2.CompileCertsCFG6
import PyLean.Tier2.CompileCertsCFG7
import PyLean.Tier2.CompileCertsCFG8
import PyLean.Tier2.CompileCertsCFG9
import PyLean.Tier2.CompileCertsCFG10
import PyLean.Tier2.CompileCertsCFG11
import PyLean.Tier2.CompileCertsCFG12
import PyLean.Tier2.CompileCertsCFG13
import PyLean.Tier2.CompileCertsCFG14
import PyLean.Tier2.CompileCertsCFG15
import PyLean.Tier2.CompileCertsCFG16
import PyLean.Tier2.CompileCertsCFG17
import PyLean.Tier2.CompileCertsCFG18
import PyLean.Tier2.CompileCertsCFG19
import PyLean.Tier2.CompileCertsCFG20
import PyLean.Tier2.CompileCertsCFG21
import PyLean.Tier2.CompileCertsCFG22
import PyLean.Tier2.CompileCertsCFG23
import PyLean.Tier2.CompileCertsCFG24
import PyLean.Tier2.CompileCertsCFG25
import PyLean.Tier2.CompileCertsCFG26
import PyLean.Tier2.CompileCertsCFG27
import PyLean.Tier2.CompileCertsCFG28
import PyLean.Tier2.CompileCertsCFG29
import PyLean.Tier2.CompileCertsCFG30
import PyLean.Tier2.CompileCertsCFG31
import PyLean.Tier2.CompileCertsCFG32
import PyLean.Tier2.CompileCertsCFG33
import PyLean.Tier2.CompileCertsCFG34
import PyLean.Tier2.CompileCertsCFG35
import PyLean.Tier2.CompileCertsCFG36
import PyLean.Tier2.CompileCertsCFG37
import PyLean.Tier2.CompileCertsCFG38
import PyLean.Tier2.CompileCertsCFG39
import PyLean.Tier2.CompileCertsCFG40

/-!
PyLean.Tier2 — The O(1) Certified Refinement Stack (`Tier 2-Core-4M` + Wave 2a/2b-1 scaling).

Aggregates all modules covering Gaps 5–8:
  * Gap 5 (`ConcreteBridge`, `LibBridges`): concrete `ObjModel` bridge for real `Lib` functions.
  * Gap 6 (`EnvLink`, `WPLoopInv`, `CLoopUpgrades`, `CLoopScale`, `CLoopCerts1..4`,
    `CLinkCerts1..10`): C caller-callee linking (960 cross-file pairs) & unbounded loops
    (419 parameterized `CWave` loops).
  * Gap 7 (`CoreAst`, `CompileValidator`, `CompileCerts`, `CompileValidatorCFG`,
    `CompileCertsCFG1..40`, `CevalSim`, `CevalSimExt`): Core AST, compiler translation
    validation on 1,600+ real `Lib` functions, and `_PyEval_EvalFrameDefault` lockstep
    bisimulation (68 distinct base opcodes).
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
  PyLean.Tier2.RefSafeCerts13.entries ++
  PyLean.Tier2.CLoopScale.entries ++
  PyLean.Tier2.CLoopCerts1.entries ++
  PyLean.Tier2.CLoopCerts2.entries ++
  PyLean.Tier2.CLoopCerts3.entries ++
  PyLean.Tier2.CLoopCerts4.entries ++
  PyLean.Tier2.CLinkCerts1.entries ++
  PyLean.Tier2.CLinkCerts2.entries ++
  PyLean.Tier2.CLinkCerts3.entries ++
  PyLean.Tier2.CLinkCerts4.entries ++
  PyLean.Tier2.CLinkCerts5.entries ++
  PyLean.Tier2.CLinkCerts6.entries ++
  PyLean.Tier2.CLinkCerts7.entries ++
  PyLean.Tier2.CLinkCerts8.entries ++
  PyLean.Tier2.CLinkCerts9.entries ++
  PyLean.Tier2.CLinkCerts10.entries ++
  PyLean.Tier2.CompileValidatorCFG.entries ++
  PyLean.Tier2.CompileCertsCFG1.entries ++
  PyLean.Tier2.CompileCertsCFG2.entries ++
  PyLean.Tier2.CompileCertsCFG3.entries ++
  PyLean.Tier2.CompileCertsCFG4.entries ++
  PyLean.Tier2.CompileCertsCFG5.entries ++
  PyLean.Tier2.CompileCertsCFG6.entries ++
  PyLean.Tier2.CompileCertsCFG7.entries ++
  PyLean.Tier2.CompileCertsCFG8.entries ++
  PyLean.Tier2.CompileCertsCFG9.entries ++
  PyLean.Tier2.CompileCertsCFG10.entries ++
  PyLean.Tier2.CompileCertsCFG11.entries ++
  PyLean.Tier2.CompileCertsCFG12.entries ++
  PyLean.Tier2.CompileCertsCFG13.entries ++
  PyLean.Tier2.CompileCertsCFG14.entries ++
  PyLean.Tier2.CompileCertsCFG15.entries ++
  PyLean.Tier2.CompileCertsCFG16.entries ++
  PyLean.Tier2.CompileCertsCFG17.entries ++
  PyLean.Tier2.CompileCertsCFG18.entries ++
  PyLean.Tier2.CompileCertsCFG19.entries ++
  PyLean.Tier2.CompileCertsCFG20.entries ++
  PyLean.Tier2.CompileCertsCFG21.entries ++
  PyLean.Tier2.CompileCertsCFG22.entries ++
  PyLean.Tier2.CompileCertsCFG23.entries ++
  PyLean.Tier2.CompileCertsCFG24.entries ++
  PyLean.Tier2.CompileCertsCFG25.entries ++
  PyLean.Tier2.CompileCertsCFG26.entries ++
  PyLean.Tier2.CompileCertsCFG27.entries ++
  PyLean.Tier2.CompileCertsCFG28.entries ++
  PyLean.Tier2.CompileCertsCFG29.entries ++
  PyLean.Tier2.CompileCertsCFG30.entries ++
  PyLean.Tier2.CompileCertsCFG31.entries ++
  PyLean.Tier2.CompileCertsCFG32.entries ++
  PyLean.Tier2.CompileCertsCFG33.entries ++
  PyLean.Tier2.CompileCertsCFG34.entries ++
  PyLean.Tier2.CompileCertsCFG35.entries ++
  PyLean.Tier2.CompileCertsCFG36.entries ++
  PyLean.Tier2.CompileCertsCFG37.entries ++
  PyLean.Tier2.CompileCertsCFG38.entries ++
  PyLean.Tier2.CompileCertsCFG39.entries ++
  PyLean.Tier2.CompileCertsCFG40.entries

end PyLean.Tier2
