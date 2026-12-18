import PyLean.Bytecode.State

/-!
Extracted CPython 3.15.2 bytecode objects and source-span SHA-256 provenance for all
70 `Lib/encodings/*.py` charmap-table codecs (`350` `todo` rows in `coverage/methods/`).

Generated mechanically by `scripts/bytecode_wp/extract_code.py --encodings-lean`
from `/home/antigravity/py315/lib/python3.15/encodings/*.py` (Python 3.15.2).
All `.CACHE` inline-cache instructions are preserved verbatim from `co_code`.
-/

namespace PyLean.Bytecode.Encodings

open PyLean.Bytecode

/-- Provenance + extracted bytecode bundle for one `Lib/encodings/<name>.py` charmap codec. -/
structure CharmapCodecEntry where
  modName : String
  pyFile : String
  fileSha256 : String
  encodeSha256 : String
  decodeSha256 : String
  incEncodeSha256 : String
  incDecodeSha256 : String
  getregentrySha256 : String
  encGlobal : String
  streamSwapped : Bool
  tableLen : Nat
  definedCount : Nat
  codeEncode : Code
  codeDecode : Code
  codeIncEncode : Code
  codeIncDecode : Code
  codeGetRegEntry : Val → Code

/-- Canonical `Codec.encode` bytecode parameterized only by the encoding table global name. -/
def mkCodecEncodeCode (encGlobal : String) : Code :=
{
  name := "encode"
  qualname := "Codec.encode"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["codecs", "charmap_encode", encGlobal]
  localsplusnames := #["self", "input", "errors"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- Canonical `Codec.decode` bytecode (identical across all 70 charmap encodings). -/
def canonicalCodecDecodeCode : Code :=
{
  name := "decode"
  qualname := "Codec.decode"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["codecs", "charmap_decode", "decoding_table"]
  localsplusnames := #["self", "input", "errors"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- Canonical `IncrementalEncoder.encode` bytecode parameterized by `encGlobal`. -/
def mkIncEncodeCode (encGlobal : String) : Code :=
{
  name := "encode"
  qualname := "IncrementalEncoder.encode"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["codecs", "charmap_encode", "errors", encGlobal]
  localsplusnames := #["self", "input", "final"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- Canonical `IncrementalDecoder.decode` bytecode (identical across all 70 charmap encodings). -/
def canonicalIncDecodeCode : Code :=
{
  name := "decode"
  qualname := "IncrementalDecoder.decode"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["codecs", "charmap_decode", "errors", "decoding_table"]
  localsplusnames := #["self", "input", "final"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

/-- Canonical `getregentry` bytecode parameterized by `modName`, `streamSwapped`, and the
heap-allocated keyword-names tuple `kwRef` for `CALL_KW 7`. -/
def mkGetRegEntryCode (modName : String) (streamSwapped : Bool) (kwRef : Val) : Code :=
{
  name := "getregentry"
  qualname := "getregentry"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str modName, kwRef]
  names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder",
    if streamSwapped then "StreamWriter" else "StreamReader",
    if streamSwapped then "StreamReader" else "StreamWriter"]
  localsplusnames := #[]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
  ]
  exceptiontable := #[]
}

def entry_cp037 : CharmapCodecEntry where
  modName := "cp037"
  pyFile := "Lib/encodings/cp037.py"
  fileSha256 := "fda6ca994d710e4e0c760e0204c29a4273fc0f14ebe3169306d2eb54c9953f58"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "43770524c7f62dd16f9fd503e44b85e4491a9b3603b24f24856d82152e1c7c12"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp037", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1006 : CharmapCodecEntry where
  modName := "cp1006"
  pyFile := "Lib/encodings/cp1006.py"
  fileSha256 := "eaded38b427841bdf280e878f1e26da506e743eaa9429075332af60cce429473"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "7ba683bf365c0668d199d256012a514e120a3672f6281e6d50564e31e700dbd5"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1006", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1026 : CharmapCodecEntry where
  modName := "cp1026"
  pyFile := "Lib/encodings/cp1026.py"
  fileSha256 := "f5227237dd7ce5005b16a8e4d8342f0d193193c878e3cf35b9305d22b3b1aaf9"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b0ba5d9357adf8967b52b47c32b71a81164604c46d989d47dd6bb0e7222908ca"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1026", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1125 : CharmapCodecEntry where
  modName := "cp1125"
  pyFile := "Lib/encodings/cp1125.py"
  fileSha256 := "f84c7d30ce222e6a50cff1a4c9737173411da108cbd2c9bb57c854480103c470"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "997be3e8a4a171bf0b93b524d21bec7e78581dcb790805f1bea369f354c42db6"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1125", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1140 : CharmapCodecEntry where
  modName := "cp1140"
  pyFile := "Lib/encodings/cp1140.py"
  fileSha256 := "3379d78b244aa905ffe1171a968caaf41b9a0154d1ddc76c05a2abaca2b289fd"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "50cb348763041d434d1662759956179b2a578d5113b6c1b79df2dd7c2584a202"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1140", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1250 : CharmapCodecEntry where
  modName := "cp1250"
  pyFile := "Lib/encodings/cp1250.py"
  fileSha256 := "ebcec1adf9167863fb0bab29708c546300c80a77ef07838c9e0437a59e265970"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "1ef295f75bfb21bc68c3477295930652de2c4a3b7338502e36d028368f58ddb1"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 251
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1250", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1251 : CharmapCodecEntry where
  modName := "cp1251"
  pyFile := "Lib/encodings/cp1251.py"
  fileSha256 := "d57f8cfa34494c5acb6692ddb31f616ae2dd89a075d2af6d36b0b7ec2ffe7af1"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "4015c1a2ee2a73877f290a9d4d322c9d68048dbd7557e8c8c1e14e290d5178b9"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 255
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1251", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1252 : CharmapCodecEntry where
  modName := "cp1252"
  pyFile := "Lib/encodings/cp1252.py"
  fileSha256 := "19aa5bee667f5fb387924a813aec9fa1dda47769d09e8483a748bdb202be6a84"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "2c24ae84bdd5a4a59104038255ce96a8a9a97224b5bbc774ed418ed75d8019f9"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 251
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1252", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1253 : CharmapCodecEntry where
  modName := "cp1253"
  pyFile := "Lib/encodings/cp1253.py"
  fileSha256 := "8c27696dcfb6894b378869bc89f113703fbd1e9b13a83934463d5999b055d1e8"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "3e749350bf672cbeb75ca6302c4862d19cf1458cb9f04e45589fc7e8acf5092b"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 239
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1253", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1254 : CharmapCodecEntry where
  modName := "cp1254"
  pyFile := "Lib/encodings/cp1254.py"
  fileSha256 := "06517ec2f74f1c6562d0a1a500c48ba43f2e6e9d0c3d28356d747f274f1a4c8d"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "60f154b58ba56f6adf6c87af450a4011ea4437baa29fcecca27aa013be9eea50"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 249
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1254", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1255 : CharmapCodecEntry where
  modName := "cp1255"
  pyFile := "Lib/encodings/cp1255.py"
  fileSha256 := "54a1b5087578fa78e5bdd0afa6a9e80e8c5467c1e4226cf6e586cfe7a674a653"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b867739c415a8c682efc201e87c49f28f59e704b17475c3ccf810e57483cd2b9"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 233
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1255", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1256 : CharmapCodecEntry where
  modName := "cp1256"
  pyFile := "Lib/encodings/cp1256.py"
  fileSha256 := "ad3768ac2fef2a646b3301c20af705f4d4a1544f22fa8a84241bada27ab84133"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "014c7a2311c0aa641fcb0ebbcef5be5a37c14b0da1831e523552610f41cae63d"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1256", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1257 : CharmapCodecEntry where
  modName := "cp1257"
  pyFile := "Lib/encodings/cp1257.py"
  fileSha256 := "d9149d2925b3f719809ef2297e541461079f15c658af207a3e498be314ab2c6b"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "ecc105cf79887bed82973da4ea502275713d253cbd701dfb12e37e99e2640942"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 244
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1257", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp1258 : CharmapCodecEntry where
  modName := "cp1258"
  pyFile := "Lib/encodings/cp1258.py"
  fileSha256 := "672e05b51952a82c8dbd5603769195fcedf565e457bb86c0d5bae04955d04630"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "1f02fc1385ee3125865824e9588c03462454c7444c68421e412de2f585e01fc1"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 247
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp1258", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp273 : CharmapCodecEntry where
  modName := "cp273"
  pyFile := "Lib/encodings/cp273.py"
  fileSha256 := "6c6aec3b213ea3aebc2c526dd4d121c95d4a25a2fc928a87cd80f8448988185f"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "10c6c5693a567a248214969b596ec37a0e13e5ef213c3eb9e03544c5d5e26575"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp273", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp424 : CharmapCodecEntry where
  modName := "cp424"
  pyFile := "Lib/encodings/cp424.py"
  fileSha256 := "30414c2186ea0802bbf3db034122ddec1f8a10061b97c50871e14b74ee36d0ca"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "d03256076d394eb00dc3c49f6505c113a07e05871b658866d53d777fb3758aad"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 218
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp424", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp437 : CharmapCodecEntry where
  modName := "cp437"
  pyFile := "Lib/encodings/cp437.py"
  fileSha256 := "5c2a5015cd36cf7f561269f33dec4c323093d3d88b0673969accdabdcb9ce2cb"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "f4054e67604822a3ec5eaa824232714a06ff1079605c7142a32e7073697a21ae"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp437", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp500 : CharmapCodecEntry where
  modName := "cp500"
  pyFile := "Lib/encodings/cp500.py"
  fileSha256 := "630f503f9110d98ea3e1529f2f965ebc275a2f78d3de47f8e9b69d35589d764b"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "c0be98a73bc338bb933e7feea92150ab74c5e882e02ffc60fe3d58b14a90411c"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp500", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp720 : CharmapCodecEntry where
  modName := "cp720"
  pyFile := "Lib/encodings/cp720.py"
  fileSha256 := "395496001271b92efe5df07fc0ae7c3410d1dd2bdfebbd3e4d8e806c8166beb0"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "4194842cf0c9758f95a0613f8a39dc43803ddeb22089369bf0586142f05ce8cb"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp720", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp737 : CharmapCodecEntry where
  modName := "cp737"
  pyFile := "Lib/encodings/cp737.py"
  fileSha256 := "be3ca1785a3970ec62310710eaf7de82932181b04d06fe4528f8adaba9fb8c4b"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "dd03cc4df1716fe8cee6758b9ea36fc5734cd99a3d738b08c8ace463d42064be"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp737", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp775 : CharmapCodecEntry where
  modName := "cp775"
  pyFile := "Lib/encodings/cp775.py"
  fileSha256 := "e0dba85b99329d7f16907e620adada06be5216abcb964406c827b569b2cf1aeb"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "0b01198d639d0e4191de04f44093e5cd8037eda65a31f9642ab3265d5c267a3b"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp775", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp850 : CharmapCodecEntry where
  modName := "cp850"
  pyFile := "Lib/encodings/cp850.py"
  fileSha256 := "257e29f235e2a8790dd68cee45668776648bab809ce8584f893cdd8fd007993c"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "612daf68a0dbcc7be88662dc03eff09a822b6aeb47f1d419c65d2be37cc53a1d"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp850", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp852 : CharmapCodecEntry where
  modName := "cp852"
  pyFile := "Lib/encodings/cp852.py"
  fileSha256 := "cc6faaa9dc4a933127da0aaacd1dc7a44c09266051af56bfe3215ff228636b6b"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "ee959067564eead648235d59c8aae9867ed7e96d05fa460a5554896d29efaa48"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp852", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp855 : CharmapCodecEntry where
  modName := "cp855"
  pyFile := "Lib/encodings/cp855.py"
  fileSha256 := "7b25c61c9e8c47b218d3fbb801541a2861926ac712843d2113fff90e2074f5ba"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b6d43b717974ded9bf700eabfaa128c4a6ac11400d6af97cd4cc0e7af2532894"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp855", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp856 : CharmapCodecEntry where
  modName := "cp856"
  pyFile := "Lib/encodings/cp856.py"
  fileSha256 := "2e52ec5cb1eafa6739b5569b0b98ee89df5f7358b84ccdc8da64e86f017d359f"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "8a17426fd3703f2826c7b1b49f0444b832a52f9afb683bc6f12f8c31299fd81d"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 215
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp856", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp857 : CharmapCodecEntry where
  modName := "cp857"
  pyFile := "Lib/encodings/cp857.py"
  fileSha256 := "8d1b769058bfccdb3c6c70c49a104f5081a2fcc9fad68f7b5eb3e4f67f0b33da"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "5dfa910c93640e4df8d311e8cf0ea8be034ef1a8ca40bc4f79467b4851df31ce"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 253
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp857", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp858 : CharmapCodecEntry where
  modName := "cp858"
  pyFile := "Lib/encodings/cp858.py"
  fileSha256 := "a24930c4a6ad0ff66dde9a69f2027e4b92c2c9c61dcda2992e940654c606577b"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "5f5d1c3bbae5ce76040e8d6d19d9fc79ebf7d5a4bdaac40f0d2903cdce49033f"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp858", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp860 : CharmapCodecEntry where
  modName := "cp860"
  pyFile := "Lib/encodings/cp860.py"
  fileSha256 := "2dfae7e31d3d9aa3013cff44a4d7ad842f257ac63765a9998436701b629cd86a"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "87818625eb934ec87ceb34ffcc47d40fd39f2ba3a9b48101b31d1d6579317c36"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp860", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp861 : CharmapCodecEntry where
  modName := "cp861"
  pyFile := "Lib/encodings/cp861.py"
  fileSha256 := "701930d77a2177497586e99bc3fe60f2d4beffb645608f167c76874a72ff405e"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "f66818bc30998fd134c5c749980802c36fd1a8d0d3aea8cf91ef3268f527f24f"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp861", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp862 : CharmapCodecEntry where
  modName := "cp862"
  pyFile := "Lib/encodings/cp862.py"
  fileSha256 := "15a2844b6ed9544c6400cf7299b42d0c2bef93c9bee70a9e89f66b8610ad6d6d"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "430352cfd68aaa9412e3602836f25fb097e9397d8a592fc9019e2e0de4881eeb"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp862", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp863 : CharmapCodecEntry where
  modName := "cp863"
  pyFile := "Lib/encodings/cp863.py"
  fileSha256 := "a3d57f61fce1b98fc81ea8e4ebebaf402fae40bbcdd35d4b8297b9bb49a79aa2"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "919f580a9e03f11b81ca240a8fedcdc647a7251395d507a372f67293a32879e0"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp863", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp864 : CharmapCodecEntry where
  modName := "cp864"
  pyFile := "Lib/encodings/cp864.py"
  fileSha256 := "15ad8f1fdfdd842c7522241372e7eddda7df687e815692a89157c5f256f21a08"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "9d8627e4a8a9bcb85f6d7c7ca31f1de46c77f048fafafec9e2d67cc494c0d45f"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 250
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp864", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp865 : CharmapCodecEntry where
  modName := "cp865"
  pyFile := "Lib/encodings/cp865.py"
  fileSha256 := "bdbaded987242ed2a8de7133ec2f61ddcc1c2e9de27816ab7cd0a4c678a3a907"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "fdd3cd22733bcee70e9e3c9e8e6e5c9aaa358de21aad887d767d4d76c2492f1d"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp865", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp866 : CharmapCodecEntry where
  modName := "cp866"
  pyFile := "Lib/encodings/cp866.py"
  fileSha256 := "9efcc8e85bbd1687272a0991f6d0429a4c06679db2d114b2ac95db27a70f9d13"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "c381892bd3fef1a14e7f20091ff5aa04fec5dd58430ce47ef6d3839f9ae6639a"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp866", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp869 : CharmapCodecEntry where
  modName := "cp869"
  pyFile := "Lib/encodings/cp869.py"
  fileSha256 := "52582d9fb769b24eac7154f18d7dae856588297d6da98f37fb5efd8da883826d"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "a3d75e5358c7ea0cecb1d197fdb2dfe82ba0fdb329e61ca30d051eef3b2bde30"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 247
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp869", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp874 : CharmapCodecEntry where
  modName := "cp874"
  pyFile := "Lib/encodings/cp874.py"
  fileSha256 := "fe4752fa2e65741e08a563a31ff914fe71068942ce9c6f4070b1dfd7b25e5e7f"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "5b19ec43e4e6fca52aec7c799954a24e6e3f24e40bad19fb4936dde32414ed58"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 225
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp874", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_cp875 : CharmapCodecEntry where
  modName := "cp875"
  pyFile := "Lib/encodings/cp875.py"
  fileSha256 := "2fe72632015db2cba2bb4367055551da6fe22051b96d170c7b96fa271c46b257"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "58982186d97bc8fbeee09be6300ee2aad3480a2f420d48c27fcd650b5727f0e4"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "cp875", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_hp_roman8 : CharmapCodecEntry where
  modName := "hp_roman8"
  pyFile := "Lib/encodings/hp_roman8.py"
  fileSha256 := "c43cce763d12e8f71a63dbc16641bd87147eaf5f9d9054ea856864b216b2735b"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "2e50a5e04ba6658735fe8e3f6e16c06e9457c7c8ba921a5f74a9b4c281348934"
  encGlobal := "encoding_table"
  streamSwapped := true
  tableLen := 256
  definedCount := 255
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "hp-roman8", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamWriter", "StreamReader"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_1 : CharmapCodecEntry where
  modName := "iso8859_1"
  pyFile := "Lib/encodings/iso8859_1.py"
  fileSha256 := "b5cebd515e057d670bf54e10b8a6f162ef3daa7f21b146aee3249160caf3c32d"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "0dd1c01b8fa61db34aced32368707864d8028200d8012f8324e9d287cf10a0ec"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-1", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_10 : CharmapCodecEntry where
  modName := "iso8859_10"
  pyFile := "Lib/encodings/iso8859_10.py"
  fileSha256 := "54c886b41819ebb7f4fb34b8dbae1c45f4fc0864f019ecd772676ccfac5fae7b"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b0b16c780f8ea30fb37c079f8d1c7c9f5d099b6bcae8cbd3315d9728b25b55e4"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-10", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_11 : CharmapCodecEntry where
  modName := "iso8859_11"
  pyFile := "Lib/encodings/iso8859_11.py"
  fileSha256 := "ed5a964470a241b4da7a6cfb718e4149d09644933af38f0497602baab6e563ef"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "423d31b2f7b67e75274ca646699c58f96f51814418155b933869f8af1bb8a37f"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 248
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-11", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_13 : CharmapCodecEntry where
  modName := "iso8859_13"
  pyFile := "Lib/encodings/iso8859_13.py"
  fileSha256 := "7312237e8e5d201d920b4130f057cfdf1b0be9baafaa246826e6d93204fcc206"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "c75da21cd6f7dda0e398fb28c96694461ffaf5ac5069d6a7b766d27c3b99c6e8"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-13", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_14 : CharmapCodecEntry where
  modName := "iso8859_14"
  pyFile := "Lib/encodings/iso8859_14.py"
  fileSha256 := "82778b995a0ee87c5f1180fcc52900359eee15bd9a6e3a0e25f0d963e0b2a343"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "6e243a7098677714347783da7aa7e76e081d2327d8874cf20f940f0d32bb3cae"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-14", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_15 : CharmapCodecEntry where
  modName := "iso8859_15"
  pyFile := "Lib/encodings/iso8859_15.py"
  fileSha256 := "01976a81811873dc9a0c79db9fc00d1c30103487f3c6bc3a6d81b4043cd48e02"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "487168619a28c2e12680e9e7f29a056249c2150c9e4bc9c56e70b769441fba9b"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-15", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_16 : CharmapCodecEntry where
  modName := "iso8859_16"
  pyFile := "Lib/encodings/iso8859_16.py"
  fileSha256 := "b5ac8f5a5d8f84c0f903b2b7c342184758d590d8bcf810d561f942fe5b372d66"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "99e7b5d9b862a8c2a6bde4188ed9cd2dec01b127bf16ce5738924e390308b580"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-16", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_2 : CharmapCodecEntry where
  modName := "iso8859_2"
  pyFile := "Lib/encodings/iso8859_2.py"
  fileSha256 := "2b57cab6111cae9021505e3ae1b2adbbfc344ec48165fda322f6b069fbb18adc"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "11de1ec1bf6b6b38d8aea65154ccda5fc436752365a718d3d1c546554ea82495"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-2", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_3 : CharmapCodecEntry where
  modName := "iso8859_3"
  pyFile := "Lib/encodings/iso8859_3.py"
  fileSha256 := "4ffdf89004bf0c5230caa7079f7ca3142fc112f8b923ddb2c7358369d2d3c242"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "4d4ed751e5e0c83c67eb1b1970cd313268eaa4fc05e7468b5163833f4420fa7b"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 249
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-3", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_4 : CharmapCodecEntry where
  modName := "iso8859_4"
  pyFile := "Lib/encodings/iso8859_4.py"
  fileSha256 := "87bd130daa0eaef3e4cb465e10cffb2bcd194ff74097e0c186b4b8eb7be41ac5"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "48726ed21037a2be901e703cc16083ddc52b1ea8a7a2646316fe0ee69b269d7d"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-4", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_5 : CharmapCodecEntry where
  modName := "iso8859_5"
  pyFile := "Lib/encodings/iso8859_5.py"
  fileSha256 := "9961d96cc7b9fdf011ebcaaeaeca7b50b8670fadbd7b75fde66192f8c1f68f30"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "3f68fc09ea7c91ec5ba70a2fb77f667b35eb3826e2adb7d9411c89e00713ccf0"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-5", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_6 : CharmapCodecEntry where
  modName := "iso8859_6"
  pyFile := "Lib/encodings/iso8859_6.py"
  fileSha256 := "4840e68014346517680f593ca22f67133c39ba7e46f34b9be62c980a728448c6"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "d4d1d36f136ca7eff7f09212afee0881320ba2cdf0554b9439a49617a5fa116b"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 211
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-6", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_7 : CharmapCodecEntry where
  modName := "iso8859_7"
  pyFile := "Lib/encodings/iso8859_7.py"
  fileSha256 := "b352eca3b819488f64fb3338fd93f39c1e30f32bb13f2f9c577925e58f2960e4"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "7fa9f782dcb5f4c5c0ff1a0f2db017c0a07c3037803d9a333a90c86e12435506"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 253
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-7", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_8 : CharmapCodecEntry where
  modName := "iso8859_8"
  pyFile := "Lib/encodings/iso8859_8.py"
  fileSha256 := "4cf9e8a8bbe04accb1c1a80853efb19ae0772d18f81e270adefc1b2386cb368e"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "738087fba297a027f99495afbe3168ea184d718e1ef8299c17fafbd310e96527"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 220
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-8", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_iso8859_9 : CharmapCodecEntry where
  modName := "iso8859_9"
  pyFile := "Lib/encodings/iso8859_9.py"
  fileSha256 := "84d9b15263e81685f7513c5ab45caf80b2f73c301c68e659f7162c1b1882d359"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "ef2f4c57739afa0e5d2d1e2170cb418886960507a874b3975cadb10627368aeb"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "iso8859-9", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_koi8_r : CharmapCodecEntry where
  modName := "koi8_r"
  pyFile := "Lib/encodings/koi8_r.py"
  fileSha256 := "4d4e353aee8039bb71e2145a6e68fe1e6833a1b4250b70ee0ac5ec70bbb8c51d"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "7e270aa02b0dab48011efb0523822f92b5b29442b50b7f9d49890f475dbc4732"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "koi8-r", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_koi8_t : CharmapCodecEntry where
  modName := "koi8_t"
  pyFile := "Lib/encodings/koi8_t.py"
  fileSha256 := "9c9043814abdbe7dc39ff98f3857d5d110a84c978ad2304158d810a4e9eacef1"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "eb0f9c06aa943d97212aaa8cec7b66ba8c74c7c2828bf18425d7fc5cfa7aac5c"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 237
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "koi8-t", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_koi8_u : CharmapCodecEntry where
  modName := "koi8_u"
  pyFile := "Lib/encodings/koi8_u.py"
  fileSha256 := "d449f9858e357fa8c2edbd4b9fe739337e9f201cac3ded20f99bfcecd4970ff7"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b16e24ca2cdc789f206874fe004bd1c98edd724cc95bbfe3a95b94e8fc4c9d7a"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "koi8-u", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_kz1048 : CharmapCodecEntry where
  modName := "kz1048"
  pyFile := "Lib/encodings/kz1048.py"
  fileSha256 := "76beb30e98a911f72f97609a2373782573c17c88a5fb3537db338aa382979ffc"
  encodeSha256 := "27b09f54505379ae6362679e8d99b89b9a1a603068b1c8cf9416cbf89d107a57"
  decodeSha256 := "1aaac2d47883333d94e3b8b4dab261d52b0c1526d796c6cdc157a9b6f65faae8"
  incEncodeSha256 := "828d29494cda59fcf071834a73d5853f0713ec20bc1eb352cfcd6c4e6c151022"
  incDecodeSha256 := "537262f225a97430c4cecad63fc4856caf27da9c4b551d3e2a410e90ea90d4aa"
  getregentrySha256 := "bba3838bcda8d7505b6cc04dd35494df947075a64a3884ee8afe6c16a75c6a64"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 255
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "kz1048", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_arabic : CharmapCodecEntry where
  modName := "mac_arabic"
  pyFile := "Lib/encodings/mac_arabic.py"
  fileSha256 := "5eafd9a3136abfbd8ed52df9c90203c7a283e7429ed60502a87a02511e0fb777"
  encodeSha256 := "27cfaf205a6e2a7a1eb9bb57ac939463915a0f0fd5a891ce4e50ba46465a76b5"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "3f94d26e2e2a5e995c8603fa3aec12c0b3c3b2496eea9876b0557ae5ee30a626"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "9e4c86caa56fccd6e47fafb76a8e9aab00311cfee9c9c370e1aaac6ade91e37d"
  encGlobal := "encoding_map"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_map"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_map"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-arabic", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_croatian : CharmapCodecEntry where
  modName := "mac_croatian"
  pyFile := "Lib/encodings/mac_croatian.py"
  fileSha256 := "a880cd05c82a8d11a29c65ee86a396def3344465dd71441b0bb4a73826024953"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "58b9b67cfff9b75a7503a239f296fd4321c411e7906dc08d789aa67206910742"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-croatian", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_cyrillic : CharmapCodecEntry where
  modName := "mac_cyrillic"
  pyFile := "Lib/encodings/mac_cyrillic.py"
  fileSha256 := "83616786a1c6308b03a0dc82536908d24d0974b2248d67393d613fe558cea4bd"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "73b9987789c6cc09e482867e4a8f20411a69fec62bb8a3f0fc80370ecc7decfd"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-cyrillic", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_farsi : CharmapCodecEntry where
  modName := "mac_farsi"
  pyFile := "Lib/encodings/mac_farsi.py"
  fileSha256 := "f5763c38fb4ab0423fafe2fdca34d6f9932ac7f1a74c0cd8109d60234c7dc624"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "b6d83a46ac3fd466b4173dfb03956923ab5fc3c1d17d1bf0f7eeb5ffed1f88e5"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-farsi", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_greek : CharmapCodecEntry where
  modName := "mac_greek"
  pyFile := "Lib/encodings/mac_greek.py"
  fileSha256 := "63016a323ddf98cb3aa9cfa78f3bab4768bedbfe9a5262a36a5aecb13d291f6e"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "1ae670cee228ad4949273e46aeb322455281eb5240a13a46da99334c0b9f48c5"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-greek", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_iceland : CharmapCodecEntry where
  modName := "mac_iceland"
  pyFile := "Lib/encodings/mac_iceland.py"
  fileSha256 := "753cc1ac635caa7e1b4630fbcebef8db8db332c098154a5b11f652912bf64f37"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "a2d5405f20cede5941be2a2b928c300f015e1b4e347553f39393c34ea645fa41"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-iceland", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_latin2 : CharmapCodecEntry where
  modName := "mac_latin2"
  pyFile := "Lib/encodings/mac_latin2.py"
  fileSha256 := "31670da18ce8b5394cd53fe6bf216268e7e8eae4c0247532e420e2e103727d50"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "a7c85ce99d1bcc472fd5dd966668b2f7818d0f80d0075e2242551d16739e0722"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-latin2", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_roman : CharmapCodecEntry where
  modName := "mac_roman"
  pyFile := "Lib/encodings/mac_roman.py"
  fileSha256 := "230367d96aef8e8d7f185b4acfb84923714f39ddbcbf9cf38a06bf6f5d621c22"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "dbe4ac81d10fb2c860c512e062d73e955b82153776be11c6ee290c5dd89e7a7a"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-roman", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_romanian : CharmapCodecEntry where
  modName := "mac_romanian"
  pyFile := "Lib/encodings/mac_romanian.py"
  fileSha256 := "49630cf035c19e896a123ed6e5fee18b5e485123daf2f15da38bf727ff387bee"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "6930b4095b2467aa4f02f5bc160947eec8e8807f6487d5729b22b2b5fbf84d21"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-romanian", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_mac_turkish : CharmapCodecEntry where
  modName := "mac_turkish"
  pyFile := "Lib/encodings/mac_turkish.py"
  fileSha256 := "99758a5cad2825cb3be3fa5d031e0821e4eba910a46f417fd890207b9b6be77b"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "cd72830a6202d569c0f98f2d595097916b5ae56029ae21f4647cedd1075e29d6"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "mac-turkish", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_palmos : CharmapCodecEntry where
  modName := "palmos"
  pyFile := "Lib/encodings/palmos.py"
  fileSha256 := "79b4edcfaede8f7deb25b278d60e472217c0ff55e830ef1ccd2c408413742fa0"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "de19da481e1d252826595268c8bcf0b2762802cfe7e8d7e1e1139028e8049aff"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "palmos", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_ptcp154 : CharmapCodecEntry where
  modName := "ptcp154"
  pyFile := "Lib/encodings/ptcp154.py"
  fileSha256 := "0eabcb2c287d335e86b71b0abe5718bd6ddc9aaee234f0f0f2363845d2926d8d"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "6a07b2485bc8f0924a8fc4ab72439bb227cd936b47c45cf0b9b2a894249924f9"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 256
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "ptcp154", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

def entry_tis_620 : CharmapCodecEntry where
  modName := "tis_620"
  pyFile := "Lib/encodings/tis_620.py"
  fileSha256 := "647c4719e2c1a7375105e15a89b377c66f6b699977dcabbb71d923a4607b7902"
  encodeSha256 := "7506280a6ef42be6acdfa0d6330f7cfd60c337ffe6ee730b897144c618eacb05"
  decodeSha256 := "1561e0211284ee6a0a9d942c7069b0d28a2d21f0d9524bcda103ea9ab0b2896e"
  incEncodeSha256 := "21536c1d9e7e78f223bde0fd07036709168e61dea4b89f810cd8e37591b0e324"
  incDecodeSha256 := "a858c2d2b752d24c2e09c62d355bddc6618de2ef6a4bddf6ca1faf0ea1a4ae71"
  getregentrySha256 := "8441b089b108764e3509b9f5d6c2f25e36bb7621f7b8d201eec67cbd19fa8c81"
  encGlobal := "encoding_table"
  streamSwapped := false
  tableLen := 256
  definedCount := 247
  codeEncode := {
      name := "encode"
      qualname := "Codec.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_encode", "encoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeDecode := {
      name := "decode"
      qualname := "Codec.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.none]
      names := #["codecs", "charmap_decode", "decoding_table"]
      localsplusnames := #["self", "input", "errors"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncEncode := {
      name := "encode"
      qualname := "IncrementalEncoder.encode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_encode", "errors", "encoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeIncDecode := {
      name := "decode"
      qualname := "IncrementalDecoder.decode"
      flags := 134217731
      argcount := 3
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 3
      ncellvars := 0
      nfreevars := 0
      stacksize := 5
      consts := #[.int (0)]
      names := #["codecs", "charmap_decode", "errors", "decoding_table"]
      localsplusnames := #["self", "input", "final"]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }
  codeGetRegEntry := fun kwRef => {
      name := "getregentry"
      qualname := "getregentry"
      flags := 3
      argcount := 0
      posonlyargcount := 0
      kwonlyargcount := 0
      nlocalsplus := 0
      ncellvars := 0
      nfreevars := 0
      stacksize := 10
      consts := #[.str "tis-620", kwRef]
      names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]
      localsplusnames := #[]
      instrs := #[
        { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 7 }, { op := .CACHE, arg := 0 },
        { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }
      ]
      exceptiontable := #[]
    }

