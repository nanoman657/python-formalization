import PyLean.Registry
import PyLean.Encodings.Punycode.Model
import PyLean.Encodings.Punycode.Diff

/-!
`Lib/encodings/*.py` (codec modules), CPython 3.15.2. Registry entries are added per file.
-/

namespace PyLean.Encodings

open PyLean.Registry

def entries : List Entry := []

/-- Difftest handler for `"mod": "encodings"`; each codec file contributes its own cases. -/
def handler := PyLean.Encodings.Punycode.handler

end PyLean.Encodings
