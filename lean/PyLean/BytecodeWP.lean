import PyLean.Registry
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.EncodingsReg
import PyLean.Bytecode.WPDemoReg

/-!
Registry umbrella for CPython 3.15.2 bytecode weakest-precondition (WP) verification
covering 70 charmap codec modules (`350` functions) and `17` stdlib demo functions.
-/

namespace PyLean.BytecodeWP

open PyLean.Registry

def entries : List Entry :=
  PyLean.Bytecode.EncodingsReg.entries ++ PyLean.Bytecode.WPDemoReg.entries

end PyLean.BytecodeWP
