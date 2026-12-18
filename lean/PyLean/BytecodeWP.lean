import PyLean.Registry
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.EncodingsReg
import PyLean.Bytecode.WPDemoReg
import PyLean.Bytecode.AutoBatch1Reg
import PyLean.Bytecode.AutoBatch2Reg
import PyLean.Bytecode.AutoBatch3Reg
import PyLean.Bytecode.AutoBatch4Reg
import PyLean.Bytecode.AutoBatch5Reg
import PyLean.Bytecode.AutoBatch6Reg
import PyLean.Bytecode.AutoBatch7Reg
import PyLean.Bytecode.AutoBatch8Reg
import PyLean.Bytecode.AutoBatch9Reg
import PyLean.Bytecode.AutoBatch10Reg
import PyLean.Bytecode.AutoBatch11Reg
import PyLean.Bytecode.LoopGenDemo
import PyLean.Bytecode.DomainBridges

/-!
Registry umbrella for CPython 3.15.2 bytecode weakest-precondition (WP) verification
covering 70 charmap codec modules (`350` functions), `17` stdlib demo functions,
`2002` mechanically generated Phase-1 straight-line `Lib/` functions across `11` shards,
Phase-2 loop/generator proofs (`LoopGenDemo`), and Phase-3 concrete domain bridges
(`DomainBridges`).
-/

namespace PyLean.BytecodeWP

open PyLean.Registry

def entries : List Entry :=
  PyLean.Bytecode.EncodingsReg.entries ++
  PyLean.Bytecode.WPDemoReg.entries ++
  PyLean.Bytecode.LoopGenDemo.entries ++
  PyLean.Bytecode.DomainBridges.entries ++
  PyLean.Bytecode.AutoBatch1Reg.entries ++
  PyLean.Bytecode.AutoBatch2Reg.entries ++
  PyLean.Bytecode.AutoBatch3Reg.entries ++
  PyLean.Bytecode.AutoBatch4Reg.entries ++
  PyLean.Bytecode.AutoBatch5Reg.entries ++
  PyLean.Bytecode.AutoBatch6Reg.entries ++
  PyLean.Bytecode.AutoBatch7Reg.entries ++
  PyLean.Bytecode.AutoBatch8Reg.entries ++
  PyLean.Bytecode.AutoBatch9Reg.entries ++
  PyLean.Bytecode.AutoBatch10Reg.entries ++
  PyLean.Bytecode.AutoBatch11Reg.entries

end PyLean.BytecodeWP