/-- All 70 CPython 3.15.2 `Lib/encodings/` charmap-table codecs (`350` functions). -/
def allCharmapCodecs : List CharmapCodecEntry := [
  entry_cp037, entry_cp1006, entry_cp1026, entry_cp1125, entry_cp1140, entry_cp1250, entry_cp1251, entry_cp1252, entry_cp1253, entry_cp1254, entry_cp1255, entry_cp1256, entry_cp1257, entry_cp1258, entry_cp273, entry_cp424, entry_cp437, entry_cp500, entry_cp720, entry_cp737, entry_cp775, entry_cp850, entry_cp852, entry_cp855, entry_cp856, entry_cp857, entry_cp858, entry_cp860, entry_cp861, entry_cp862, entry_cp863, entry_cp864, entry_cp865, entry_cp866, entry_cp869, entry_cp874, entry_cp875, entry_hp_roman8, entry_iso8859_1, entry_iso8859_10, entry_iso8859_11, entry_iso8859_13, entry_iso8859_14, entry_iso8859_15, entry_iso8859_16, entry_iso8859_2, entry_iso8859_3, entry_iso8859_4, entry_iso8859_5, entry_iso8859_6, entry_iso8859_7, entry_iso8859_8, entry_iso8859_9, entry_koi8_r, entry_koi8_t, entry_koi8_u, entry_kz1048, entry_mac_arabic, entry_mac_croatian, entry_mac_cyrillic, entry_mac_farsi, entry_mac_greek, entry_mac_iceland, entry_mac_latin2, entry_mac_roman, entry_mac_romanian, entry_mac_turkish, entry_palmos, entry_ptcp154, entry_tis_620
]

theorem allCharmapCodecs_length : allCharmapCodecs.length = 70 := by decide

end PyLean.Bytecode.Encodings
