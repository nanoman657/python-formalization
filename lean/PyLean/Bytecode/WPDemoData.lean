import PyLean.Bytecode.State

/-!
Extracted CPython 3.15.2 bytecode objects from standard library modules.
Generated mechanically by `scripts/bytecode_wp/extract_code.py` (Python 3.15.2).
-/

namespace PyLean.Bytecode.WPDemoData

open PyLean.Bytecode

/-- `Lib/colorsys.py:40-44` (`rgb_to_yiq`, status=todo, sha256=09667cafe2179551a9c9013aa7da2c04736e19d764c4b74be24932c1e4dc9b4e). -/
def colorsys_rgb_to_yiq_sha256 : String := "09667cafe2179551a9c9013aa7da2c04736e19d764c4b74be24932c1e4dc9b4e"
def colorsys_rgb_to_yiq_code : Code :=
{
  name := "rgb_to_yiq"
  qualname := "rgb_to_yiq"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.float (UInt64.ofNat 4599075939470750515), .float (UInt64.ofNat 4603489467105573601), .float (UInt64.ofNat 4592590756007337001), .float (UInt64.ofNat 4604840546993784750), .float (UInt64.ofNat 4598535507515466056), .float (UInt64.ofNat 4602318531202457272), .float (UInt64.ofNat 4601057523306793533)]
  names := #[]
  localsplusnames := #["r", "g", "b", "y", "i", "q"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 },
    { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_CONST, arg := 3 },
    { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BINARY_OP, arg := 10 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 },
    { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BUILD_TUPLE, arg := 3 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/colorsys.py:109-117` (`_v`, status=todo, sha256=0b0cc65ee3353406e9bc93ac226a7de10200a61f52d75334bf7317f0c5087141). -/
def colorsys_v_sha256 : String := "0b0cc65ee3353406e9bc93ac226a7de10200a61f52d75334bf7317f0c5087141"
def colorsys_v_code : Code :=
{
  name := "_v"
  qualname := "_v"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.float (UInt64.ofNat 4607182418800017408), .float (UInt64.ofNat 4618441417868443648), .float (UInt64.ofNat 4602678819172646912)]
  names := #["ONE_SIXTH", "TWO_THIRD"]
  localsplusnames := #["m1", "m2", "hue"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 0 },
    { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 },
    { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 },
    { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 },
    { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 },
    { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 },
    { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 },
    { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/colorsys.py:46-67` (`yiq_to_rgb`, status=todo, sha256=cc340a69aff0d30a8c1f98838c56029003bea88bbef1b28472c0ef64ffbcbb91). -/
def colorsys_yiq_to_rgb_sha256 : String := "cc340a69aff0d30a8c1f98838c56029003bea88bbef1b28472c0ef64ffbcbb91"
def colorsys_yiq_to_rgb_code : Code :=
{
  name := "yiq_to_rgb"
  qualname := "yiq_to_rgb"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.float (UInt64.ofNat 4606703976345377586), .float (UInt64.ofNat 4603791717925830846), .float (UInt64.ofNat 4598621754083818298), .float (UInt64.ofNat 4603901015759978483), .float (UInt64.ofNat 4607671262177584182), .float (UInt64.ofNat 4610375502138591871), .float (UInt64.ofNat 0), .float (UInt64.ofNat 4607182418800017408)]
  names := #[]
  localsplusnames := #["y", "i", "q", "r", "g", "b"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 },
    { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 },
    { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 4 },
    { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 },
    { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 6 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 },
    { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 6 },
    { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 6 }, { op := .COMPARE_OP, arg := 18 },
    { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 },
    { op := .LOAD_CONST, arg := 6 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 6 },
    { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 },
    { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 },
    { op := .LOAD_CONST, arg := 7 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 },
    { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .STORE_FAST, arg := 3 },
    { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 7 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 },
    { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 7 },
    { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 7 }, { op := .COMPARE_OP, arg := 148 },
    { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 },
    { op := .LOAD_CONST, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 5 },
    { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/stat.py:21-25` (`S_IMODE`, status=todo, sha256=d39f91d452de4b37c0ef19b2f131b6c5503394a12668f1e75b766089bdd6ac48). -/
def stat_S_IMODE_sha256 : String := "d39f91d452de4b37c0ef19b2f131b6c5503394a12668f1e75b766089bdd6ac48"
def stat_S_IMODE_code : Code :=
{
  name := "S_IMODE"
  qualname := "S_IMODE"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Return the portion of the file's mode that can be set by\nos.chmod().\n", .int (4095)]
  names := #[]
  localsplusnames := #["mode"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 },
    { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/stat.py:27-31` (`S_IFMT`, status=todo, sha256=2cfac389327d46e635b5adcca4fe9a6a5bd3afcd0763f5d63c2e46736dca12bc). -/
def stat_S_IFMT_sha256 : String := "2cfac389327d46e635b5adcca4fe9a6a5bd3afcd0763f5d63c2e46736dca12bc"
def stat_S_IFMT_code : Code :=
{
  name := "S_IFMT"
  qualname := "S_IFMT"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Return the portion of the file's mode that describes the\nfile type.\n", .int (61440)]
  names := #[]
  localsplusnames := #["mode"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 },
    { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/stat.py:50-52` (`S_ISDIR`, status=todo, sha256=0744bd4ca38d86529e0c0d161f92a56b441c9f9839996c14c79632c07816d6b0). -/
def stat_S_ISDIR_sha256 : String := "0744bd4ca38d86529e0c0d161f92a56b441c9f9839996c14c79632c07816d6b0"
def stat_S_ISDIR_code : Code :=
{
  name := "S_ISDIR"
  qualname := "S_ISDIR"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return True if mode is from a directory."]
  names := #["S_IFMT", "S_IFDIR"]
  localsplusnames := #["mode"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/stat.py:78-80` (`S_ISDOOR`, status=todo, sha256=a1abded534e6df0dd6c88a9dcba7ad3ab498f2131f60e2a1c2f2056306e773a3). -/
def stat_S_ISDOOR_sha256 : String := "a1abded534e6df0dd6c88a9dcba7ad3ab498f2131f60e2a1c2f2056306e773a3"
def stat_S_ISDOOR_code : Code :=
{
  name := "S_ISDOOR"
  qualname := "S_ISDOOR"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "Return True if mode is from a door."]
  names := #[]
  localsplusnames := #["mode"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/posixpath.py:43-47` (`_get_sep`, status=todo, sha256=3ceeabed5b9fb1ad2cf396974593ffa3fb0d0a2f7303d80f1bd3337b1b64fd3f). -/
def posixpath_get_sep_sha256 : String := "3ceeabed5b9fb1ad2cf396974593ffa3fb0d0a2f7303d80f1bd3337b1b64fd3f"
def posixpath_get_sep_code : Code :=
{
  name := "_get_sep"
  qualname := "_get_sep"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bytes [47], .str "/"]
  names := #["isinstance", "bytes"]
  localsplusnames := #["path"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 },
    { op := .LOAD_CONST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/fnmatch.py:85-92` (`fnmatchcase`, status=todo, sha256=c2243fd805bfb8740764874c563337196ffa1e81fa68e85446aa7882047580ab). -/
def fnmatch_fnmatchcase_sha256 : String := "c2243fd805bfb8740764874c563337196ffa1e81fa68e85446aa7882047580ab"
def fnmatch_fnmatchcase_code : Code :=
{
  name := "fnmatchcase"
  qualname := "fnmatchcase"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Test whether FILENAME matches PATTERN, including case.\n\nThis is a version of fnmatch() which doesn't case-normalize\nits arguments.\n"]
  names := #["_compile_pattern"]
  localsplusnames := #["name", "pat", "match"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 },
    { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/getopt.py:44-45` (`GetoptError.__str__`, status=todo, sha256=72a14916a408f64ea322a47c0c6a119b6889781a44a183c665e25320b10deff4). -/
def getopt_error_str_sha256 : String := "72a14916a408f64ea322a47c0c6a119b6889781a44a183c665e25320b10deff4"
def getopt_error_str_code : Code :=
{
  name := "__str__"
  qualname := "GetoptError.__str__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.none]
  names := #["msg"]
  localsplusnames := #["self"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/_pyio.py:1677-1679` (`FileIO._checkReadable`, status=todo, sha256=a4131a9d28aae1d1cac3d8f16a6f4246bb492657d13b6292efb5d21741caaf28). -/
def pyio_checkReadable_sha256 : String := "a4131a9d28aae1d1cac3d8f16a6f4246bb492657d13b6292efb5d21741caaf28"
def pyio_checkReadable_code : Code :=
{
  name := "_checkReadable"
  qualname := "FileIO._checkReadable"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "File not open for reading"]
  names := #["_readable", "UnsupportedOperation"]
  localsplusnames := #["self"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- `Lib/_pyio.py:1681-1683` (`FileIO._checkWritable`, status=todo, sha256=3553161c7e3563aea559a229e4e465fb8117272ab74bc1c79ae2fc01ed2ca4c6). -/
def pyio_checkWritable_sha256 : String := "3553161c7e3563aea559a229e4e465fb8117272ab74bc1c79ae2fc01ed2ca4c6"
def pyio_checkWritable_code : Code :=
{
  name := "_checkWritable"
  qualname := "FileIO._checkWritable"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "File not open for writing"]
  names := #["_writable", "UnsupportedOperation"]
  localsplusnames := #["self", "msg"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

end PyLean.Bytecode.WPDemoData
