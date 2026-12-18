import PyLean.Bytecode.State

/-!
Extracted CPython 3.15.2 bytecode objects from standard library modules.
Generated mechanically by `scripts/bytecode_wp/extract_code.py` (Python 3.15.2).
-/

namespace PyLean.Bytecode.LoopGenDemoData

open PyLean.Bytecode

/-- `Lib/_ast_unparse.py:154-156` (`Unparser.set_precedence`, status=todo, sha256=5e4b13c1f327c98b56a3da97b21d569d2ba1721e4aaa15c1b129c766b5045ecb). -/
def unparse_set_precedence_sha256 : String := "5e4b13c1f327c98b56a3da97b21d569d2ba1721e4aaa15c1b129c766b5045ecb"
def unparse_set_precedence_code : Code :=
{
  name := "set_precedence"
  qualname := "Unparser.set_precedence"
  flags := 134217735
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_precedences"]
  localsplusnames := #["self", "precedence", "nodes", "node"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 },
    { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 },
    { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 19 }, { op := .CACHE, arg := 0 },
    { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

end PyLean.Bytecode.LoopGenDemoData
